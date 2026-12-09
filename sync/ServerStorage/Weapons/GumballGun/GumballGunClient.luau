local RepStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Debris = game:GetService("Debris")
local primaryFireRemote = RepStorage.Remotes.Weapons.PrimaryFire
local getWeaponStatsRemote = RepStorage.Remotes.Weapons.GetWeaponStats
local HelperUtils = require(RepStorage.Modules.Utils.HelperUtils)
local PlayerCamera = require(RepStorage.Modules.Client.PlayerCamera)
local CameraConfig = require(RepStorage.Modules.Client.CameraConfig)


local weapon = script.Parent
local weaponName = "Gumball Gun"
local weaponStats = getWeaponStatsRemote:InvokeServer()
local fireSound = weapon.FireSound
local fireDelay = weaponStats.fireDelay
local isFiring = false
local isAiming = false
local canFire = true

local GumballGun = {}

--| Helper Functions |--
local function playFireSound()
	local sound = fireSound:Clone()
	sound.Parent = weapon.Handle
	sound:Play()

	Debris:AddItem(sound, math.max(sound.TimeLength, 2))
end

local function fire()
	if not isFiring or not canFire then return end

	canFire = false
	
	playFireSound()
	local mouseRay = HelperUtils.getMouseRay()
	primaryFireRemote:FireServer(mouseRay)
	
	-- Fires again if mouse is held
	task.delay(fireDelay, function()
		canFire = true
		fire()
	end)
end

local function aim()
	isAiming = true
	
	
end


--|| MAIN WEAPON FUNCTIONS ||--

GumballGun.PrimaryFire = function(mouseDown)
	isFiring = mouseDown

	if isFiring then
		fire()
	end
end

GumballGun.SecondaryFire = function(mouseDown)
	isAiming = mouseDown
	
	if isAiming then
		PlayerCamera.ChangeFOV(CameraConfig.AimFOV)
	else
		PlayerCamera.ChangeFOV(CameraConfig.FOV)
	end
end

weapon.Unequipped:Connect(function()
	PlayerCamera.ChangeFOV(CameraConfig.FOV)
	isFiring = false
end)

return GumballGun