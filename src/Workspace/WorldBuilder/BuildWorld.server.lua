-- CANDY WORLD: ULTRA DONATE ISLAND
-- Procedural premium-style hub. No external assets required.
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")

local old = Workspace:FindFirstChild("GameWorld")
if old then old:Destroy() end

local world = Instance.new("Folder")
world.Name = "GameWorld"
world.Parent = Workspace

local pickups = Instance.new("Folder")
pickups.Name = "CandyPickups"
pickups.Parent = world

local deco = Instance.new("Folder")
deco.Name = "Decorations"
deco.Parent = world

local C = {
    pink = Color3.fromRGB(255, 91, 174),
    hotPink = Color3.fromRGB(255, 35, 145),
    pale = Color3.fromRGB(255, 224, 242),
    white = Color3.fromRGB(255, 255, 255),
    purple = Color3.fromRGB(157, 105, 255),
    blue = Color3.fromRGB(91, 207, 255),
    mint = Color3.fromRGB(113, 255, 204),
    yellow = Color3.fromRGB(255, 220, 91),
    chocolate = Color3.fromRGB(119, 68, 67),
    grass = Color3.fromRGB(125, 232, 153),
    gold = Color3.fromRGB(255, 190, 56),
}

local function part(name, size, pos, color, material, parent, shape, rotation)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.Position = pos
    p.Anchored = true
    p.CanCollide = true
    p.Color = color or C.white
    p.Material = material or Enum.Material.SmoothPlastic
    p.TopSurface = Enum.SurfaceType.Smooth
    p.BottomSurface = Enum.SurfaceType.Smooth
    if shape then p.Shape = shape end
    if rotation then p.CFrame = CFrame.new(pos) * rotation end
    p.Parent = parent or deco
    return p
end

local function ball(name, size, pos, color, material, parent)
    return part(name, size, pos, color, material or Enum.Material.SmoothPlastic, parent, Enum.PartType.Ball)
end

local function cyl(name, diameter, height, pos, color, material, parent)
    return part(name, Vector3.new(height, diameter, diameter), pos, color, material, parent,
        Enum.PartType.Cylinder, CFrame.Angles(0, 0, math.rad(90)))
end

local function neonTrim(pos, size, color)
    local p = part("GlowingTrim", size, pos, color, Enum.Material.Neon)
    p.CanCollide = false
    return p
end

local function label(adornee, title, subtitle, color)
    local gui = Instance.new("BillboardGui")
    gui.Name = "WorldSign"
    gui.Adornee = adornee
    gui.Size = UDim2.fromOffset(310, 92)
    gui.StudsOffset = Vector3.new(0, 7, 0)
    gui.AlwaysOnTop = true
    gui.MaxDistance = 260
    gui.Parent = adornee

    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromScale(1, 1)
    frame.BackgroundColor3 = Color3.fromRGB(255, 242, 250)
    frame.BackgroundTransparency = 0.08
    frame.BorderSizePixel = 0
    frame.Parent = gui
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 18)
    corner.Parent = frame
    local stroke = Instance.new("UIStroke")
    stroke.Color = color or C.hotPink
    stroke.Thickness = 4
    stroke.Parent = frame

    local t = Instance.new("TextLabel")
    t.BackgroundTransparency = 1
    t.Size = UDim2.new(1, -12, 0.57, 0)
    t.Position = UDim2.fromOffset(6, 2)
    t.Font = Enum.Font.GothamBlack
    t.Text = title
    t.TextColor3 = color or C.hotPink
    t.TextScaled = true
    t.Parent = frame

    local s = Instance.new("TextLabel")
    s.BackgroundTransparency = 1
    s.Size = UDim2.new(1, -12, 0.34, 0)
    s.Position = UDim2.new(0, 6, 0.62, 0)
    s.Font = Enum.Font.GothamBold
    s.Text = subtitle or ""
    s.TextColor3 = Color3.fromRGB(95, 74, 105)
    s.TextScaled = true
    s.Parent = frame
end

local function arch(name, x, z, color, text, sub)
    local baseY = 1
    part(name .. "_Left", Vector3.new(5, 23, 5), Vector3.new(x - 19, 12, z), C.white)
    part(name .. "_Right", Vector3.new(5, 23, 5), Vector3.new(x + 19, 12, z), C.white)
    part(name .. "_Top", Vector3.new(43, 5, 5), Vector3.new(x, 24, z), color, Enum.Material.Neon)
    neonTrim(Vector3.new(x, 20.8, z), Vector3.new(34, 0.7, 5.5), C.yellow)
    local sign = part(name .. "_Sign", Vector3.new(25, 5, 1), Vector3.new(x, 31, z), C.pale)
    label(sign, text, sub, color)
    for _, dx in ipairs({-19, 19}) do
        ball(name .. "_Orb", Vector3.new(7, 7, 7), Vector3.new(x + dx, 26, z), color, Enum.Material.Neon)
    end
