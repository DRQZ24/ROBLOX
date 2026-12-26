--!strict
local DataStoreService = game:GetService("DataStoreService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("GameConfig"))
local Store = DataStoreService:GetDataStore(Config.DataStoreName)

local DataService = {}
local cache: {[Player]: any} = {}

local function defaults()
    return {
        Candy = 0, Gems = 0, Rebirths = 0,
        Capacity = Config.MaxCandy, Pets = {}, Equipped = {}, UpgradeLevel = 0,
    }
end

function DataService.Get(player: Player)
    return cache[player]
end

function DataService.Load(player: Player)
    local ok, result = pcall(function()
        return Store:GetAsync("Player_" .. player.UserId)
    end)
    if not ok then
        warn("[DataService] Load failed:", player.UserId, result)
        player:Kick("Could not load your save. Please rejoin in a moment.")
        return
    end

    local data = defaults()
    if type(result) == "table" then
        for key, defaultValue in pairs(data) do
            local value = result[key]
            if type(defaultValue) == "table" then
                data[key] = type(value) == "table" and value or {}
            elseif value ~= nil then
                data[key] = value
            end
        end
    end
    cache[player] = data

    local stats = Instance.new("Folder")
    stats.Name = "leaderstats"
    stats.Parent = player
    for _, statName in ipairs({"Candy", "Gems", "Rebirths"}) do
        local stat = Instance.new("IntValue")
        stat.Name = statName
        stat.Value = math.max(0, math.floor(tonumber(data[statName]) or 0))
        stat.Parent = stats
    end
end

function DataService.Save(player: Player)
    local data = cache[player]
    if not data then return end
    local stats = player:FindFirstChild("leaderstats")
    if stats then
        for _, name in ipairs({"Candy", "Gems", "Rebirths"}) do
            local stat = stats:FindFirstChild(name)
            if stat then data[name] = stat.Value end
        end
    end
    local snapshot = table.clone(data)
    snapshot.Pets = table.clone(data.Pets)
    snapshot.Equipped = table.clone(data.Equipped)
    local ok, err = pcall(function()
        Store:UpdateAsync("Player_" .. player.UserId, function()
            return snapshot
        end)
    end)
    if not ok then warn("[DataService] Save failed:", player.UserId, err) end
end

function DataService.Cleanup(player: Player)
    cache[player] = nil
end

return DataService
