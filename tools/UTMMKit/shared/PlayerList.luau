local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

return function()
	local gui = Players.LocalPlayer.PlayerGui:FindFirstChild("Client")
	local topFrame = Instance.new("Frame")
	topFrame.Parent = gui
	topFrame.Name = "PlayerList"
	topFrame.Position = UDim2.fromScale(0.85, 0)
	topFrame.BackgroundTransparency = 1
	local uiList = Instance.new("UIListLayout")
	uiList.Parent = topFrame
	topFrame.Size = UDim2.fromScale(0.15, 0.2)
    local globalFunctions = require(ReplicatedStorage:WaitForChild("code-shared"):WaitForChild("globalfunctions"))
	local function addPlayerToList(player)
		local frame = Instance.new("Frame")
		frame.Parent = topFrame
		frame.Name = player.Name
		frame.Size = UDim2.fromScale(1, 0.25)
		frame.Position = UDim2.fromScale(0, 0)
		frame.BackgroundTransparency = 1
		local textButton = globalFunctions.createNewLabel("TextButton", frame)
		textButton.Text = player.Name
		textButton.Size = UDim2.fromScale(1, 1)
		textButton.Parent = frame
		local UIStroke = Instance.new("UIStroke")
		UIStroke.Thickness = 5
		UIStroke.Parent = frame
		textButton.MouseButton1Click:Connect(function()
            if gui:FindFirstChild("Player") ~= nil then
                gui:FindFirstChild("Player"):Destroy()
            end
			local playerFrame = Instance.new("Frame")
			playerFrame.Parent = gui
			playerFrame.Name = "Player"
			playerFrame.Size = UDim2.fromScale(0.4, 0.5)
			playerFrame.Position = UDim2.fromScale(0.3, 0.25)
			playerFrame.BackgroundTransparency = 1
			local UIStroke2 = Instance.new("UIStroke")
			UIStroke2.Thickness = 5
			UIStroke2.Parent = playerFrame
            local textLabel = globalFunctions.createNewLabel("TextLabel", playerFrame)
            textLabel.Size = UDim2.fromScale(1, 0.2)
            textLabel.Text = player.Name
            local closeButton: TextButton = globalFunctions.createNewLabel("TextButton", playerFrame)
            closeButton.Text = "Close"
            closeButton.Size = UDim2.fromScale(1, 0.2)
            closeButton.Position = UDim2.fromScale(0, 0.8)
            closeButton.MouseButton1Click:Connect(function()
                playerFrame.Visible = false
            end)
		end)
	end

	for _, player in Players:GetPlayers() do
		addPlayerToList(player)
	end

	Players.PlayerRemoving:Connect(function(plr)
		topFrame[plr.Name]:Destroy()
	end)

	Players.PlayerAdded:Connect(function(plr)
		addPlayerToList(plr)
	end)
end
