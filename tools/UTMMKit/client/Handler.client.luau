local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = game.Players.LocalPlayer
local PlayerGui = player.PlayerGui

local client = Instance.new("ScreenGui")
client.Parent = PlayerGui
client.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
client.Name = "Client"

require(ReplicatedStorage.PlayerList)()