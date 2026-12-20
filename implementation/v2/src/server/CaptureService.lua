--!strict
-- Server-authoritative capture binding for tagged creature Models.

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local root = ReplicatedStorage:WaitForChild("ABYSS_V2")
local remotes = root:WaitForChild("Remotes")
local captureFeedback = remotes:WaitForChild("CaptureFeedback") :: RemoteEvent

local Config = require(root:WaitForChild("Shared"):WaitForChild("Config"))
local Catalog = require(root:WaitForChild("Shared"):WaitForChild("CreatureCatalog"))

local TAG_NAME = Config.Capture.CreatureTag

local CaptureService = {}
local dataService: any = nil
local lastCaptureAt: {[number]: number} = {}
local bound: {[Model]: boolean} = {}
local creatureBusy: {[Model]: boolean} = {}
local promptConnections: {[Model]: RBXScriptConnection} = {}
local createdPrompts: {[Model]: ProximityPrompt} = {}
local random = Random.new()

local function sendFeedback(player: Player, payload: {[string]: any})
    local ok, err = pcall(function()
        captureFeedback:FireClient(player, payload)
    end)
    if not ok then
        warn(("[ABYSS] Could not send capture feedback to %s (%d): %s")
            :format(player.Name, player.UserId, tostring(err)))
    end
end

local function getCreaturePart(model: Model): BasePart?
    if model.PrimaryPart then
        return model.PrimaryPart
    end
    return model:FindFirstChildWhichIsA("BasePart", true)
end

local function getRootPart(player: Player): BasePart?
    local character = player.Character
    if not character then
        return nil
    end

    local rootPart = character:FindFirstChild("HumanoidRootPart")
    if rootPart and rootPart:IsA("BasePart") then
        return rootPart
    end
    return nil
end

local function hasLineOfSight(character: Model, creature: Model, from: Vector3, to: Vector3): boolean
    local direction = to - from
    if direction.Magnitude <= 0 then
        return true
    end

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {character, creature}
    params.IgnoreWater = true

    return workspace:Raycast(from, direction, params) == nil
end

local function unbindModel(model: Model)
    local connection = promptConnections[model]
    if connection then
        connection:Disconnect()
        promptConnections[model] = nil
    end

    local generatedPrompt = createdPrompts[model]
    if generatedPrompt then
        generatedPrompt:Destroy()
        createdPrompts[model] = nil
    end

    bound[model] = nil
    creatureBusy[model] = nil
end

local function bindModel(instance: Instance)
    if not instance:IsA("Model") or bound[instance] then
        return
    end

    local model = instance
    local creatureId = model:GetAttribute("CreatureId")
    if type(creatureId) ~= "string" or not Catalog[creatureId] then
        warn("[ABYSS] Tagged creature has missing/unknown CreatureId:", model:GetFullName())
        return
    end

    local part = getCreaturePart(model)
    if not part then
        warn("[ABYSS] Creature model has no BasePart:", model:GetFullName())
        return
    end

    local existingPrompt = part:FindFirstChild(Config.Capture.PromptName)
    local activePrompt: ProximityPrompt

    if existingPrompt == nil then
        local newPrompt = Instance.new("ProximityPrompt")
        newPrompt.Name = Config.Capture.PromptName
        newPrompt.ActionText = Config.Capture.PromptActionText

        local displayName = model:GetAttribute("DisplayName")
        newPrompt.ObjectText = if type(displayName) == "string" and #displayName > 0
            then string.sub(displayName, 1, 64)
            else Catalog[creatureId].Name

        newPrompt.HoldDuration = Config.Capture.HoldDuration
        newPrompt.MaxActivationDistance = Config.Capture.MaxDistance
        newPrompt.RequiresLineOfSight = true
        newPrompt.Parent = part
        activePrompt = newPrompt
        createdPrompts[model] = newPrompt
    elseif existingPrompt:IsA("ProximityPrompt") then
        activePrompt = existingPrompt
    else
        warn("[ABYSS] Capture prompt name is occupied by a non-ProximityPrompt:", existingPrompt:GetFullName())
        return
    end
    activePrompt.ActionText = Config.Capture.PromptActionText
    local configuredDisplayName = model:GetAttribute("DisplayName")
    activePrompt.ObjectText = if type(configuredDisplayName) == "string" and #configuredDisplayName > 0
        then string.sub(configuredDisplayName, 1, 64)
        else Catalog[creatureId].Name
    activePrompt.HoldDuration = Config.Capture.HoldDuration
    activePrompt.MaxActivationDistance = Config.Capture.MaxDistance
    activePrompt.RequiresLineOfSight = true

    bound[model] = true
    promptConnections[model] = activePrompt.Triggered:Connect(function(player: Player)
        if creatureBusy[model] or not activePrompt.Enabled then
            return
        end
        if not player:IsDescendantOf(Players)
            or not model:IsDescendantOf(workspace)
            or not CollectionService:HasTag(model, TAG_NAME) then
            return
        end

        local now = os.clock()
        local previous = lastCaptureAt[player.UserId] or 0
        if now - previous < Config.Capture.PlayerCooldown then
            return
        end

        local rootPart = getRootPart(player)
        local creaturePart = getCreaturePart(model)
        local character = player.Character
        local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
        if not rootPart or not creaturePart or not character or not humanoid or humanoid.Health <= 0 then
            return
        end

        if (rootPart.Position - creaturePart.Position).Magnitude > Config.Capture.MaxDistance + 2 then
            return
        end
        if not hasLineOfSight(character, model, rootPart.Position, creaturePart.Position) then
            return
        end

        local definition = Catalog[creatureId]
        if not definition then
            warn("[ABYSS] Catalog entry disappeared for bound creature:", creatureId)
            return
        end

        lastCaptureAt[player.UserId] = now
        creatureBusy[model] = true

        local chance = math.clamp(definition.CatchChance, 0.05, 0.95)
        if random:NextNumber() > chance then
            sendFeedback(player, {
                Success = false,
                Message = "It escaped! Try again.",
            })
            creatureBusy[model] = nil
            return
        end

        local granted, reason = dataService:GrantCapture(player, creatureId, definition.Coins)
        if not granted then
            sendFeedback(player, {
                Success = false,
                Message = reason or "Capture failed.",
            })
            creatureBusy[model] = nil
            return
        end

        activePrompt.Enabled = false

        local snapshot = dataService:GetSnapshot(player)
        sendFeedback(player, {
            Success = true,
            CreatureId = creatureId,
            CreatureName = definition.Name,
            Coins = definition.Coins,
            Message = ("Discovered %s! +%d coins"):format(definition.Name, definition.Coins),
            Snapshot = snapshot,
        })

        -- A successful catch consumes this creature instance. The spawn manager
        -- creates a fresh, catalog-selected creature after the point's respawn delay.
        model:Destroy()
    end)

    model.Destroying:Connect(function()
        unbindModel(model)
    end)
end

function CaptureService:ForgetPlayer(player: Player)
    lastCaptureAt[player.UserId] = nil
end

function CaptureService:Start(service: any)
    dataService = service

    for _, instance in ipairs(CollectionService:GetTagged(TAG_NAME)) do
        bindModel(instance)
    end

    CollectionService:GetInstanceAddedSignal(TAG_NAME):Connect(bindModel)
    CollectionService:GetInstanceRemovedSignal(TAG_NAME):Connect(function(instance)
        if instance:IsA("Model") then
            unbindModel(instance)
        end
    end)
end

return CaptureService
