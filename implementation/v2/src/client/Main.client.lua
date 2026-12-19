--!strict
-- Temporary functional HUD. Replace presentation with the approved simulator UI.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local root = ReplicatedStorage:WaitForChild("ABYSS_V2")
local remotes = root:WaitForChild("Remotes")
local requestSnapshot = remotes:WaitForChild("RequestSnapshot") :: RemoteEvent
local snapshotUpdated = remotes:WaitForChild("SnapshotUpdated") :: RemoteEvent
local captureFeedback = remotes:WaitForChild("CaptureFeedback") :: RemoteEvent

local gui = Instance.new("ScreenGui")
gui.Name = "ABYSS_V2_FunctionalHUD"
gui.ResetOnSpawn = false
gui.DisplayOrder = 20
gui.Parent = player:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.Name = "StatusPanel"
panel.AnchorPoint = Vector2.new(0, 0)
panel.Position = UDim2.fromOffset(18, 18)
panel.Size = UDim2.fromOffset(230, 82)
panel.BackgroundColor3 = Color3.fromRGB(20, 66, 83)
panel.BackgroundTransparency = 0.08
panel.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = panel

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(104, 224, 218)
stroke.Thickness = 2
stroke.Parent = panel

local coinsLabel = Instance.new("TextLabel")
coinsLabel.Name = "Coins"
coinsLabel.BackgroundTransparency = 1
coinsLabel.Position = UDim2.fromOffset(14, 8)
coinsLabel.Size = UDim2.new(1, -28, 0, 28)
coinsLabel.Font = Enum.Font.GothamBold
coinsLabel.TextSize = 20
coinsLabel.TextXAlignment = Enum.TextXAlignment.Left
coinsLabel.TextColor3 = Color3.fromRGB(255, 226, 120)
coinsLabel.Text = "Coins: ..."
coinsLabel.Parent = panel

local collectionLabel = Instance.new("TextLabel")
collectionLabel.Name = "CollectionCount"
collectionLabel.BackgroundTransparency = 1
collectionLabel.Position = UDim2.fromOffset(14, 42)
collectionLabel.Size = UDim2.new(1, -28, 0, 22)
collectionLabel.Font = Enum.Font.GothamMedium
collectionLabel.TextSize = 14
collectionLabel.TextXAlignment = Enum.TextXAlignment.Left
collectionLabel.TextColor3 = Color3.fromRGB(236, 250, 250)
collectionLabel.Text = "Creatures: ..."
collectionLabel.Parent = panel

local toast = Instance.new("TextLabel")
toast.Name = "Toast"
toast.AnchorPoint = Vector2.new(0.5, 1)
toast.Position = UDim2.new(0.5, 0, 1, -42)
toast.Size = UDim2.new(0.8, 0, 0, 48)
toast.BackgroundColor3 = Color3.fromRGB(20, 66, 83)
toast.BackgroundTransparency = 0.08
toast.Font = Enum.Font.GothamBold
toast.TextSize = 18
toast.TextColor3 = Color3.new(1, 1, 1)
toast.TextWrapped = true
toast.Visible = false
toast.Parent = gui

local toastCorner = Instance.new("UICorner")
toastCorner.CornerRadius = UDim.new(0, 12)
toastCorner.Parent = toast

local function render(snapshot: any)
    if type(snapshot) ~= "table" then
        return
    end
    coinsLabel.Text = "Coins: " .. tostring(snapshot.Coins or 0)
    local count = type(snapshot.Creatures) == "table" and #snapshot.Creatures or 0
    collectionLabel.Text = "Creatures: " .. tostring(count)
end

snapshotUpdated.OnClientEvent:Connect(render)
captureFeedback.OnClientEvent:Connect(function(result: any)
    if type(result) ~= "table" then
        return
    end
    toast.Text = tostring(result.Message or "Capture update")
    toast.Visible = true
    if type(result.Snapshot) == "table" then
        render(result.Snapshot)
    end
    task.delay(2.5, function()
        if toast.Parent then
            toast.Visible = false
        end
    end)
end)

requestSnapshot:FireServer()
