--Data.luau, a controller for DataStoreData using DataServiceTyped by leifstout

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Packages = ReplicatedStorage.packages
local DataServiceTyped = require(Packages.DataServiceTyped)

local template = {
    UTMMKit = {
        LOVE = 0,
        Gold = 0,
        XP = 0,
        Resets = 0,
        TrueResets = 0,
        WeaponUsed = "",
        ArmorUsed = "",
        SoulUsed = "",
    },
}

return DataServiceTyped({
	template = template,
})