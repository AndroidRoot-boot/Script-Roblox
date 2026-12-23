-- RIVALS HUB | Telegram-inspired mobile UI
-- Safe UI build: visual toggles only; no aimbot, exploit flight, auto-farming,
-- account-level editing, remote calls, or map modification.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local old = PlayerGui:FindFirstChild("RivalsHub")
if old then old:Destroy() end

local C = {
    bg = Color3.fromRGB(23, 33, 43),
    panel = Color3.fromRGB(32, 46, 58),
    panel2 = Color3.fromRGB(39, 55, 68),
    blue = Color3.fromRGB(42, 171, 238),
    blueDark = Color3.fromRGB(31, 135, 195),
    text = Color3.fromRGB(238, 246, 250),
    muted = Color3.fromRGB(145, 169, 186),
    green = Color3.fromRGB(67, 181, 129),
    red = Color3.fromRGB(225, 85, 85)
}

local gui = Instance.new("ScreenGui")
gui.Name = "RivalsHub"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = PlayerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(310, 490)
main.Position = UDim2.new(0.5, -155, 0.5, -245)
main.BackgroundColor3 = C.bg
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(48, 69, 84)
stroke.Thickness = 1
stroke.Parent = main

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 54)
header.BackgroundColor3 = C.panel
header.BorderSizePixel = 0
header.Parent = main
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 14)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(15, 5)
title.Size = UDim2.new(1, -95, 0, 25)
title.Font = Enum.Font.GothamBold
title.Text = "RIVALS HUB"
title.TextColor3 = C.text
title.TextSize = 17
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local subtitle = Instance.new("TextLabel")
subtitle.BackgroundTransparency = 1
subtitle.Position = UDim2.fromOffset(15, 29)
subtitle.Size = UDim2.new(1, -95, 0, 17)
subtitle.Font = Enum.Font.Gotham
subtitle.Text = "Delta UI • Telegram style"
subtitle.TextColor3 = C.muted
subtitle.TextSize = 10
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(32, 32)
close.Position = UDim2.new(1, -42, 0, 11)
close.BackgroundColor3 = C.panel2
close.Text = "×"
close.TextColor3 = C.text
close.TextSize = 23
close.Font = Enum.Font.Gotham
close.Parent = header
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 9)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

-- Drag the window with touch or mouse.
local dragging, dragInput, dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input == dragInput or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local body = Instance.new("ScrollingFrame")
body.Position = UDim2.fromOffset(10, 64)
body.Size = UDim2.new(1, -20, 1, -74)
body.BackgroundTransparency = 1
body.BorderSizePixel = 0
body.ScrollBarThickness = 3
body.ScrollBarImageColor3 = C.blue
body.CanvasSize = UDim2.new(0, 0, 0, 0)
body.AutomaticCanvasSize = Enum.AutomaticSize.Y
body.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = body

local function section(name)
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(1, -4, 0, 22)
    label.Font = Enum.Font.GothamBold
    label.Text = name
    label.TextColor3 = C.blue
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = body
    return label
end

local function card(height)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, -4, 0, height)
    f.BackgroundColor3 = C.panel
    f.BorderSizePixel = 0
    f.Parent = body
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 10)
    return f
end

local function label(parent, text, y, height, size, color)
    local l = Instance.new("TextLabel")
    l.BackgroundTransparency = 1
    l.Position = UDim2.fromOffset(12, y)
    l.Size = UDim2.new(1, -24, 0, height)
    l.Font = Enum.Font.Gotham
    l.Text = text
    l.TextColor3 = color or C.text
    l.TextSize = size or 13
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

local function button(parent, text, x, y, w, callback, color)
    local b = Instance.new("TextButton")
    b.Position = UDim2.new(x, 0, 0, y)
    b.Size = UDim2.new(w, -6, 0, 34)
    b.BackgroundColor3 = color or C.blue
    b.BorderSizePixel = 0
    b.Font = Enum.Font.GothamBold
    b.Text = text
    b.TextColor3 = Color3.new(1, 1, 1)
    b.TextSize = 12
    b.Parent = parent
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    b.MouseButton1Click:Connect(callback)
    return b
end

local function statusCard(name, initial)
    local f = card(54)
    label(f, name, 5, 20, 13)
    local state = label(f, initial, 27, 17, 10, C.muted)
    return f, state
end

