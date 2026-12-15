--Data.luau, a controller for DataStoreData using DataServiceTyped by leifstout

local ServerStorage = game:GetService("ServerStorage")
local undertaleRBLXF = ServerStorage:WaitForChild("UndertaleRBLX")

local Packages = undertaleRBLXF.packages
local DataServiceTyped = require(Packages.DataServiceTyped.init)
local UndertaleRBLXSDK = require("./UndertaleRBLXSDK")
local gameType = undertaleRBLXF:GetAttribute("mount")
local readyTemplate = {
	[gameType] = UndertaleRBLXSDK.template,
}

return DataServiceTyped({
	template = readyTemplate,
})
