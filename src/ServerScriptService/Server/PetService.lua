--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Config = require(ReplicatedStorage.Shared.GameConfig)
local DataService = require(ServerScriptService.Server.DataService)
local PetService = {}
local random = Random.new()
local remotes = ReplicatedStorage:WaitForChild("Remotes")

local function notify(player, message)
    remotes.Notify:FireClient(player, message)
end

function PetService.Hatch(player: Player, eggId: string)
    if type(eggId) ~= "string" then return end
    local data = DataService.Get(player)
    local egg = Config.Eggs[eggId]
    if not data or not egg then return end
    local stats = player:FindFirstChild("leaderstats")
    local candy = stats and stats:FindFirstChild("Candy")
    if not candy or candy.Value < egg.Price then
        notify(player, "Not enough Candy!")
        return
    end

    candy.Value -= egg.Price
    local roll = random:NextNumber(0, 100)
    local total = 0
    local chosen = egg.Pets[1]
    for _, pet in ipairs(egg.Pets) do
        total += pet.Chance
        if roll <= total then chosen = pet break end
    end

    local petId = tostring(os.time()) .. "_" .. tostring(random:NextInteger(100000, 999999))
    table.insert(data.Pets, {
        Id = petId, Name = chosen.Name,
        Rarity = chosen.Rarity, Multiplier = chosen.Multiplier,
    })
    notify(player, "You hatched " .. chosen.Name .. " (" .. chosen.Rarity .. ")!")
    remotes.PetInventory:FireClient(player, data.Pets, data.Equipped)
end

function PetService.ToggleEquip(player: Player, petId: string)
    if type(petId) ~= "string" then return end
    local data = DataService.Get(player)
    if not data then return end
    local owned = false
    for _, pet in ipairs(data.Pets) do
        if pet.Id == petId then owned = true break end
    end
    if not owned then return end

    local index = table.find(data.Equipped, petId)
    if index then
        table.remove(data.Equipped, index)
        notify(player, "Pet unequipped")
    elseif #data.Equipped < Config.PetEquipLimit then
        table.insert(data.Equipped, petId)
        notify(player, "Pet equipped")
    else
        notify(player, "You can equip up to " .. Config.PetEquipLimit .. " pets")
    end
    remotes.PetInventory:FireClient(player, data.Pets, data.Equipped)
end

function PetService.SendInventory(player: Player)
    local data = DataService.Get(player)
    if data then remotes.PetInventory:FireClient(player, data.Pets, data.Equipped) end
end

return PetService
