local ReplicatedStorage = game:GetService("ReplicatedStorage")
local toolbar = plugin:CreateToolbar("Undertale")
local pluginButton = toolbar:CreateButton(
	"UndertaleRBLX",
	"A super-tool of Undertale on roblox.",
	"rbxasset://textures/Icon_Stream_Off@2x.png",
	"UndertaleRBLX"
)
local widget = plugin:CreateDockWidgetPluginGuiAsync("UndertaleRBLX", DockWidgetPluginGuiInfo.new())

widget.Enabled = true

pluginButton.Click:Connect(function()
	widget:ClearAllChildren()
	widget.Enabled = not widget.Enabled
	if widget.Enabled then
		if ReplicatedStorage:FindFirstChild("utpluginmount") == nil then
			local mount = Instance.new("StringValue")
			mount.Name = "utpluginmount"
			mount.Value = ""
			mount.Parent = ReplicatedStorage
		end
		if ReplicatedStorage:FindFirstChild("utpluginlink") == nil then
			local link = Instance.new("ObjectValue")
			link.Name = "utpluginlink"
			link.Value = widget
			link.Parent = ReplicatedStorage
		else
			ReplicatedStorage:FindFirstChild("utpluginlink").Value = widget
		end
		if ReplicatedStorage:FindFirstChild("utcommithash") == nil then
			local commithash = Instance.new("StringValue")
			commithash.Name = "utcommithash"
			commithash.Value = ""
			commithash.Parent = ReplicatedStorage
		end
		require("./installtools")()
	end
end)
