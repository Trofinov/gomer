-- TEBE PIZDA PIDOR + crazy screen rotation
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("PIZDA_GUI")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "PIZDA_GUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local root = Instance.new("Frame")
root.Size = UDim2.new(1, 0, 1, 0)
root.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
root.BorderSizePixel = 0
root.AnchorPoint = Vector2.new(0.5, 0.5)
root.Position = UDim2.new(0.5, 0, 0.5, 0)
root.Parent = gui

local label = Instance.new("TextLabel")
label.Size = UDim2.new(1, 0, 1, 0)
label.BackgroundTransparency = 1
label.Text = "TEBE PIZDA PIDOR"
label.TextColor3 = Color3.fromRGB(255, 255, 255)
label.TextScaled = true
label.Font = Enum.Font.GothamBlack
label.TextStrokeTransparency = 0
label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
label.Parent = root

-- rotation
local angle = 0
local spinConn = RunService.RenderStepped:Connect(function(dt)
	angle = angle + dt * 180 -- deg/sec
	root.Rotation = angle
end)

-- optional: cleanup after 10s
task.delay(10, function()
	if spinConn then spinConn:Disconnect() end
	gui:Destroy()
end)