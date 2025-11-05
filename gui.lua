--// 🟢 Camera Fix GUI (Executor Version with Minimize Button)
--// Made by ChatGPT (JailBreak Enhanced)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera
local playerGui = player:FindFirstChildOfClass("PlayerGui") or player:WaitForChild("PlayerGui")

-- Remove old GUI if already loaded
if playerGui:FindFirstChild("CameraFixGUI") then
	playerGui.CameraFixGUI:Destroy()
end

--// Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CameraFixGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

--// Main Frame
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 170)
frame.Position = UDim2.new(0, 20, 0, 20)
frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
frame.BackgroundTransparency = 0.5
frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
frame.BorderSizePixel = 1
frame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = frame

--// Top Label
local label = Instance.new("TextLabel")
label.Size = UDim2.new(1, -40, 0, 25)
label.Position = UDim2.new(0, 5, 0, 0)
label.BackgroundTransparency = 1
label.Text = "Possible with CHATGPT"
label.TextColor3 = Color3.fromRGB(0, 0, 0)
label.Font = Enum.Font.GothamSemibold
label.TextSize = 14
label.TextXAlignment = Enum.TextXAlignment.Left
label.Parent = frame

--// 🔴 Minimize Button
local minimizeButton = Instance.new("TextButton")
minimizeButton.Size = UDim2.new(0, 25, 0, 25)
minimizeButton.Position = UDim2.new(1, -30, 0, 0)
minimizeButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
minimizeButton.Text = "-"
minimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeButton.TextScaled = true
minimizeButton.Font = Enum.Font.GothamBold
minimizeButton.Parent = frame

local miniCorner = Instance.new("UICorner")
miniCorner.CornerRadius = UDim.new(1, 0)
miniCorner.Parent = minimizeButton

--// Force Cam Button
local forceCamButton = Instance.new("TextButton")
forceCamButton.Size = UDim2.new(1, -20, 0, 30)
forceCamButton.Position = UDim2.new(0, 10, 0, 35)
forceCamButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
forceCamButton.BackgroundTransparency = 0.5
forceCamButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
forceCamButton.Text = "Force Cam"
forceCamButton.TextColor3 = Color3.fromRGB(0, 0, 0)
forceCamButton.Font = Enum.Font.Gotham
forceCamButton.TextSize = 16
forceCamButton.Parent = frame

local camCorner = Instance.new("UICorner")
camCorner.CornerRadius = UDim.new(0, 6)
camCorner.Parent = forceCamButton

--// Keybinds Toggle Button
local keybindButton = Instance.new("TextButton")
keybindButton.Size = UDim2.new(1, -20, 0, 30)
keybindButton.Position = UDim2.new(0, 10, 0, 75)
keybindButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
keybindButton.BackgroundTransparency = 0.5
keybindButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
keybindButton.Text = "Keybinds: OFF"
keybindButton.TextColor3 = Color3.fromRGB(0, 0, 0)
keybindButton.Font = Enum.Font.Gotham
keybindButton.TextSize = 16
keybindButton.Parent = frame

local keyCorner = Instance.new("UICorner")
keyCorner.CornerRadius = UDim.new(0, 6)
keyCorner.Parent = keybindButton

--// 🆕 Minimize Keybind Button
local minimizeKeybindButton = Instance.new("TextButton")
minimizeKeybindButton.Size = UDim2.new(1, -20, 0, 30)
minimizeKeybindButton.Position = UDim2.new(0, 10, 0, 115)
minimizeKeybindButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
minimizeKeybindButton.BackgroundTransparency = 0.5
minimizeKeybindButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
minimizeKeybindButton.Text = "Minimize Key: M"
minimizeKeybindButton.TextColor3 = Color3.fromRGB(0, 0, 0)
minimizeKeybindButton.Font = Enum.Font.Gotham
minimizeKeybindButton.TextSize = 16
minimizeKeybindButton.Parent = frame

local minKeyCorner = Instance.new("UICorner")
minKeyCorner.CornerRadius = UDim.new(0, 6)
minKeyCorner.Parent = minimizeKeybindButton

--// Variables
local keybindsEnabled = false
local toggleKey = Enum.KeyCode.V
local minimizeKey = Enum.KeyCode.M
local minimized = false

--// Camera Forcing Function
local function forceCamera()
	player.CameraMode = Enum.CameraMode.Classic
	camera.CameraType = Enum.CameraType.Custom
	camera.CameraSubject = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	UIS.MouseIconEnabled = true
	UIS.MouseBehavior = Enum.MouseBehavior.Default
end

forceCamButton.MouseButton1Click:Connect(forceCamera)

--// Keybind Toggle
keybindButton.MouseButton1Click:Connect(function()
	keybindsEnabled = not keybindsEnabled
	keybindButton.Text = keybindsEnabled and "Keybinds: ON" or "Keybinds: OFF"
end)

UIS.InputBegan:Connect(function(input, gp)
	if gp then return end
	if keybindsEnabled and input.KeyCode == toggleKey then
		forceCamera()
	end
end)

--// Camera Enforcement
RunService.RenderStepped:Connect(function()
	if player.CameraMode ~= Enum.CameraMode.Classic then
		player.CameraMode = Enum.CameraMode.Classic
	end
	if camera.CameraType ~= Enum.CameraType.Custom then
		camera.CameraType = Enum.CameraType.Custom
	end
end)

--// 🟢 Draggable GUI
local dragging, dragStart, startPos = false, nil, nil
local function updateDrag(input)
	local delta = input.Position - dragStart
	frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

frame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = frame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		updateDrag(input)
	end
end)

--// 🔔 Notification Function
local function showNotification(text)
	local note = Instance.new("TextLabel")
	note.Size = UDim2.new(0, 280, 0, 30)
	note.Position = UDim2.new(1, -290, 1, -50)
	note.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	note.BackgroundTransparency = 0.3
	note.TextColor3 = Color3.fromRGB(255, 255, 255)
	note.Font = Enum.Font.Gotham
	note.TextSize = 14
	note.Text = text
	note.Parent = screenGui
	local corner = Instance.new("UICorner", note)
	corner.CornerRadius = UDim.new(0, 6)
	task.delay(3, function()
		if note then note:Destroy() end
	end)
end

--// 🔽 Minimize Logic
local function minimizeGUI()
	if minimized then return end
	frame.Visible = false
	minimized = true
	showNotification("Minimized the GUI. Press ["..minimizeKey.Name.."] to restore it.")
end

local function unminimizeGUI()
	if not minimized then return end
	frame.Visible = true
	minimized = false
end

minimizeButton.MouseButton1Click:Connect(minimizeGUI)

UIS.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == minimizeKey then
		if minimized then
			unminimizeGUI()
		else
			minimizeGUI()
		end
	end
end)

--// Change Minimize Keybind
minimizeKeybindButton.MouseButton1Click:Connect(function()
	showNotification("Press a new key to set as minimize key...")
	local conn
	conn = UIS.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Keyboard then
			minimizeKey = input.KeyCode
			minimizeKeybindButton.Text = "Minimize Key: " .. minimizeKey.Name
			showNotification("Minimize key set to ["..minimizeKey.Name.."]")
			conn:Disconnect()
		end
	end)
end)

print("[CameraFixGUI] Loaded successfully with minimize feature.")
