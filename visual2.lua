-- LocalScript inside StarterPlayerScripts or StarterGui
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

-- Functions
local function onButton1Click() -- Chilli Hub
    loadstring(game:HttpGet("https://raw.githubusercontent.com/tienkhanh1/spicy/main/Chilli.lua", true))()
end

local function onButton2Click() -- Get all usable tools
    local backpack = player:WaitForChild("Backpack")
    local starterGear = player:WaitForChild("StarterGear")

    for _, tool in ipairs(game:GetDescendants()) do
        if tool:IsA("Tool") and tool:FindFirstChild("Handle") then
            if not backpack:FindFirstChild(tool.Name) then
                local clonedTool = tool:Clone()
                clonedTool.Parent = backpack
                clonedTool:Clone().Parent = starterGear -- keep on respawn
            end
        end
    end
end

-- GUI Setup
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "CalzoneGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 280, 0, 200)
mainFrame.Position = UDim2.new(0.5, -140, 0.5, -100)
mainFrame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
mainFrame.BorderSizePixel = 0
mainFrame.Visible = false -- will show after key is correct
mainFrame.Parent = screenGui

local uicorner = Instance.new("UICorner")
uicorner.CornerRadius = UDim.new(0, 20)
uicorner.Parent = mainFrame

-- Title
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 0.2, 0)
title.Position = UDim2.new(0, 10, 0, 5)
title.BackgroundTransparency = 1
title.Text = "Calzone's Sab Script"
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextStrokeTransparency = 0.8
title.Parent = mainFrame

-- Button factory
local function createButton(yPos, text, func)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.85, 0, 0.2, 0)
    btn.Position = UDim2.new(0.075, 0, yPos, 0)
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    btn.Text = text
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamBold
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Parent = mainFrame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = btn

    btn.MouseEnter:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    end)
    btn.MouseLeave:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    end)

    btn.MouseButton1Click:Connect(func)
    return btn
end

-- Buttons
local button1 = createButton(0.3, "Chilli Hub", onButton1Click)
local button2 = createButton(0.6, "Get All Tools", onButton2Click)

-- Minimized circle
local circleButton = Instance.new("TextButton")
circleButton.Size = UDim2.new(0, 50, 0, 50)
circleButton.Position = UDim2.new(0.1, 0, 0.1, 0)
circleButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
circleButton.Text = "+"
circleButton.TextScaled = true
circleButton.Font = Enum.Font.GothamBold
circleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
circleButton.Visible = false
circleButton.Parent = screenGui

local cornerCircle = Instance.new("UICorner")
cornerCircle.CornerRadius = UDim.new(1, 0)
cornerCircle.Parent = circleButton

-- Minimize button
local minimizeButton = Instance.new("TextButton")
minimizeButton.Size = UDim2.new(0, 30, 0, 30)
minimizeButton.Position = UDim2.new(1, -40, 0, 10)
minimizeButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
minimizeButton.Text = "-"
minimizeButton.TextScaled = true
minimizeButton.Font = Enum.Font.GothamBold
minimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeButton.Parent = mainFrame

local cornerMin = Instance.new("UICorner")
cornerMin.CornerRadius = UDim.new(1, 0)
cornerMin.Parent = minimizeButton

-- Draggable
local function makeDraggable(guiObject)
    local dragging, dragInput, dragStart, startPos
    local function update(input)
        local delta = input.Position - dragStart
        guiObject.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
    guiObject.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = guiObject.Position
            dragInput = input
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    guiObject.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            update(input)
        end
    end)
end

makeDraggable(mainFrame)
makeDraggable(circleButton)

-- Connections
minimizeButton.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    circleButton.Visible = true
end)

circleButton.MouseButton1Click:Connect(function()
    mainFrame.Visible = true
    circleButton.Visible = false
end)

-- KEY SYSTEM GUI
local keyFrame = Instance.new("Frame")
keyFrame.Size = UDim2.new(0, 250, 0, 120)
keyFrame.Position = UDim2.new(0.5, -125, 0.5, -60)
keyFrame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
keyFrame.BorderSizePixel = 0
keyFrame.Parent = screenGui

local keyCorner = Instance.new("UICorner")
keyCorner.CornerRadius = UDim.new(0, 20)
keyCorner.Parent = keyFrame

local keyTitle = Instance.new("TextLabel")
keyTitle.Size = UDim2.new(1, -20, 0.3, 0)
keyTitle.Position = UDim2.new(0, 10, 0, 5)
keyTitle.BackgroundTransparency = 1
keyTitle.Text = "Enter Key"
keyTitle.TextScaled = true
keyTitle.Font = Enum.Font.GothamBold
keyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
keyTitle.Parent = keyFrame

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(0.8, 0, 0.25, 0)
keyBox.Position = UDim2.new(0.1, 0, 0.4, 0)
keyBox.PlaceholderText = "Enter Key Here"
keyBox.Text = ""
keyBox.Font = Enum.Font.Gotham
keyBox.TextScaled = true
keyBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBox.Parent = keyFrame

local keyCornerBox = Instance.new("UICorner")
keyCornerBox.CornerRadius = UDim.new(0, 12)
keyCornerBox.Parent = keyBox

local submitButton = Instance.new("TextButton")
submitButton.Size = UDim2.new(0.6, 0, 0.25, 0)
submitButton.Position = UDim2.new(0.2, 0, 0.7, 0)
submitButton.Text = "Submit"
submitButton.Font = Enum.Font.GothamBold
submitButton.TextScaled = true
submitButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
submitButton.TextColor3 = Color3.fromRGB(255, 255, 255)
submitButton.Parent = keyFrame

local keyCornerSubmit = Instance.new("UICorner")
keyCornerSubmit.CornerRadius = UDim.new(0, 12)
keyCornerSubmit.Parent = submitButton

-- Key check
submitButton.MouseButton1Click:Connect(function()
    if keyBox.Text == "Calzone0131" then
        keyFrame.Visible = false
        mainFrame.Visible = true
    else
        keyBox.Text = ""
        keyBox.PlaceholderText = "Wrong Key!"
    end
end)

-- Rainbow effect (placed AFTER keyFrame exists)
local hue = 0
RunService.RenderStepped:Connect(function(dt)
    hue = (hue + dt * 0.1) % 1
    mainFrame.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
    if keyFrame and keyFrame.Parent then
        keyFrame.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
    end
end)
