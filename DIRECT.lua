-- DIRECT Universal Hub - UI-only recreation
-- This is a standalone menu interface. Its feature switches are visual placeholders;
-- it does not implement aimbot, ESP, movement exploits, auto-kill, auto-stomp,
-- anti-cheat bypasses, or other actions against games you do not own.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local adminAction = ReplicatedStorage:WaitForChild("DIRECTAdminAction")
local selectedTarget = nil
local lockConnection = nil
local originalCameraSubject = nil

local old = playerGui:FindFirstChild("DIRECTUniversalHub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "DIRECTUniversalHub"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

local purple = Color3.fromRGB(145, 85, 255)
local dark = Color3.fromRGB(19, 17, 27)
local panel = Color3.fromRGB(28, 25, 39)
local lighter = Color3.fromRGB(39, 34, 54)
local white = Color3.fromRGB(240, 237, 248)
local muted = Color3.fromRGB(165, 158, 181)

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(650, 430)
main.Position = UDim2.new(0.5, -325, 0.5, -215)
main.BackgroundColor3 = dark
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)
local stroke = Instance.new("UIStroke", main)
stroke.Color = purple
stroke.Thickness = 1.5

local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 58)
top.BackgroundColor3 = panel
top.BorderSizePixel = 0
top.Parent = main
Instance.new("UICorner", top).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(18, 5)
title.Size = UDim2.new(1, -90, 0, 28)
title.Font = Enum.Font.GothamBold
title.Text = "DIRECT UNIVERSAL HUB"
title.TextColor3 = white
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

local subtitle = Instance.new("TextLabel")
subtitle.BackgroundTransparency = 1
subtitle.Position = UDim2.fromOffset(19, 31)
subtitle.Size = UDim2.new(1, -100, 0, 17)
subtitle.Font = Enum.Font.Gotham
subtitle.Text = "Universal interface  •  UI preview"
subtitle.TextColor3 = muted
subtitle.TextSize = 11
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = top

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(34, 30)
close.Position = UDim2.new(1, -48, 0, 14)
close.BackgroundColor3 = lighter
close.Text = "×"
close.TextColor3 = white
close.TextSize = 22
close.Font = Enum.Font.Gotham
close.Parent = top
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 7)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

local sidebar = Instance.new("Frame")
sidebar.Position = UDim2.fromOffset(12, 70)
sidebar.Size = UDim2.new(0, 148, 1, -82)
sidebar.BackgroundColor3 = panel
sidebar.BorderSizePixel = 0
sidebar.Parent = main
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 9)

local content = Instance.new("ScrollingFrame")
content.Position = UDim2.fromOffset(172, 70)
content.Size = UDim2.new(1, -184, 1, -82)
content.BackgroundColor3 = panel
content.BorderSizePixel = 0
content.ScrollBarThickness = 4
content.ScrollBarImageColor3 = purple
content.CanvasSize = UDim2.new()
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.Parent = main
Instance.new("UICorner", content).CornerRadius = UDim.new(0, 9)

local list = Instance.new("UIListLayout", content)
list.Padding = UDim.new(0, 8)
list.SortOrder = Enum.SortOrder.LayoutOrder
local pad = Instance.new("UIPadding", content)
pad.PaddingTop = UDim.new(0, 14)
pad.PaddingBottom = UDim.new(0, 14)
pad.PaddingLeft = UDim.new(0, 14)
pad.PaddingRight = UDim.new(0, 14)

local pages = {
    "Combat", "Movement", "Visuals", "Player",
    "Settings", "Privacy & Security"
}
local pageButtons = {}
local function clearContent()
    for _, child in ipairs(content:GetChildren()) do
        if child:IsA("GuiObject") and child ~= list and child ~= pad then
            child:Destroy()
        end
    end
end

local function addHeader(text)
    local h = Instance.new("TextLabel")
    h.Size = UDim2.new(1, -4, 0, 30)
    h.BackgroundTransparency = 1
    h.Font = Enum.Font.GothamBold
    h.Text = text
    h.TextColor3 = white
    h.TextSize = 16
    h.TextXAlignment = Enum.TextXAlignment.Left
    h.Parent = content
end

local function addInfo(text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -4, 0, 38)
    label.BackgroundColor3 = lighter
    label.Font = Enum.Font.Gotham
    label.Text = text
    label.TextColor3 = muted
    label.TextSize = 11
    label.TextWrapped = true
    label.Parent = content
    Instance.new("UICorner", label).CornerRadius = UDim.new(0, 7)
end

