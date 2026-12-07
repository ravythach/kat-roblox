local PlayerConfig = require(script.Parent:WaitForChild("PlayerConfig"))

PlayerStates.IsJumping = false
PlayerStates.IsAiming = false
PlayerStates.IsSprinting = false

local currentSpeed = PlayerConfig.WalkSpeed

return PlayerStates
