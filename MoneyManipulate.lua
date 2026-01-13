local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local lp = Players.LocalPlayer
local pgui = lp:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui", pgui)
screenGui.Name = "MoneySmasher"
screenGui.ResetOnSpawn = false

local main = Instance.new("Frame", screenGui)
main.Size = UDim2.new(0, 340, 0, 230)
main.Position = UDim2.new(0.5, -170, 0.5, -115)
main.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
main.BorderSizePixel = 0
main.Active = true

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

local shadow = Instance.new("ImageLabel", main)
shadow.Size = UDim2.new(1, 30, 1, 30)
shadow.Position = UDim2.new(0, -15, 0, -15)
shadow.Image = "rbxassetid://1316045217"
shadow.ImageTransparency = 0.6
shadow.ScaleType = Enum.ScaleType.Slice
shadow.SliceCenter = Rect.new(10,10,118,118)
shadow.BackgroundTransparency = 1
shadow.ZIndex = 0

local header = Instance.new("Frame", main)
header.Size = UDim2.new(1, 0, 0, 42)
header.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
header.BorderSizePixel = 0
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 14)

local headerFix = Instance.new("Frame", header)
headerFix.Size = UDim2.new(1,0,0,14)
headerFix.Position = UDim2.new(0,0,1,-14)
headerFix.BackgroundColor3 = header.BackgroundColor3
headerFix.BorderSizePixel = 0

local title = Instance.new("TextLabel", header)
title.Size = UDim2.new(1, -90, 1, 0)
title.Position = UDim2.new(0, 16, 0, 0)
title.Text = "MONEY MULTIPLIER"
title.TextColor3 = Color3.fromRGB(255, 200, 80)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.BackgroundTransparency = 1
title.TextXAlignment = Enum.TextXAlignment.Left

local minBtn = Instance.new("TextButton", header)
minBtn.Size = UDim2.new(0, 28, 0, 28)
minBtn.Position = UDim2.new(1, -68, 0.5, -14)
minBtn.Text = "–"
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 20
minBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
minBtn.TextColor3 = Color3.fromRGB(200,200,200)
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(1,0)

local closeBtn = Instance.new("TextButton", header)
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -34, 0.5, -14)
closeBtn.Text = "✕"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 50)
closeBtn.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(1,0)

local inputAmount = Instance.new("TextBox", main)
inputAmount.Size = UDim2.new(1, -32, 0, 42)
inputAmount.Position = UDim2.new(0, 16, 0, 60)
inputAmount.PlaceholderText = "ENTER AMOUNT (e.g. 999999)"
inputAmount.Text = ""
inputAmount.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
inputAmount.TextColor3 = Color3.new(1,1,1)
inputAmount.Font = Enum.Font.Gotham
inputAmount.TextSize = 14
inputAmount.ClearTextOnFocus = false
Instance.new("UICorner", inputAmount).CornerRadius = UDim.new(0,10)

local btnSet = Instance.new("TextButton", main)
btnSet.Size = UDim2.new(1, -32, 0, 46)
btnSet.Position = UDim2.new(0, 16, 0, 112)
btnSet.Text = "⚡ INJECT MONEY"
btnSet.BackgroundColor3 = Color3.fromRGB(60, 160, 90)
btnSet.TextColor3 = Color3.new(1,1,1)
btnSet.Font = Enum.Font.GothamBold
btnSet.TextSize = 15
Instance.new("UICorner", btnSet).CornerRadius = UDim.new(0,12)

local status = Instance.new("TextLabel", main)
status.Size = UDim2.new(1, -32, 0, 30)
status.Position = UDim2.new(0, 16, 1, -38)
status.Text = "IDLE — WAITING INPUT"
status.TextColor3 = Color3.fromRGB(170,170,170)
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.BackgroundTransparency = 1

local dragging, dragStart, startPos
header.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = main.Position
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart
		main.Position = UDim2.new(
			startPos.X.Scale, startPos.X.Offset + delta.X,
			startPos.Y.Scale, startPos.Y.Offset + delta.Y
		)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

local minimized = false
minBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	main.Size = minimized and UDim2.new(0, 340, 0, 42) or UDim2.new(0, 340, 0, 230)
end)

closeBtn.MouseButton1Click:Connect(function()
	screenGui:Destroy()
end)

local function injectMoney(val)
	local targetValue = tonumber(val)
	if not targetValue then return end

	local stats = lp:FindFirstChild("leaderstats")
	if stats then
		for _, v in pairs(stats:GetChildren()) do
			if v:IsA("NumberValue") or v:IsA("IntValue") then
				v.Value = targetValue
				status.Text = "SUCCESS: LEADERSTATS UPDATED"
			end
		end
	end

	local attrs = lp:GetAttributes()
	for name, _ in pairs(attrs) do
		if name:lower():match("money") or name:lower():match("rp") or name:lower():match("cash") then
			lp:SetAttribute(name, targetValue)
			status.Text = "SUCCESS: ATTRIBUTE UPDATED"
		end
	end

	for _, v in pairs(pgui:GetDescendants()) do
		if v:IsA("TextLabel") and (v.Text:match("%d+,%d+,%d+") or v.Text:match("RP")) then
			v.Text = "RP " .. string.format("%.0f", targetValue):reverse():gsub("(%d%d%d)","%1,"):reverse():gsub("^,","")
			status.Text = "SUCCESS: VISUAL SPOOFED"
		end
	end
end

btnSet.MouseButton1Click:Connect(function()
	injectMoney(inputAmount.Text)
end)
