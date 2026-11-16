local StarterPlayer = game:GetService("StarterPlayer")
local player = game.Players.LocalPlayer
local PlayerGui = player.PlayerGui

local client = Instance.new("ScreenGui")
client.Parent = PlayerGui
client.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
client.Name = "Client"

require(StarterPlayer.StarterPlayerScripts.PlayerList)()