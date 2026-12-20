--!strict
-- Server-owned creature population.
-- One tagged spawn point owns at most one live creature. Successful captures destroy
-- the creature; its spawn point schedules a fresh catalog-selected replacement.

local CollectionService = game:GetService("CollectionService")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")

local root = game:GetService("ReplicatedStorage"):WaitForChild("ABYSS_V2")
local Config = require(root:WaitForChild("Shared"):WaitForChild("Config"))
type CreatureDefinition = {
    Id: string,
    Name: string,
    Zone: string,
    Rarity: string,
    CatchChance: number,
    Coins: number,
    SpawnWeight: number,
}

local Catalog = require(root:WaitForChild("Shared"):WaitForChild("CreatureCatalog")) :: {
    [string]: CreatureDefinition,
}

type PoolEntry = {
    CreatureId: string,
    Name: string,
    Rarity: string,
    Weight: number,
    Template: Model,
}

type SpawnSlot = {
    Point: BasePart,
    Zone: string,
    RespawnSeconds: number,
    ActiveModel: Model?,
    RespawnToken: number,
    DestroyingConnection: RBXScriptConnection?,
}

local CreatureSpawnService = {}

local SPAWN_TAG = Config.Spawn.PointTag
local CREATURE_TAG = Config.Capture.CreatureTag
local slotsByPoint: {[BasePart]: SpawnSlot} = {}
local slotsByModel: {[Model]: SpawnSlot} = {}
local modelDestroyingConnections: {[Model]: RBXScriptConnection} = {}
local poolsByZone: {[string]: {PoolEntry}} = {}
local pointAddedConnection: RBXScriptConnection? = nil
local pointRemovedConnection: RBXScriptConnection? = nil
local started = false
local random = Random.new()
local runtimeFolder: Folder? = nil

local function isFiniteNumber(value: any): boolean
    return type(value) == "number"
        and value == value
        and value > -math.huge
        and value < math.huge
end

local function ensureFolder(parent: Instance, name: string, path: string): Folder
    local existing = parent:FindFirstChild(name)
    if existing then
        if existing:IsA("Folder") then
            return existing
        end
        error(("[ABYSS] %s exists but is not a Folder."):format(path))
    end

    local folder = Instance.new("Folder")
    folder.Name = name
    folder.Parent = parent
    return folder
end

local function getRespawnSeconds(point: BasePart): number
    local configured = point:GetAttribute("RespawnSeconds")
    if type(configured) ~= "number" or not isFiniteNumber(configured) then
        return Config.Spawn.DefaultRespawnSeconds
    end

    return math.clamp(
        configured,
        Config.Spawn.MinimumRespawnSeconds,
        Config.Spawn.MaximumRespawnSeconds
    )
end

local function buildCreaturePools(templateFolder: Folder)
    table.clear(poolsByZone)

    for creatureId, definition in pairs(Catalog) do
        local template = templateFolder:FindFirstChild(creatureId)
        if not template or not template:IsA("Model") then
            warn(("[ABYSS] Missing creature Model template ServerStorage.ABYSS_V2.Creatures.%s; it will not spawn.")
                :format(creatureId))
            continue
        end

        if not template:FindFirstChildWhichIsA("BasePart", true) then
            warn(("[ABYSS] Creature template %s has no BasePart; it will not spawn.")
                :format(creatureId))
            continue
        end

        local weight = definition.SpawnWeight
        if not isFiniteNumber(weight) or weight <= 0 or weight > 1_000_000 then
            warn(("[ABYSS] Creature %s has an invalid SpawnWeight; it will not spawn.")
                :format(creatureId))
            continue
        end

        local zone = definition.Zone
        if type(zone) ~= "string" or zone == "" then
            warn(("[ABYSS] Creature %s has an invalid Zone; it will not spawn.")
                :format(creatureId))
            continue
        end

        local pool = poolsByZone[zone]
        if not pool then
            pool = {}
            poolsByZone[zone] = pool
        end

        table.insert(pool, {
            CreatureId = creatureId,
            Name = definition.Name,
            Rarity = definition.Rarity,
            Weight = weight,
            Template = template,
        })
    end
end

