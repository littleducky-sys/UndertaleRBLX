local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Data = require(ReplicatedStorage:WaitForChild("UTShared").Data).server

Data.Service:init()

Data.Service.onPlayerInit = function(player)
	print("Loaded profile for", player.Name)
end

Players.PlayerAdded:Connect(function(player)
	local playerData = Data.Service:waitForData(player)
end)

Data.Service:addPlayerRemovingCallback(function(player)
	print("Saving and closing session for", player.Name)
end)
