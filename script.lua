-- NEF31 HUB - Key Protected Edition (Key: amyala31)

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer

-- State Değişkenleri
local Combat = false
local AutoAttack = false
local AutoParry = false
local JumpActive = false
local jumpMultiplier = 4
local FlingActive = false
local defaultJumpPower = 50

--------------------------------------------------
-- 1. ŞİFRE (KEY) GİRİŞ EKRANI
--------------------------------------------------

local keyGui = Instance.new("ScreenGui")
keyGui.Name = "nef31_KeySystem"
keyGui.ResetOnSpawn = false
keyGui.Parent = CoreGui

local keyFrame = Instance.new("Frame")
keyFrame.Name = "KeyFrame"
keyFrame.Parent = keyGui
keyFrame.Size = UDim2.new(0, 260, 0, 150)
keyFrame.Position = UDim2.new(0.5, -130, 0.5, -75)
keyFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
keyFrame.BorderSizePixel = 0

local keyCorner = Instance.new("UICorner")
keyCorner.CornerRadius = UDim.new(0, 10)
keyCorner.Parent = keyFrame

local keyStroke = Instance.new("UIStroke")
keyStroke.Color = Color3.fromRGB(212, 175, 55)
keyStroke.Thickness = 2
keyStroke.Parent = keyFrame

local keyTitle = Instance.new("TextLabel")
keyTitle.Parent = keyFrame
keyTitle.Size = UDim2.new(1, 0, 0, 35)
keyTitle.Position = UDim2.new(0, 0, 0, 5)
keyTitle.BackgroundTransparency = 1
keyTitle.Text = "nef31 - Key System"
keyTitle.TextColor3 = Color3.fromRGB(212, 175, 55)
keyTitle.Font = Enum.Font.GothamBold
keyTitle.TextSize = 16

local textBox = Instance.new("TextBox")
textBox.Parent = keyFrame
textBox.Size = UDim2.new(1, -30, 0, 35)
textBox.Position = UDim2.new(0, 15, 0, 45)
textBox.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
textBox.PlaceholderText = "Şifreyi giriniz..."
textBox.Text = ""
textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
textBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 120)
textBox.Font = Enum.Font.GothamMedium
textBox.TextSize = 13
textBox.ClearTextOnFocus = false

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 6)
boxCorner.Parent = textBox

local boxStroke = Instance.new("UIStroke")
boxStroke.Color = Color3.fromRGB(212, 175, 55)
boxStroke.Thickness = 1
boxStroke.Parent = textBox

local loginBtn = Instance.new("TextButton")
loginBtn.Parent = keyFrame
loginBtn.Size = UDim2.new(1, -30, 0, 35)
loginBtn.Position = UDim2.new(0, 15, 0, 95)
loginBtn.BackgroundColor3 = Color3.fromRGB(212, 175, 55)
loginBtn.Text = "GİRİŞ YAP"
loginBtn.TextColor3 = Color3.fromRGB(15, 15, 15)
loginBtn.Font = Enum.Font.GothamBold
loginBtn.TextSize = 13
loginBtn.AutoButtonColor = false

local loginCorner = Instance.new("UICorner")
loginCorner.CornerRadius = UDim.new(0, 6)
loginCorner.Parent = loginBtn

--------------------------------------------------
-- 2. ANA MENÜ TASARIMI (Başlangıçta Gizli)
--------------------------------------------------

local gui = Instance.new("ScreenGui")
gui.Name = "nef31_Hub"
gui.ResetOnSpawn = false
gui.Parent = CoreGui
gui.Enabled = false

local main = Instance.new("Frame")
main.Name = "MainFrame"
main.Parent = gui
main.Size = UDim2.new(0, 240, 0, 360)
main.Position = UDim2.new(0.5, -120, 0.5, -180)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
main.BorderSizePixel = 0

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 10)
mainCorner.Parent = main

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(212, 175, 55)
mainStroke.Thickness = 2
mainStroke.Parent = main

local title = Instance.new("TextLabel")
title.Parent = main
title.Size = UDim2.new(1, 0, 0, 35)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundTransparency = 1
title.Text = "nef31"
title.TextColor3 = Color3.fromRGB(212, 175, 55)
title.Font = Enum.Font.GothamBold
title.TextSize = 18

-- Sürüklenebilirlik
local dragging, dragStart, startPos

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local function createButton(name, positionY, defaultText)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Parent = main
    btn.Size = UDim2.new(1, -30, 0, 30)
    btn.Position = UDim2.new(0, 15, 0, positionY)
    btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    btn.Text = defaultText
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamMedium
    btn.TextSize = 12
    btn.AutoButtonColor = false

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn
    
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(212, 175, 55)
    stroke.Thickness = 1
    stroke.Parent = btn
    
    return btn
