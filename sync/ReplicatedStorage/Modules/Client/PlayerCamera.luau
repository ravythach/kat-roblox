local RepStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local CameraService = require(RepStorage.Packages.CameraService)
local CameraConfig = require(RepStorage.Modules.Client.CameraConfig)

local player = Players.LocalPlayer
local PlayerCamera = {}

local function initializePlayerCamera(character)
	local rootPart = character:WaitForChild("HumanoidRootPart")

	local playerCamInfo = {
		CharacterVisibility = "All",
		Smoothness = CameraConfig.Smoothness,
		Zoom = CameraConfig.Zoom,
		MinZoom = CameraConfig.Zoom,
		MaxZoom = CameraConfig.Zoom,
		Offset = CameraConfig.Offset,
		LockMouse = true,
		AlignChar = true,
	}

	CameraService:CreateNewCameraView("Player", playerCamInfo)
	CameraService:SetCameraHost(rootPart)
	CameraService:SetCameraView("Player")
	CameraService:ChangeFOV(CameraConfig.FOV)
end

PlayerCamera.Initialize = function()
	local character = player.Character or player.CharacterAdded:Wait()

	initializePlayerCamera(character)
end

PlayerCamera.ChangeFOV = function(fov)
	CameraService:ChangeFOV(fov)
end

return PlayerCamera