local Players = game:GetService("Players")
local Player = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local TextBox = Instance.new("TextBox")
local FlingButton = Instance.new("TextButton")

ScreenGui.Parent = Player:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(33, 33, 33)
Frame.Position = UDim2.new(0.5, -100, 0.5, -50)
Frame.Size = UDim2.new(0, 200, 0, 100)
Frame.Active = true
Frame.Draggable = true

TextBox.Parent = Frame
TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TextBox.Position = UDim2.new(0.1, 0, 0.2, 0)
TextBox.Size = UDim2.new(0.8, 0, 0.2, 0)
TextBox.PlaceholderText = "Введите имя игрока"
TextBox.Text = ""

FlingButton.Parent = Frame
FlingButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
FlingButton.Position = UDim2.new(0.1, 0, 0.5, 0)
FlingButton.Size = UDim2.new(0.8, 0, 0.4, 0)
FlingButton.Text = "FLING!"
FlingButton.TextColor3 = Color3.fromRGB(255, 255, 255)

local function GetPlayer(Name)
    Name = Name:lower()
    for _, x in next, Players:GetPlayers() do
        if x ~= Player then
            if x.Name:lower():match("^" .. Name) or x.DisplayName:lower():match("^" .. Name) then
                return x
            end
        end
    end
    return nil
end

FlingButton.MouseButton1Click:Connect(function()
    local targetName = TextBox.Text
    local targetPlayer = GetPlayer(targetName)
    if not targetPlayer or not targetPlayer.Character then
        return
    end

    local char = Player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local targetChar = targetPlayer.Character
    local targetRoot = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
    
    if root and targetRoot then
        -- Перемещение к цели и создание высокоскоростного вращения для инициации столкновения
        root.CFrame = targetRoot.CFrame * CFrame.new(0, 0, 0)
        root.Velocity = Vector3.new(9e7, 9e7, 9e7)
        root.RotVelocity = Vector3.new(9e7, 9e7, 9e7)
    end
end)
