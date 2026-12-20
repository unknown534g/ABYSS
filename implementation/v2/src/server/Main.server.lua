--!strict
-- ABYSS v2 isolated bootstrap. Existing starter scripts/remotes are untouched.
-- ProfileStore owns periodic saves, session locking, and BindToClose handling.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local existingRoot = ReplicatedStorage:FindFirstChild("ABYSS_V2")
local root: Folder
if existingRoot then
    if not existingRoot:IsA("Folder") then
        error("[ABYSS] ReplicatedStorage.ABYSS_V2 exists but is not a Folder.")
    end
    root = existingRoot
else
    local newRoot = Instance.new("Folder")
    newRoot.Name = "ABYSS_V2"
    newRoot.Parent = ReplicatedStorage
    root = newRoot
end

local existingRemotes = root:FindFirstChild("Remotes")
local remotes: Folder
if existingRemotes then
    if not existingRemotes:IsA("Folder") then
        error("[ABYSS] ABYSS_V2.Remotes exists but is not a Folder.")
    end
    remotes = existingRemotes
else
    local newRemotes = Instance.new("Folder")
    newRemotes.Name = "Remotes"
    newRemotes.Parent = root
    remotes = newRemotes
end

local function ensureRemote(name: string): RemoteEvent
    local existing = remotes:FindFirstChild(name)
    if existing then
        if existing:IsA("RemoteEvent") then
            return existing
        end
        error(("[ABYSS] ABYSS_V2.Remotes.%s exists but is not a RemoteEvent."):format(name))
    end

    local remote = Instance.new("RemoteEvent")
    remote.Name = name
    remote.Parent = remotes
    return remote
end

local snapshotRemote = ensureRemote("RequestSnapshot")
local snapshotUpdated = ensureRemote("SnapshotUpdated")
ensureRemote("CaptureFeedback")

local services = script.Parent:WaitForChild("Services")
local DataService = require(services:WaitForChild("DataService"))
local CaptureService = require(services:WaitForChild("CaptureService"))

local loading: {[number]: Player} = {}
local snapshotRequestAt: {[number]: number} = {}

local function sendSnapshot(player: Player)
    if not DataService:IsLoaded(player)
        or DataService:IsClosing(player)
        or DataService:HasLostSession(player) then
        return
    end

    local snapshot = DataService:GetSnapshot(player)
    if snapshot then
        snapshotUpdated:FireClient(player, snapshot)
    end
end

local function loadPlayer(player: Player)
    local userId = player.UserId
    local activeLoader = loading[userId]
    if activeLoader then
        if activeLoader ~= player then
            player:Kick("Your previous data load is still finishing. Please rejoin.")
        end
        return
    end

    if DataService:IsLoaded(player) then
        if DataService:IsClosing(player) or DataService:HasLostSession(player) then
            player:Kick("Your previous data session is still closing. Please rejoin.")
        else
            sendSnapshot(player)
        end
        return
    end

    loading[userId] = player
    local loaded = DataService:Load(player)
    if loading[userId] == player then
        loading[userId] = nil
    end

    if not player:IsDescendantOf(Players) then
        if loaded then
            DataService:Release(player)
        end
        return
    end

    if not loaded then
        player:Kick("Your ABYSS data could not be loaded safely. Please rejoin.")
        return
    end
    sendSnapshot(player)
end

Players.PlayerAdded:Connect(loadPlayer)
for _, player in ipairs(Players:GetPlayers()) do
    task.spawn(loadPlayer, player)
end

snapshotRemote.OnServerEvent:Connect(function(player)
    if not DataService:IsLoaded(player)
        or DataService:IsClosing(player)
        or DataService:HasLostSession(player) then
        return
    end

    local now = os.clock()
    local previous = snapshotRequestAt[player.UserId] or 0
    if now - previous < 1 then
        return
    end

    snapshotRequestAt[player.UserId] = now
    sendSnapshot(player)
end)

Players.PlayerRemoving:Connect(function(player)
    CaptureService:ForgetPlayer(player)
    local released = DataService:Release(player)
    if not released then
        warn(("[ABYSS] CRITICAL: player profile release failed for %s (%d).")
            :format(player.Name, player.UserId))
    end
    snapshotRequestAt[player.UserId] = nil
end)

CaptureService:Start(DataService)
