local ServerScriptService = game:GetService("ServerScriptService")
local PlayerService = require(ServerScriptService.Services.PlayerService)

local UpgradeService = {}

UpgradeService.ApplyUpgrade = function(player, config, upgradeName, rarity)
	local data = PlayerService.Data[player]
	if not data then return end

	local weapon = data.Loadout.Weapon

	local upgrade = config.Upgrades[upgradeName]
	if not upgrade then return end

	local value = upgrade.values[rarity]
	if not value then return end

	-- Initialize the acquired upgrade table
	if not weapon.Upgrades[upgradeName] then
		weapon.Upgrades[upgradeName] = {}
	end

	-- Record the acquired upgrade
	local acquired = weapon.Upgrades[upgradeName]

	acquired[rarity] = (acquired[rarity] or 0) + 1

	-- Recalculate the weapon stats
	UpgradeService.RecalculateStats(weapon, config)
end

UpgradeService.RecalculateStats = function(weapon, config)
	local stats = table.clone(config.Defaults)

	for upgradeName, rarities in weapon.Upgrades do
		local upgrade = config.Upgrades[upgradeName]
		local totalValue = 0

		for rarity, count in rarities do
			totalValue += upgrade.values[rarity] * count
		end

		local stat = upgrade.stat

		if upgrade.operation == "Percent" then
			stats[stat] *= 1 + totalValue

		elseif upgrade.operation == "Add" then
			stats[stat] += totalValue

		elseif upgrade.operation == "InversePercent" then
			stats[stat] /= 1 + totalValue
		end
	end

	weapon.Stats = stats
end

return UpgradeService