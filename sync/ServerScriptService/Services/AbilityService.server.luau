local ServerScriptService = game:GetService("ServerScriptService")
local RepStorage = game:GetService("ReplicatedStorage")
local PlayerService = require(ServerScriptService.Services.PlayerService)
local activateAbilityRemote = RepStorage.Remotes.Abilities.ActivateAbility
local getAbilityStatsRemote = RepStorage.Remotes.Abilities.GetAbilityStats

-----------------------------------------

activateAbilityRemote.OnServerEvent:Connect(function(player, slotNumber, ...)
	local abilities = PlayerService.Data[player].Loadout.Abilities
	local abilityName = abilities[slotNumber].Name
	
	local abilityModule = require(ServerScriptService.Abilities[`{abilityName}Server`])
	abilityModule.ActivateAbility(player, ...)
end)

getAbilityStatsRemote.OnServerInvoke = function(player, slotNumber)
	return PlayerService.Data[player].Loadout.Abilities[slotNumber].Stats
end