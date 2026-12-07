local RepStorage = game:GetService("ReplicatedStorage")

local PlayerService = {}

PlayerService.Data = {}

PlayerService.Initialize = function(player)
	if PlayerService.Data[player] then return end
	
	PlayerService.Data[player] = {
		Loadout = {
			Weapon = {
				Name = nil,
				Stats = {},
			},
			Ability1 = {},
			Ability2 = {},
			Ability3 = {},
		},
		
		Upgrades = {},
	}
end

return PlayerService