end

local function candyTree(x, z, color, scale)
    scale = scale or 1
    part("CandyTreeTrunk", Vector3.new(3, 10, 3) * scale, Vector3.new(x, 5 * scale, z), C.chocolate)
    ball("CandyTreeCrown", Vector3.new(15, 15, 15) * scale, Vector3.new(x, 14 * scale, z), color)
    ball("CandyTreeCrown", Vector3.new(9, 9, 9) * scale, Vector3.new(x - 5 * scale, 11 * scale, z + 2 * scale), C.white)
    ball("CandyTreeCrown", Vector3.new(9, 9, 9) * scale, Vector3.new(x + 5 * scale, 11 * scale, z - 2 * scale), C.pale)
    ball("CandyFruit", Vector3.new(2.4, 2.4, 2.4) * scale, Vector3.new(x, 21 * scale, z), C.yellow, Enum.Material.Neon)
end

local function lollipop(x, z, color, scale)
    scale = scale or 1
    part("LollipopStick", Vector3.new(1.7, 16, 1.7) * scale, Vector3.new(x, 8 * scale, z), C.white)
    cyl("LollipopCandy", 14 * scale, 3 * scale, Vector3.new(x, 18 * scale, z), color)
    cyl("LollipopCenter", 8 * scale, 3.2 * scale, Vector3.new(x, 18 * scale, z), C.white, Enum.Material.Neon)
    ball("LollipopShine", Vector3.new(2, 2, 1) * scale, Vector3.new(x - 3 * scale, 21 * scale, z - 1 * scale), C.white, Enum.Material.Neon)
end

local function gumdrop(x, z, color, scale)
    scale = scale or 1
    local g = ball("GiantGumdrop", Vector3.new(12, 15, 12) * scale, Vector3.new(x, 7.5 * scale, z), color)
    g.Material = Enum.Material.SmoothPlastic
    ball("GumdropShine", Vector3.new(2, 3, 1) * scale, Vector3.new(x - 3 * scale, 11 * scale, z - 4 * scale), C.white, Enum.Material.Neon)
end

local function kiosk(name, x, z, accent, titleText, subtitle)
    part(name .. "_Floor", Vector3.new(48, 2, 38), Vector3.new(x, 1, z), C.pale)
    part(name .. "_Back", Vector3.new(44, 18, 3), Vector3.new(x, 10, z - 16), C.white)
    part(name .. "_Roof", Vector3.new(52, 4, 43), Vector3.new(x, 20, z), accent, Enum.Material.Neon)
    part(name .. "_Counter", Vector3.new(35, 5, 7), Vector3.new(x, 4, z + 8), accent)
    for dx = -17, 17, 34 do
        part(name .. "_Pillar", Vector3.new(3, 17, 3), Vector3.new(x + dx, 10, z + 10), C.white)
    end
    local sign = part(name .. "_Sign", Vector3.new(31, 5, 1), Vector3.new(x, 25, z - 17), C.white)
    label(sign, titleText, subtitle, accent)
    for i = -1, 1 do
        ball(name .. "_DisplayOrb", Vector3.new(7, 7, 7), Vector3.new(x + i * 12, 9, z - 5), accent, Enum.Material.Neon)
    end
end

-- Main island, layered floating foundation and shoreline.
part("IslandUnderside", Vector3.new(690, 38, 690), Vector3.new(0, -27, 0), C.purple, Enum.Material.Slate)
part("CandyIsland", Vector3.new(660, 18, 660), Vector3.new(0, -9, 0), C.grass, Enum.Material.Grass)
part("PinkShoreline", Vector3.new(670, 3, 670), Vector3.new(0, -0.5, 0), C.pink)
part("MainMeadow", Vector3.new(640, 1, 640), Vector3.new(0, 0.7, 0), C.grass, Enum.Material.Grass)

-- Central plaza: layered circular cake-like platform.
cyl("GrandPlazaLower", 190, 5, Vector3.new(0, 2.8, 0), C.pink)
cyl("GrandPlazaCream", 174, 3, Vector3.new(0, 6.5, 0), C.white)
cyl("GrandPlazaTop", 154, 1.5, Vector3.new(0, 8.7, 0), C.pale)
cyl("PlazaGoldRing", 184, 1, Vector3.new(0, 5.4, 0), C.gold, Enum.Material.Neon)
cyl("PlazaPinkRing", 160, 1, Vector3.new(0, 9.7, 0), C.hotPink, Enum.Material.Neon)

