local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Data = require(ReplicatedStorage:WaitForChild("UTShared").Data).server

Data.Service.onPlayerInit = function()
	print("Loaded profile")
end

Players.PlayerAdded:Connect(function(player)
	local playerData = Data.Service:waitForData(player)
end)

Data.Service:addPlayerRemovingCallback(function(player)
	print("Saving and closing session for", player.Name)
end)
