local RepStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

--| Helper Functions |--

local function getEquippedWeapon()
	local character = player.Character or player.CharacterAdded:Wait()
	if not character then return end

	local tool = character:FindFirstChildOfClass("Tool")
	if not tool then return end
	
	-- Retrieve weapon's client script
	local module = tool:FindFirstChild(`{tool.Name}Client`)
	if not module or not module:IsA("ModuleScript") then return end

	return require(module)
end

local function getActivatedAbility(slotNumber)
	local loadout = player:WaitForChild("Loadout")
	local abilities = loadout:WaitForChild("Abilities")

	local abilitySlot = abilities:FindFirstChild(`Slot{slotNumber}`)
	if not abilitySlot then return end

	-- Retrieve ability's client script
	local abilityName = abilitySlot.Value
	local module = RepStorage.Modules.Client.Abilities[`{abilityName}Client`]
	if not module or not module:IsA("ModuleScript") then return end
	
	return require(module)
end

----- || MAIN ACTIONS || ------

local PlayerActions = {}

-- Weapon Actions --
PlayerActions.PrimaryFire = function(mouseDown)
	local weapon = getEquippedWeapon()
	
	if weapon and weapon.PrimaryFire then
		weapon.PrimaryFire(mouseDown)
	end
end

PlayerActions.SecondaryFire = function(mouseDown)
	local weapon = getEquippedWeapon()

	if weapon and weapon.SecondaryFire then
		weapon.SecondaryFire(mouseDown)
	end
end

-- Ability Actions --
PlayerActions.ActivateAbility = function(slotNumber)
	local ability = getActivatedAbility(slotNumber)
	
	ability.ActivateAbility(slotNumber)
end

return PlayerActions
