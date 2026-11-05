local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Position = UDim2.new(0.1, 0, 0.1, 0)
MainFrame.Size = UDim2.new(0, 250, 0, 350)
MainFrame.Active = true
MainFrame.Draggable = true

local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Title.Text = "MM2 Script Menu"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSansBold

local flying = false
local noclip = false
local flySpeed = 50
local bodyVelocity
local bodyGyro

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.F then -- Кнопка F для Fly
        flying = not flying
        local char = LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if flying and hrp then
            bodyVelocity = Instance.new("BodyVelocity", hrp)
            bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            bodyVelocity.Velocity = Vector3.new(0,0,0)
            bodyGyro = Instance.new("BodyGyro", hrp)
            bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            bodyGyro.P = 9e4
        else
            if bodyVelocity then bodyVelocity:Destroy() end
            if bodyGyro then bodyGyro:Destroy() end
        end
    elseif input.KeyCode == Enum.KeyCode.N then -- Кнопка N для Noclip
        noclip = not noclip
    end
end)

RunService.RenderStepped:Connect(function()
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local humanoid = char:FindFirstChild("Humanoid")
    
    if noclip and char then
        for _, v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") and v.CanCollide then
                v.CanCollide = false
            end
        end
    end

    if flying and hrp and bodyVelocity and bodyGyro then
        local camera = workspace.CurrentCamera
        local moveDirection = camera.CFrame.LookVector * (UserInputService:IsKeyDown(Enum.KeyCode.W) and 1 or 0) + camera.CFrame.LookVector * (UserInputService:IsKeyDown(Enum.KeyCode.S) and -1 or 0) + camera.CFrame.RightVector * (UserInputService:IsKeyDown(Enum.KeyCode.D) and 1 or 0) + camera.CFrame.RightVector * (UserInputService:IsKeyDown(Enum.KeyCode.A) and -1 or 0)
        
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDirection = moveDirection + Vector3.new(0, 1, 0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveDirection = moveDirection - Vector3.new(0, 1, 0) end

        bodyVelocity.Velocity = moveDirection * flySpeed
        bodyGyro.CFrame = camera.CFrame
    end
end)

local function GetPlayer(Name)
    Name = Name:lower()
    for _, x in next, Players:GetPlayers() do
        if x ~= LocalPlayer then
            if x.Name:lower():match("^" .. Name) or x.DisplayName:lower():match("^" .. Name) then
                return x
            end
        end
    end
    return nil
end

local function CreateButton(text, yPos, callback, color)
    local btn = Instance.new("TextButton")
    btn.Parent = MainFrame
    btn.BackgroundColor3 = color or Color3.fromRGB(70, 70, 70)
    btn.Position = UDim2.new(0.1, 0, 0, yPos)
    btn.Size = UDim2.new(0.8, 0, 0, 35)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.SourceSans
    btn.MouseButton1Click:Connect(callback)
    return btn
end

local flingBox = Instance.new("TextBox")
flingBox.Parent = MainFrame
flingBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
flingBox.Position = UDim2.new(0.1, 0, 0, 40)
flingBox.Size = UDim2.new(0.8, 0, 0, 30)
flingBox.PlaceholderText = "Имя для Fling"

CreateButton("FLING!", 75, function()
    local targetPlayer = GetPlayer(flingBox.Text)
    if not targetPlayer or not targetPlayer.Character then return end
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local targetChar = targetPlayer.Character
    local targetRoot = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
    if root and targetRoot then
        root.CFrame = targetRoot.CFrame * CFrame.new(0, 0, 0)
        root.Velocity = Vector3.new(9e7, 9e7, 9e7)
        root.RotVelocity = Vector3.new(9e7, 9e7, 9e7)
    end
end, Color3.fromRGB(200, 50, 50))

CreateButton("Get Murder (Knife)", 120, function()
    local knife = nil
    for _, v in pairs(workspace:GetChildren()) do
        if v.Name:lower():find("knife") and v:IsA("Tool") then knife = v break end
    end
    if knife then
        local char = LocalPlayer.Character
        if char then knife.Parent = char end
    else
        print("Knife not found in workspace.")
    end
end, Color3.fromRGB(150, 0, 150))

CreateButton("Get Sheriff (Gun)", 165, function()
    local gun = nil
    for _, v in pairs(workspace:GetChildren()) do
        if v.Name:lower():find("gun") and v:IsA("Tool") then gun = v break end
    end
    if gun then
        local char = LocalPlayer.Character
        if char then gun.Parent = char end
    else
        print("Gun not found in workspace.")
    end
end, Color3.fromRGB(0, 100, 200))

CreateButton("Toggle Fly (F)", 210, function() 
    flying = not flying 
    if not flying and bodyVelocity then bodyVelocity:Destroy() end
end)
CreateButton("Toggle Noclip (N)", 255, function() noclip = not noclip end)
