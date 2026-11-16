local module = {}

module.createNewLabel = function(typeOfLabel, parent)
	if typeOfLabel == "TextLabel" then
		local textLabel = Instance.new("TextLabel")
		textLabel.Name = "LABEL"
		textLabel.Parent = parent
		textLabel.TextScaled = true
		textLabel.BackgroundTransparency = 1
		textLabel.Font = Enum.Font.Arcade
		textLabel.TextColor3 = Color3.new(1, 1, 1)
		textLabel.Size = UDim2.fromScale(1, 0.1)
		return textLabel
	elseif typeOfLabel == "TextButton" then
		local textButton = Instance.new("TextButton")
		textButton.Name = "BUTTON"
		textButton.Parent = parent
		textButton.TextScaled = true
		textButton.BackgroundTransparency = 1
		textButton.Font = Enum.Font.Arcade
		textButton.TextColor3 = Color3.new(1, 1, 1)
		textButton.Size = UDim2.fromScale(1, 0.1)
		return textButton
	elseif typeOfLabel == "TextBox" then
		local textBox = Instance.new("TextBox")
		textBox.Name = "BOX"
		textBox.Parent = parent
		textBox.TextScaled = true
		textBox.BackgroundTransparency = 1
		textBox.Font = Enum.Font.Arcade
		textBox.Text = ""
		textBox.TextColor3 = Color3.new(1, 1, 1)
		textBox.Size = UDim2.fromScale(1, 0.1)
		return textBox
	elseif typeOfLabel == "ImageLabel" then
		local imageLabel = Instance.new("ImageLabel")
		imageLabel.Name = "IMAGE"
		imageLabel.Parent = parent
		imageLabel.BackgroundTransparency = 1
		imageLabel.Size = UDim2.fromScale(1, 0.1)
		return imageLabel
	end
	return
end

return module