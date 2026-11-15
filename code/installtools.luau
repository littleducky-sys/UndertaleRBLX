local DataStoreService = game:GetService("DataStoreService")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
return function()
	assert(HttpService.HttpEnabled, "Turn on HTTP Requests in your Game Settings.")

	local success = pcall(function()
		return DataStoreService:GetDataStore("TS-400"):GetAsync("TestKey")
	end)

	if not success then
		warn("Turn on API Access in your Game Settings.")
		return
	end

	local widget = ReplicatedStorage:WaitForChild("utpluginlink").Value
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
	local textButton = Instance.new("TextButton")
	textButton.Size = UDim2.fromScale(1, 0.2)
	textButton.Text = "Install Tools"
	textButton.TextScaled = true
	textButton.Parent = scrollingFrame
	textButton.Font = Enum.Font.Arcade
	textButton.TextColor3 = Color3.fromRGB(255, 255, 255)
	textButton.BackgroundTransparency = 1
    textButton.MouseButton1Click:Connect(function()
        require("./downloader")()
    end)
end
