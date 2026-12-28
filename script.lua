
-- LUMBER HUB
-- Интерфейс на русском языке

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local Player = Players.LocalPlayer

local Trees = {
    "Oak",
    "Elm",
    "Birch",
    "Cherry",
    "Walnut",
    "Koa",
    "Fir",
    "Pine",
    "Volcano",
    "Zombie",
    "Gold",
    "Palm",
    "Snowglow",
    "Cavecrawler",
    "Frost",
    "Phantom",
    "Spook",
    "Sinister",
    "Blue Spruce"
}

local Gui = Instance.new("ScreenGui")
Gui.Name = "LumberHub"
Gui.ResetOnSpawn = false
Gui.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 340, 0, 400)
Main.Position = UDim2.new(0.5, -170, 0.5, -200)
Main.BackgroundColor3 = Color3.fromRGB(28, 30, 35)
Main.Parent = Gui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundColor3 = Color3.fromRGB(25, 100, 55)
Title.Text = "🌲 LUMBER HUB"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 22
Title.Parent = Main

local List = Instance.new("ScrollingFrame")
List.Position = UDim2.new(0, 10, 0, 95)
List.Size = UDim2.new(1, -20, 1, -105)
List.BackgroundColor3 = Color3.fromRGB(38, 40, 45)
List.ScrollBarThickness = 6
List.AutomaticCanvasSize = Enum.AutomaticSize.Y
List.CanvasSize = UDim2.new()
List.Parent = Main

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 5)
Layout.Parent = List

local Selected = Instance.new("TextLabel")
Selected.Position = UDim2.new(0, 10, 0, 50)
Selected.Size = UDim2.new(1, -20, 0, 35)
Selected.BackgroundTransparency = 1
Selected.Text = "Выбери дерево"
Selected.TextColor3 = Color3.new(1, 1, 1)
Selected.TextSize = 16
Selected.Parent = Main

local function AddButton(Name, Callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -10, 0, 35)
    Button.BackgroundColor3 = Color3.fromRGB(50, 100, 65)
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.TextSize = 15
    Button.Text = Name
    Button.Parent = List

    Button.MouseButton1Click:Connect(Callback)
end

for _, Tree in ipairs(Trees) do
    AddButton(Tree, function()
        Selected.Text = "Выбрано: " .. Tree
        print("Выбрано дерево: " .. Tree)
    end)
end

-- Кнопка закрытия
local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 35, 0, 35)
Close.Position = UDim2.new(1, -40, 0, 5)
Close.Text = "X"
Close.TextSize = 18
Close.Parent = Main

Close.MouseButton1Click:Connect(function()
    Gui:Destroy()
end)

print("LUMBER HUB загружен!")
