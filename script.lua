print("VoidWar 99Nights Loaded")

local plr = game.Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

repeat task.wait() until plr:FindFirstChild("PlayerGui")

local settings = {
    bring = false,
    autotag = true,
    bringRange = 50,
    bringMethod = "Velocity",
    autoFlowers = false,
    autoGold = false,
    autoStun = false,
    autoCrockPot = false,
    autoCampfire = false,
    autoFill = false,
    fuelType = "Coal",
    startFuelHP = 50,
    scrapLogs = false,
    scrapGears = false,
    dayFarm = false,
    stronghold = false,
    teleport = false,
    teleportTarget = "Spawn",
    updateTime = 0.2,
    tagInterval = 3.0,
}

local gui = Instance.new("ScreenGui")
gui.Name = "VoidWarGUI"
gui.Parent = plr.PlayerGui
gui.ResetOnSpawn = false

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 500, 0, 550)
main.Position = UDim2.new(0.5, -250, 0.5, -275)
main.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
main.BackgroundTransparency = 0.05
main.BorderSizePixel = 0
main.Parent = gui

local title = Instance.new("Frame")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
title.BorderSizePixel = 0
title.Parent = main

local titleText = Instance.new("TextLabel")
titleText.Size = UDim2.new(1, -40, 1, 0)
titleText.Position = UDim2.new(0, 10, 0, 0)
titleText.BackgroundTransparency = 1
titleText.Text = "VOIDWAR 99NIGHTS"
titleText.TextColor3 = Color3.fromRGB(255, 80, 120)
titleText.TextSize = 16
titleText.Font = Enum.Font.GothamBold
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.Parent = title

local tabsFrame = Instance.new("Frame")
tabsFrame.Size = UDim2.new(1, 0, 0, 35)
tabsFrame.Position = UDim2.new(0, 0, 0, 35)
tabsFrame.BackgroundTransparency = 1
tabsFrame.Parent = main

local tabNames = {"MAIN", "AUTO", "CAMPFIRE", "FARM", "TELEPORT", "PERF"}
local tabs = {}
local currentTab = "MAIN"

local content = Instance.new("ScrollingFrame")
content.Size = UDim2.new(1, -20, 1, -90)
content.Position = UDim2.new(0, 10, 0, 75)
content.BackgroundTransparency = 1
content.CanvasSize = UDim2.new(0, 0, 0, 0)
content.ScrollBarThickness = 6
content.Parent = main

local layout = Instance.new("UIListLayout")
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Padding = UDim.new(0, 5)
layout.Parent = content

