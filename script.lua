-- TEBE PIZDA OLYX — many rainbow windows
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("OLYX_GUI")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "OLYX_GUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 999
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local WINDOW_COUNT = 24
local TEXT = "TEBE PIZDA OLYX"

local frames = {}
local gradients = {}

for i = 1, WINDOW_COUNT do
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0, math.random(180, 320), 0, math.random(60, 110))
	frame.Position = UDim2.new(math.random(), 0, math.random(), 0)
	frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
	frame.BorderSizePixel = 0
	frame.BackgroundTransparency = 0.15
	frame.ZIndex = 2
	frame.Parent = gui

	-- corner rounding
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = frame

	-- glow border via UIStroke
	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 2
	stroke.Color = Color3.fromRGB(255, 255, 255)
	stroke.Transparency = 0.2
	stroke.Parent = frame

	-- rainbow gradient
	local grad = Instance.new("UIGradient")
	grad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.0, Color3.fromRGB(255, 0, 0)),
		ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 255, 0)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 0)),
		ColorSequenceKeypoint.new(0.75, Color3.fromRGB(0, 255, 255)),
		ColorSequenceKeypoint.new(1.0, Color3.fromRGB(255, 0, 255)),
	})
	grad.Rotation = math.random(0, 360)
	grad.Parent = frame

	-- text
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.BackgroundTransparency = 1
	label.Text = TEXT
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.TextScaled = true
	label.Font = Enum.Font.GothamBlack
	label.TextStrokeTransparency = 0.4
	label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	label.ZIndex = 3
	label.Parent = frame

	-- pulse scale
	local uiScale = Instance.new("UIScale")
	uiScale.Scale = 1
	uiScale.Parent = frame

	table.insert(frames, frame)
	table.insert(gradients, { grad = grad, scale = uiScale, phase = math.random() * math.pi * 2, speed = math.random(1, 3) })
end

-- animate: rainbow cycle + pulse + slow drift
local t = 0
local conn = RunService.RenderStepped:Connect(function(dt)
	t = t + dt
	for _, entry in ipairs(gradients) do
		local grad = entry.grad
		local hue = (t * 0.15 + entry.phase) % 1
		grad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0.0, Color3.fromHSV(hue, 1, 1)),
			ColorSequenceKeypoint.new(0.25, Color3.fromHSV((hue + 0.25) % 1, 1, 1)),
			ColorSequenceKeypoint.new(0.5, Color3.fromHSV((hue + 0.5) % 1, 1, 1)),
			ColorSequenceKeypoint.new(0.75, Color3.fromHSV((hue + 0.75) % 1, 1, 1)),
			ColorSequenceKeypoint.new(1.0, Color3.fromHSV((hue + 1.0) % 1, 1, 1)),
		})
		grad.Rotation = (grad.Rotation + dt * 30) % 360
		entry.scale.Scale = 1 + math.sin(t * entry.speed * 2 + entry.phase) * 0.06
	end
end)

-- optional cleanup after 15s
task.delay(15, function()
	if conn then conn:Disconnect() end
	gui:Destroy()
end)
