local HttpService = game:GetService("HttpService")
local ServerStorage = game:GetService("ServerStorage")
local pluginSettings = require("./settings")
local function fetchGitHubFolder(path, parentInstance)
	path = path or ""
	local url = `https://api.github.com/repos{pluginSettings.repo}/contents/{path}`
	local success, response = pcall(function()
		return HttpService:GetAsync(url)
	end)

	if not success then
		warn("Failed to fetch folder contents:", response)
		return
	end

	local decodeSuccess, items = pcall(function()
		return HttpService:JSONDecode(response)
	end)
	if not decodeSuccess or type(items) ~= "table" then
		warn("Failed to decode JSON response:", response)
		return
	end

	for _, item in ipairs(items) do
		if item.type == "file" and item.download_url then
			local fileSuccess, fileContent = pcall(function()
				return HttpService:GetAsync(item.download_url)
			end)

			if fileSuccess then
				print("Downloaded:", item.path)
				local scriptFile

				if item.name == "LICENSE" or string.find(item.name, "%.md$") then
					print("License/Readme file found logging file contents: \n"..fileContent)
					continue
				end

				if string.find(item.name, "%.client.luau$") then
					scriptFile = Instance.new("LocalScript")
				elseif string.find(item.name, "%.server.luau$") then
					scriptFile = Instance.new("Script")
				elseif string.find(item.name, "%.luau$") or string.find(item.name, "%.lua$") then
					scriptFile = Instance.new("ModuleScript")
				else
					warn(item.name .. " is not supported by roblox.")
					continue
				end
				scriptFile.Name = item.name:gsub("%.luau$", ""):gsub("%.client$", ""):gsub("%.server$", ""):gsub("%.lua$", "")
				scriptFile.Source = `-- Script auto created by UndertaleRBLX. sha: {item.sha}  \n` .. fileContent
				scriptFile.Parent = parentInstance
			else
				warn("Failed to download file:", item.path, fileContent)
			end
		elseif item.type == "dir" then
			print("Entering directory:", item.path)
			local folder = Instance.new("Folder")
			folder.Name = item.name
			folder.Parent = parentInstance
			fetchGitHubFolder(item.path, folder)
		end
	end
end

return function(pathName: string, customPath: Folder?)
	local rootFolder = Instance.new("Folder")
	rootFolder.Name = pathName
	rootFolder.Parent = customPath or ServerStorage:FindFirstChild("UndertaleRBLX")

	fetchGitHubFolder(pathName, rootFolder)
end
