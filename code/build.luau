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
    local SSS = game.ServerScriptService
    local UndertaleF = ServerStorage:FindFirstChild("UndertaleRBLX")
    local StarterPlayerScripts = game.StarterPlayer.StarterPlayerScripts
    local tools = UndertaleF:WaitForChild("tools")
    local folder = tools:WaitForChild(UndertaleF:GetAttribute("mount"))

    local ModuleFolder = Instance.new("Folder")
    ModuleFolder.Name = "Modules"
    ModuleFolder.Parent = ReplicatedStorage
    local function index(f)
        if f:FindFirstChild("shared") ~= nil then 
    for _, script in f:FindFirstChild("shared"):GetChildren() do
        script.Parent = ModuleFolder
    end
end
    if f:FindFirstChild("client") ~= nil then 
    for _, script2 in f:FindFirstChild("client"):GetChildren() do
        script2.Parent = StarterPlayerScripts
    end
end
    if f:FindFirstChild("server") ~= nil then 
    for _, script3 in f:FindFirstChild("server"):GetChildren() do
        script3.Parent = SSS
    end
end
    end
    print("Building Core")
    index(folder:WaitForChild("Core"))
    print("Building Extras")
    index(folder:WaitForChild("Extras"))
    ]]
end
