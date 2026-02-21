local Players = game:GetService(“Players”)
local LocalPlayer = Players.LocalPlayer

local screenGui = Instance.new(“ScreenGui”)
screenGui.Name = “ButterLeaveGui”
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = LocalPlayer:WaitForChild(“PlayerGui”)

local shadow = Instance.new(“Frame”)
shadow.Name = “Shadow”
shadow.Size = UDim2.new(0, 226, 0, 136)
shadow.Position = UDim2.new(0.5, -110, 0.5, -62)
shadow.BackgroundColor3 = Color3.fromRGB(180, 140, 30)
shadow.BorderSizePixel = 0
shadow.Parent = screenGui

local shadowCorner = Instance.new(“UICorner”)
shadowCorner.CornerRadius = UDim.new(0, 16)
shadowCorner.Parent = shadow

local frame = Instance.new(“Frame”)
frame.Name = “ButterFrame”
frame.Size = UDim2.new(0, 220, 0, 130)
frame.Position = UDim2.new(0.5, -110, 0.5, -65)
frame.BackgroundColor3 = Color3.fromRGB(255, 223, 100)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

local uiCorner = Instance.new(“UICorner”)
uiCorner.CornerRadius = UDim.new(0, 14)
uiCorner.Parent = frame

local titleLabel = Instance.new(“TextLabel”)
titleLabel.Name = “Title”
titleLabel.Size = UDim2.new(1, 0, 0, 45)
titleLabel.Position = UDim2.new(0, 0, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = “🧈 Butter Leave”
titleLabel.TextColor3 = Color3.fromRGB(120, 80, 0)
titleLabel.TextScaled = true
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Parent = frame

local leaveButton = Instance.new(“TextButton”)
leaveButton.Name = “LeaveButton”
leaveButton.Size = UDim2.new(0, 160, 0, 45)
leaveButton.Position = UDim2.new(0.5, -80, 0, 68)
leaveButton.BackgroundColor3 = Color3.fromRGB(220, 160, 20)
leaveButton.BorderSizePixel = 0
leaveButton.Text = “🚪 Leave Game”
leaveButton.TextColor3 = Color3.fromRGB(255, 255, 255)
leaveButton.TextScaled = true
leaveButton.Font = Enum.Font.GothamBold
leaveButton.Parent = frame

local buttonCorner = Instance.new(“UICorner”)
buttonCorner.CornerRadius = UDim.new(0, 10)
buttonCorner.Parent = leaveButton

leaveButton.MouseEnter:Connect(function()
leaveButton.BackgroundColor3 = Color3.fromRGB(200, 130, 10)
end)

leaveButton.MouseLeave:Connect(function()
leaveButton.BackgroundColor3 = Color3.fromRGB(220, 160, 20)
end)

leaveButton.MouseButton1Click:Connect(function()
leaveButton.Text = “Leaving… 🧈”
task.wait(0.1)
game:GetService(“TeleportService”):Teleport(game.PlaceId, LocalPlayer)
end)
