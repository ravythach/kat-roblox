local RepStorage = game:GetService("ReplicatedStorage")
local getWeaponStatsRemote = RepStorage.Remotes.Weapons.GetWeaponStats
local getAbilityStatsRemote = RepStorage.Remotes.Abilities.GetAbilityStats

local PlayerService = {}

PlayerService.Data = {}

PlayerService.Initialize = function(player)
	if PlayerService.Data[player] then return end
	
	PlayerService.Data[player] = {
		Loadout = {
			Weapon = {
				Name = nil,
				Stats = {},
				Upgrades = {},
			},
			
			Abilities = {}
		},
	}
end

PlayerService.GetWeapon = function(player)
	if not PlayerService.Data[player] then return end
	
	return PlayerService.Data[player].Loadout.Weapon
end

PlayerService.GetWeaponStats = function(player)
	return PlayerService.GetWeapon(player).Stats
end

PlayerService.GetAbilityTable = function(player)
	if not PlayerService.Data[player] then return end
	
	return PlayerService.Data[player].Loadout.Abilities
end

PlayerService.GetAbilitySlot = function(player, slot)
	return PlayerService.GetAbilityTable(player)[slot]
end

PlayerService.GetAbilityStats = function(player, slot)
	local ability = PlayerService.GetAbilitySlot(player, slot)
	if not ability then return end
	
	return ability.Stats
end


-- REMOTE LOGIC --

getWeaponStatsRemote.OnServerInvoke = function(player)
	return PlayerService.GetWeaponStats(player)
end

getAbilityStatsRemote.OnServerInvoke = function(player, slot)
	return PlayerService.GetAbilityStats(player, slot)
end

return PlayerService
