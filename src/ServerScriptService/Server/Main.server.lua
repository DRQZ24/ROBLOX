--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local services = ServerScriptService:WaitForChild("Server")
local DataService = require(services:WaitForChild("DataService"))
local CandyService = require(services:WaitForChild("CandyService"))
local PetService = require(services:WaitForChild("PetService"))
local ShopService = require(services:WaitForChild("ShopService"))

local remotes = ReplicatedStorage:FindFirstChild("Remotes") or Instance.new("Folder")
remotes.Name = "Remotes"
remotes.Parent = ReplicatedStorage

local function getRemote(name, className)
    local remote = remotes:FindFirstChild(name)
    if not remote then
        remote = Instance.new(className)
        remote.Name = name
        remote.Parent = remotes
    end
    return remote
end

local notify = getRemote("Notify", "RemoteEvent")
local hatchEgg = getRemote("HatchEgg", "RemoteEvent")
local equipPet = getRemote("EquipPet", "RemoteEvent")
local buyUpgrade = getRemote("BuyUpgrade", "RemoteEvent")
local rebirth = getRemote("Rebirth", "RemoteEvent")
local getPets = getRemote("GetPets", "RemoteFunction")
local petInventory = getRemote("PetInventory", "RemoteEvent")

Players.PlayerAdded:Connect(function(player)
    DataService.Load(player)
    if player.Parent == Players then
        PetService.SendInventory(player)
    end
end)

Players.PlayerRemoving:Connect(function(player)
    DataService.Save(player)
    DataService.Cleanup(player)
end)

for _, player in ipairs(Players:GetPlayers()) do
    task.spawn(function()
        DataService.Load(player)
        if player.Parent == Players then PetService.SendInventory(player) end
    end)
end

hatchEgg.OnServerEvent:Connect(function(player, eggId)
    PetService.Hatch(player, eggId)
end)
equipPet.OnServerEvent:Connect(function(player, petId)
    PetService.ToggleEquip(player, petId)
end)
buyUpgrade.OnServerEvent:Connect(function(player, upgrade)
    ShopService.BuyUpgrade(player, upgrade)
end)
rebirth.OnServerEvent:Connect(function(player)
    ShopService.Rebirth(player)
end)
getPets.OnServerInvoke = function(player)
    local data = DataService.Get(player)
    if not data then return {}, {} end
    return data.Pets, data.Equipped
end

-- Wait until the world builder has created the pickup folder.
local gameWorld = workspace:WaitForChild("GameWorld")
gameWorld:WaitForChild("CandyPickups")
CandyService.Start()

task.spawn(function()
    while true do
        task.wait(60)
        for _, player in ipairs(Players:GetPlayers()) do
            DataService.Save(player)
        end
    end
end)

game:BindToClose(function()
    for _, player in ipairs(Players:GetPlayers()) do
        DataService.Save(player)
    end
end)

print("[CANDY WORLD] Server systems online")
