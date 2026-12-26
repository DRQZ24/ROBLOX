--!strict
local Config = {}

Config.DataStoreName = "CandyWorld_PlayerData_v1"
Config.AutosaveSeconds = 60
Config.CandyRespawnSeconds = 5
Config.CandyCount = 70
Config.CandyReward = 5
Config.MaxCandy = 250
Config.PetEquipLimit = 3
Config.RebirthCost = 10000
Config.RebirthMultiplier = 0.25

Config.Eggs = {
    StarterEgg = {
        DisplayName = "Sweet Egg",
        Price = 100,
        Currency = "Candy",
        Pets = {
            {Name = "Gummy Bear", Rarity = "Common", Chance = 55, Multiplier = 1.2},
            {Name = "Jelly Bunny", Rarity = "Uncommon", Chance = 28, Multiplier = 1.5},
            {Name = "Candy Cat", Rarity = "Rare", Chance = 13, Multiplier = 2},
            {Name = "Rainbow Slime", Rarity = "Legendary", Chance = 4, Multiplier = 4},
        },
    },
}

return Config
