--// Camera Fix GUI (Draggable Version) by ChatGPT
--// Place this in StarterPlayer > StarterPlayerScripts

--// Setup
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

--// Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CameraFixGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

--// Main Frame
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 130)
frame.Position = UDim2.new(0, 20, 0, 20)
frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
frame.BackgroundTransparency = 0.5
frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
frame.BorderSizePixel = 1
frame.Parent = screenGui

-- Rounded corners
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = frame

--// Top Label
local label = Instance.new("TextLabel")
label.Size = UDim2.new(1, -10, 0, 25)
label.Position = UDim2.new(0, 5, 0, 0)
label.BackgroundTransparency = 1
label.Text = "Possible with CHATGPT"
label.TextColor3 = Color3.fromRGB(0, 0, 0)
label.Font = Enum.Font.GothamSemibold
label.TextSize = 14
label.TextXAlignment = Enum.TextXAlignment.Left
label.Parent = frame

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
local keybindsEnabled = false
local toggleKey = Enum.KeyCode.V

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

--// Optional: Keep camera fixed each frame
RunService.RenderStepped:Connect(function()
	if player.CameraMode ~= Enum.CameraMode.Classic then
		player.CameraMode = Enum.CameraMode.Classic
	end
	if camera.CameraType ~= Enum.CameraType.Custom then
		camera.CameraType = Enum.CameraType.Custom
	end
end)

--// 🟢 DRAGGABLE GUI SECTION
local dragging = false
local dragStart, startPos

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