-- Spawn pad and welcome monument.
cyl("SpawnPad", 34, 2, Vector3.new(0, 11, 0), C.blue, Enum.Material.Neon)
cyl("SpawnPadInner", 25, 1, Vector3.new(0, 12.5, 0), C.white)
local spawn = Instance.new("SpawnLocation")
spawn.Name = "CandySpawn"
spawn.Size = Vector3.new(12, 1, 12)
spawn.Position = Vector3.new(0, 14, 0)
spawn.Anchored = true
spawn.Neutral = true
spawn.Color = C.white
spawn.Material = Enum.Material.Neon
spawn.Parent = world
local welcome = part("WelcomeSign", Vector3.new(1, 1, 1), Vector3.new(0, 22, -24), C.white)
welcome.Transparency = 1
welcome.CanCollide = false
label(welcome, "🍭 CANDY WORLD", "COLLECT • HATCH • REBIRTH • FLEX", C.hotPink)

-- Four wide candy roads leading to themed districts.
local function road(name, size, pos, color)
    part(name, size, pos, color, Enum.Material.SmoothPlastic)
    part(name .. "_Glow", Vector3.new(size.X, 0.35, size.Z), Vector3.new(pos.X, pos.Y + 0.7, pos.Z), C.white, Enum.Material.Neon)
end
road("NorthCandyRoad", Vector3.new(30, 1, 210), Vector3.new(0, 1.2, -180), C.pale)
road("SouthCandyRoad", Vector3.new(30, 1, 210), Vector3.new(0, 1.2, 180), C.pale)
road("EastCandyRoad", Vector3.new(210, 1, 30), Vector3.new(180, 1.2, 0), C.pale)
road("WestCandyRoad", Vector3.new(210, 1, 30), Vector3.new(-180, 1.2, 0), C.pale)
for i = -3, 3 do
    part("RoadDash", Vector3.new(2, 0.5, 10), Vector3.new(0, 2, i * 27 - 170), C.yellow, Enum.Material.Neon)
    part("RoadDash", Vector3.new(10, 0.5, 2), Vector3.new(i * 27 + 170, 2, 0), C.yellow, Enum.Material.Neon)
end

-- Premium district: intentionally flashy VIP / shop promenade.
kiosk("VIPClub", 145, 105, C.gold, "👑 VIP CLUB", "EXCLUSIVE • LUXURY • VIP")
kiosk("RobuxMall", 145, -105, C.hotPink, "💎 PREMIUM SHOP", "BOOSTS • LUCK • STORAGE")
kiosk("PetEmporium", -145, -105, C.purple, "🐾 PET EMPORIUM", "EGGS • RARES • LEGENDS")
kiosk("RebirthTemple", -145, 105, C.blue, "♻ REBIRTH TEMPLE", "RESET • MULTIPLY • GROW")

-- Giant entrance gates to the districts.
arch("VIPGate", 145, 65, C.gold, "VIP ISLAND", "THE FLEX ZONE")
arch("ShopGate", 145, -65, C.hotPink, "DONATION PLAZA", "SUPPORT THE SWEETNESS")
arch("PetGate", -145, -65, C.purple, "PET PARADISE", "HATCH YOUR DREAM PET")
arch("RebirthGate", -145, 65, C.blue, "REBIRTH WORLD", "BECOME LEGENDARY")

-- Decorative candy landmarks around the plaza.
for i = 1, 20 do
    local a = math.pi * 2 * i / 20
    local x, z = math.cos(a) * 112, math.sin(a) * 112
    lollipop(x, z, ({C.hotPink, C.blue, C.purple, C.yellow, C.mint})[(i - 1) % 5 + 1], 0.9)
end

-- Tree groves and gumdrop gardens, leaving roads and shops open.
for i = 1, 52 do
    local a = i * 2.399
    local r = 220 + (i % 5) * 13
    local x, z = math.cos(a) * r, math.sin(a) * r
    local color = ({C.pink, C.purple, C.blue, C.yellow, C.mint})[(i - 1) % 5 + 1]
    candyTree(x, z, color, 0.75 + (i % 3) * 0.12)
end
for i = 1, 30 do
    local a = i * 2.1
    local r = 165 + (i % 4) * 12
    gumdrop(math.cos(a) * r, math.sin(a) * r,
        ({C.hotPink, C.purple, C.blue, C.yellow, C.mint})[(i - 1) % 5 + 1], 0.7 + (i % 3) * 0.12)
end

-- Candy-cane lamp posts along paths.
for i = -3, 3 do
    for _, z in ipairs({-220, 220}) do
        local x = i * 27
        part("CandyLampPost", Vector3.new(2, 16, 2), Vector3.new(x, 8, z), C.white)
        ball("CandyLamp", Vector3.new(7, 7, 7), Vector3.new(x, 18, z), C.yellow, Enum.Material.Neon)
        local light = Instance.new("PointLight")
        light.Color = C.yellow
        light.Range = 22
        light.Brightness = 1.4
        light.Parent = world:FindFirstChild("CandyLamp") or world:FindFirstChild("CandyLampPost")
    end
