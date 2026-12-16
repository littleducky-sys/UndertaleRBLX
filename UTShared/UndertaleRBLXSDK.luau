local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Modules = ReplicatedStorage:WaitForChild("Modules")
local RunService = game:GetService("RunService")
local ServerStorage = game:GetService("ServerStorage")
local undertaleRBLXF = ServerStorage:WaitForChild("UndertaleRBLX")
local gameType = undertaleRBLXF:GetAttribute("mount")
local module = {}
module.__index = module
module.template = nil
module.createdBosses = {}

function module.new()
	local self = setmetatable({}, module)
	self.modules = {
		dataClient = require("./Data").client,
		dataServer = require("./Data").server,
	}
	return self
end

--[[
SERVER-ONLY Function, this function also relies on your game type selection.

This function creates a data template, the following below is an example of how to use it:

    ```lua
    module:createData({
    LOVE = 1,
    XP = 0,
    Gold = 0,
    Resets = 0,
    TrueResets = 0,
    Weapons = {
       ["Stick"] = true,
       ["Weapon 2"] = false
    },
    Armors = {
       ["FreeArmor"] = true
    }
    })
    ```
    
]]
function module:createData(template: {})
	if not RunService:IsServer() then
		warn("Server only function.")
		return
	end

	if type(template) ~= "table" then
		warn("Error Code RS1, see ERRORS.md in github repo.")
		return
	end

	if module.template ~= nil then
		warn("Error Code RS2, see ERRORS.md in github repo.")
		return
	end

	module.template = template
end

--[[
this function connects a battle start to something (example: a player moving into a part that starts a battle.)
the following below is an example of how to use this:
  ```lua
  module:linkBattle(game.Workspace.MyBattlePad, "MySuperBoss")
  ```
]]
function module:linkBattle(linkedObject: BasePart, battleName: string)
	require(Modules.BattlePad)(linkedObject, battleName)
end

--[[
this function, as told by it's name creates a ready to play battle
the following below is an example of how to use this:
   ```lua
   module:createBattle(game.Workspace.MySuperCoolBattle, {
   BossName = "MySuperBoss",
   Rewards = {
   Weapons = {
   ["Weapon 2"] = true
   }
   Gold = 500,
   XP = 25,
   Armors = {
   ["FreeArmor"] = false
   }
   }
   Requirements = {
   LOVE = 1,
   Resets = 0,
   TrueResets = 0,
   }
   })
   ```
]]
function module:createBattle(battleMap: Folder, bossData: {})
	module.createdBosses[battleMap] = bossData
	print(module.createdBosses)
 end

--[[
Fetches data from the player.
The Player argument is only needed on the server.

Examples of how to use this function:

On the server:

```lua

module:getData("Gold", Player)

```

On the client:

```lua

module:getData("Gold")

```


]]
function module:getData(objectName: string, player: Player?)
	if module.template == nil then
		warn("Error Code D1, see ERRORS.md in github repo.")
		return
	end

	if RunService:IsClient() then
		return self.modules.dataClient[gameType][objectName]()
	end

	return self.modules.dataServer[player][gameType][objectName]()
end


--[[
This function edits player data, however to make it more safe this can only be used on the server.
]]
function module:setData(objectName: string, player: Player, updatedValue)
	if RunService:IsClient() then
		warn("Server only function.")
		return
	end

	self.modules.dataServer[player][gameType][objectName](updatedValue)
end

--[[
This function resets player data for a certain player, server only, can be helpful for GDPR.
]]
function module:resetData(player: Player)
	if RunService:IsClient() then
		warn("Server only function.")
		return
	end

	self.modules.dataServer.Service:resetData(player)
end

--[[
This function waits for the player data, this function can be helpful if you load your data in a weird way.
]]
function module:waitForData(player: Player)
	if RunService:IsClient() then
		warn("This function is not required on the client.")
		return
	end

	self.modules.dataServer.Service:waitForData(player)
end

return module