end

local function createTextBox(name, positionY, placeholder)
    local box = Instance.new("TextBox")
    box.Name = name
    box.Parent = main
    box.Size = UDim2.new(1, -30, 0, 26)
    box.Position = UDim2.new(0, 15, 0, positionY)
    box.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    box.PlaceholderText = placeholder
    box.Text = ""
    box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.PlaceholderColor3 = Color3.fromRGB(100, 100, 100)
    box.Font = Enum.Font.GothamMedium
    box.TextSize = 11
    box.ClearTextOnFocus = false

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = box
    
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(100, 100, 100)
    stroke.Thickness = 1
    stroke.Parent = box
    
    return box
end

local attackBtn  = createButton("AttackButton", 38, "Auto Attack : OFF")
local attackBox  = createTextBox("AttackBox", 71, "Attack Remote Adı (örn: AttackEvent)")

local parryBtn   = createButton("ParryButton", 102, "Auto Parry : OFF")
local parryBox   = createTextBox("ParryBox", 135, "Parry Remote Adı (örn: ParryEvent)")

local jumpBtn    = createButton("JumpButton", 166, "Jump Boost : OFF")
local jumpBox    = createTextBox("JumpBox", 199, "Çarpan Gir (1 - 20): Örn 4")

local flingBtn   = createButton("FlingButton", 230, "Fling Aura : OFF")
local tpMenuBtn  = createButton("TpMenuButton", 264, "Teleport Menu")

local statusLabel = Instance.new("TextLabel")
statusLabel.Parent = main
statusLabel.Size = UDim2.new(1, -30, 0, 25)
statusLabel.Position = UDim2.new(0, 15, 0, 315)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Toggle [T]: Combat OFF"
statusLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 11

--------------------------------------------------
-- 3. TELEPORT PENCERE
--------------------------------------------------

local tpFrame = Instance.new("Frame")
tpFrame.Name = "TeleportFrame"
tpFrame.Parent = gui
tpFrame.Size = UDim2.new(0, 220, 0, 360)
tpFrame.Position = UDim2.new(0.5, 130, 0.5, -180)
tpFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
tpFrame.BorderSizePixel = 0
tpFrame.Visible = false

local tpCorner = Instance.new("UICorner")
tpCorner.CornerRadius = UDim.new(0, 10)
tpCorner.Parent = tpFrame

local tpStroke = Instance.new("UIStroke")
tpStroke.Color = Color3.fromRGB(212, 175, 55)
tpStroke.Thickness = 2
tpStroke.Parent = tpFrame

local tpTitle = Instance.new("TextLabel")
tpTitle.Parent = tpFrame
tpTitle.Size = UDim2.new(1, 0, 0, 35)
tpTitle.Position = UDim2.new(0, 0, 0, 0)
tpTitle.BackgroundTransparency = 1
tpTitle.Text = "Player Teleport"
tpTitle.TextColor3 = Color3.fromRGB(212, 175, 55)
tpTitle.Font = Enum.Font.GothamBold
tpTitle.TextSize = 16

local scrollList = Instance.new("ScrollingFrame")
scrollList.Parent = tpFrame
scrollList.Size = UDim2.new(1, -20, 1, -50)
scrollList.Position = UDim2.new(0, 10, 0, 40)
scrollList.BackgroundTransparency = 1
scrollList.BorderSizePixel = 0
scrollList.CanvasSize = UDim2.new(0, 0, 0, 0)
scrollList.ScrollBarThickness = 4

local uiListLayout = Instance.new("UIListLayout")
uiListLayout.Parent = scrollList
uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout.Padding = UDim.new(0, 6)