end

-- Floating cloud puffs around the island skyline.
for i = 1, 26 do
    local a = i * 2.4
    local r = 300 + (i % 4) * 12
    local x, z = math.cos(a) * r, 72 + (i % 5) * 5
    local y = math.sin(a) * r
    ball("CottonCandyCloud", Vector3.new(25, 14, 18), Vector3.new(x, z, y), C.white)
    ball("CottonCandyCloud", Vector3.new(19, 12, 17), Vector3.new(x + 12, z + 3, y + 2), C.pale)
end

-- Mini obstacle course on the south-east corner.
local obbyX, obbyZ = 250, 145
local obbySign = part("ObbySign", Vector3.new(1, 1, 1), Vector3.new(obbyX, 26, obbyZ - 30), C.white)
obbySign.Transparency = 1
obbySign.CanCollide = false
label(obbySign, "🍬 SWEET OBBY", "JUMP FOR BONUS REWARDS", C.purple)
for i = 1, 9 do
    local x = obbyX + (i % 2 == 0 and 12 or -12)
    local z = obbyZ + i * 12
    local p = part("ObbyJump", Vector3.new(18, 2, 12), Vector3.new(x, 3 + i * 1.1, z),
        ({C.pink, C.blue, C.yellow, C.mint})[(i - 1) % 4 + 1], Enum.Material.Neon)
    p.CanCollide = true
end
part("ObbyFinish", Vector3.new(40, 3, 18), Vector3.new(obbyX, 15, obbyZ + 125), C.gold, Enum.Material.Neon)

-- Giant centerpiece fountain: layered candy drops.
cyl("CandyFountainBase", 42, 4, Vector3.new(0, 11, 72), C.blue)
cyl("CandyFountainWater", 34, 1, Vector3.new(0, 13.5, 72), C.mint, Enum.Material.Neon)
cyl("FountainStem", 7, 22, Vector3.new(0, 24, 72), C.white)
ball("FountainTop", Vector3.new(19, 19, 19), Vector3.new(0, 37, 72), C.hotPink, Enum.Material.Neon)
for i = 1, 8 do
    local a = math.pi * 2 * i / 8
    ball("FountainCandy", Vector3.new(6, 6, 6), Vector3.new(math.cos(a) * 17, 18, 72 + math.sin(a) * 17),
        ({C.yellow, C.purple, C.pink, C.blue})[(i - 1) % 4 + 1], Enum.Material.Neon)
end

-- Decorative floating crystals at the island corners.
for _, pos in ipairs({
    Vector3.new(-285, 22, -285), Vector3.new(285, 22, -285),
    Vector3.new(-285, 22, 285), Vector3.new(285, 22, 285)
}) do
    local crystal = part("FloatingCandyCrystal", Vector3.new(10, 30, 10), pos, C.purple, Enum.Material.Neon)
    crystal.Shape = Enum.PartType.Ball
    crystal.CanCollide = false
    ball("CrystalHalo", Vector3.new(22, 4, 22), pos + Vector3.new(0, -12, 0), C.blue, Enum.Material.Neon)
end

-- Lighting and atmosphere: bright toy-like premium look.
Lighting.ClockTime = 13.5
Lighting.Brightness = 3
Lighting.GlobalShadows = true
Lighting.Ambient = Color3.fromRGB(190, 175, 220)
Lighting.OutdoorAmbient = Color3.fromRGB(225, 215, 255)
Lighting.EnvironmentDiffuseScale = 0.45
Lighting.EnvironmentSpecularScale = 0.7

local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere") or Instance.new("Atmosphere")
atmosphere.Density = 0.22
atmosphere.Offset = 0.18
atmosphere.Color = Color3.fromRGB(255, 215, 240)
atmosphere.Decay = Color3.fromRGB(165, 155, 255)
atmosphere.Glare = 0.25
atmosphere.Haze = 1.2
atmosphere.Parent = Lighting

local bloom = Lighting:FindFirstChildOfClass("BloomEffect") or Instance.new("BloomEffect")
bloom.Intensity = 0.55
bloom.Size = 28
bloom.Threshold = 1.1
bloom.Parent = Lighting

local colorCorrection = Lighting:FindFirstChildOfClass("ColorCorrectionEffect") or Instance.new("ColorCorrectionEffect")
colorCorrection.Brightness = 0.04
colorCorrection.Contrast = 0.12
colorCorrection.Saturation = 0.18
colorCorrection.TintColor = Color3.fromRGB(255, 238, 250)
colorCorrection.Parent = Lighting

print("CANDY WORLD ULTRA map generated successfully")
