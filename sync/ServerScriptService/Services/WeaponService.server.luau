local ServerScriptService = game:GetService("ServerScriptService")
local RepStorage = game:GetService("ReplicatedStorage")
local PlayerService = require(ServerScriptService.Services.PlayerService)
local primaryFireRemote = RepStorage.Remotes.Weapons.PrimaryFire
local getWeaponStatsRemote = RepStorage.Remotes.Weapons.GetWeaponStats

-- All Weapon Server Scripts required here
local GumballGunServer = require(ServerScriptService.Weapons.GumballGunServer)

primaryFireRemote.OnServerEvent:Connect(function(player, mouseRay)
	GumballGunServer.PrimaryFire(player, mouseRay)
end)

getWeaponStatsRemote.OnServerInvoke = function(player)
    return PlayerService.Data[player].Loadout.Weapon.Stats
end

