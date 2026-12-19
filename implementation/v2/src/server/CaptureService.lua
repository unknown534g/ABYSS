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

local CaptureService = {}
local dataService: any = nil
local lastCaptureAt: {[number]: number} = {}
local bound: {[Instance]: boolean} = {}
local creatureBusy: {[Instance]: boolean} = {}
local random = Random.new()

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
    return character:FindFirstChild("HumanoidRootPart") :: BasePart?
end

local function bindModel(instance: Instance)
    if not instance:IsA("Model") or bound[instance] then
        return
    end

    local model = instance :: Model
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

    local prompt = part:FindFirstChild(Config.Capture.PromptName)
    if not prompt then
        local newPrompt = Instance.new("ProximityPrompt")
        newPrompt.Name = Config.Capture.PromptName
        newPrompt.ActionText = Config.Capture.PromptActionText
        newPrompt.ObjectText = model:GetAttribute("DisplayName") or Catalog[creatureId].Name
        newPrompt.HoldDuration = Config.Capture.HoldDuration
        newPrompt.MaxActivationDistance = Config.Capture.MaxDistance
        newPrompt.RequiresLineOfSight = false
        newPrompt.Parent = part
        prompt = newPrompt
    end

    if not prompt:IsA("ProximityPrompt") then
        return
    end

    bound[model] = true
    model.Destroying:Connect(function()
        bound[model] = nil
        creatureBusy[model] = nil
    end)
    prompt.Triggered:Connect(function(player: Player)
        if creatureBusy[model] or not prompt.Enabled then
            return
        end
        if not player:IsDescendantOf(Players) or not model:IsDescendantOf(workspace) then
            return
        end

        creatureBusy[model] = true
        local now = os.clock()
        local previous = lastCaptureAt[player.UserId] or 0
        if now - previous < Config.Capture.PlayerCooldown then
            creatureBusy[model] = nil
            return
        end
        lastCaptureAt[player.UserId] = now

        local rootPart = getRootPart(player)
        local creaturePart = getCreaturePart(model)
        if not rootPart or not creaturePart then
            creatureBusy[model] = nil
            return
        end
        if (rootPart.Position - creaturePart.Position).Magnitude > Config.Capture.MaxDistance + 3 then
            creatureBusy[model] = nil
            return
        end

        local definition = Catalog[creatureId]
        local chance = math.clamp(definition.CatchChance, 0.05, 0.95)
        if random:NextNumber() > chance then
            captureFeedback:FireClient(player, {
                Success = false,
                Message = "It escaped! Try again.",
            })
            creatureBusy[model] = nil
            return
        end

        local granted, reason = dataService:GrantCapture(player, creatureId, definition.Coins)
        if not granted then
            captureFeedback:FireClient(player, {
                Success = false,
                Message = reason or "Capture failed.",
            })
            creatureBusy[model] = nil
            return
        end

        prompt.Enabled = false
        captureFeedback:FireClient(player, {
            Success = true,
            CreatureId = creatureId,
            CreatureName = definition.Name,
            Coins = definition.Coins,
            Message = ("Discovered %s! +%d coins"):format(definition.Name, definition.Coins),
            Snapshot = dataService:GetSnapshot(player),
        })

        task.delay(Config.Capture.CreatureRespawnDelay, function()
            if prompt.Parent and model.Parent then
                prompt.Enabled = true
            end
            creatureBusy[model] = nil
        end)
    end)
end

function CaptureService:ForgetPlayer(player: Player)
    lastCaptureAt[player.UserId] = nil
end

function CaptureService:Start(service: any)
    dataService = service
    for _, instance in ipairs(CollectionService:GetTagged("ABYSS_CaptureCreature")) do
        bindModel(instance)
    end
    CollectionService:GetInstanceAddedSignal("ABYSS_CaptureCreature"):Connect(bindModel)
end

return CaptureService