local function refreshPlayerList()
    for _, child in ipairs(scrollList:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
    
    local count = 0
    for _, targetPlayer in ipairs(Players:GetPlayers()) do
        if targetPlayer ~= player then
            count = count + 1
            local pBtn = Instance.new("TextButton")
            pBtn.Parent = scrollList
            pBtn.Size = UDim2.new(1, -5, 0, 30)
            pBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
            pBtn.Text = targetPlayer.Name
            pBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            pBtn.Font = Enum.Font.GothamMedium
            pBtn.TextSize = 12
            pBtn.AutoButtonColor = false
            
            local pCorner = Instance.new("UICorner")
            pCorner.CornerRadius = UDim.new(0, 6)
            pCorner.Parent = pBtn
            
            local pStroke = Instance.new("UIStroke")
            pStroke.Color = Color3.fromRGB(212, 175, 55)
            pStroke.Thickness = 1
            pStroke.Parent = pBtn
            
            pBtn.MouseButton1Click:Connect(function()
                local myChar = player.Character
                local targetChar = targetPlayer.Character
                if myChar and myChar:FindFirstChild("HumanoidRootPart") and targetChar and targetChar:FindFirstChild("HumanoidRootPart") then
                    myChar.HumanoidRootPart.CFrame = targetChar.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
                end
            end)
        end
    end
    scrollList.CanvasSize = UDim2.new(0, 0, 0, count * 36)
end

tpMenuBtn.MouseButton1Click:Connect(function()
    tpFrame.Visible = not tpFrame.Visible
    if tpFrame.Visible then
        refreshPlayerList()
    end
end)

--------------------------------------------------
-- 4. ŞİFRE KONTROL MANTIĞI
--------------------------------------------------

loginBtn.MouseButton1Click:Connect(function()
    if textBox.Text == "amyala31" then
        keyGui:Destroy()
        gui.Enabled = true
    else
        textBox.Text = ""
        textBox.PlaceholderText = "Hatalı Şifre!"
    end
end)

--------------------------------------------------
-- 5. BUTON ETKİLEŞİMLERİ VE DÖNGÜLER
--------------------------------------------------

local function toggleStyle(btn, state, text)
    if state then
        btn.Text = text .. " : ON"
        btn.BackgroundColor3 = Color3.fromRGB(212, 175, 55)
        btn.TextColor3 = Color3.fromRGB(15, 15, 15)
    else
        btn.Text = text .. " : OFF"
        btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    end
end

attackBtn.MouseButton1Click:Connect(function()
    AutoAttack = not AutoAttack
    toggleStyle(attackBtn, AutoAttack, "Jump Boost") -- Düzeltildi
end)

parryBtn.MouseButton1Click:Connect(function()
    AutoParry = not AutoParry
    toggleStyle(parryBtn, AutoParry, "Auto Parry")
end)

jumpBtn.MouseButton1Click:Connect(function()
    JumpActive = not JumpActive
    toggleStyle(jumpBtn, JumpActive, "Jump Boost")
    
    local val = tonumber(jumpBox.Text)
    if val then
        val = math.clamp(val, 1, 20)
        jumpMultiplier = val
    else
        jumpMultiplier = 4
    end

    local char = player.Character
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.UseJumpPower = true
        humanoid.JumpPower = JumpActive and (defaultJumpPower * jumpMultiplier) or defaultJumpPower
    end
end)

flingBtn.MouseButton1Click:Connect(function()
    FlingActive = not FlingActive
    toggleStyle(flingBtn, FlingActive, "Fling Aura")
end)

UIS.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.T then
        Combat = not Combat
        if Combat then
            statusLabel.Text = "Toggle [T]: Combat ON"
            statusLabel.TextColor3 = Color3.fromRGB(212, 175, 55)
        else
            statusLabel.Text = "Toggle [T]: Combat OFF"
            statusLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
        end
    end
end)

RunService.Heartbeat:Connect(function()
    if not gui.Enabled then return end

    if Combat then
        if AutoAttack and attackBox.Text ~= "" then
            local remote = ReplicatedStorage:FindFirstChild(attackBox.Text, true)
            if remote and remote:IsA("RemoteEvent") then
                pcall(function() remote:FireServer() end)
            end
        end
        if AutoParry and parryBox.Text ~= "" then
            local remote = ReplicatedStorage:FindFirstChild(parryBox.Text, true)
            if remote and remote:IsA("RemoteEvent") then
                pcall(function() remote:FireServer() end)
            end
        end
    end

    -- Fling: Sadece 1 metre yukarı hafifçe itme (Bug yapmaz)
    if FlingActive then
        local char = player.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            local hrp = char.HumanoidRootPart
            for _, otherPlayer in ipairs(Players:GetPlayers()) do
                if otherPlayer ~= player and otherPlayer.Character and otherPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    local targetHrp = otherPlayer.Character.HumanoidRootPart
                    if (hrp.Position - targetHrp.Position).Magnitude < 6 then
                        pcall(function()
                            targetHrp.CFrame = targetHrp.CFrame + Vector3.new(0, 1, 0)
                            targetHrp.Velocity = Vector3.new(0, 50, 0)
                        end)
                    end
                end
            end
        end
    end
end)

player.CharacterAdded:Connect(function(newChar)
    task.wait(0.5)
    local humanoid = newChar:FindFirstChildOfClass("Humanoid")
    if humanoid and JumpActive then
        humanoid.UseJumpPower = true
        humanoid.JumpPower = defaultJumpPower * jumpMultiplier
    end
end)
