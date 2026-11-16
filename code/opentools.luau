local ReplicatedStorage = game:GetService("ReplicatedStorage")
return function()
	if ReplicatedStorage:FindFirstChild("utpluginmount").Value ~= "" then
		warn("Error Code -o1, see ERRORS.md in github repo.")
		return
	end
	local widget = ReplicatedStorage:WaitForChild("utpluginlink").Value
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
	for _, tool in ReplicatedStorage:WaitForChild("tools"):GetChildren() do
		if tool:IsA("Folder") then
			local installTools = Instance.new("TextButton")
			installTools.Size = UDim2.fromScale(1, 0.2)
			installTools.Text = "Create " .. tool.Name
			installTools.TextScaled = true
			installTools.Parent = scrollingFrame
			installTools.Font = Enum.Font.Arcade
			installTools.TextColor3 = Color3.fromRGB(255, 255, 255)
			installTools.BackgroundTransparency = 1
			installTools.MouseButton1Click:Connect(function()
				ReplicatedStorage:FindFirstChild("utpluginmount").Value = tool.Name
				require("./build")()
				widget.Enabled = false
			end)
		end
	end
end
