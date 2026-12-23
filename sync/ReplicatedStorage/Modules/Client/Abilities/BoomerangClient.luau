local ReplicatedStorage = game:GetService("ReplicatedStorage")
local activateAbilityRemote = ReplicatedStorage.Remotes.Abilities.ActivateAbility
local getAbilityStatsRemote = ReplicatedStorage.Remotes.Abilities.GetAbilityStats
local HelperUtils = require(ReplicatedStorage.Modules.Utils.HelperUtils)
local PlayerAnimations = require(ReplicatedStorage.Modules.Client.PlayerAnimations)

local Boomerang = {}

local boomerangModel = ReplicatedStorage.Assets.Abilities.Boomerang.Model.BoomerangModel
local boomerangSounds = ReplicatedStorage.Assets.Abilities.Boomerang.Sounds
local boomerangConfig = require(ReplicatedStorage.Modules.Shared.BoomerangConfig)
local boomerangDefaults = boomerangConfig.Defaults

local player = game:GetService("Players").LocalPlayer

Boomerang.ActivateAbility = function(slotNumber)
	local loadout = player:WaitForChild("Loadout")
	local abilities = loadout:WaitForChild("Abilities")

	local abilitySlot = abilities:FindFirstChild(`Slot{slotNumber}`)
	if not abilitySlot then return end
	if script.Name ~= `{abilitySlot.Value}Client` then return end
	
	---| MAIN LOGIC |---
	local mouseRay = HelperUtils.getMouseRay()
	PlayerAnimations.ThrowBoomerang(player)
	boomerangSounds.ThrowSound:Play()
	activateAbilityRemote:FireServer(slotNumber, mouseRay)
end

return Boomerang
