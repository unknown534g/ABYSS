--!strict
-- ABYSS v2 isolated bootstrap. Existing starter scripts/remotes are untouched.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local root = ReplicatedStorage:FindFirstChild("ABYSS_V2")
if not root then
    root = Instance.new("Folder")
    root.Name = "ABYSS_V2"
    root.Parent = ReplicatedStorage
end

local remotes = root:FindFirstChild("Remotes")
if not remotes then
    remotes = Instance.new("Folder")
    remotes.Name = "Remotes"
    remotes.Parent = root
end

local function ensureRemote(name: string): RemoteEvent
    local existing = remotes:FindFirstChild(name)
    if existing and existing:IsA("RemoteEvent") then
        return existing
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

local function sendSnapshot(player: Player)
    local snapshot = DataService:GetSnapshot(player)
    if snapshot then
        snapshotUpdated:FireClient(player, snapshot)
    end
end

Players.PlayerAdded:Connect(function(player)
    local loaded = DataService:Load(player)
    if not loaded then
        player:Kick("Your ABYSS data could not be loaded safely. Please rejoin.")
        return
    end
    sendSnapshot(player)
end)

snapshotRemote.OnServerEvent:Connect(function(player)
    sendSnapshot(player)
end)

Players.PlayerRemoving:Connect(function(player)
    DataService:Save(player)
    DataService:Release(player)
end)

CaptureService:Start(DataService)

task.spawn(function()
    while true do
        task.wait(90)
        for _, player in ipairs(Players:GetPlayers()) do
            if DataService:IsDirty(player) then
                DataService:Save(player)
            end
        end
    end
end)

game:BindToClose(function()
    for _, player in ipairs(Players:GetPlayers()) do
        DataService:Save(player)
    end
end)
