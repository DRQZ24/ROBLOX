--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Config = require(ReplicatedStorage.Shared.GameConfig)
local DataService = require(ServerScriptService.Server.DataService)
local ShopService = {}
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local function notify(player, message)
    remotes.Notify:FireClient(player, message)
end

function ShopService.BuyUpgrade(player: Player, upgrade: string)
    if upgrade ~= "Capacity" then return end
    local data = DataService.Get(player)
    local stats = player:FindFirstChild("leaderstats")
    local candy = stats and stats:FindFirstChild("Candy")
    if not data or not candy then return end
    local level = math.max(0, tonumber(data.UpgradeLevel) or 0)
    local price = 250 * (level + 1)
    if candy.Value < price then notify(player, "Need more Candy!"); return end
    candy.Value -= price
    data.UpgradeLevel = level + 1
    data.Capacity = (tonumber(data.Capacity) or Config.MaxCandy) + 100
    notify(player, "Bag capacity: " .. data.Capacity)
end

function ShopService.Rebirth(player: Player)
    local data = DataService.Get(player)
    local stats = player:FindFirstChild("leaderstats")
    local candy = stats and stats:FindFirstChild("Candy")
    local rebirths = stats and stats:FindFirstChild("Rebirths")
    if not data or not candy or not rebirths then return end
    if candy.Value < Config.RebirthCost then
        notify(player, "Rebirth requires " .. Config.RebirthCost .. " Candy!")
        return
    end
    candy.Value = 0
    data.Capacity = Config.MaxCandy
    data.UpgradeLevel = 0
    rebirths.Value += 1
    data.Rebirths = rebirths.Value
    notify(player, "Rebirth complete! Your Candy multiplier increased.")
end

return ShopService
