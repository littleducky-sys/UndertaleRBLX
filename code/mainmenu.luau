local ServerStorage = game:GetService("ServerStorage")
local pluginfunctions = require(script.Parent.pluginfunctions)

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
	local updateToolsLocally = Instance.new("TextButton")
	updateToolsLocally.Size = UDim2.fromScale(1, 0.2)
	updateToolsLocally.Text = "Update Tools (locally)"
	updateToolsLocally.TextScaled = true
	updateToolsLocally.Parent = scrollingFrame
	updateToolsLocally.Font = Enum.Font.Arcade
	updateToolsLocally.TextColor3 = Color3.fromRGB(255, 255, 255)
	updateToolsLocally.BackgroundTransparency = 1
	updateToolsLocally.MouseButton1Click:Connect(function()
		local info = pluginfunctions:fetchTools("Local")
		updateToolsLocally.Text = info
	end)
	local updateTools = Instance.new("TextButton")
	updateTools.Size = UDim2.fromScale(1, 0.2)
	updateTools.Text = "Update Tools (remotely)"
	updateTools.TextScaled = true
	updateTools.Parent = scrollingFrame
	updateTools.Font = Enum.Font.Arcade
	updateTools.TextColor3 = Color3.fromRGB(255, 255, 255)
	updateTools.BackgroundTransparency = 1
	updateTools.MouseButton1Click:Connect(function()
		local info = pluginfunctions:fetchTools("Remote")
		updateTools.Text = info
	end)
	local openTools = Instance.new("TextButton")
	openTools.Size = UDim2.fromScale(1, 0.2)
	openTools.Text = "Open Tools"
	openTools.TextScaled = true
	openTools.Parent = scrollingFrame
	openTools.Font = Enum.Font.Arcade
	openTools.TextColor3 = Color3.fromRGB(255, 255, 255)
	openTools.BackgroundTransparency = 1
	openTools.MouseButton1Click:Connect(function()
		require("./opentools")()
	end)
	local unmount = Instance.new("TextButton")
	unmount.Size = UDim2.fromScale(1, 0.2)
	unmount.Text = "unmount files [DONT USE UNLESS YOU KNOW WHAT YOUR DOING]"
	unmount.TextScaled = true
	unmount.Parent = scrollingFrame
	unmount.Font = Enum.Font.Arcade
	unmount.TextColor3 = Color3.fromRGB(255, 0, 0)
	unmount.BackgroundTransparency = 1
	unmount.MouseButton1Click:Connect(function()
		undertaleRBLXF:SetAttribute("mount", "")
	end)
end
