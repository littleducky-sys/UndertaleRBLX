local ServerStorage = game:GetService("ServerStorage")
local toolbar = plugin:CreateToolbar("Undertale")
local pluginButton = toolbar:CreateButton(
	"UndertaleRBLX",
	"A super-tool of Undertale on roblox.",
	"rbxassetid://101093887336719", -- Red soul image uploaded by @axell4578 on roblox.
	"UndertaleRBLX"
)
local widget = plugin:CreateDockWidgetPluginGuiAsync("UndertaleRBLX", DockWidgetPluginGuiInfo.new())

pluginButton.Click:Connect(function()
	widget:ClearAllChildren()
	widget.Enabled = not widget.Enabled
	if widget.Enabled then
		local folder
		if ServerStorage:FindFirstChild("UndertaleRBLX") == nil then
			folder = Instance.new("Folder")
			folder.Name = "UndertaleRBLX"
			folder.Parent = ServerStorage
		else
			folder = ServerStorage:FindFirstChild("UndertaleRBLX")
		end
		folder:SetAttribute("mount", folder:GetAttribute("mount") or "")
		if folder:FindFirstChild("pluginlink") == nil then
			local link = Instance.new("ObjectValue")
			link.Name = "pluginlink"
			link.Value = widget
			link.Parent = folder
		else
			folder:FindFirstChild("pluginlink").Value = widget
		end
		folder:SetAttribute("commithash", folder:GetAttribute("commithash") or "")
		require("./installtools")()
	end
end)
