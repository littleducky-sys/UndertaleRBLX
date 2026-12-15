local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local module = {}
module.__index = module

local fetchNewestCommit = require(script.Parent.fetchNewestCommit)
local downloader = require("./downloader")
local undertaleRBLXF = ServerStorage:FindFirstChild("UndertaleRBLX")
local widget = undertaleRBLXF:WaitForChild("pluginlink").Value

function module.new()
	local self = setmetatable({}, module)
	return self
end

function module:fetchTools(mode)
	if mode == "Remote" then
		local newestCommit = fetchNewestCommit()
		if not newestCommit then
			warn("Error Code -i1, see ERRORS.md in github repo.")
			return
		end

		local latestSha = newestCommit.sha
		local currentSha = undertaleRBLXF:GetAttribute("commithash")

		if currentSha == latestSha and undertaleRBLXF:FindFirstChild("tools") then
			return "Your tools are already updated to the newest version."
		end

		widget.Enabled = false

		local existingTools = undertaleRBLXF:FindFirstChild("tools")
		if existingTools then
			existingTools:Destroy()
		end

		local existingShared = ReplicatedStorage:FindFirstChild("UTShared")
		if existingShared then
			existingShared:Destroy()
		end

		local existingPackages = undertaleRBLXF:FindFirstChild("packages")
		if existingPackages then
			existingPackages:Destroy()
		end

		downloader("tools")
		downloader("UTShared", ReplicatedStorage)
		downloader("packages")

		undertaleRBLXF:SetAttribute("commithash", latestSha)
		return "Updated Tools to " .. tostring(latestSha) .. " version."
	elseif mode == "Local" then
		local StudioService = game:GetService("StudioService")
		local zzlib = require("./zzlib")

		local existingTools = undertaleRBLXF:FindFirstChild("tools")
		if existingTools then
			existingTools:Destroy()
		end

		local existingShared = ReplicatedStorage:FindFirstChild("UTShared")
		if existingShared then
			existingShared:Destroy()
		end

		local existingPackages = undertaleRBLXF:FindFirstChild("packages")
		if existingPackages then
			existingPackages:Destroy()
		end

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

				scriptFile.Name =
					fileName:gsub("%.luau$", ""):gsub("%.client$", ""):gsub("%.server$", ""):gsub("%.lua$", "")
				scriptFile.Source = fileContent
				scriptFile.Parent = parentInstance
			end
		end
		undertaleRBLXF:SetAttribute("commithash", fetchNewestCommit().sha)
		widget.Enabled = false
		return "Installed Tools."
	end
	return "Failed to fetch function call?"
end

return module
