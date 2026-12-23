local RepStorage = game:GetService("ReplicatedStorage")
local BoomerangAssets = RepStorage.Assets.Abilities.Boomerang
local PlayerActions = require(RepStorage.Modules.Client.PlayerActions)

local BoomerangConfig = {}

BoomerangConfig.Sounds = BoomerangAssets.Sounds
BoomerangConfig.Animations = BoomerangAssets.Animations

BoomerangConfig.Defaults = table.freeze({
	displayName = "Boomerang",
	projectileSpeed = 80,
	projectileDamage = 20,
	projectileMaxTime = 10,
	projectileMaxDist = 500,
	projectileThrowSpeed = 100,
	projectileSpinSpeed = 1500,
	projectileReturnSpeed = 300,
	projectileTimeUntilReturn = 0.5,
	projectileCatchRange = 3,		-- Number: Amount of studs from player
	maxCharges = 3,
	rechargeTime = 5,
})

return BoomerangConfig