section("🎯 AIMBOT")
local _, aimState = statusCard("Aimbot", "Демонстрационный переключатель: OFF")
local aimOn = false
local aimButton
 aimButton = button(body, "Aimbot: OFF  •  нажми для переключения", 0, 0, 1, function()
    aimOn = not aimOn
    aimState.Text = "Статус интерфейса: " .. (aimOn and "ON" or "OFF") .. " (без наведения)"
    aimButton.Text = "Aimbot: " .. (aimOn and "ON" or "OFF")
end, C.blueDark)
aimButton.Size = UDim2.new(1, -4, 0, 34)

section("🪽 FLY")
local _, flyState = statusCard("Fly", "Демонстрационный переключатель: OFF")
local flyRow = card(42)
local flyOn, flyOff
flyOn = button(flyRow, "ON", 0.03, 4, 0.46, function()
    flyState.Text = "Статус интерфейса: ON (полёт не активируется)"
end)
flyOff = button(flyRow, "OFF", 0.52, 4, 0.45, function()
    flyState.Text = "Статус интерфейса: OFF"
end, C.blueDark)

section("⭐ LEVEL")
local levelCard = card(104)
label(levelCard, "Level Number", 7, 18, 12, C.muted)
local levelBox = Instance.new("TextBox")
levelBox.Position = UDim2.fromOffset(12, 29)
levelBox.Size = UDim2.new(1, -24, 0, 30)
levelBox.BackgroundColor3 = C.panel2
levelBox.BorderSizePixel = 0
levelBox.PlaceholderText = "Введи число уровня"
levelBox.Text = ""
levelBox.TextColor3 = C.text
levelBox.PlaceholderColor3 = C.muted
levelBox.Font = Enum.Font.Gotham
levelBox.TextSize = 13
levelBox.ClearTextOnFocus = false
levelBox.Parent = levelCard
Instance.new("UICorner", levelBox).CornerRadius = UDim.new(0, 7)
local currentLevel = label(levelCard, "Current Level: —", 65, 20, 11, C.blue)
button(levelCard, "Set Level", 0.64, 64, 0.32, function()
    local n = tonumber(levelBox.Text)
    if n and n >= 0 and n % 1 == 0 then
        currentLevel.Text = "Current Level: " .. tostring(n) .. " (только в меню)"
    else
        currentLevel.Text = "Введи целое число ≥ 0"
    end
end)

section("🔥 AUTO FARM STREAK")
local farmCard = card(78)
local farmState = label(farmCard, "Статус: остановлено (демо)", 5, 18, 11, C.muted)
button(farmCard, "Start Farm Streak", 0.03, 34, 0.46, function()
    farmState.Text = "Статус: демонстрация — фарм не запускается"
end)
button(farmCard, "Stop Farm Streak", 0.52, 34, 0.45, function()
    farmState.Text = "Статус: остановлено"
end, C.blueDark)

section("ℹ️ INFO")
local infoCard = card(40)
label(infoCard, "None", 8, 22, 12, C.muted)

section("🔫 ОРУЖИЕ")
local weaponsCard = card(104)
local search = Instance.new("TextBox")
search.Position = UDim2.fromOffset(12, 8)
search.Size = UDim2.new(1, -24, 0, 30)
search.BackgroundColor3 = C.panel2
search.BorderSizePixel = 0
search.PlaceholderText = "Поиск оружия в инвентаре..."
search.Text = ""
search.TextColor3 = C.text
search.PlaceholderColor3 = C.muted
search.Font = Enum.Font.Gotham
search.TextSize = 12
search.ClearTextOnFocus = false
search.Parent = weaponsCard
Instance.new("UICorner", search).CornerRadius = UDim.new(0, 7)
local results = label(weaponsCard, "Результаты появятся здесь", 45, 48, 10, C.muted)
button(weaponsCard, "Найти", 0.64, 69, 0.32, function()
    local q = string.lower(search.Text)
    local found = {}
    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
    if backpack and q ~= "" then
        for _, item in ipairs(backpack:GetChildren()) do
            if item:IsA("Tool") and string.find(string.lower(item.Name), q, 1, true) then
                table.insert(found, item.Name)
            end
        end
    end
    results.Text = #found > 0 and table.concat(found, ", ") or "Совпадений нет в локальном инвентаре"
end)

section("🗺️ EDIT MAP")
local mapCard = card(54)
label(mapCard, "Tool", 6, 18, 12)
button(mapCard, "Проверить инструменты", 0.42, 9, 0.54, function()
    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
    local count = 0
    if backpack then
        for _, item in ipairs(backpack:GetChildren()) do
            if item:IsA("Tool") then count += 1 end
        end
    end
    label(mapCard, "Инструментов в инвентаре: " .. count, 31, 17, 10, C.muted)
end, C.blueDark)

label(body, "RIVALS HUB • UI preview build", 0, 22, 9, C.muted)
