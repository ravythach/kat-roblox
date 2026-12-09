local RepStorage = game:GetService("ReplicatedStorage")
local SharedModules = RepStorage.Modules.Shared
local PlayerAnimations = {}

--[[---- ANIMATION SETUP
	In a different script:
		local RepStorage = game:GetService("ReplicatedStorage")
		local PlayerAnimations = require(RS.Modules.PlayerAnimations)
		PlayerAnimations.AnimationName(player)
		
	In this script:
		PlayerAnimations.AnimationName(player) = function(player)
			-- Animation logic
		end
-------------------------------------------------------------------]]

PlayerAnimations.ThrowBoomerang = function(player)
	local character = player.Character or player.CharacterAdded:Wait()
	local humanoid = character:WaitForChild("Humanoid")
	
	-- Load animation
	local config = require(RepStorage.Modules.Shared.BoomerangConfig)
	local animation = config.Animations.ThrowBoomerang
	local animationTrack = humanoid:LoadAnimation(animation)
	animationTrack.Looped = false
	animationTrack:Play()
	animationTrack:AdjustSpeed(2.7)
end

PlayerAnimations.CatchBoomerang = function(player)
	local character = player.Character or player.CharacterAdded:Wait()
	local humanoid = character:WaitForChild("Humanoid")

	-- Load animation
	local config = require(RepStorage.Modules.Shared.BoomerangConfig)
	local animation = config.Animations.CatchBoomerang
	local animationTrack = humanoid:LoadAnimation(animation)
	animationTrack.Looped = false
	animationTrack:Play()
	animationTrack:AdjustSpeed(1.7)
end

PlayerAnimations.GloveSlap = function(player)
	local character = player.Character or player.CharacterAdded:Wait()
	local humanoid = character:WaitForChild("Humanoid")

	-- Load animation
	local config = require(RepStorage.Modules.Shared.GloveStickConfig)
	local animation = config.Animations.GloveSlap
	local animationTrack = humanoid:LoadAnimation(animation)
	animationTrack.Looped = false
	animationTrack:Play()
	animationTrack:AdjustSpeed(1)
end

PlayerAnimations.StartDash = function(player)
	local character = player.Character or player.CharacterAdded:Wait()
	local humanoid = character:WaitForChild("Humanoid")

	-- Load animation
	local config = require(RepStorage.Modules.Shared.DashConfig)
	local animation = config.Animations.StartDash
	local animationTrack = humanoid:LoadAnimation(animation)
	animationTrack.Looped = false
	animationTrack:Play()
	animationTrack:AdjustSpeed(1.25)
end

return PlayerAnimations
