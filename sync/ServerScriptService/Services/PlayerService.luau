local RepStorage = game:GetService("ReplicatedStorage")

local PlayerService = {}

PlayerService.Stats = {
	Weapon = nil,
	Abilities = {},
}
PlayerService.WeaponStats = {}
PlayerService.Upgrades = {}
PlayerService.AbilityStats = {}

return PlayerService
