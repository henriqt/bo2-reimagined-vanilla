-- shared buildable parts on the scoreboard (TranZit, Die Rise and Buried), like the MOTD scoreboard
require("T6.Zombie.SharedBuildableItemDisplay")
CoD.ScoreboardSharedBuildablesZombie = {}
CoD.ScoreboardSharedBuildablesZombie.FontName = "ExtraSmall"
CoD.ScoreboardSharedBuildablesZombie.BackgroundOffset = 4
CoD.ScoreboardSharedBuildablesZombie.new = function(HudRef, InstanceRef)
	local Widget = LUI.UIElement.new()
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false then
		Widget:setLeftRight(true, true, 0, 0)
	else
		Widget:setLeftRight(true, true, -InstanceRef / 4 - 10, 0)
	end
	Widget:setTopBottom(true, false, -150, -20)
	HudRef:addElement(Widget)
	local HeaderHeight = CoD.textSize[CoD.ScoreboardSharedBuildablesZombie.FontName] + 12
	local BackgroundOffset = CoD.ScoreboardSharedBuildablesZombie.BackgroundOffset
	local ContainerSize = CoD.SharedBuildableItemDisplay.GetContainerSize(CoD.SharedBuildableItemDisplay.GetScoreboardIconSize())
	-- smaller boxes sit lower to keep the same gap to the scores as on other maps
	local Shift = CoD.SharedBuildableItemDisplay.GetContainerSize(CoD.SharedBuildableItemDisplay.IconSize) - ContainerSize
	local ItemsTop = Shift + HeaderHeight + 10
	local Header = nil
	-- one header per sub-category (created after the groups, see below)
	local DisplayContainer = LUI.UIElement.new()
	DisplayContainer:setLeftRight(true, true, BackgroundOffset, 0)
	DisplayContainer:setTopBottom(true, false, ItemsTop, ItemsTop + ContainerSize)
	HudRef.craftableItemDisplay = CoD.SharedBuildableItemDisplay.new(DisplayContainer)
	if HudRef.craftableItemDisplay then
		local Spacing = ContainerSize / 4
		local TotalWidth = CoD.SharedBuildableItemDisplay.AddDisplayContainer(HudRef.craftableItemDisplay, Spacing, true, BackgroundOffset)
		HudRef.craftableItemDisplay:registerEventHandler("update_craftable_item_display_scoreboard", CoD.SharedBuildableItemDisplay.ScoreboardUpdate)
		Widget:addElement(HudRef.craftableItemDisplay)
		if Header then
			Header:setLeftRight(true, false, 0, TotalWidth)
		end
		-- sub-category headers ("Quest Items", "Buildables"), like MOTD/Origins
		if not CoD.Zombie.LocalSplitscreenMultiplePlayers and HudRef.craftableItemDisplay.craftGroups then
			local Groups = HudRef.craftableItemDisplay.craftGroups
			local Index = 1
			while Index <= #Groups do
				local Category = Groups[Index].category
				local First = Groups[Index]
				local Last = First
				local Next = Index + 1
				while Next <= #Groups and Groups[Next].category == Category do
					Last = Groups[Next]
					Next = Next + 1
				end
				if First.boundLeft and Last.boundRight then
					local Name = CoD.SharedBuildableItemDisplay.CategoryNames[Category or CoD.SharedBuildableItemDisplay.CATEGORY_BUILDABLES]
					local CategoryHeader = CoD.ScoreboardSharedBuildablesZombie.AddHeaderContainer(Widget, 0, HeaderHeight, Engine.Localize(Name))
					CategoryHeader:setLeftRight(true, false, First.boundLeft, Last.boundRight)
					CategoryHeader:setTopBottom(true, false, Shift, Shift + HeaderHeight)
				end
				Index = Next
			end
		end
	end
	return HudRef
end

CoD.ScoreboardSharedBuildablesZombie.AddHeaderContainer = function(Parent, Left, Height, Text)
	local BackgroundOffset = CoD.ScoreboardSharedBuildablesZombie.BackgroundOffset
	local Widget = LUI.UIElement.new()
	Widget:setLeftRight(true, true, Left, 0)
	Widget:setTopBottom(true, false, 0, Height)
	Parent:addElement(Widget)
	local Background = LUI.UIImage.new()
	Background:setLeftRight(true, true, 0, 0)
	Background:setTopBottom(true, true, 0, 0)
	Background:setRGB(0, 0, 0)
	Background:setAlpha(0.7)
	Widget:addElement(Background)
	local Shine = LUI.UIImage.new()
	Shine:setLeftRight(true, true, 2, -2)
	Shine:setTopBottom(true, false, 2, 7)
	Shine:setImage(RegisterMaterial("white"))
	Shine:setAlpha(0.06)
	Widget:addElement(Shine)
	local FontHeight = CoD.textSize[CoD.ScoreboardSharedBuildablesZombie.FontName]
	local HeaderText = LUI.UIText.new()
	HeaderText:setLeftRight(true, true, BackgroundOffset, 0)
	HeaderText:setTopBottom(false, false, -FontHeight / 2, FontHeight / 2)
	HeaderText:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	HeaderText:setAlpha(0.5)
	HeaderText:setFont(CoD.fonts[CoD.ScoreboardSharedBuildablesZombie.FontName])
	HeaderText:setAlignment(LUI.Alignment.Left)
	HeaderText:setText(Text)
	Widget:addElement(HeaderText)
	return Widget
end