local function chooseCreature(zone: string): PoolEntry?
    local pool = poolsByZone[zone]
    if not pool or #pool == 0 then
        return nil
    end

    local totalWeight = 0
    for _, entry in ipairs(pool) do
        totalWeight += entry.Weight
    end
    if totalWeight <= 0 then
        return nil
    end

    local roll = random:NextNumber(0, totalWeight)
    local accumulated = 0
    for _, entry in ipairs(pool) do
        accumulated += entry.Weight
        if roll <= accumulated then
            return entry
        end
    end

    return pool[#pool]
end

local function isSlotCurrent(slot: SpawnSlot): boolean
    return started
        and slotsByPoint[slot.Point] == slot
        and slot.Point:IsDescendantOf(Workspace)
        and CollectionService:HasTag(slot.Point, SPAWN_TAG)
end

local spawnSlot: (SpawnSlot) -> ()

local function scheduleRespawn(slot: SpawnSlot)
    if not isSlotCurrent(slot) then
        return
    end

    slot.RespawnToken += 1
    local token = slot.RespawnToken
    task.delay(slot.RespawnSeconds, function()
        if slot.RespawnToken == token and isSlotCurrent(slot) then
            spawnSlot(slot)
        end
    end)
end

local function onCreatureDestroyed(model: Model)
    local connection = modelDestroyingConnections[model]
    if connection then
        connection:Disconnect()
        modelDestroyingConnections[model] = nil
    end

    local slot = slotsByModel[model]
    slotsByModel[model] = nil
    if not slot then
        return
    end

    if slot.ActiveModel == model then
        slot.ActiveModel = nil
    end

    scheduleRespawn(slot)
end

spawnSlot = function(slot: SpawnSlot)
    if not isSlotCurrent(slot) or slot.ActiveModel ~= nil then
        return
    end

    local destination = runtimeFolder
    if not destination then
        warn("[ABYSS] Runtime creature folder is not initialized.")
        return
    end

    local entry = chooseCreature(slot.Zone)
    if not entry then
        warn(("[ABYSS] No valid creature templates are configured for zone %s.")
            :format(slot.Zone))
        return
    end

    local clone = entry.Template:Clone()
    if not clone then
        warn(("[ABYSS] Failed to clone creature template %s."):format(entry.CreatureId))
        scheduleRespawn(slot)
        return
    end

    clone.Name = entry.CreatureId
    clone:SetAttribute("CreatureId", entry.CreatureId)
    clone:SetAttribute("DisplayName", entry.Name)
    clone:SetAttribute("Rarity", entry.Rarity)
    clone:SetAttribute("Zone", slot.Zone)

    local extents = clone:GetExtentsSize()
    local verticalOffset = (slot.Point.Size.Y * 0.5)
        + (extents.Y * 0.5)
        + Config.Spawn.GroundClearance
    local yaw = random:NextNumber(0, math.pi * 2)
    clone:PivotTo(
        slot.Point.CFrame
            * CFrame.new(0, verticalOffset, 0)
            * CFrame.Angles(0, yaw, 0)
    )

    slot.ActiveModel = clone
    slotsByModel[clone] = slot
    clone.Parent = destination

    modelDestroyingConnections[clone] = clone.Destroying:Connect(function()
        onCreatureDestroyed(clone)
    end)

    -- Add the capture tag only after the model is cloned, configured, positioned,
    -- registered with its slot, and parented into the runtime folder.
    CollectionService:AddTag(clone, CREATURE_TAG)
end

local function unbindPoint(instance: Instance)
    if not instance:IsA("BasePart") then
        return
    end

    local point = instance
    local slot = slotsByPoint[point]
    if not slot then
        return
    end

    slotsByPoint[point] = nil
    slot.RespawnToken += 1

    if slot.DestroyingConnection then
        slot.DestroyingConnection:Disconnect()
        slot.DestroyingConnection = nil
    end

    local model = slot.ActiveModel
    slot.ActiveModel = nil
    if model then
        slotsByModel[model] = nil
        local connection = modelDestroyingConnections[model]
        if connection then
            connection:Disconnect()
            modelDestroyingConnections[model] = nil
        end
        model:Destroy()
    end
end

local function bindPoint(instance: Instance)
    if not instance:IsA("BasePart") or slotsByPoint[instance] then
        return
    end

    local point = instance
    local zone = point:GetAttribute("Zone")
    if type(zone) ~= "string" or zone == "" then
        warn("[ABYSS] Creature spawn point has no valid Zone attribute:", point:GetFullName())
        return
    end

    if not poolsByZone[zone] or #poolsByZone[zone] == 0 then
        warn(("[ABYSS] Spawn point %s has no available creature templates for zone %s.")
            :format(point:GetFullName(), zone))
        return
    end

    local slot: SpawnSlot = {
        Point = point,
        Zone = zone,
        RespawnSeconds = getRespawnSeconds(point),
        ActiveModel = nil,
        RespawnToken = 0,
        DestroyingConnection = nil,
    }
    slotsByPoint[point] = slot
    slot.DestroyingConnection = point.Destroying:Connect(function()
        unbindPoint(point)
    end)

    spawnSlot(slot)
end

function CreatureSpawnService:Start()
    if started then
        return
    end
    started = true

    local storageRoot = ensureFolder(ServerStorage, "ABYSS_V2", "ServerStorage.ABYSS_V2")
    local templateFolder = ensureFolder(
        storageRoot,
        Config.Spawn.TemplateFolderName,
        "ServerStorage.ABYSS_V2." .. Config.Spawn.TemplateFolderName
    )

    local worldRoot = ensureFolder(Workspace, "ABYSS_V2_World", "Workspace.ABYSS_V2_World")
    runtimeFolder = ensureFolder(
        worldRoot,
        Config.Spawn.RuntimeFolderName,
        "Workspace.ABYSS_V2_World." .. Config.Spawn.RuntimeFolderName
    )

    buildCreaturePools(templateFolder)

    for _, instance in ipairs(CollectionService:GetTagged(SPAWN_TAG)) do
        bindPoint(instance)
    end

    pointAddedConnection = CollectionService:GetInstanceAddedSignal(SPAWN_TAG):Connect(bindPoint)
    pointRemovedConnection = CollectionService:GetInstanceRemovedSignal(SPAWN_TAG):Connect(unbindPoint)
end

function CreatureSpawnService:Stop()
    if not started then
        return
    end

    started = false

    if pointAddedConnection then
        pointAddedConnection:Disconnect()
        pointAddedConnection = nil
    end
    if pointRemovedConnection then
        pointRemovedConnection:Disconnect()
        pointRemovedConnection = nil
    end

    local points: {BasePart} = {}
    for point in pairs(slotsByPoint) do
        table.insert(points, point)
    end
    for _, point in ipairs(points) do
        unbindPoint(point)
    end

    table.clear(poolsByZone)
    runtimeFolder = nil
end

return CreatureSpawnService
