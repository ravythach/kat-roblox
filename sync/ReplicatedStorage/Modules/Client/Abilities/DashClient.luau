local RepStorage = game:GetService("ReplicatedStorage")
local activateAbilityRemote = RepStorage.Remotes.Abilities.ActivateAbility
local getAbilityStatsRemote = RepStorage.Remotes.Abilities.GetAbilityStats
local PlayerAnimations = require(RepStorage.Modules.Client.PlayerAnimations)
local DashConfig = require(RepStorage.Modules.Shared.DashConfig)
local DashSounds = DashConfig.Sounds:GetChildren()
local Defaults = DashConfig.Defaults

local player = game:GetService("Players").LocalPlayer
local debounce = false

local Dash = {}

local function playRandomDashSound()
	local dashSound = DashSounds[math.random(1, #DashSounds)]
	dashSound:Play()
end

Dash.ActivateAbility = function(slotNumber)
	if debounce then return end
	
	local loadout = player:WaitForChild("Loadout")
	local abilities = loadout:WaitForChild("Abilities")

	local abilitySlot = abilities:FindFirstChild(`Slot{slotNumber}`)
	if not abilitySlot then return end
	if script.Name ~= `{abilitySlot.Value}Client` then return end
	
	local abilityStats = getAbilityStatsRemote:InvokeServer(slotNumber)
	
	---| MAIN LOGIC |---
	local character = player.Character
	if not character then return end

	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local rootPart = character:FindFirstChild("HumanoidRootPart")

	if not humanoid or not rootPart then return end
	if humanoid.Health <= 0 then return end
	
	-- Setup Dash Attachment
	local dashAttachment = rootPart:FindFirstChild("DashAttachment")
	if not dashAttachment then
		dashAttachment = Instance.new("Attachment")
		dashAttachment.Name = "DashAttachment"
		dashAttachment.Parent = rootPart
	end
	
	-- Setup Dash Velocity
	local dashVelocity = rootPart:FindFirstChild("DashVelocity")
	if not dashVelocity then
		dashVelocity = Instance.new("LinearVelocity")
		dashVelocity.Name = "DashVelocity"
		dashVelocity.ForceLimitMode = Enum.ForceLimitMode.PerAxis
		dashVelocity.MaxAxesForce = Vector3.new(100000, 0, 100000)
		dashVelocity.Attachment0 = dashAttachment
	end
	
	-- Setup Dash Direction
	local dashDirection = humanoid.MoveDirection
	if dashDirection.Magnitude == 0 then
		-- If player is not moving, Dash forward
		dashDirection = rootPart.CFrame.LookVector
	end
	
	dashVelocity.VectorVelocity = dashDirection * abilityStats.dashSpeed
	dashVelocity.Parent = rootPart
	
	-- Dash Active
	debounce = true
	activateAbilityRemote:FireServer(slotNumber)
	PlayerAnimations.StartDash(player)
	playRandomDashSound()
	task.wait(abilityStats.dashDuration)
	
	-- Cooldown
	dashVelocity:Destroy()
	task.wait(abilityStats.dashCooldown)
	debounce = false
end

return Dash
