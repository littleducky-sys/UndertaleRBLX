local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local StarterGui = game:GetService("StarterGui")
local toolbar = plugin:CreateToolbar("Undertale")
local pluginButton = toolbar:CreateButton(
	"UndertaleRBLX",
	"A super-tool of Undertale on roblox.",
	"rbxasset://textures/Icon_Stream_Off@2x.png"
)
local widget = plugin:CreateDockWidgetPluginGuiAsync("UndertaleRBLX", DockWidgetPluginGuiInfo.new())
local tools = ReplicatedStorage:WaitForChild("super-tools")

pluginButton.Click:Connect(function()
	widget.Enabled = not widget.Enabled
	if widget.Enabled then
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
		for _, tool in tools:GetChildren() do
			local textButton = Instance.new("TextButton")
			textButton.Size = UDim2.fromScale(1, 0.2)
			textButton.Text = tool.Name
			textButton.TextScaled = true
			textButton.Parent = scrollingFrame
			textButton.Font = Enum.Font.Arcade
			textButton.TextColor3 = Color3.fromRGB(255, 255, 255)
			textButton.BackgroundTransparency = 1
			textButton.MouseButton1Click:Connect(function()
				for _, gScript in tool:GetDescendants() do
					if gScript:IsA("Script") or gScript:IsA("LocalScript") then
						local newScript = Instance.new("Script")
						newScript.Name = gScript.Name
						if gScript.Parent.Name == "client" then
							newScript.Parent = StarterGui
							newScript.RunContext = Enum.RunContext.Client
						elseif gScript.Parent.Name == "server" then
							newScript.Parent = ServerScriptService
							newScript.RunContext = Enum.RunContext.Server
						end
						newScript.Source = "-- Script auto created by UndertaleRBLX. \n" .. gScript.Source
					end
				end
			end)
		end
	else
		widget:ClearAllChildren()
	end
end)
