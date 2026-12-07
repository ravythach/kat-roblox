local GumballGunConfig = {}

GumballGunConfig.Defaults = table.freeze({
	damage = 5,
	bounceDamage = 3,
	fireDelay = 0.13,
	bulletSize = vector.one * 0.5,
	bulletSpeed = 220,
	bulletMaxDist = 350,
	bulletMaxTime = 10,
	bulletGravity = vector.create(0, -workspace.Gravity, 0),
	bulletGravMult = 0.05,
	bulletSpread = true,
	bulletMinSpread = 0,
	bulletMaxSpread = 1,
	multiMinSpread = 1, -- Used for multi-bullet spread
	multiMaxSpread = 2, -- Used for multi-bullet spread
	maxBounces = 10,
	bounceDecay = 0.95,
	projectileCount = 1,
})

GumballGunConfig.Upgrades = {
	Damage = {
		stat = "damage",
		operation = "Percent",

		values = {
			Common = 0.10,
			Uncommon = 0.15,
			Rare = 0.20,
		},
	},
	
	ProjectileCount = {
		stat = "projectileCount",
		operation = "Add",

		values = {
			Rare = 1,
			Legendary = 2,
		},
	},
}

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

return GumballGunConfig
