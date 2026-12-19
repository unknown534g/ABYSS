--!strict
-- Server-owned player data for the first ABYSS v2 slice.
-- Session locking and migration tooling are still required before launch.

local DataStoreService = game:GetService("DataStoreService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local shared = game:GetService("ReplicatedStorage"):WaitForChild("ABYSS_V2"):WaitForChild("Shared")
local Config = require(shared:WaitForChild("Config"))
local CreatureCatalog = require(shared:WaitForChild("CreatureCatalog"))

local store = DataStoreService:GetDataStore(Config.DataStoreName)

type CreatureRecord = {
    Uid: string,
    CreatureId: string,
    CapturedAt: number,
}

type PlayerData = {
    SchemaVersion: number,
    Coins: number,
    Creatures: {CreatureRecord},
    Upgrades: {[string]: number},
}

local DataService = {}
local profiles: {[number]: PlayerData} = {}
local dirty: {[number]: boolean} = {}
local generations: {[number]: number} = {}
local saving: {[number]: boolean} = {}

local function isFiniteNumber(value: any): boolean
    return type(value) == "number" and value == value and value > -math.huge and value < math.huge
end

local function newProfile(): PlayerData
    return {
        SchemaVersion = Config.DataSchemaVersion,
        Coins = 0,
        Creatures = {},
        Upgrades = {
            CapturePower = 0,
            Storage = 0,
            WalkSpeed = 0,
            HoverboardHandling = 0,
        },
    }
end

local function sanitize(raw: any): PlayerData
    local clean = newProfile()
    if type(raw) ~= "table" then
        return clean
    end

    if isFiniteNumber(raw.Coins) and raw.Coins >= 0 then
        clean.Coins = math.clamp(math.floor(raw.Coins), 0, 1_000_000_000)
    end

    if type(raw.Creatures) == "table" then
        for _, record in ipairs(raw.Creatures) do
            if type(record) == "table"
                and type(record.CreatureId) == "string"
                and CreatureCatalog[record.CreatureId] ~= nil
                and #clean.Creatures < 500 then
                table.insert(clean.Creatures, {
                    Uid = type(record.Uid) == "string" and record.Uid or HttpService:GenerateGUID(false),
                    CreatureId = record.CreatureId,
                    CapturedAt = isFiniteNumber(record.CapturedAt) and math.clamp(math.floor(record.CapturedAt), 0, os.time() + 86400) or os.time(),
                })
            end
        end
    end

    if type(raw.Upgrades) == "table" then
        for key in pairs(clean.Upgrades) do
            local value = raw.Upgrades[key]
            if isFiniteNumber(value) then
                clean.Upgrades[key] = math.clamp(math.floor(value), 0, 100)
            end
        end
    end

    clean.SchemaVersion = Config.DataSchemaVersion
    return clean
end

local function cloneProfile(profile: PlayerData): PlayerData
    local copy = newProfile()
    copy.Coins = profile.Coins
    for key, value in pairs(profile.Upgrades) do
        copy.Upgrades[key] = value
    end
    for _, record in ipairs(profile.Creatures) do
        table.insert(copy.Creatures, {
            Uid = record.Uid,
            CreatureId = record.CreatureId,
            CapturedAt = record.CapturedAt,
        })
    end
    return copy
end

function DataService:Load(player: Player): boolean
    local key = "Player_" .. tostring(player.UserId)
    local loaded: any = nil
    local success = false

    for attempt = 1, Config.Saving.RetryCount do
        local ok, result = pcall(function()
            return store:GetAsync(key)
        end)
        if ok then
            loaded = result
            success = true
            break
        end
        warn(("[ABYSS] Data load failed for %s (attempt %d): %s")
            :format(player.Name, attempt, tostring(result)))
        task.wait(Config.Saving.RetryDelay * attempt)
    end

    if not success then
        return false
    end

    profiles[player.UserId] = sanitize(loaded)
    dirty[player.UserId] = false
    generations[player.UserId] = 0
    return true
end

function DataService:GetSnapshot(player: Player): PlayerData?
    local profile = profiles[player.UserId]
    if not profile then
        return nil
    end
    return cloneProfile(profile)
end

function DataService:GrantCapture(player: Player, creatureId: string, coins: number): (boolean, string?)
    local profile = profiles[player.UserId]
    if not profile then
        return false, "Data is still loading."
    end
    if #profile.Creatures >= 500 then
        return false, "Your collection is full."
    end
    if type(creatureId) ~= "string" or #creatureId > 64 then
        return false, "Invalid creature."
    end
    if not isFiniteNumber(coins) or coins < 0 or coins > 100000 then
        return false, "Invalid capture reward."
    end

    table.insert(profile.Creatures, {
        Uid = HttpService:GenerateGUID(false),
        CreatureId = creatureId,
        CapturedAt = os.time(),
    })
    profile.Coins += math.max(0, math.floor(coins))
    dirty[player.UserId] = true
    generations[player.UserId] = (generations[player.UserId] or 0) + 1
    return true
end

function DataService:Save(player: Player): boolean
    local userId = player.UserId
    local profile = profiles[userId]
    if not profile then
        return true
    end

    -- Serialize saves for this player. Capture generation prevents a save
    -- completing over a newer capture and incorrectly clearing the dirty flag.
    while saving[userId] do
        task.wait(0.1)
    end
    saving[userId] = true

    local snapshot = cloneProfile(profile)
    local generationAtStart = generations[userId] or 0
    local key = "Player_" .. tostring(userId)
    local saved = false

    for attempt = 1, Config.Saving.RetryCount do
        local ok, err = pcall(function()
            store:UpdateAsync(key, function()
                return snapshot
            end)
        end)
        if ok then
            saved = true
            break
        end
        warn(("[ABYSS] Data save failed for %s (attempt %d): %s")
            :format(player.Name, attempt, tostring(err)))
        task.wait(Config.Saving.RetryDelay * attempt)
    end

    if saved and (generations[userId] or 0) == generationAtStart then
        dirty[userId] = false
    end
    saving[userId] = nil
    return saved
end

function DataService:IsDirty(player: Player): boolean
    return dirty[player.UserId] == true
end

function DataService:Release(player: Player)
    profiles[player.UserId] = nil
    dirty[player.UserId] = nil
    generations[player.UserId] = nil
end

return DataService
