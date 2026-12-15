local RunService = game:GetService("RunService")
local module = {}
module.__index = module
module.template = nil

function module.new()
	local self = setmetatable({}, module)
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

function module:getData(name: string)
	if module.template ~= nil then
		warn("Error Code RS2, see ERRORS.md in github repo.")
		return
	end
end

return module
