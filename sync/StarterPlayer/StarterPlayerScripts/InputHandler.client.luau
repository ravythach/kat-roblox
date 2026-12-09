local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")
local CS = game:GetService("CollectionService")
local StarterGui = game:GetService("StarterGui")
local PlayerActions = require(RS.Modules.Client.PlayerActions)

-- Disable Hotbar UI
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)

--[[--------------------------------------

	INPUTS
	------
	Left-Click	| Primary Fire
	Right-Click | Secondary Fire
	Key: 1		| Activate Ability 1 (Boomerang)
	Key: 2		| Activate Ability 2 (GloveStick)
	Left-Shift  | Activate Ability 3 (Dash)
	
-----------------------------------------]]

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
	
	-- Key: 1
	if input.KeyCode == Enum.KeyCode.One then
		PlayerActions.ActivateAbility(1)
	end
	
	-- Key: 2
	if input.KeyCode == Enum.KeyCode.Two then
		PlayerActions.ActivateAbility(2)
	end
	
	-- Left-Shift
	if input.KeyCode == Enum.KeyCode.LeftShift then
		PlayerActions.ActivateAbility(3)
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