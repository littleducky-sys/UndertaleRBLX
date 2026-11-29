local HttpService = game:GetService("HttpService")
local pluginSettings = require("./settings")

return function()
	local url = `https://api.github.com/repos{pluginSettings.repo}/commits/main`

	local headers = {
		["Accept"] = "application/vnd.github+json",
	}

	local success, response = pcall(function()
		return HttpService:RequestAsync({
			Url = url,
			Method = "GET",
			Headers = headers,
		})
	end)

	if success and response.Success then
		local data = HttpService:JSONDecode(response.Body)
		return {
			sha = data.sha,
			message = data.commit.message,
			author = data.commit.author.name,
			date = data.commit.author.date,
			url = data.html_url,
		}
	else
		return
	end
end