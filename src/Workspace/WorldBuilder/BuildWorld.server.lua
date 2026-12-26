--!strict
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

local previous = Workspace:FindFirstChild("GameWorld")
if previous then previous:Destroy() end

local world = Instance.new("Folder")
world.Name = "GameWorld"
world.Parent = Workspace

local pickups = Instance.new("Folder")
pickups.Name = "CandyPickups"
pickups.Parent = world

local function makePart(name, size, position, color, material)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.Position = position
    p.Anchored = true
    p.Color = color
    p.Material = material or Enum.Material.SmoothPlastic
    p.TopSurface = Enum.SurfaceType.Smooth
    p.BottomSurface = Enum.SurfaceType.Smooth
    p.Parent = world
    return p
end

makePart("CandyIsland", Vector3.new(440, 16, 440), Vector3.new(0, -8, 0),
    Color3.fromRGB(255, 155, 205), Enum.Material.Grass)
makePart("CentralPlaza", Vector3.new(90, 2, 90), Vector3.new(0, 1, 0),
    Color3.fromRGB(255, 225, 242))

local spawn = Instance.new("SpawnLocation")
spawn.Name = "CandySpawn"
spawn.Size = Vector3.new(12, 1, 12)
spawn.Position = Vector3.new(0, 3, 0)
spawn.Anchored = true
spawn.Neutral = true
spawn.Color = Color3.fromRGB(255, 255, 255)
spawn.Parent = world

local function candyTree(x, z, color)
    makePart("CandyTreeTrunk", Vector3.new(3, 10, 3), Vector3.new(x, 5, z),
        Color3.fromRGB(160, 105, 75))
    local top = makePart("CandyTreeTop", Vector3.new(12, 12, 12),
        Vector3.new(x, 13, z), color)
    top.Shape = Enum.PartType.Ball
    top.Material = Enum.Material.Neon
end

for i = 1, 32 do
    local angle = math.pi * 2 * i / 32
    candyTree(math.cos(angle) * 195, math.sin(angle) * 195,
        (i % 2 == 0) and Color3.fromRGB(255, 100, 180) or Color3.fromRGB(160, 130, 255))
end

-- Decorative plaza entrance
for i = -4, 4 do
    makePart("CandyPillar", Vector3.new(2, 18, 2), Vector3.new(i * 7, 10, -55),
        (i % 2 == 0) and Color3.fromRGB(255, 90, 150) or Color3.fromRGB(255, 255, 255))
end

Lighting.ClockTime = 14
Lighting.Brightness = 2
Lighting.Ambient = Color3.fromRGB(190, 175, 220)
Lighting.OutdoorAmbient = Color3.fromRGB(225, 215, 255)

local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere") or Instance.new("Atmosphere")
atmosphere.Density = 0.25
atmosphere.Offset = 0.15
atmosphere.Color = Color3.fromRGB(255, 210, 235)
atmosphere.Decay = Color3.fromRGB(180, 170, 255)
atmosphere.Parent = Lighting

local bloom = Lighting:FindFirstChildOfClass("BloomEffect") or Instance.new("BloomEffect")
bloom.Intensity = 0.35
bloom.Size = 24
bloom.Threshold = 1.2
bloom.Parent = Lighting
