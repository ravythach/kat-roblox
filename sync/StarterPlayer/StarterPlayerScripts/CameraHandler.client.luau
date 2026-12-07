local RepStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local PlayerCamera = require(RepStorage.Modules.Client.PlayerCamera)

local player = Players.LocalPlayer

player.CharacterAdded:Connect(function(character)
	PlayerCamera.Initialize(player)
end)

if player.Character then
	PlayerCamera.Initialize(player)
end