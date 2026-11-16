local Players = game:GetService("Players")
return function()
	local gui = Players.LocalPlayer.PlayerGui:FindFirstChild("Client")
	local playerCount = #Players:GetPlayers()
	local topFrame = Instance.new("Frame")
	topFrame.Parent = gui
	topFrame.Name = "PlayerList"
	topFrame.Position = UDim2.fromScale(0.85, 0)
	topFrame.BackgroundTransparency = 1
	local uiList = Instance.new("UIListLayout")
	uiList.Parent = topFrame
	local UIStroke = Instance.new("UIStroke")
	UIStroke.Thickness = 5
	for _ = 1, playerCount do
		topFrame.Size = UDim2.fromScale(0.15, 0.2 + 0.05)
	end
	for _, player in Players:GetPlayers() do
		local frame = Instance.new("Frame")
		frame.Parent = topFrame
		frame.Name = player.Name
        frame.Size = UDim2.fromScale(1, 0.15)
		frame.Position = UDim2.fromScale(0, 0)
		frame.BackgroundTransparency = 1
		local textLabel = Instance.new("TextLabel")
		textLabel.Text = player.Name
        textLabel.BackgroundTransparency = 1
        textLabel.TextColor3 = Color3.new(1,1,1)
        textLabel.TextScaled = true
        textLabel.Size = UDim2.fromScale(1, 1)
        textLabel.Font = Enum.Font.Arcade
        textLabel.Parent = frame
	end
end
