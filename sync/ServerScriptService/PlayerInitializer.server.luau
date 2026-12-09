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
	
	-- Initialize weapon in server and client
	local weaponString = Instance.new("StringValue")
	weaponString.Name = "Weapon"
	weaponString.Value = initializeWeapon(player)
	weaponString.Parent = loadoutFolder
	
	-- Initialize abilities in server and client
	local abilitiesFolder = Instance.new("Folder")
	abilitiesFolder.Name = "Abilities"
	abilitiesFolder.Parent = loadoutFolder
	
	loadoutFolder.Parent = player
end

function initializeWeapon(player)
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

	local loadout = PlayerService.Data[player].Loadout
	loadout.Weapon.Name = weapon.Name
	loadout.Weapon.Stats = table.clone(weaponDefaults)

	print("Weapon: " .. PlayerService.Data[player].Loadout.Weapon.Name)
	
	UpgradeService.ApplyUpgrade(player, weaponConfig, "ProjectileCount", "Legendary")
	UpgradeService.ApplyUpgrade(player, weaponConfig, "Damage", "Common")
	UpgradeService.ApplyUpgrade(player, weaponConfig, "Damage", "Common")
	UpgradeService.ApplyUpgrade(player, weaponConfig, "Bounce", "Epic")
	
	return weaponDefaults.displayName
end

function initializeAbilities(player, abilitiesFolder)
	local equippedAbilities = {
		"Boomerang",
		nil,
		nil,
	}

	local loadout = PlayerService.Data[player].Loadout

	for i, abilityName in ipairs(equippedAbilities) do
		local slot = Instance.new("StringValue")
		slot.Name = "Slot" .. i
		slot.Value = abilityName
		slot.Parent = abilitiesFolder
	end
end
