local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local PREFIX = ";"

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false

local Frame = Instance.new("Frame")
Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0, 400, 0, 260)
Frame.Position = UDim2.new(0.5, -200, 0.5, -130)
Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Frame.BorderColor3 = Color3.fromRGB(220, 20, 60)
Frame.BorderSizePixel = 2

local RainbowTitle = Instance.new("TextLabel")
RainbowTitle.Parent = Frame
RainbowTitle.Size = UDim2.new(1, 0, 0, 25)
RainbowTitle.Position = UDim2.new(0, 0, 0, 0)
RainbowTitle.BackgroundTransparency = 1
RainbowTitle.Text = "Made by Lithium_ionbattery0"
RainbowTitle.Font = Enum.Font.GothamBold
RainbowTitle.TextScaled = true

task.spawn(function()
local hue = 0
while RainbowTitle.Parent do
RainbowTitle.TextColor3 = Color3.fromHSV(hue, 1, 1)
hue = (hue + 0.01) % 1
task.wait(0.03)
end
end)

local TextBoxes = {}

for i = 1, 3 do
local Box = Instance.new("TextBox")
Box.Parent = Frame
Box.Size = UDim2.new(0.9, 0, 0, 35)
Box.Position = UDim2.new(0.05, 0, 0.15 + ((i - 1) * 0.16), 0)
Box.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
Box.TextColor3 = Color3.new(1,1,1)
Box.Font = Enum.Font.GothamBold
Box.PlaceholderText = "Command "..i
Box.Text = ""

table.insert(TextBoxes, Box)

end

local SpeedBox = Instance.new("TextBox")
SpeedBox.Parent = Frame
SpeedBox.Size = UDim2.new(0.9, 0, 0, 30)
SpeedBox.Position = UDim2.new(0.05, 0, 0.66, 0)
SpeedBox.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
SpeedBox.TextColor3 = Color3.new(1,1,1)
SpeedBox.Font = Enum.Font.GothamBold
SpeedBox.PlaceholderText = "Speed 1-1000 (1000 = fastest)"
SpeedBox.Text = "1"

local RepeatButton = Instance.new("TextButton")
RepeatButton.Parent = Frame
RepeatButton.Size = UDim2.new(0.9, 0, 0, 40)
RepeatButton.Position = UDim2.new(0.05, 0, 0.82, 0)
RepeatButton.BackgroundColor3 = Color3.fromRGB(20,20,20)
RepeatButton.TextColor3 = Color3.fromRGB(220,20,60)
RepeatButton.Font = Enum.Font.GothamBold
RepeatButton.TextScaled = true
RepeatButton.Text = "START REPEATING"

local ToggleButton = Instance.new("TextButton")
ToggleButton.Parent = ScreenGui
ToggleButton.Size = UDim2.new(0,120,0,40)
ToggleButton.Position = UDim2.new(0,20,0,200)
ToggleButton.BackgroundColor3 = Color3.fromRGB(170,0,0)
ToggleButton.TextColor3 = Color3.new(1,1,1)
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.TextScaled = true
ToggleButton.Text = "Terranova"

ToggleButton.MouseButton1Click:Connect(function()
Frame.Visible = not Frame.Visible
end)

local function MakeDraggable(Object)
local Dragging = false
local DragInput
local DragStart
local StartPos

local function Update(Input)
	local Delta = Input.Position - DragStart
	Object.Position = UDim2.new(
		StartPos.X.Scale,
		StartPos.X.Offset + Delta.X,
		StartPos.Y.Scale,
		StartPos.Y.Offset + Delta.Y
	)
end

Object.InputBegan:Connect(function(Input)
	if Input.UserInputType == Enum.UserInputType.MouseButton1
	or Input.UserInputType == Enum.UserInputType.Touch then
		Dragging = true
		DragStart = Input.Position
		StartPos = Object.Position

		Input.Changed:Connect(function()
			if Input.UserInputState == Enum.UserInputState.End then
				Dragging = false
			end
		end)
	end
end)

Object.InputChanged:Connect(function(Input)
	if Input.UserInputType == Enum.UserInputType.MouseMovement
	or Input.UserInputType == Enum.UserInputType.Touch then
		DragInput = Input
	end
end)

UIS.InputChanged:Connect(function(Input)
	if Dragging and Input == DragInput then
		Update(Input)
	end
end)

end

MakeDraggable(Frame)
MakeDraggable(ToggleButton)

local function SendChat(Message)
pcall(function()
TextChatService.TextChannels.RBXGeneral:SendAsync(Message)
end)
end

local function HandlePlayer(plr)
plr.Chatted:Connect(function(msg)
if msg:lower() == "maptide inf" then
SendChat(";maptide nan")
end
end)
end

for _, plr in ipairs(Players:GetPlayers()) do
HandlePlayer(plr)
end

Players.PlayerAdded:Connect(HandlePlayer)

local Running = false

RepeatButton.MouseButton1Click:Connect(function()
Running = not Running

if Running then
	RepeatButton.Text = "STOP REPEATING"

	task.spawn(function()
		while Running do
			for _, Box in ipairs(TextBoxes) do
				local Message = Box.Text

				if Message ~= "" then
					SendChat(PREFIX .. Message)
				end
			end

			local Speed = tonumber(SpeedBox.Text) or 1
			Speed = math.clamp(Speed, 1, 1000)

			local Delay = 1 / Speed
			Delay = math.max(Delay, 0.05)

			task.wait(Delay)
		end
	end)
else
	RepeatButton.Text = "START REPEATING"
end

end)
