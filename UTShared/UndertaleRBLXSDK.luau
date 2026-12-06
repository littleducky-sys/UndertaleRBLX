local RunService = game:GetService("RunService")
--UndertaleRBLX | SDK 

local module = {}
module.__index = module

function module.new()
    local self = setmetatable({}, module)
    self.moduleSettings = {}
    return self
end


function module:setLOVE(number: number)
    self.moduleSettings.LOVE = number
end

return module
