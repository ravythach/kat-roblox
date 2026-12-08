local ServerScriptService = game:GetService("ServerScriptService")
local PlayerService = require(ServerScriptService.Services.PlayerService)

local UpgradeService = {}

UpgradeService.ApplyUpgrade = function(player, weaponConfig, upgradeName, rarity)
	local data = PlayerService.Data[player]
	if not data then return end

	local playerWeapon = data.Loadout.Weapon

	local configUpgrade = weaponConfig.Upgrades[upgradeName]
	if not configUpgrade then return end

	local configRarity = configUpgrade.rarities[rarity]
	if not rarity then return end

	-- Initialize upgrade in Player Stats
	if not playerWeapon.Upgrades[upgradeName] then
		playerWeapon.Upgrades[upgradeName] = {}
	end

	local playerUpgrade = playerWeapon.Upgrades[upgradeName]
	
	-- Add +1 upgrade stack to player's weapon
	playerUpgrade[rarity] = (playerUpgrade[rarity] or 0) + 1

	-- Recalculate player's weapon stats
	UpgradeService.RecalculateStats(playerWeapon, weaponConfig)
	
	print(string.format(
		"%s acquired: [%s] %s",
		player.Name,
		string.upper(rarity),
		configRarity.displayName
	))
end

UpgradeService.RecalculateStats = function(playerWeapon, config)
	-- Start with base stats before calculation
	local newStats = table.clone(config.Defaults)

	-- Loop through player upgrades
	for upgradeName, rarities in playerWeapon.Upgrades do
		local upgrade = config.Upgrades[upgradeName]
		local totalStacksValue = 0
		
		-- Loop through upgrade rarities and total up stack values
		-- e.g. 10% + 10% = 20% total stack value
		for rarity, count in rarities do
			local rarityValue = upgrade.rarities[rarity].value
			
			-- For boolean upgrades, ignore total stack value
			if upgrade.operation == "Boolean" then
				newStats[upgrade.stat] = rarityValue
			else
				totalStacksValue += rarityValue * count
			end
		end
		
		-- Calculate upgrade values based on flat or percentage operation
		local stat = upgrade.stat

		if upgrade.operation == "PercentUp" then
			newStats[stat] *= 1 + totalStacksValue

		elseif upgrade.operation == "Add" then
			newStats[stat] += totalStacksValue

		elseif upgrade.operation == "PercentDown" then
			newStats[stat] /= 1 + totalStacksValue
		end
	end
	
	
	playerWeapon.Stats = newStats
end

return UpgradeService