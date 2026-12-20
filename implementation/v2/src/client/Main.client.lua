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

local uiScale = Instance.new("UIScale")
uiScale.Name = "ResponsiveScale"
uiScale.Parent = gui

local function updateScale()
    local camera = workspace.CurrentCamera
    local viewportWidth = if camera then camera.ViewportSize.X else 1024
    uiScale.Scale = math.clamp(viewportWidth / 900, 0.78, 1)
end

updateScale()
local camera = workspace.CurrentCamera
if camera then
    camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
end

local panel = Instance.new("Frame")
panel.Name = "StatusPanel"
panel.AnchorPoint = Vector2.new(0, 0)
panel.Position = UDim2.fromOffset(16, 16)
panel.Size = UDim2.fromOffset(230, 82)
panel.BackgroundColor3 = Color3.fromRGB(20, 66, 83)
panel.BackgroundTransparency = 0.08
panel.Parent = gui

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 14)
panelCorner.Parent = panel

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(104, 224, 218)
panelStroke.Thickness = 2
panelStroke.Parent = panel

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
toast.Position = UDim2.new(0.5, 0, 1, -28)
toast.Size = UDim2.new(1, -32, 0, 52)
toast.BackgroundColor3 = Color3.fromRGB(20, 66, 83)
toast.BackgroundTransparency = 0.08
toast.Font = Enum.Font.GothamBold
toast.TextSize = 17
toast.TextColor3 = Color3.new(1, 1, 1)
toast.TextWrapped = true
toast.TextTruncate = Enum.TextTruncate.AtEnd
toast.Visible = false
toast.Parent = gui

local toastConstraint = Instance.new("UISizeConstraint")
toastConstraint.MinSize = Vector2.new(180, 52)
toastConstraint.MaxSize = Vector2.new(480, 52)
toastConstraint.Parent = toast

local toastCorner = Instance.new("UICorner")
toastCorner.CornerRadius = UDim.new(0, 12)
toastCorner.Parent = toast

local toastStroke = Instance.new("UIStroke")
toastStroke.Color = Color3.fromRGB(104, 224, 218)
toastStroke.Thickness = 1.5
toastStroke.Parent = toast

local toastRevision = 0

local function render(snapshot: any)
    if type(snapshot) ~= "table" then
        return
    end

    local coins = if type(snapshot.Coins) == "number" then math.max(0, math.floor(snapshot.Coins)) else 0
    local count = if type(snapshot.Creatures) == "table" then #snapshot.Creatures else 0
    coinsLabel.Text = "Coins: " .. tostring(coins)
    collectionLabel.Text = "Creatures: " .. tostring(count)
end

local function showToast(message: string)
    toastRevision += 1
    local thisRevision = toastRevision

    toast.Text = string.sub(message, 1, 160)
    toast.Visible = true

    task.delay(2.5, function()
        if toast.Parent and toastRevision == thisRevision then
            toast.Visible = false
        end
    end)
end

snapshotUpdated.OnClientEvent:Connect(render)
captureFeedback.OnClientEvent:Connect(function(result: any)
    if type(result) ~= "table" then
        return
    end

    if type(result.Message) == "string" then
        showToast(result.Message)
    else
        showToast("Capture update")
    end

    if type(result.Snapshot) == "table" then
        render(result.Snapshot)
    end
end)

requestSnapshot:FireServer()
