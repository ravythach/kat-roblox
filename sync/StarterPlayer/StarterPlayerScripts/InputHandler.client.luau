local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")
local CS = game:GetService("CollectionService")
local StarterGui = game:GetService("StarterGui")
local player = game:GetService("Players").LocalPlayer
local events = RS.Events
local PlayerActions = require(RS.Modules.Client.PlayerActions)

-- Events
local dashEvent = RS.Remotes.Abilities.Dash.StartDash
local boomerangEvent = RS.Remotes.Abilities.Boomerang.ThrowBoomerang
local aimEvent = events.Bindable.Aim
local cancelAimEvent = events.Bindable.CancelAim

local function getMouseHitPosition()
	local camera = workspace.CurrentCamera
	local mouseLocation = UIS:GetMouseLocation()

	local unitRay = camera:ViewportPointToRay(
		mouseLocation.X,
		mouseLocation.Y
	)

	local origin = unitRay.Origin
	local direction = unitRay.Direction * 1000

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude

	-- Ignore player and all tagged enemies
	local filter = CS:GetTagged("Enemy")
	table.insert(filter, player.Character)

	params.FilterDescendantsInstances = filter
	params.IgnoreWater = true

	local result = workspace:Raycast(origin, direction, params)

	if result then
		return result.Position
	end

	return origin + direction
end

--[[--------------------------------------

	INPUTS
	------
	Left-Click	| Primary Fire
	Right-Click | Secondary Fire
	Left-Shift  | Sprint
	Key: 1		| Activate Ability 1 (Boomerang)
	Key: 2		| Activate Ability 2 (GloveStick)
	
-----------------------------------------]]

-- Disable hotbar
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)

UIS.InputBegan:Connect(function(input, gpe)
	if gpe then return end
	
	-- Left-Click
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		PlayerActions.PrimaryFire(true)
	end
	
	-- Right-Click	
	if input.UserInputType == Enum.UserInputType.MouseButton2 then
		PlayerActions.SecondaryFire(true)
	end
			
	-- Left-Shift
	if input.KeyCode == Enum.KeyCode.LeftShift then	
		dashEvent:FireServer()
	end
	
	-- Key: 1
	if input.KeyCode == Enum.KeyCode.One then
		PlayerActions.ActivateAbility(1)
	end
	
	-- Key: 2
	if input.KeyCode == Enum.KeyCode.Two then
		PlayerActions.ActivateAbility(2)
	end
	
end)


UIS.InputEnded:Connect(function(input)
	-- Left-Click
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		PlayerActions.PrimaryFire(false)
	end
	
	-- Right-Click
	if input.UserInputType == Enum.UserInputType.MouseButton2 then
		PlayerActions.SecondaryFire(false)
	end
end)