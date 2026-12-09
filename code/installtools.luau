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
	local installToolsLocal = Instance.new("TextButton")
	installToolsLocal.Size = UDim2.fromScale(1, 0.2)
	installToolsLocal.Text = "Install Tools (locally)"
	installToolsLocal.TextScaled = true
	installToolsLocal.Parent = scrollingFrame
	installToolsLocal.Font = Enum.Font.Arcade
	installToolsLocal.TextColor3 = Color3.fromRGB(255, 255, 255)
	installToolsLocal.BackgroundTransparency = 1
	installToolsLocal.MouseButton1Click:Connect(function()
		local StudioService = game:GetService("StudioService")
		local zzlib = require("./zzlib")

		local function getOrCreateFolderPath(root: Instance, pathParts: { string }): Instance
			local current = root
			for i = 1, #pathParts - 1 do
				local folderName = pathParts[i]
				if folderName ~= "" then
					local nextFolder = current:FindFirstChild(folderName)
					if not nextFolder then
						nextFolder = Instance.new("Folder")
						nextFolder.Name = folderName
						nextFolder.Parent = current
					end
					current = nextFolder
				end
			end
			return current
		end

		local zipFile: File = StudioService:PromptImportFileAsync({ "zip" })
		if not zipFile then
			warn("Error Code -i2, see ERRORS.md in github repo.")
			return
		end

		local rawZipData = zipFile:GetBinaryContents()
		local zipRootName = zipFile.Name:gsub("%.zip$", "")

		for _, entryPath, offset, size, packed, crc in zzlib.files(rawZipData) do
			if entryPath:sub(-1) ~= "/" then
				local parts = entryPath:split("/")
				local fileName = parts[#parts]

				if entryPath:match("^__MACOSX/") or fileName == ".DS_Store" then
					continue
				end

				if
					#parts > 1
					and parts[1] ~= "UTShared"
					and (parts[1] == zipRootName or parts[1] == "UndertaleRBLX")
				then
					table.remove(parts, 1)
				end

				if table.find(parts, "code") then
					continue
				end

				local currentRoot: Instance = undertaleRBLXF
				if #parts > 1 and parts[1] == "UTShared" then
					currentRoot = ReplicatedStorage
				end

				local fileContent = if packed
					then zzlib.unzip(rawZipData, offset, crc)
					else rawZipData:sub(offset, offset + size - 1)

				local parentInstance = getOrCreateFolderPath(currentRoot, parts)
				local scriptFile

				if fileName == "LICENSE" or string.find(fileName, "%.md$") then
					print("License/Readme file found logging file contents: \n" .. fileContent)
					continue
				end

				if string.find(fileName, "%.client%.luau$") then
					scriptFile = Instance.new("LocalScript")
				elseif string.find(fileName, "%.server%.luau$") then
					scriptFile = Instance.new("Script")
				elseif string.find(fileName, "%.luau$") or string.find(fileName, "%.lua$") then
					scriptFile = Instance.new("ModuleScript")
				else
					warn(fileName .. " is not supported by roblox.")
					continue
				end

				local crcHex = if crc then string.format("%08x", crc) else "unknown"

				scriptFile.Name =
					fileName:gsub("%.luau$", ""):gsub("%.client$", ""):gsub("%.server$", ""):gsub("%.lua$", "")
				scriptFile.Source = `-- Script auto created by UndertaleRBLX. crc: {crcHex}  \n` .. fileContent
				scriptFile.Parent = parentInstance
			end
		end
		undertaleRBLXF:SetAttribute("commithash", fetchNewestCommit().sha)
		widget.Enabled = false
	end)
	installTools.MouseButton1Click:Connect(function()
		if fetchNewestCommit() == nil then
			warn("Error Code -i1, see ERRORS.md in github repo.")
			return
		end
		widget.Enabled = false
		require("./downloader")("tools")
		require("./downloader")("UTShared", ReplicatedStorage)
		require("./downloader")("packages")
		undertaleRBLXF:SetAttribute("commithash", fetchNewestCommit().sha)
	end)
end
