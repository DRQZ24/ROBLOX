--!strict
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(ReplicatedStorage.Shared.GameConfig)
local DataService = require(ServerScriptService.Server.DataService)
local CandyService = {}
local folder = Workspace:WaitForChild("GameWorld"):WaitForChild("CandyPickups")
local random = Random.new()

local function petMultiplier(data)
    local total = 1
    for _, equippedId in ipairs(data.Equipped) do
        for _, pet in ipairs(data.Pets) do
            if pet.Id == equippedId then
                total += math.max(0, (tonumber(pet.Multiplier) or 1) - 1)
                break
            end
        end
    end
    return total
end

local function spawnCandy(position: Vector3)
    local candy = Instance.new("Part")
    candy.Name = "CandyPickup"
    candy.Shape = Enum.PartType.Ball
    candy.Size = Vector3.new(2.2, 2.2, 2.2)
    candy.Position = position
    candy.Anchored = true
    candy.CanCollide = false
    candy.Material = Enum.Material.Neon
    candy.Color = Color3.fromRGB(255, 75, 170)
    candy.Parent = folder

    local light = Instance.new("PointLight")
    light.Color = candy.Color
    light.Range = 9
    light.Brightness = 1
    light.Parent = candy

    local taken = false
    candy.Touched:Connect(function(hit)
        if taken then return end
        local character = hit:FindFirstAncestorOfClass("Model")
        local player = character and Players:GetPlayerFromCharacter(character)
        if not player then return end
        local data = DataService.Get(player)
        local stats = player:FindFirstChild("leaderstats")
        local currency = stats and stats:FindFirstChild("Candy")
        if not data or not currency then return end
        local capacity = math.max(Config.MaxCandy, tonumber(data.Capacity) or Config.MaxCandy)
        if currency.Value >= capacity then return end

        taken = true
        local multiplier = (1 + ((tonumber(data.Rebirths) or 0) * Config.RebirthMultiplier)) * petMultiplier(data)
        currency.Value = math.min(capacity, currency.Value + math.floor(Config.CandyReward * multiplier))
        candy:Destroy()
        task.delay(Config.CandyRespawnSeconds, function()
            if folder.Parent then spawnCandy(position) end
        end)
    end)
end

function CandyService.Start()
    for _ = 1, Config.CandyCount do
        local x = random:NextNumber(-180, 180)
        local z = random:NextNumber(-180, 180)
        if math.abs(x) > 18 or math.abs(z) > 18 then
            spawnCandy(Vector3.new(x, 3, z))
        end
    end
end

return CandyService
