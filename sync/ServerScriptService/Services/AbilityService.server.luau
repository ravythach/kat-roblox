local ServerScriptService = game:GetService("ServerScriptService")
local RepStorage = game:GetService("ReplicatedStorage")
local PlayerService = require(ServerScriptService.Services.PlayerService)
local activateAbilityRemote = RepStorage.Remotes.Abilities.ActivateAbility
-----------------------------------------

activateAbilityRemote.OnServerEvent:Connect(function(player, slot, ...)
	local abilities = PlayerService.Data[player].Loadout.Abilities
	local abilityName = abilities[slot].Name
	
	local abilityModule = require(ServerScriptService.Abilities[`{abilityName}Server`])
	abilityModule.ActivateAbility(player, ...)
end)