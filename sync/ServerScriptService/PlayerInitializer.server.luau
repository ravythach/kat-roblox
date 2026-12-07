local RepStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local PhysicsService = game:GetService("PhysicsService")
local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		initializeCollisionGroups(character)
		initializeWeapons(player)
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

function initializeWeapons(player)
	local backpack = player:WaitForChild("Backpack")
	local tools = ServerStorage.Tools:GetChildren()

	for _, tool in ipairs(tools) do
		tool:Clone().Parent = backpack
	end
end