--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local gui = Instance.new("ScreenGui")
gui.Name = "CandyWorldUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = player:WaitForChild("PlayerGui")

local function round(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end
local function outline(obj)
    local s = Instance.new("UIStroke")
    s.Color = Color3.fromRGB(255,255,255)
    s.Thickness = 2
    s.Parent = obj
end
local function makeLabel(parent, text, size, pos, color)
    local l = Instance.new("TextLabel")
    l.Size, l.Position = size, pos
    l.BackgroundColor3 = color
    l.Text, l.TextColor3 = text, Color3.new(1,1,1)
    l.Font, l.TextScaled = Enum.Font.GothamBlack, true
    l.Parent = parent
    round(l, 15); outline(l)
    return l
end
local function makeButton(parent, text, size, pos, callback)
    local b = Instance.new("TextButton")
    b.Size, b.Position = size, pos
    b.BackgroundColor3 = Color3.fromRGB(255, 105, 175)
    b.Text, b.TextColor3 = text, Color3.new(1,1,1)
    b.Font, b.TextScaled = Enum.Font.GothamBold, true
    b.Parent = parent
    round(b, 13); outline(b)
    b.Activated:Connect(callback)
    return b
end

makeLabel(gui, "🍭 CANDY WORLD 🍭", UDim2.fromOffset(330, 58),
    UDim2.new(0.5, -165, 0, 18), Color3.fromRGB(255, 90, 170))
local candyLabel = makeLabel(gui, "🍬 0", UDim2.fromOffset(190, 46),
    UDim2.fromOffset(18, 90), Color3.fromRGB(255, 115, 175))
local gemsLabel = makeLabel(gui, "💎 0", UDim2.fromOffset(190, 46),
    UDim2.fromOffset(18, 144), Color3.fromRGB(135, 105, 245))
local rebirthLabel = makeLabel(gui, "⭐ 0", UDim2.fromOffset(190, 46),
    UDim2.fromOffset(18, 198), Color3.fromRGB(255, 175, 65))

local toast = makeLabel(gui, "", UDim2.fromOffset(360, 48),
    UDim2.new(0.5, -180, 1, -75), Color3.fromRGB(145, 95, 220))
toast.Visible = false
remotes.Notify.OnClientEvent:Connect(function(message)
    toast.Text = tostring(message)
    toast.Visible = true
    task.delay(2.8, function() toast.Visible = false end)
end)

local petsPanel = Instance.new("Frame")
petsPanel.Size = UDim2.fromOffset(360, 300)
petsPanel.Position = UDim2.new(0.5, -180, 0.5, -150)
petsPanel.BackgroundColor3 = Color3.fromRGB(255, 220, 240)
petsPanel.Visible = false
petsPanel.Parent = gui
round(petsPanel, 18); outline(petsPanel)

makeLabel(petsPanel, "🐾 MY PETS", UDim2.new(1, -20, 0, 42),
    UDim2.fromOffset(10, 10), Color3.fromRGB(255, 100, 175))
local close = makeButton(petsPanel, "X", UDim2.fromOffset(38, 38),
    UDim2.new(1, -48, 0, 12), function() petsPanel.Visible = false end)
local petList = Instance.new("ScrollingFrame")
petList.Size = UDim2.new(1, -20, 1, -65)
petList.Position = UDim2.fromOffset(10, 55)
petList.BackgroundTransparency = 1
petList.BorderSizePixel = 0
petList.ScrollBarThickness = 6
petList.CanvasSize = UDim2.new()
petList.Parent = petsPanel
local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 6)
layout.Parent = petList
layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    petList.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 8)
end)

local function refreshPets(pets, equipped)
    for _, child in ipairs(petList:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    for _, pet in ipairs(pets or {}) do
        local isEquipped = table.find(equipped or {}, pet.Id) ~= nil
        local b = makeButton(petList,
            (isEquipped and "✓ " or "") .. pet.Name .. " • " .. pet.Rarity .. " • x" .. pet.Multiplier,
            UDim2.new(1, -8, 0, 42), UDim2.new(), function()
                remotes.EquipPet:FireServer(pet.Id)
            end)
        b.BackgroundColor3 = isEquipped and Color3.fromRGB(100, 190, 140) or Color3.fromRGB(255, 125, 180)
    end
end
remotes.PetInventory.OnClientEvent:Connect(refreshPets)

makeButton(gui, "🥚 OPEN EGG (100)", UDim2.fromOffset(190, 46),
    UDim2.new(1, -208, 0, 90), function()
        remotes.HatchEgg:FireServer("StarterEgg")
    end)
makeButton(gui, "🎒 BAG UPGRADE", UDim2.fromOffset(190, 46),
    UDim2.new(1, -208, 0, 144), function()
        remotes.BuyUpgrade:FireServer("Capacity")
    end)
makeButton(gui, "🌟 REBIRTH", UDim2.fromOffset(190, 46),
    UDim2.new(1, -208, 0, 198), function()
        remotes.Rebirth:FireServer()
    end)
makeButton(gui, "🐾 MY PETS", UDim2.fromOffset(190, 46),
    UDim2.new(1, -208, 0, 252), function()
        petsPanel.Visible = not petsPanel.Visible
        if petsPanel.Visible then
            local pets, equipped = remotes.GetPets:InvokeServer()
            refreshPets(pets, equipped)
        end
    end)

local stats = player:WaitForChild("leaderstats")
local candy = stats:WaitForChild("Candy")
local gems = stats:WaitForChild("Gems")
local rebirths = stats:WaitForChild("Rebirths")
local function update()
    candyLabel.Text = "🍬 " .. candy.Value
    gemsLabel.Text = "💎 " .. gems.Value
    rebirthLabel.Text = "⭐ " .. rebirths.Value
end
candy:GetPropertyChangedSignal("Value"):Connect(update)
gems:GetPropertyChangedSignal("Value"):Connect(update)
rebirths:GetPropertyChangedSignal("Value"):Connect(update)
update()
