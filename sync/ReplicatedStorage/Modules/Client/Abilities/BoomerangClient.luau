local RepStorage = game:GetService("ReplicatedStorage")
local activateAbilityRemote = RepStorage.Remotes.Abilities.ActivateAbility
local getAbilityStatsRemote = RepStorage.Remotes.Abilities.GetAbilityStats
local PlayerAnimations = require(RepStorage.Modules.Client.PlayerAnimations)

local player = game:GetService("Players").LocalPlayer

local Boomerang = {}

Boomerang.ActivateAbility = function(slotNumber)
	local loadout = player:WaitForChild("Loadout")
	local abilities = loadout:WaitForChild("Abilities")

	local abilitySlot = abilities:FindFirstChild(`Slot{slotNumber}`)
	if not abilitySlot then return end
	if script.Name ~= `{abilitySlot.Value}Client` then return end
	
	---| MAIN LOGIC |---
	PlayerAnimations.ThrowBoomerang(player)
	
	


	
	
	
	activateAbilityRemote:FireServer(slotNumber)
end

return Boomerang
