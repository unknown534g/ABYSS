--!strict
-- ABYSS v2 isolated bootstrap. Existing starter scripts/remotes are untouched.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local root = ReplicatedStorage:FindFirstChild("ABYSS_V2")
if root and not root:IsA("Folder") then
    error("[ABYSS] ReplicatedStorage.ABYSS_V2 exists but is not a Folder.")
end
if not root then
    local newRoot = Instance.new("Folder")
    newRoot.Name = "ABYSS_V2"
    newRoot.Parent = ReplicatedStorage
    root = newRoot
end

local remotes = root:FindFirstChild("Remotes")
if remotes and not remotes:IsA("Folder") then
    error("[ABYSS] ABYSS_V2.Remotes exists but is not a Folder.")
end
if not remotes then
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

local shared = root:WaitForChild("Shared")
local Config = require(shared:WaitForChild("Config"))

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
        warn(("[ABYSS] CRITICAL: final save/session release failed for %s (%d). Local profile retained; its lease will expire after the configured timeout."):format(player.Name, player.UserId))
    end
    snapshotRequestAt[player.UserId] = nil
end)

CaptureService:Start(DataService)

task.spawn(function()
    while true do
        task.wait(Config.Saving.AutosaveInterval)
        for _, player in ipairs(Players:GetPlayers()) do
            if DataService:IsLoaded(player) then
                -- Save also renews the session lease for players with no new progress.
                local leaseExpired = DataService:HasLostSession(player)
                local saved = if leaseExpired then false else DataService:Save(player)
                if leaseExpired or (not saved and DataService:HasLostSession(player)) then
                    warn(("[ABYSS] Kicking %s (%d) after losing its profile lease.")
                        :format(player.Name, player.UserId))
                    player:Kick("Your data session moved to another server. Please rejoin.")
                end
            end
        end
    end
end)

game:BindToClose(function()
    local players = Players:GetPlayers()
    local remaining = #players
    if remaining == 0 then
        return
    end

    for _, player in ipairs(players) do
        local targetPlayer = player
        task.spawn(function()
            local released = DataService:Save(targetPlayer, true)
            if not released then
                warn(("[ABYSS] CRITICAL: shutdown save/session release failed for %s (%d)."):format(targetPlayer.Name, targetPlayer.UserId))
            end
            remaining -= 1
        end)
    end

    local deadline = os.clock() + 25
    while remaining > 0 and os.clock() < deadline do
        task.wait(0.1)
    end
    if remaining > 0 then
        warn(("[ABYSS] Shutdown save deadline reached with %d player saves unfinished."):format(remaining))
    end
end)
