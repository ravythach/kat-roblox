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
				Upgrades = {},
			},
			
			Abilities = {}
		},
	}
end

return PlayerService
