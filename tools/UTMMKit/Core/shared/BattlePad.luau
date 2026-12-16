local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UTShared = ReplicatedStorage:WaitForChild("UTShared")
local SDK = require(UTShared.UndertaleRBLXSDK)
return function(linkedObject: BasePart, battleName)
	print("Battle Added at ", linkedObject)
	linkedObject.Touched:Connect(function(basePart)
		if basePart.Name == "HumanoidRootPart" then
			basePart:PivotTo(CFrame.new(1, 1, 1))
            --Fetch created bosses...
            for battleMap, bossData in SDK.createdBosses do
                if bossData.BossName ~= battleName then
                    return
                end
                if battleMap:FindFirstChild("spawn") == nil then
                    warn("This battle map doesn't have a spawn, please add a part named spawn to the battle map.")
                    return
                end
                basePart:PivotTo(battleMap.spawn.CFrame)
            end
		end
	end)
end