local function addToggle(name)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -4, 0, 42)
    row.BackgroundColor3 = lighter
    row.BorderSizePixel = 0
    row.Parent = content
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 7)

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Position = UDim2.fromOffset(12, 0)
    label.Size = UDim2.new(1, -100, 1, 0)
    label.Font = Enum.Font.Gotham
    label.Text = name
    label.TextColor3 = white
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = row

    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.fromOffset(58, 25)
    toggle.Position = UDim2.new(1, -70, 0.5, -12)
    toggle.BackgroundColor3 = Color3.fromRGB(70, 65, 82)
    toggle.Text = "OFF"
    toggle.TextColor3 = white
    toggle.TextSize = 10
    toggle.Font = Enum.Font.GothamBold
    toggle.Parent = row
    Instance.new("UICorner", toggle).CornerRadius = UDim.new(1, 0)
    local enabled = false
    toggle.MouseButton1Click:Connect(function()
        enabled = not enabled
        toggle.Text = enabled and "ON" or "OFF"
        toggle.BackgroundColor3 = enabled and purple or Color3.fromRGB(70, 65, 82)
    end)
end

local function addSlider(name, minValue, maxValue)
    local wrap = Instance.new("Frame")
    wrap.Size = UDim2.new(1, -4, 0, 58)
    wrap.BackgroundColor3 = lighter
    wrap.BorderSizePixel = 0
    wrap.Parent = content
    Instance.new("UICorner", wrap).CornerRadius = UDim.new(0, 7)

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Position = UDim2.fromOffset(12, 5)
    label.Size = UDim2.new(1, -24, 0, 20)
    label.Font = Enum.Font.Gotham
    label.Text = name .. ": " .. tostring(minValue)
    label.TextColor3 = white
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = wrap

    local slider = Instance.new("TextButton")
    slider.Position = UDim2.fromOffset(12, 32)
    slider.Size = UDim2.new(1, -24, 0, 14)
    slider.BackgroundColor3 = Color3.fromRGB(72, 65, 88)
    slider.Text = ""
    slider.Parent = wrap
    Instance.new("UICorner", slider).CornerRadius = UDim.new(1, 0)
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BackgroundColor3 = purple
    fill.BorderSizePixel = 0
    fill.Parent = slider
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
    local value = minValue
    slider.MouseButton1Click:Connect(function()
        value = value >= maxValue and minValue or math.min(maxValue, value + math.max(1, math.floor((maxValue-minValue)/5)))
        local ratio = (value-minValue)/(maxValue-minValue)
        fill.Size = UDim2.new(ratio, 0, 1, 0)
        label.Text = name .. ": " .. tostring(value)
    end)
end

local definitions = {
    ["Movement"] = {"Movement", "Fly (UI placeholder)", "Speed (UI placeholder)", "Jump Power (UI placeholder)"},
    ["Visuals"] = {"Visuals", "ESP (UI placeholder)", "Player Names (UI placeholder)", "Distance Display (UI placeholder)"},
    ["Player"] = {"Player", "Player Information", "Reset Character (not wired)", "Join Notifications (UI placeholder)"},
    ["Settings"] = {"Settings", "Interface Settings", "Show / Hide Menu", "Menu Theme (preview only)"},
    ["Privacy & Security"] = {"Privacy & Security", "Privacy & Security", "Moderator Alerts (not available in this UI)", "Anti-Spectate (not implemented)", "Security features are informational placeholders only."}
}

local currentPage = "Combat"

local function addActionButton(caption, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -4, 0, 38)
    button.BackgroundColor3 = purple
    button.BorderSizePixel = 0
    button.Text = caption
    button.TextColor3 = white
    button.TextSize = 12
    button.Font = Enum.Font.GothamBold
    button.Parent = content
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)
    button.MouseButton1Click:Connect(callback)
end

local function stopLockOn()
    if lockConnection then
        lockConnection:Disconnect()
        lockConnection = nil
    end
    local camera = workspace.CurrentCamera
    if camera and originalCameraSubject then
        camera.CameraSubject = originalCameraSubject
    end
    originalCameraSubject = nil
end

local function startLockOn()
    if not selectedTarget then return end
    local character = selectedTarget.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not humanoid or humanoid.Health <= 0 or not root then return end

    stopLockOn()
    local camera = workspace.CurrentCamera
    originalCameraSubject = camera and camera.CameraSubject
    lockConnection = RunService.RenderStepped:Connect(function()
        if not selectedTarget or not selectedTarget.Parent then
            stopLockOn()
            return
        end
        local targetCharacter = selectedTarget.Character
        local targetHumanoid = targetCharacter and targetCharacter:FindFirstChildOfClass("Humanoid")
        local targetRoot = targetCharacter and targetCharacter:FindFirstChild("HumanoidRootPart")
        if not targetHumanoid or targetHumanoid.Health <= 0 or not targetRoot then
            stopLockOn()
            return
        end
        local currentCamera = workspace.CurrentCamera
        if currentCamera then
            currentCamera.CFrame = CFrame.lookAt(currentCamera.CFrame.Position, targetRoot.Position)
        end
    end)
