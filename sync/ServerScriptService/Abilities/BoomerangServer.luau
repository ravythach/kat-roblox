-- DEPENDENCIES --
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local SwiftCast = require(ReplicatedStorage.Packages.SwiftCast)
local ServerScriptService = game:GetService("ServerScriptService")
local PlayerService = require(ServerScriptService.Services.PlayerService)
local PlayerAnimations = require(ReplicatedStorage.Modules.Client.PlayerAnimations)
local ProjectileUtils = require(ReplicatedStorage.Modules.Utils.ProjectileUtils)

local Boomerang = {}

local boomerangModel = ReplicatedStorage.Assets.Abilities.Boomerang.Model.BoomerangModel
local boomerangSounds = ReplicatedStorage.Assets.Abilities.Boomerang.Sounds
local boomerangConfig = require(ReplicatedStorage.Modules.Shared.BoomerangConfig)
local boomerangDefaults = boomerangConfig.Defaults

-- Boomerang Settings --
local playerCharges = {}
local boomerangFolder = Instance.new("Folder")
boomerangFolder.Name = "Boomerangs"
boomerangFolder.Parent = workspace

-- CHARGE SYSTEM --
local function consumeCharge(player)
	if not playerCharges[player] then
		playerCharges[player] = {
			Charges = boomerangDefaults.maxCharges,
			Recharging = false,
		}
	end

	local data = playerCharges[player]

	if data.Charges <= 0 then
		return false
	end

	data.Charges -= 1

	if not data.Recharging then
		data.Recharging = true

		task.spawn(function()
			while data.Charges < boomerangDefaults.maxCharges do
				task.wait(boomerangDefaults.rechargeTime)

				if playerCharges[player] ~= data then
					return
				end

				data.Charges += 1
			end

			data.Recharging = false
		end)
	end

	return true
end

Boomerang.ActivateAbility = function(player, ...)
	local mouseRay = ...
	if typeof(mouseRay) ~= "Ray" then return end

	local character = player.Character
	if not character then return end

	local hrp = character:FindFirstChild("HumanoidRootPart")
	if not hrp then return end

	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not humanoid or humanoid.Health <= 0 then return end

	if mouseRay.Direction.Magnitude == 0 then return end

	-- Raycast Parameters
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = {
		character,
		boomerangFolder,
	}

	-- Camera Raycast
	local rayResult = workspace:Raycast(
		mouseRay.Origin,
		mouseRay.Direction * 1000,
		params
	)

	local targetPosition

	if rayResult then
		targetPosition = rayResult.Position
	else
		targetPosition = mouseRay.Origin + mouseRay.Direction * 100
	end

	-- Calculate Throw Direction
	local origin = hrp.Position + hrp.CFrame.LookVector * 2
	local offset = targetPosition - origin

	if offset.Magnitude == 0 then return end

	local direction = offset.Unit

	-- Prevent throwing backwards
	if direction:Dot(mouseRay.Direction) <= 0 then
		direction = mouseRay.Direction.Unit
	end

	-- Consume Charge
	if not consumeCharge(player) then return end

	-- Boomerang Instance
	local boomerang = boomerangModel.PrimaryPart:Clone()
	boomerang.Anchored = true
	boomerang.CanCollide = false
	boomerang.CanQuery = false
	boomerang.CanTouch = false
	boomerang.CFrame = CFrame.lookAt(origin, origin + direction)
	boomerang.Parent = boomerangFolder
	
	-- Play Throw Sound
	local spinSound = boomerangSounds.SpinSound:Clone()
	spinSound.PlaybackSpeed = 2.0
	spinSound.Parent = boomerang
	spinSound:Play()

	-- Shoot Projectile
	SwiftCast.SpawnProjectile({
		Position = origin,
		Velocity = direction * boomerangDefaults.projectileThrowSpeed,
		Acceleration = vector.zero,

		MaxFlyTime = boomerangDefaults.projectileMaxTime,
		MaxFlyDistance = boomerangDefaults.projectileMaxDist,

		ProjectilePart = boomerang,
		ProjectilePartRotation = CFrame.identity,

		RaycastParams = params,
		RaycastFunction = SwiftCast.RaycastFunctions.Shapecast,
		ShapecastPart = boomerang,

		OnStep = function(projectile, deltaTime)
			-- Destroy if player is no longer alive
			if not hrp.Parent or humanoid.Health <= 0 then
				projectile:Destroy()
				return
			end

			-- Spin
			projectile.ProjectilePartRotation *=
				CFrame.Angles(0, math.rad(boomerangDefaults.projectileSpinSpeed) * deltaTime, 0)

			-- Return
			if projectile.Elapsed >= boomerangDefaults.projectileTimeUntilReturn then
				local offset = hrp.Position - projectile.Position

				-- Catch Boomerang
				if offset.Magnitude <= boomerangDefaults.projectileCatchRange then
					projectile.ProjectilePart:Destroy()
					return
				end

				-- Calculate Target Velocity
				local targetVelocity = offset.Unit * boomerangDefaults.projectileThrowSpeed
				local velocityDifference =
					targetVelocity - projectile.Velocity

				-- Apply Return Acceleration
				if deltaTime > 0 then
					if velocityDifference.Magnitude > boomerangDefaults.projectileReturnSpeed * deltaTime then
						projectile.Acceleration =
							velocityDifference.Unit * boomerangDefaults.projectileReturnSpeed
					else
						projectile.Acceleration =
							velocityDifference / deltaTime
					end
				end
			end
		end,

		OnHit = function(projectile, result, hasPierced)
			print("Hit:", result.Instance.Name)
		end,

		OnDestroy = function(projectile, reason)
			projectile.ProjectilePart:Destroy()
		end,
	})
end

-- PLAYER CLEANUP --
Players.PlayerRemoving:Connect(function(player)
	playerCharges[player] = nil
end)

return Boomerang
