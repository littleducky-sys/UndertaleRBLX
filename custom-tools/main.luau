local RunService = game:GetService("RunService")
--UndertaleRBLX | SDK 

local module = {}
module.__index = module

function module.new()
    local self = setmetatable({}, module)
    return self
end

return module
