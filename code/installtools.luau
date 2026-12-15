local ServerStorage = game:GetService("ServerStorage")
local pluginfunctions = require(script.Parent.pluginfunctions).new()

return function()
	local undertaleRBLXF = ServerStorage:FindFirstChild("UndertaleRBLX")
	local widget = undertaleRBLXF:WaitForChild("pluginlink").Value
	widget:ClearAllChildren()
	local frame = Instance.new("Frame")
	frame.Size = UDim2.fromScale(1, 1)
	frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	frame.Parent = widget
	local textLabel = Instance.new("TextLabel")
	textLabel.Size = UDim2.fromScale(1, 0.2)
	textLabel.Position = UDim2.fromScale(0, 0)
	textLabel.BackgroundTransparency = 1
	textLabel.Text = "UndertaleRBLX"
	textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	textLabel.TextScaled = true
	textLabel.Parent = frame
	textLabel.Font = Enum.Font.Arcade
	local scrollingFrame = Instance.new("ScrollingFrame")
	scrollingFrame.Size = UDim2.fromScale(1, 0.8)
	scrollingFrame.Position = UDim2.fromScale(0, 0.2)
	scrollingFrame.BackgroundTransparency = 1
	scrollingFrame.Parent = frame
	local uiListLayout = Instance.new("UIListLayout")
	uiListLayout.Parent = scrollingFrame
	local installTools = Instance.new("TextButton")
	installTools.Size = UDim2.fromScale(1, 0.2)
	installTools.Text = "Install Tools (remotely)"
	installTools.TextScaled = true
	installTools.Parent = scrollingFrame
	installTools.Font = Enum.Font.Arcade
	installTools.TextColor3 = Color3.fromRGB(255, 255, 255)
	installTools.BackgroundTransparency = 1
	local installToolsLocal = Instance.new("TextButton")
	installToolsLocal.Size = UDim2.fromScale(1, 0.2)
	installToolsLocal.Text = "Install Tools (locally)"
	installToolsLocal.TextScaled = true
	installToolsLocal.Parent = scrollingFrame
	installToolsLocal.Font = Enum.Font.Arcade
	installToolsLocal.TextColor3 = Color3.fromRGB(255, 255, 255)
	installToolsLocal.BackgroundTransparency = 1
	installToolsLocal.MouseButton1Click:Connect(function()
		local info = pluginfunctions:fetchTools("Local")
		installToolsLocal.Text = info
	end)
	installTools.MouseButton1Click:Connect(function()
		local info = pluginfunctions:fetchTools("Remote")
		installTools.Text = info
	end)
end
