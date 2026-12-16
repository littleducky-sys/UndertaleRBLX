return function(linkedObject: BasePart, battleName)
    print("Battle Added at ", linkedObject)
    linkedObject.Touched:Connect(function(basePart)
        if basePart.Name == "HumanoidRootPart" then
            basePart:PivotTo(CFrame.new(1,1,1))
        end
    end)
end
