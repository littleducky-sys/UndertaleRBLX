local DataStoreService = game:GetService("DataStoreService")
local HttpService = game:GetService("HttpService")
local ServerStorage = game:GetService("ServerStorage")
local StudioService = game:GetService("StudioService")
local fetchNewestCommit = require("./fetchNewestCommit")

return function()
	assert(HttpService.HttpEnabled, "Turn on HTTP Requests in your Game Settings.")

	local success = pcall(function()
		return DataStoreService:GetDataStore("TS-400"):GetAsync("TestKey")
	end)

	if not success then
		warn("Turn on API Access in your Game Settings.")
		return
	end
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
	if undertaleRBLXF:FindFirstChild("tools") == nil then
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
			require("./downloader")("tools")
			require("./downloader")("custom-tools")
			require("./downloader")("code-shared")
			require("./downloader")("packages")
			require("./opentools")()
			undertaleRBLXF:SetAttribute("commithash", fetchNewestCommit().sha)
		end)
	else
		local updateTools = Instance.new("TextButton")
		updateTools.Size = UDim2.fromScale(1, 0.2)
		updateTools.Text = "Update Tools"
		updateTools.TextScaled = true
		updateTools.Parent = scrollingFrame
		updateTools.Font = Enum.Font.Arcade
		updateTools.TextColor3 = Color3.fromRGB(255, 255, 255)
		updateTools.BackgroundTransparency = 1
		updateTools.MouseButton1Click:Connect(function()
			if fetchNewestCommit() == nil then
				warn("Error Code -i1, see ERRORS.md in github repo.")
				return
			end
			if fetchNewestCommit().sha ~= undertaleRBLXF:GetAttribute("commithash") then
				undertaleRBLXF:FindFirstChild("tools"):Destroy()
				undertaleRBLXF:FindFirstChild("custom-tools"):Destroy()
				undertaleRBLXF:FindFirstChild("code-shared"):Destroy()
				undertaleRBLXF:FindFirstChild("packages"):Destroy()
				require("./downloader")("tools")
				require("./downloader")("custom-tools")
				require("./downloader")("code-shared")
				require("./downloader")("packages")
				undertaleRBLXF:SetAttribute("commithash", fetchNewestCommit().sha)
				updateTools.Text = "Updated Tools to " .. tostring(fetchNewestCommit().sha) .. " version."
			else
				updateTools.Text = "Your tools are already updated to the newest version."
				return
			end
		end)
		local openTools = Instance.new("TextButton")
		openTools.Size = UDim2.fromScale(1, 0.2)
		openTools.Text = "Open Tools"
		openTools.TextScaled = true
		openTools.Parent = scrollingFrame
		openTools.Font = Enum.Font.Arcade
		openTools.TextColor3 = Color3.fromRGB(255, 255, 255)
		openTools.BackgroundTransparency = 1
		openTools.MouseButton1Click:Connect(function()
			require("./opentools")()
		end)
		local unmount = Instance.new("TextButton")
		unmount.Size = UDim2.fromScale(1, 0.2)
		unmount.Text = "unmount files [DONT USE UNLESS YOU KNOW WHAT YOUR DOING]"
		unmount.TextScaled = true
		unmount.Parent = scrollingFrame
		unmount.Font = Enum.Font.Arcade
		unmount.TextColor3 = Color3.fromRGB(255, 0, 0)
		unmount.BackgroundTransparency = 1
		unmount.MouseButton1Click:Connect(function()
			undertaleRBLXF:SetAttribute("mount", "")
		end)
	end
end
