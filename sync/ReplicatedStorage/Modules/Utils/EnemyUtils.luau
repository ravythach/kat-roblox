local TweenService = game:GetService("TweenService")

local EnemyUtils = {}

EnemyUtils.AnimateDeath = function(character, timeUntilRemoved, fadeDuration)
	local characterParts = character:GetDescendants()
	local FADE_DURATION = fadeDuration
	
	for _, instance in characterParts do
		if instance:IsA("BasePart") then
			instance.Anchored = false
			instance.CollisionGroup = "DeadEnemies"

		elseif instance:IsA("WeldConstraint")
			or instance:IsA("Weld")
			or instance:IsA("Motor6D") then

			instance:Destroy()
		end
	end

	task.wait(timeUntilRemoved)
	
	-- Fade out after time removed
	local tweenInfo = TweenInfo.new(FADE_DURATION, Enum.EasingStyle.Linear)
	for _, instance in characterParts do
		if instance:IsA("BasePart")
			or instance:IsA("Decal")
			or instance:IsA("Texture") then

			TweenService:Create(instance, tweenInfo, {
				Transparency = 1
			}):Play()
		end
	end

	-- Clean up after fade finishes
	task.wait(FADE_DURATION)
	character:Destroy()
end


return EnemyUtils
