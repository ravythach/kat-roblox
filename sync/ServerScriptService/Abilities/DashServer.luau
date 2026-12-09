local RepStorage = game:GetService("ReplicatedStorage")
local DashConfig = require(RepStorage.Modules.Shared.DashConfig)
local Defaults = DashConfig.Defaults

local Dash = {}

local lastDash = {}					-- Stores Dash cooldowns
local COOLDOWN_TOLERANCE = 0.015	-- Allows cooldown to end slightly earlier to compensate for ping

Dash.ActivateAbility = function(player, ...)	
	-- COOLDOWN --
	local now = os.clock()
	local previousDash = lastDash[player] or -math.huge

	if now - previousDash < Defaults.dashCooldown + Defaults.dashDuration - COOLDOWN_TOLERANCE then
		return
	end

	lastDash[player] = now
end

return Dash
