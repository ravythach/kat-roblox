local RepStorage = game:GetService("ReplicatedStorage")

local DashAssets = RepStorage.Assets.Abilities.Dash
local DashConfig = {}

DashConfig.Sounds = DashAssets.Sounds
DashConfig.Animations = DashAssets.Animations

DashConfig.Defaults = table.freeze({
	displayName = "Dash",
	dashSpeed = 50,
	dashDuration = 0.3,
	dashCooldown = 1,
})

return DashConfig
