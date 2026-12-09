local ServerScriptService = game:GetService("ServerScriptService")
local RepStorage = game:GetService("ReplicatedStorage")
local PlayerService = require(ServerScriptService.Services.PlayerService)
local primaryFireRemote = RepStorage.Remotes.Weapons.PrimaryFire
local secondaryFireRemote = RepStorage.Remotes.Weapons.SecondaryFire
local getWeaponStatsRemote = RepStorage.Remotes.Weapons.GetWeaponStats

-- REQUIRED WEAPON SERVER SCRIPTS HERE --
local GumballGunServer = require(ServerScriptService.Weapons.GumballGunServer)

-----------------------------------------

primaryFireRemote.OnServerEvent:Connect(function(player, mouseRay)
	local weaponName = PlayerService.Data[player].Loadout.Weapon.Name
	local weaponModule = require(ServerScriptService.Weapons[`{weaponName}Server`])
	weaponModule.PrimaryFire(player, mouseRay)
end)

secondaryFireRemote.OnServerEvent:Connect(function(player, mouseRay)
	local weaponName = PlayerService.Data[player].Loadout.Weapon.Name
	local weaponModule = require(ServerScriptService.Weapons[`{weaponName}Server`])
	weaponModule.SecondaryFire(player, mouseRay)
end)

getWeaponStatsRemote.OnServerInvoke = function(player)
    return PlayerService.Data[player].Loadout.Weapon.Stats
end

