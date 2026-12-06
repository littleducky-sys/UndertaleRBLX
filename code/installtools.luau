local ServerStorage = game:GetService("ServerStorage")
local fetchNewestCommit = require("./fetchNewestCommit")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

return function()
	local undertaleRBLXF = ServerStorage:FindFirstChild("UndertaleRBLX")
	local widget = undertaleRBLXF:WaitForChild("pluginlink").Value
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
	local installTools = Instance.new("TextButton")
	installTools.Size = UDim2.fromScale(1, 0.2)
	installTools.Text = "Install Tools (remotely)"
	installTools.TextScaled = true
	installTools.Parent = scrollingFrame
	installTools.Font = Enum.Font.Arcade
	installTools.TextColor3 = Color3.fromRGB(255, 255, 255)
	installTools.BackgroundTransparency = 1
	--[[ I couldn't find a way to make this work, so I have commented it out for now. If you know how to make this work, please make a pull request on github. littleducky-sys
		local installToolsLocal = Instance.new("TextButton")
		installToolsLocal.Size = UDim2.fromScale(1, 0.2)
		installToolsLocal.Text = "Install Tools (locally)"
		installToolsLocal.TextScaled = true
		installToolsLocal.Parent = scrollingFrame
		installToolsLocal.Font = Enum.Font.Arcade
		installToolsLocal.TextColor3 = Color3.fromRGB(255, 255, 255)
		installToolsLocal.BackgroundTransparency = 1
		installToolsLocal.MouseButton1Click:Connect(function()
			local files = StudioService:PromptImportFilesAsync()
			if not files or #files == 0 then
				warn("Error Code -i2, see ERRORS.md in github repo.")
				return
			end

			for _, file: File in ipairs(files) do
				print("Imported:", file.Name, "Size:", file.Size)
				local contents = file:GetBinaryContents()
			end
		end)
		]]
	installTools.MouseButton1Click:Connect(function()
		if fetchNewestCommit() == nil then
			warn("Error Code -i1, see ERRORS.md in github repo.")
			return
		end
		widget.Enabled = false
		require("./downloader")("tools")
		require("./downloader")("custom-tools")
		require("./downloader")("UTShared", ReplicatedStorage)
		require("./downloader")("packages")
		undertaleRBLXF:SetAttribute("commithash", fetchNewestCommit().sha)
	end)
end