for i, name in ipairs(tabNames) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1/#tabNames, -2, 1, 0)
    btn.Position = UDim2.new((i-1)/#tabNames, 1, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    btn.Text = name
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextSize = 12
    btn.Parent = tabsFrame
    tabs[name] = btn
    btn.MouseButton1Click:Connect(function()
        currentTab = name
        for _, t in pairs(tabs) do t.BackgroundColor3 = Color3.fromRGB(35, 35, 45) end
        btn.BackgroundColor3 = Color3.fromRGB(55, 55, 70)
        refreshGUI()
    end)
end

local function makeBtn(text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.9, 0, 0, 30)
    b.Position = UDim2.new(0.05, 0, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(40,40,55)
    b.Text = text
    b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 12
    b.LayoutOrder = y
    b.Parent = content
    b.MouseButton1Click:Connect(callback)
    return b
end

local function makeSlider(label, minV, maxV, defaultV, y, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0.9, 0, 0, 50)
    frame.Position = UDim2.new(0.05, 0, 0, y)
    frame.BackgroundTransparency = 1
    frame.LayoutOrder = y
    frame.Parent = content
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 0, 20)
    lbl.BackgroundTransparency = 1
    lbl.Text = label .. ": " .. defaultV
    lbl.TextColor3 = Color3.fromRGB(200,200,200)
    lbl.TextSize = 12
    lbl.Parent = frame
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 25)
    btn.Position = UDim2.new(0, 0, 0, 20)
    btn.BackgroundColor3 = Color3.fromRGB(50,50,65)
    btn.Text = tostring(defaultV)
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Parent = frame
    local vals = {}
    for v = minV, maxV, (maxV-minV)/10 do vals[#vals+1] = math.floor(v) end
    local idx = 1
    for i,v in ipairs(vals) do if v >= defaultV then idx = i; break end end
    btn.MouseButton1Click:Connect(function()
        idx = idx % #vals + 1
        local val = vals[idx]
        btn.Text = tostring(val)
        lbl.Text = label .. ": " .. val
        callback(val)
    end)
    return btn
end

local function refreshGUI()
    for _,c in pairs(content:GetChildren()) do
        if c:IsA("TextButton") or c:IsA("Frame") then c:Destroy() end
    end
    local y = 0
    if currentTab == "MAIN" then
        makeBtn("BRING: " .. (settings.bring and "ON" or "OFF"), y, function()
            settings.bring = not settings.bring; refreshGUI()
        end)
        y = y + 1
        makeBtn("AUTO-TAG: " .. (settings.autotag and "ON" or "OFF"), y, function()
            settings.autotag = not settings.autotag; refreshGUI()
        end)
        y = y + 1
        makeBtn("BRING METHOD: " .. (settings.bringMethod == "Velocity" and "VEL" or "TELE"), y, function()
            settings.bringMethod = settings.bringMethod == "Velocity" and "Teleport" or "Velocity"; refreshGUI()
        end)
        y = y + 1
        makeSlider("BRING RANGE", 25, 200, settings.bringRange, y, function(v) settings.bringRange = v end)
    elseif currentTab == "AUTO" then
        makeBtn("COLLECT FLOWERS: " .. (settings.autoFlowers and "ON" or "OFF"), y, function()
            settings.autoFlowers = not settings.autoFlowers; refreshGUI()
        end)
        y = y + 1
        makeBtn("COLLECT GOLD STACKS: " .. (settings.autoGold and "ON" or "OFF"), y, function()
            settings.autoGold = not settings.autoGold; refreshGUI()
        end)
        y = y + 1
        makeBtn("AUTO STUN: " .. (settings.autoStun and "ON" or "OFF"), y, function()
            settings.autoStun = not settings.autoStun; refreshGUI()
        end)
        y = y + 1
        makeBtn("AUTO CROCK POT: " .. (settings.autoCrockPot and "ON" or "OFF"), y, function()
            settings.autoCrockPot = not settings.autoCrockPot; refreshGUI()
        end)
    elseif currentTab == "CAMPFIRE" then
        makeBtn("AUTO CAMPFIRE: " .. (settings.autoCampfire and "ON" or "OFF"), y, function()
            settings.autoCampfire = not settings.autoCampfire; refreshGUI()
        end)
        y = y + 1
        makeBtn("AUTO FILL CAMPFIRE: " .. (settings.autoFill and "ON" or "OFF"), y, function()
            settings.autoFill = not settings.autoFill; refreshGUI()
        end)
        y = y + 1
        makeBtn("FUEL TYPE: " .. settings.fuelType, y, function()
            local types = {"Coal", "Wood", "Logs"}
            for i, t in ipairs(types) do if t == settings.fuelType then
                settings.fuelType = types[i % #types + 1]; break
            end end; refreshGUI()
        end)
        y = y + 1
        makeSlider("START FUELING WHEN FIRE HP", 0, 100, settings.startFuelHP, y, function(v) settings.startFuelHP = v end)
        y = y + 1
        makeBtn("AUTO SCRAP LOGS: " .. (settings.scrapLogs and "ON" or "OFF"), y, function()
            settings.scrapLogs = not settings.scrapLogs; refreshGUI()
        end)
        y = y + 1
        makeBtn("AUTO SCRAP GEARS: " .. (settings.scrapGears and "ON" or "OFF"), y, function()
            settings.scrapGears = not settings.scrapGears; refreshGUI()
        end)
    elseif currentTab == "FARM" then
        makeBtn("DAY FARM: " .. (settings.dayFarm and "ON" or "OFF"), y, function()
            settings.dayFarm = not settings.dayFarm; refreshGUI()
        end)
        y = y + 1
        makeBtn("AUTO STRONGHOLD: " .. (settings.stronghold and "ON" or "OFF"), y, function()
            settings.stronghold = not settings.stronghold; refreshGUI()
        end)
    elseif currentTab == "TELEPORT" then
        makeBtn("TELEPORT: " .. (settings.teleport and "ON" or "OFF"), y, function()
            settings.teleport = not settings.teleport; refreshGUI()
        end)
        y = y + 1
        makeBtn("TARGET: " .. settings.teleportTarget, y, function()
            local targets = {"Spawn", "Stronghold", "Farm", "Camp"}
            for i, t in ipairs(targets) do if t == settings.teleportTarget then
                settings.teleportTarget = targets[i % #targets + 1]; break
            end end; refreshGUI()
        end)
    elseif currentTab == "PERF" then
        makeSlider("ACTION INTERVAL (s)", 0.05, 0.5, settings.updateTime, y, function(v) settings.updateTime = v end)
        y = y + 1
        makeSlider("TAG INTERVAL (s)", 1, 5, settings.tagInterval, y, function(v) settings.tagInterval = v end)
    end
    content.CanvasSize = UDim2.new(0, 0, 0, (y+2)*55)
end

tabs["MAIN"]:MouseButton1Click:Fire()

local function isResource(obj)
    local name = string.lower(obj.Name)
    local kw = {"flower","gold","coin","gem","crystal","ore","metal","wood","stone","herb","potion","food","meat","berry","mushroom","scrap","part","core","essence","soul","dark","light","fire","ice","thunder","wind","mana","health","shield","armor","weapon","tool","key","chest","bag","pouch","token","medal","badge","scroll","book","log","gear","coal","fuel"}
    for _, k in pairs(kw) do if name:find(k) then return true end end
    if obj:IsA("Tool") or (obj:IsA("MeshPart") and obj:FindFirstChild("Handle")) then return true end
    return false
end

local function autoTag()
    if not settings.autotag then return end
    for _, v in pairs(workspace:GetDescendants()) do
        if (v:IsA("BasePart") or v:IsA("MeshPart") or v:IsA("Tool")) and isResource(v) and not v:FindFirstChild("ResourceTag") then
            Instance.new("BoolValue", v).Name = "ResourceTag"
        end
    end
end

local function bringItems()
    if not settings.bring then return end
    local char = plr.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local pos = hrp.Position
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") and v:FindFirstChild("ResourceTag") then
            local dist = (v.Position - pos).Magnitude
            if dist <= settings.bringRange and dist > 2 then
                if settings.bringMethod == "Velocity" then
                    local dir = (pos - v.Position).Unit
                    v.Velocity = dir * math.min(70, 300 / dist)
                else
                    v.CFrame = CFrame.new(v.Position + (pos - v.Position).Unit * 5)
                end
                v.CanCollide = false
                task.wait(0.1)
                v.CanCollide = true
            end
        end
    end
end

local function autoCollect()
    local char = plr.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") then
            local name = string.lower(v.Name)
            if settings.autoFlowers and name:find("flower") then
                if (v.Position - hrp.Position).Magnitude <= 10 then
                    firetouchinterest(hrp, v, 0); firetouchinterest(hrp, v, 1)
                end
            elseif settings.autoGold and (name:find("gold") or name:find("coin")) then
                if (v.Position - hrp.Position).Magnitude <= 10 then
                    firetouchinterest(hrp, v, 0); firetouchinterest(hrp, v, 1)
                end
            end
        end
    end
end

local lastTag = 0
local lastAction = 0

RunService.RenderStepped:Connect(function()
    local now = tick()
    if settings.autotag and now - lastTag >= settings.tagInterval then
        autoTag()
        lastTag = now
    end
    if now - lastAction >= settings.updateTime then
        if settings.bring then bringItems() end
        if settings.autoFlowers or settings.autoGold then autoCollect() end
        lastAction = now
    end
end)

local drag = false
local dragStart, startPos
title.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then
        drag = true; dragStart = i.Position; startPos = main.Position
    end
end)
UserInputService.InputChanged:Connect(function(i)
    if drag and i.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = i.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 then drag = false end
end)

UserInputService.InputBegan:Connect(function(i, gp)
    if gp then return end
    if i.KeyCode == Enum.KeyCode.B then settings.bring = not settings.bring; refreshGUI()
    elseif i.KeyCode == Enum.KeyCode.T then settings.autotag = not settings.autotag; refreshGUI()
    elseif i.KeyCode == Enum.KeyCode.R then
        local vals = {25,50,75,100,150,200}
        for idx, v in ipairs(vals) do if v == settings.bringRange then
            settings.bringRange = vals[idx % #vals + 1]; break
        end end; refreshGUI()
    elseif i.KeyCode == Enum.KeyCode.C then settings.autoFlowers = not settings.autoFlowers; refreshGUI()
    elseif i.KeyCode == Enum.KeyCode.G then settings.autoGold = not settings.autoGold; refreshGUI()
    elseif i.KeyCode == Enum.KeyCode.F then settings.autoFill = not settings.autoFill; refreshGUI()
    end
end)

local notif = Instance.new("TextLabel")
notif.Size = UDim2.new(0, 300, 0, 40)
notif.Position = UDim2.new(1, -310, 0, 10)
notif.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
notif.BackgroundTransparency = 0.2
notif.Text = "VoidWar 99Nights Loaded"
notif.TextColor3 = Color3.fromRGB(255, 200, 100)
notif.TextSize = 16
notif.Font = Enum.Font.GothamBold
notif.Parent = plr.PlayerGui
game:GetService("Debris"):AddItem(notif, 3)

print("VoidWar 99Nights Ready | Hotkeys: B (Bring), T (Tag), R (Range), C (Flowers), G (Gold), F (Fill)")
