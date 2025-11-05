--// 🟢 Camera Fix GUI (v1.6 - FixCam Checker + Manual Fix + Resize Grip + Notifications)
--// Made by ChatGPT (JailBreak Enhanced)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

local function CreateCameraFixGUI()
	local playerGui = player:WaitForChild("PlayerGui")

	-- Remove existing GUI
	if playerGui:FindFirstChild("CameraFixGUI") then
		playerGui.CameraFixGUI:Destroy()
	end

	--// ScreenGui
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "CameraFixGUI"
	screenGui.ResetOnSpawn = false
	screenGui.DisplayOrder = 9999
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screenGui.Parent = playerGui

	--// Main Frame
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0, 230, 0, 190)
	frame.Position = UDim2.new(0, 25, 0, 25)
	frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	frame.BackgroundTransparency = 0.4
	frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
	frame.BorderSizePixel = 4
	frame.ZIndex = 10
	frame.Parent = screenGui

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = frame

	--// Title
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -40, 0, 25)
	label.Position = UDim2.new(0, 5, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = "Camera Utility"
	label.TextColor3 = Color3.fromRGB(0, 0, 0)
	label.Font = Enum.Font.GothamSemibold
	label.TextSize = 14
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.ZIndex = 11
	label.Parent = frame

	--// 🔴 Minimize Button
	local minimizeButton = Instance.new("TextButton")
	minimizeButton.Size = UDim2.new(0, 25, 0, 25)
	minimizeButton.Position = UDim2.new(1, -30, 0, 0)
	minimizeButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
	minimizeButton.Text = "-"
	minimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
	minimizeButton.Font = Enum.Font.GothamBold
	minimizeButton.TextScaled = true
	minimizeButton.ZIndex = 11
	minimizeButton.Parent = frame

	local miniCorner = Instance.new("UICorner")
	miniCorner.CornerRadius = UDim.new(1, 0)
	miniCorner.Parent = minimizeButton

	--// Manual Fix Cam Button
	local manualFixButton = Instance.new("TextButton")
	manualFixButton.Size = UDim2.new(1, -20, 0, 30)
	manualFixButton.Position = UDim2.new(0, 10, 0, 35)
	manualFixButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	manualFixButton.BackgroundTransparency = 0.5
	manualFixButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
	manualFixButton.Text = "Manual Fix Cam"
	manualFixButton.TextColor3 = Color3.fromRGB(0, 0, 0)
	manualFixButton.Font = Enum.Font.Gotham
	manualFixButton.TextSize = 16
	manualFixButton.ZIndex = 11
	manualFixButton.Parent = frame

	local manualCorner = Instance.new("UICorner")
	manualCorner.CornerRadius = UDim.new(0, 6)
	manualCorner.Parent = manualFixButton

	--// Info Label
	local infoLabel = Instance.new("TextLabel")
	infoLabel.Size = UDim2.new(1, -20, 0, 35)
	infoLabel.Position = UDim2.new(0, 10, 0, 75)
	infoLabel.BackgroundTransparency = 1
	infoLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
	infoLabel.Font = Enum.Font.Gotham
	infoLabel.TextSize = 14
	infoLabel.Text = "Press [V] or use Manual Fix Cam"
	infoLabel.TextWrapped = true
	infoLabel.ZIndex = 11
	infoLabel.Parent = frame

	--// Change Minimize Key Button
	local changeKeyButton = Instance.new("TextButton")
	changeKeyButton.Size = UDim2.new(1, -20, 0, 30)
	changeKeyButton.Position = UDim2.new(0, 10, 0, 115)
	changeKeyButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	changeKeyButton.BackgroundTransparency = 0.5
	changeKeyButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
	changeKeyButton.Text = "Minimize Key: M"
	changeKeyButton.TextColor3 = Color3.fromRGB(0, 0, 0)
	changeKeyButton.Font = Enum.Font.Gotham
	changeKeyButton.TextSize = 15
	changeKeyButton.ZIndex = 11
	changeKeyButton.Parent = frame

	local changeCorner = Instance.new("UICorner")
	changeCorner.CornerRadius = UDim.new(0, 6)
	changeCorner.Parent = changeKeyButton

	--// Notification Label
	local notifyLabel = Instance.new("TextLabel")
	notifyLabel.Size = UDim2.new(1, -20, 0, 25)
	notifyLabel.Position = UDim2.new(0, 10, 0, 155)
	notifyLabel.BackgroundTransparency = 1
	notifyLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
	notifyLabel.Font = Enum.Font.GothamSemibold
	notifyLabel.TextSize = 14
	notifyLabel.Text = ""
	notifyLabel.ZIndex = 11
	notifyLabel.Parent = frame

	--// Resize Grip (bottom-right corner)
	local resizeGrip = Instance.new("TextButton")
	resizeGrip.Size = UDim2.new(0, 24, 0, 24)
	resizeGrip.Position = UDim2.new(1, -24, 1, -24)
	resizeGrip.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
	resizeGrip.Text = "↘"
	resizeGrip.TextColor3 = Color3.fromRGB(255, 255, 255)
	resizeGrip.Font = Enum.Font.GothamBold
	resizeGrip.TextSize = 18
	resizeGrip.ZIndex = 12
	resizeGrip.BorderColor3 = Color3.fromRGB(0, 0, 0)
	resizeGrip.Parent = frame

	local gripCorner = Instance.new("UICorner")
	gripCorner.CornerRadius = UDim.new(0, 4)
	gripCorner.Parent = resizeGrip

	--// Variables
	local minimizeKey = Enum.KeyCode.M
	local minimized = false

	--// Camera Fix Function
	local function fixCamera()
		if not player.Character then return false end
		local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
		if not humanoid then return false end

		player.CameraMode = Enum.CameraMode.Classic
		camera.CameraType = Enum.CameraType.Custom
		camera.CameraSubject = humanoid
		UIS.MouseBehavior = Enum.MouseBehavior.Default
		UIS.MouseIconEnabled = true

		task.wait(0.3)
		return camera.CameraType == Enum.CameraType.Custom and camera.CameraSubject == humanoid
	end

	--// Notification Helper
	local function notify(msg, color)
		notifyLabel.Text = msg
		notifyLabel.TextColor3 = color or Color3.fromRGB(255, 0, 0)
		task.spawn(function()
			task.wait(3)
			if notifyLabel.Text == msg then
				notifyLabel.Text = ""
			end
		end)
	end

	--// Manual FixCam
	manualFixButton.MouseButton1Click:Connect(function()
		local success = fixCamera()
		if success then
			notify("✅ Camera fixed successfully!", Color3.fromRGB(0, 170, 0))
		else
			notify("❌ Camera Unlocker not working in this game.", Color3.fromRGB(255, 0, 0))
		end
	end)

	--// FixCam Checker (Auto)
	task.spawn(function()
		while task.wait(5) do
			if player.Character and camera.CameraType ~= Enum.CameraType.Custom then
				notify("⚠️ Camera Unlocker has failed! Fixing...", Color3.fromRGB(255, 170, 0))
				local fixed = fixCamera()
				if not fixed then
					notify("❌ Camera Unlocker not working in this game.", Color3.fromRGB(255, 0, 0))
					break
				end
			end
		end
	end)

	--// Keybinds
	UIS.InputBegan:Connect(function(input, gp)
		if gp then return end
		if input.KeyCode == Enum.KeyCode.V then
			fixCamera()
		elseif input.KeyCode == minimizeKey then
			minimized = not minimized
			for _, obj in ipairs(frame:GetChildren()) do
				if obj ~= minimizeButton and obj ~= corner then
					obj.Visible = not minimized
				end
			end
			frame.Size = minimized and UDim2.new(0, 120, 0, 25) or UDim2.new(0, 230, 0, 190)
		end
	end)

	--// Minimize Button
	minimizeButton.MouseButton1Click:Connect(function()
		minimized = not minimized
		for _, obj in ipairs(frame:GetChildren()) do
			if obj ~= minimizeButton and obj ~= corner then
				obj.Visible = not minimized
			end
		end
		frame.Size = minimized and UDim2.new(0, 120, 0, 25) or UDim2.new(0, 230, 0, 190)
	end)

	--// Change Minimize Key
	changeKeyButton.MouseButton1Click:Connect(function()
		changeKeyButton.Text = "Press a key..."
		local conn
		conn = UIS.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.Keyboard then
				minimizeKey = input.KeyCode
				changeKeyButton.Text = "Minimize Key: " .. minimizeKey.Name
				conn:Disconnect()
			end
		end)
	end)

	--// Draggable Frame
	local dragging = false
	local dragStart, startPos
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
			local delta = input.Position - dragStart
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)

	--// Resize Logic
	local resizing = false
	local resizeStart, initialSize
	resizeGrip.MouseButton1Down:Connect(function(input)
		resizing = true
		resizeStart = input.Position
		initialSize = frame.Size
	end)

	UIS.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			resizing = false
		end
	end)

	UIS.InputChanged:Connect(function(input)
		if resizing and input.UserInputType == Enum.UserInputType.MouseMovement then
			local delta = input.Position - resizeStart
			frame.Size = UDim2.new(initialSize.X.Scale, math.max(160, initialSize.X.Offset + delta.X), initialSize.Y.Scale, math.max(120, initialSize.Y.Offset + delta.Y))
			resizeGrip.Position = UDim2.new(1, -24, 1, -24)
		end
	end)

	print("[CameraFixGUI] v1.6 Loaded (FixCam Checker + Resize + Notifications).")
end

--// Initialize
CreateCameraFixGUI()

--// Reload on respawn
Players.LocalPlayer.CharacterAdded:Connect(function()
	task.wait(1)
	CreateCameraFixGUI()
end)

