local ServerScriptService = game:GetService("ServerScriptService")

return function()
    if ServerScriptService:FindFirstChild("buildScript") then
        ServerScriptService:FindFirstChild("buildScript"):Destroy()
    end
	local buildScript = Instance.new("Script")
	buildScript.Parent = ServerScriptService
    buildScript.Name = "buildScript"
	buildScript.Source = "-- Script auto created by UndertaleRBLX \n" .. [[
    local ReplicatedStorage = game.ReplicatedStorage
    local StarterPlayerScripts = game.StarterPlayer.StarterPlayerScripts
    local tools = ReplicatedStorage:WaitForChild("tools")
    local folder = tools:WaitForChild(ReplicatedStorage:WaitForChild("utpluginmount").Value)

    for _, script in folder:FindFirstChild("client"):GetChildren() do
        script.Parent = StarterPlayerScripts
    end

    for _, script in folder:FindFirstChild("shared"):GetChildren() do
        script.Parent = ReplicatedStorage
    end
    ]]
end
