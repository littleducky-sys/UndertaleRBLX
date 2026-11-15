local EncodingService = game:GetService("EncodingService")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local pluginSettings = require("./settings")
local function toHex(rawString: string): string
	return (string.gsub(rawString, ".", function(char)
		return string.format("%02x", string.byte(char))
	end))
end
local function fetchGitHubFolder(path, parentInstance)
	path = path or pluginSettings.requestedFolder or ""
	local url = string.format("https://api.github.com/repos%s/contents/%s", pluginSettings.repo, path)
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
		print(item)
		if item.type == "file" and item.download_url then
			local fileSuccess, fileContent = pcall(function()
				return HttpService:GetAsync(item.download_url)
			end)

			if fileSuccess then
				print("Downloaded:", item.path)
				local scriptFile
				if string.find(item.name, "client") then
					scriptFile = Instance.new("LocalScript")
				elseif string.find(item.name, "server") then
					scriptFile = Instance.new("Script")
				else
					scriptFile = Instance.new("ModuleScript")
				end
				scriptFile.Name = item.name:gsub("%.luau$", ""):gsub("%.client$", ""):gsub("%.server$", "")
				local hash = EncodingService:ComputeStringHash(fileContent, Enum.HashAlgorithm.Sha256)
				scriptFile.Source = `-- Script auto created by UndertaleRBLX. sha256: {toHex(hash)}  \n` .. fileContent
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

return function()
	local rootFolder = Instance.new("Folder")
	rootFolder.Name = pluginSettings.requestedFolder
	rootFolder.Parent = ReplicatedStorage

	fetchGitHubFolder(pluginSettings.requestedFolder, rootFolder)
end
