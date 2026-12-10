local GumballGunConfig = {}

GumballGunConfig.Defaults = table.freeze({
	displayName = "Gumball Gun",
	damage = 5,
	bounceDamage = 3,
	fireDelay = 0.13,
	bulletSize = vector.one * 0.75,
	bulletSpeed = 220,
	bulletMaxDist = 350,
	bulletMaxTime = 10,
	bulletGravity = vector.create(0, -workspace.Gravity, 0),
	bulletGravMult = 0.05,
	bulletSpread = true,
	bulletMinSpread = 0,
	bulletMaxSpread = 1,
	multiMinSpread = 0, -- Used for multi-bullet spread
	multiMaxSpread = 3, -- Used for multi-bullet spread
	canBounce = false,
	maxBounces = 10,
	bounceDecay = 0.95,
	projectileCount = 1,
})

GumballGunConfig.gumballColors = {
	Color3.fromRGB(255, 75, 90),
	Color3.fromRGB(255, 150, 60),
	Color3.fromRGB(255, 220, 60),
	Color3.fromRGB(66, 221, 38),
	Color3.fromRGB(60, 255, 220),
	Color3.fromRGB(80, 220, 255),
	Color3.fromRGB(53, 97, 255),
	Color3.fromRGB(190, 110, 255),
	Color3.fromRGB(255, 145, 200),
	Color3.fromRGB(255, 255, 255),
}

GumballGunConfig.Upgrades = {
	Damage = {
		stat = "damage",
		operation = "PercentUp",
		maxStacks = 3, -- for upgrade pool

		rarities = {
			Common = {
				displayName = "+10% Damage",
				value = 0.10,
			},

			Uncommon = {
				displayName = "+15% Damage",
				value = 0.15,
			},

			Rare = {
				displayName = "+20% Damage",
				value = 0.20,
			},
		},
	},
	
	Bounce = {
		stat = "canBounce",
		operation = "Boolean",
		maxStacks = 1, -- for upgrade pool

		rarities = {
			Epic = {
				displayName = "Gumball Bounce!",
				value = true,
			},
		},
	},
	
	ProjectileCount = {
		stat = "projectileCount",
		operation = "Add",
		maxStacks = 1, -- for upgrade pool

		rarities = {
			Rare = {
				displayName = "+1 Gumball",
				value = 1,
			},
			
			Legendary = {
				displayName = "+2 Gumball",
				value = 2,
			},
		},
	},
}

return GumballGunConfig
