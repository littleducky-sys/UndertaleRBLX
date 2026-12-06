local fetchNewestCommit = require("./fetchNewestCommit")
local ServerStorage = game:GetService("ServerStorage")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

return function()
	local undertaleRBLXF = ServerStorage:FindFirstChild("UndertaleRBLX")
	local widget = undertaleRBLXF:WaitForChild("pluginlink").Value
	widget:ClearAllChildren()
	local frame = Instance.new("Frame")
	frame.Size = UDim2.fromScale(1, 1)
	frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	frame.Parent = widget
	local textLabel = Instance.new("TextLabel")
	textLabel.Size = UDim2.fromScale(1, 0.2)
	textLabel.Position = UDim2.fromScale(0, 0)
	textLabel.BackgroundTransparency = 1
	textLabel.Text = "UndertaleRBLX"
	textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	textLabel.TextScaled = true
	textLabel.Parent = frame
	textLabel.Font = Enum.Font.Arcade
	local scrollingFrame = Instance.new("ScrollingFrame")
	scrollingFrame.Size = UDim2.fromScale(1, 0.8)
	scrollingFrame.Position = UDim2.fromScale(0, 0.2)
	scrollingFrame.BackgroundTransparency = 1
	scrollingFrame.Parent = frame
	local uiListLayout = Instance.new("UIListLayout")
	uiListLayout.Parent = scrollingFrame
	local updateTools = Instance.new("TextButton")
	updateTools.Size = UDim2.fromScale(1, 0.2)
	updateTools.Text = "Update Tools"
	updateTools.TextScaled = true
	updateTools.Parent = scrollingFrame
	updateTools.Font = Enum.Font.Arcade
	updateTools.TextColor3 = Color3.fromRGB(255, 255, 255)
	updateTools.BackgroundTransparency = 1
	updateTools.MouseButton1Click:Connect(function()
		if fetchNewestCommit() == nil then
			warn("Error Code -i1, see ERRORS.md in github repo.")
			return
		end
		if fetchNewestCommit().sha ~= undertaleRBLXF:GetAttribute("commithash") then
			undertaleRBLXF:FindFirstChild("tools"):Destroy()
			undertaleRBLXF:FindFirstChild("custom-tools"):Destroy()
			ReplicatedStorage:FindFirstChild("UTShared"):Destroy()
			undertaleRBLXF:FindFirstChild("packages"):Destroy()
			require("./downloader")("tools")
			require("./downloader")("custom-tools")
			require("./downloader")("UTShared", ReplicatedStorage)
			require("./downloader")("packages")
			undertaleRBLXF:SetAttribute("commithash", fetchNewestCommit().sha)
			updateTools.Text = "Updated Tools to " .. tostring(fetchNewestCommit().sha) .. " version."
		else
			updateTools.Text = "Your tools are already updated to the newest version."
			return
		end
	end)
	local openTools = Instance.new("TextButton")
	openTools.Size = UDim2.fromScale(1, 0.2)
	openTools.Text = "Open Tools"
	openTools.TextScaled = true
	openTools.Parent = scrollingFrame
	openTools.Font = Enum.Font.Arcade
	openTools.TextColor3 = Color3.fromRGB(255, 255, 255)
	openTools.BackgroundTransparency = 1
	openTools.MouseButton1Click:Connect(function()
		require("./opentools")()
	end)
	local unmount = Instance.new("TextButton")
	unmount.Size = UDim2.fromScale(1, 0.2)
	unmount.Text = "unmount files [DONT USE UNLESS YOU KNOW WHAT YOUR DOING]"
	unmount.TextScaled = true
	unmount.Parent = scrollingFrame
	unmount.Font = Enum.Font.Arcade
	unmount.TextColor3 = Color3.fromRGB(255, 0, 0)
	unmount.BackgroundTransparency = 1
	unmount.MouseButton1Click:Connect(function()
		undertaleRBLXF:SetAttribute("mount", "")
	end)
end