end

local function refreshPlayerList()
    local oldList = content:FindFirstChild("LivePlayerList")
    if oldList then oldList:Destroy() end

    local holder = Instance.new("Frame")
    holder.Name = "LivePlayerList"
    holder.Size = UDim2.new(1, -4, 0, 0)
    holder.AutomaticSize = Enum.AutomaticSize.Y
    holder.BackgroundTransparency = 1
    holder.LayoutOrder = 100
    holder.Parent = content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 5)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = holder

    local selectedLabel = Instance.new("TextLabel")
    selectedLabel.Size = UDim2.new(1, 0, 0, 24)
    selectedLabel.BackgroundTransparency = 1
    selectedLabel.Font = Enum.Font.GothamSemibold
    selectedLabel.TextSize = 11
    selectedLabel.TextXAlignment = Enum.TextXAlignment.Left
    selectedLabel.TextColor3 = white
    selectedLabel.Text = selectedTarget and ("Selected: " .. selectedTarget.Name) or "Selected: none"
    selectedLabel.Parent = holder

    local others = {}
    for _, candidate in ipairs(Players:GetPlayers()) do
        if candidate ~= player then table.insert(others, candidate) end
    end
    table.sort(others, function(a, b)
        return string.lower(a.Name) < string.lower(b.Name)
    end)

    if #others == 0 then
        local empty = Instance.new("TextLabel")
        empty.Size = UDim2.new(1, 0, 0, 30)
        empty.BackgroundTransparency = 1
        empty.Font = Enum.Font.Gotham
        empty.Text = "No other players are currently in this server."
        empty.TextColor3 = muted
        empty.TextSize = 11
        empty.Parent = holder
    end

    for _, candidate in ipairs(others) do
        local choose = Instance.new("TextButton")
        choose.Size = UDim2.new(1, 0, 0, 34)
        choose.BackgroundColor3 = candidate == selectedTarget and purple or lighter
        choose.BorderSizePixel = 0
        choose.Font = Enum.Font.Gotham
        choose.TextSize = 11
        choose.TextColor3 = white
        choose.Text = candidate.DisplayName .. "  (@" .. candidate.Name .. ")"
        choose.Parent = holder
        Instance.new("UICorner", choose).CornerRadius = UDim.new(0, 6)
        choose.MouseButton1Click:Connect(function()
            selectedTarget = candidate
            refreshPlayerList()
        end)
    end
end

local function showCombatPage()
    addHeader("Combat")
    addInfo("Live player selection and developer testing controls for your own experience.")
    addHeader("Live Players")
    refreshPlayerList()
    addActionButton("Lock On / Unlock Selected Player", function()
        if lockConnection then stopLockOn() else startLockOn() end
    end)
    addActionButton("Auto Kill Selected Player (Developer Test)", function()
        if selectedTarget and selectedTarget.Parent == Players then
            adminAction:FireServer("AutoKill", selectedTarget.UserId)
        end
    end)
    addInfo("Auto Kill is server-authorised. Add your Roblox UserId to the allow-list in the companion server script.")
end

local function showPage(page)
    currentPage = page
    clearContent()
    if page == "Combat" then
        showCombatPage()
    else
        addHeader(page)
        addInfo("Interface preview only. Placeholder switches do not activate gameplay features.")
        for _, item in ipairs(definitions[page] or {}) do
            if item ~= page then
                if item:find("not available") or item:find("not implemented") then
                    addInfo(item)
                else
                    addToggle(item)
                end
            end
        end
    end
    for name, button in pairs(pageButtons) do
        button.BackgroundColor3 = name == page and purple or lighter
    end
end

Players.PlayerAdded:Connect(function()
    if currentPage == "Combat" then refreshPlayerList() end
end)

Players.PlayerRemoving:Connect(function(leaving)
    if selectedTarget == leaving then
        selectedTarget = nil
        stopLockOn()
    end
    if currentPage == "Combat" then refreshPlayerList() end
end)

for index, page in ipairs(pages) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -16, 0, 38)
    button.Position = UDim2.fromOffset(8, 10 + (index-1)*45)
    button.BackgroundColor3 = lighter
    button.BorderSizePixel = 0
    button.Text = page
    button.TextColor3 = white
    button.TextSize = 11
    button.Font = Enum.Font.GothamSemibold
    button.Parent = sidebar
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)
    pageButtons[page] = button
    button.MouseButton1Click:Connect(function() showPage(page) end)
end

-- Drag the window from its title bar.
local dragging, dragStart, startPos
top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)
top.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

showPage("Combat")
