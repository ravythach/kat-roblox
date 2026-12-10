local Players = game:GetService("Players")
local ServerScriptService = game:GetService("ServerScriptService")
local PlayerService = require(ServerScriptService.Services.PlayerService)
local UpgradeService = require(ServerScriptService.Services.UpgradeService)
local RepStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local PhysicsService = game:GetService("PhysicsService")
local SharedModules = RepStorage.Modules.Shared

Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		PlayerService.Initialize(player)
		initializeLoadout(player)
		initializeCollisionGroups(character)
	end)	
end)

function initializeCollisionGroups(character)
	--|| COLLISION GROUPS ||--
	local collisionGroups = {
		"Players",
		"Enemies",
		"DeadEnemies"
	}

	for _, group in collisionGroups do
		if not PhysicsService:IsCollisionGroupRegistered(group) then
			PhysicsService:RegisterCollisionGroup(group)
		end
	end

	--|| COLLISION RULES ||--
	PhysicsService:CollisionGroupSetCollidable("Players", "Players", true)
	PhysicsService:CollisionGroupSetCollidable("Players", "Enemies", true)
	PhysicsService:CollisionGroupSetCollidable("Players", "DeadEnemies", false)

	PhysicsService:CollisionGroupSetCollidable("Enemies", "Enemies", true)
	PhysicsService:CollisionGroupSetCollidable("Enemies", "DeadEnemies", true)

	PhysicsService:CollisionGroupSetCollidable("DeadEnemies", "DeadEnemies", true)

	character:AddTag("Player")

	-- Assign collision group
	for _, part in character:GetDescendants() do
		if part:IsA("BasePart") then
			part.CollisionGroup = "Players"
		end
	end

	-- Handle parts added later
	character.DescendantAdded:Connect(function(part)
		if part:IsA("BasePart") then
			part.CollisionGroup = "Players"
		end
	end)
end

function initializeLoadout(player)
	local loadoutFolder = Instance.new("Folder")
	loadoutFolder.Name = "Loadout"
	
	-- Initialize weapon in client and server
	local weaponString = Instance.new("StringValue")
	weaponString.Name = "Weapon"
	weaponString.Parent = loadoutFolder
	initializeWeapon(player, weaponString)
	
	-- Initialize abilities in client and server
	local abilitiesFolder = Instance.new("Folder")
	abilitiesFolder.Name = "Abilities"
	abilitiesFolder.Parent = loadoutFolder
	initializeAbilities(player, abilitiesFolder)
	
	loadoutFolder.Parent = player
	print(PlayerService.Data[player].Loadout)
end

function initializeWeapon(player, weaponString)
	local backpack = player:WaitForChild("Backpack")
	local weapons = ServerStorage.Weapons:GetChildren()

	for _, weaponTool in ipairs(weapons) do
		weaponTool:Clone().Parent = backpack
	end

	local weapon = backpack:FindFirstChildWhichIsA("Tool")
	local character = player.Character
	local humanoid = character:WaitForChild("Humanoid")
	humanoid:EquipTool(weapon)
	weapon.CanBeDropped = false
	
	local weaponConfig = require(SharedModules[`{weapon.Name}Config`])
	local weaponDefaults = table.clone(weaponConfig.Defaults)
	weaponString.Value = weaponDefaults.displayName

	local loadout = PlayerService.Data[player].Loadout
	loadout.Weapon.Name = weapon.Name
	loadout.Weapon.Stats = table.clone(weaponDefaults)

	print("Weapon: " .. loadout.Weapon.Name)
	
	UpgradeService.ApplyUpgrade(player, weaponConfig, "ProjectileCount", "Legendary")
	UpgradeService.ApplyUpgrade(player, weaponConfig, "Damage", "Common")
	UpgradeService.ApplyUpgrade(player, weaponConfig, "Damage", "Common")
	UpgradeService.ApplyUpgrade(player, weaponConfig, "Bounce", "Epic")
end

function initializeAbilities(player, abilitiesFolder)
	-- These would be equipped somewhere from menu
	local equippedAbilities = {
		"Boomerang",
		"GloveStick",
		"Dash",
	}

	local loadout = PlayerService.Data[player].Loadout
	local abilities = loadout.Abilities

	for i, abilityName in ipairs(equippedAbilities) do
		if not abilityName then continue end
		
		local slot = Instance.new("StringValue")
		slot.Name = `Slot{i}`
		slot.Value = abilityName
		slot.Parent = abilitiesFolder
		
		local abilityConfig = require(SharedModules[`{abilityName}Config`])
		local abilityDefaults = table.clone(abilityConfig.Defaults)
		
		local playerAbility = {}
		playerAbility.Name = abilityName
		playerAbility.Stats = table.clone(abilityDefaults)
		playerAbility.Upgrades = {}
		
		abilities[i] = playerAbility
	end
end
