local RepStorage = game:GetService("ReplicatedStorage")
local GloveStickAssets = RepStorage.Assets.Abilities.GloveStick

local GloveStickConfig = {}

GloveStickConfig.Sounds = GloveStickAssets.Sounds
GloveStickConfig.Animations = GloveStickAssets.Animations

GloveStickConfig.Defaults = table.freeze({
	displayName = "Glove Stick",
})

return GloveStickConfig