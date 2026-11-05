task.wait(1)

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local playerGui = LocalPlayer:WaitForChild("PlayerGui")
local mainFrame = nil

for _, gui in pairs(playerGui:GetChildren()) do
    if gui:IsA("ScreenGui") then
        local frame = gui:FindFirstChild("MainFrame")
        if frame then mainFrame = frame break end
    end
end

if mainFrame then
    local function CreateExtraButton(text, yPos, callback)
        local btn = Instance.new("TextButton")
        btn.Parent = mainFrame
        btn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        btn.Position = UDim2.new(0.1, 0, 0, yPos)
        btn.Size = UDim2.new(0.8, 0, 0, 30)
        btn.Text = text
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Font = Enum.Font.SourceSans
        btn.MouseButton1Click:Connect(callback)
        return btn
    end

    mainFrame.Size = UDim2.new(0, 250, 0, 450)

    CreateExtraButton("BANG (Mute Sounds)", 300, function()
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("Sound") then
                v.Volume = 0
                v.Playing = false
            end
        end
        game:GetService("SoundService").RespectFilteringEnabled = false
    end)

    CreateExtraButton("Open Explorer (Dex)", 340, function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/peyton2465/Dex/master/out.lua"))()
    end)

    CreateExtraButton("Open Command Console", 380, function()
        local consoleGui = Instance.new("ScreenGui")
        consoleGui.Parent = playerGui
        consoleGui.ResetOnSpawn = false
        
        local consoleFrame = Instance.new("Frame")
        consoleFrame.Parent = consoleGui
        consoleFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        consoleFrame.Position = UDim2.new(0.5, -150, 0.5, -50)
        consoleFrame.Size = UDim2.new(0, 300, 0, 100)
        consoleFrame.Active = true
        consoleFrame.Draggable = true
        
        local textBox = Instance.new("TextBox")
        textBox.Parent = consoleFrame
        textBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        textBox.Position = UDim2.new(0.05, 0, 0.2, 0)
        textBox.Size = UDim2.new(0.9, 0, 0.3, 0)
        textBox.PlaceholderText = "speed 50 or tp name"
        
        local runBtn = Instance.new("TextButton")
        runBtn.Parent = consoleFrame
        runBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
        runBtn.Position = UDim2.new(0.2, 0, 0.6, 0)
        runBtn.Size = UDim2.new(0.6, 0, 0.25, 0)
        runBtn.Text = "RUN COMMAND"
        runBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        
        runBtn.MouseButton1Click:Connect(function()
            local cmd = textBox.Text:lower()
            local char = LocalPlayer.Character
            
            if cmd:match("speed") then
                local speed = tonumber(cmd:match("%d+")) or 16
                if char and char:FindFirstChild("Humanoid") then
                    char.Humanoid.WalkSpeed = speed
                end
            elseif cmd:match("tp") then
                local targetName = cmd:match("tp%s+(.+)")
                for _, p in pairs(Players:GetPlayers()) do
                    if p.Name:lower():find(targetName) and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                        if char and char:FindFirstChild("HumanoidRootPart") then
                            char.HumanoidRootPart.CFrame = p.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                        end
                    end
                end
            end
        end)
    end)
end
