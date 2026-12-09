--Data.luau, a controller for DataStoreData using DataServiceTyped by leifstout

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Packages = ReplicatedStorage.packages
local DataServiceTyped = require(Packages.DataServiceTyped)
local UndertaleRBLXSDK = require("./UndertaleRBLXSDK")
local ServerStorage = game:GetService("ServerStorage")
local gameType = ServerStorage:GetAttribute("mount")
local readyTemplate = {
	[gameType] = UndertaleRBLXSDK.template,
}

return DataServiceTyped({
	template = readyTemplate,
})
