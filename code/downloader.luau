return function()
	local HttpService = game:GetService("HttpService")
    local pluginSettings = require("./settings")
	local function fetchGitHubFolder(owner, repo, path)
		local success, response = pcall(function()
			return HttpService:GetAsync(pluginSettings.completeUrl)
		end)

		if not success then
			warn("Failed to fetch folder contents:", response)
			return
		end

		local items = HttpService:JSONDecode(response)
		for _, item in ipairs(items) do
			if item.type == "file" then
				local fileContent = HttpService:GetAsync(item.download_url)
                Instance.new()
			elseif item.type == "dir" then
				fetchGitHubFolder(owner, repo, item.path)
			end
		end
	end
end
