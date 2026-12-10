local RepStorage = game:GetService("ReplicatedStorage")
local EnemyUtils = require(RepStorage.Modules.Utils.EnemyUtils)

local character = script.Parent
local humanoid = character:WaitForChild("Humanoid")
local timeUntilRemoved = 2.5
local fadeDuration = 1

humanoid.Died:Connect(function()
	print(`{character.Name} has been destroyed!`)
	
	EnemyUtils.AnimateDeath(character, timeUntilRemoved, fadeDuration)
end)
