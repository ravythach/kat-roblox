--[[

-- DEPENDENCIES --
local RS = game:GetService("ReplicatedStorage")
local SwiftCast = require(RS.SwiftCast)
local fireGun = RS.FireGun

-- Gun Settings
local MAX_DIST = 200
local MAX_TIME = 5
local SPEED = 150
local SPREAD = true
local FIRE_DELAY = 0.2
local GRAVITY_MULT = 0.7
local GUMBULLET = RS.Gumbullet

-- Local Variables
local tool = script.Parent
local canFire = true

fireGun.OnServerEvent:Connect(function(player, origin, direction)	
	if not canFire then return end
	
	canFire = false
	local character = player.Character
	local hrp = character:WaitForChild("HumanoidRootPart")
	local movementVelocity = hrp.AssemblyLinearVelocity or vector.zero
	
	-- MAIN --
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = {
		player.Character,
		tool.GunModel,
		tool.Handle,
	}
	
	local rayResult = workspace:Raycast(
		origin,
		direction * 1000,
		params
	)
	
	-- Get target of raycast
	local targetPosition = nil
	if rayResult then
		targetPosition = rayResult.Position
	else 
		targetPosition = origin + direction * 1000
	end
	
	-- Get direction from muzzle to raycast target
	local muzzleOrigin = tool.GunModel.Muzzle.Origin.WorldPosition
	local bulletDirection = (
		targetPosition - muzzleOrigin
	).Unit
	
	if SPREAD then
		
	end
	
	-- Prevents bullets from shooting backwards when clipping through walls
	if bulletDirection:Dot(direction) <= 0 then
		bulletDirection = direction
	end
	
	local bullet = GUMBULLET:Clone()
	bullet.Anchored = true
	bullet.CanCollide = false
	bullet.CanQuery = false
	bullet.Parent = workspace
	
	SwiftCast.SpawnProjectile({
		Position = muzzleOrigin,
		Velocity = bulletDirection * SPEED + movementVelocity,
		Acceleration = vector.create(0, -workspace.Gravity, 0) * GRAVITY_MULT,
		MaxFlyTime = MAX_TIME,
		MaxFlyDistance = MAX_DIST,
		ProjectilePart = bullet,
		RaycastParams = params,
		RaycastFunction = SwiftCast.RaycastFunctions.Spherecast,
		SpherecastRadius = bullet.Size.X / 2,

		OnHit = function(projectile, result, hasPierced)
			print("Hit:", result.Instance.Name)
		end,

		OnDestroy = function(projectile, reason)
			bullet:Destroy()
		end,
	})
	
	-- Fire rate delay
	if FIRE_DELAY > 0.03 then wait(FIRE_DELAY) end
	canFire = true
end)

--]]