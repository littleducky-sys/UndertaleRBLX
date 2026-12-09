local ServerScriptService = game:GetService("ServerScriptService")

return function()
	if ServerScriptService:FindFirstChild("buildScript") then
		ServerScriptService:FindFirstChild("buildScript"):Destroy()
	end
	local buildScript = Instance.new("Script")
	buildScript.Parent = ServerScriptService
	buildScript.Name = "buildScript"
	buildScript.Source = "-- Script auto created by UndertaleRBLX \n"
		.. [[
    local ServerStorage = game.ServerStorage
    local ReplicatedStorage = game.ReplicatedStorage
    local UndertaleF = ServerStorage:FindFirstChild("UndertaleRBLX")
    local StarterPlayerScripts = game.StarterPlayer.StarterPlayerScripts
    local tools = UndertaleF:WaitForChild("tools")
    local folder = tools:WaitForChild(UndertaleF:GetAttribute("mount"))

    local ModuleFolder = Instance.new("Folder")
    ModuleFolder.Name = "Modules"
    ModuleFolder.Parent = ReplicatedStorage
    local function index(f)
        for _, script in f:FindFirstChild("shared"):GetChildren() do
        script.Parent = ModuleFolder
    end
    for _, script2 in f:FindFirstChild("client"):GetChildren() do
        script2.Parent = StarterPlayerScripts
    end
    end
    print("Building Core")
    index(folder:WaitForChild("Core"))
    print("Building Extras")
    index(folder:WaitForChild("Extras"))
    ]]
end
