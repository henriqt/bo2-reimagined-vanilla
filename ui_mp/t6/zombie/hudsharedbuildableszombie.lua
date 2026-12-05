-- shared buildable parts HUD for TranZit, Die Rise and Buried (like the MOTD parts HUD)
require("T6.Zombie.SharedBuildableItemDisplay")
CoD.SharedBuildables = {}
LUI.createMenu.SharedBuildablesArea = function(LocalClientIndex)
	local Menu = CoD.Menu.NewSafeAreaFromState("SharedBuildablesArea", LocalClientIndex)
	Menu:setOwner(LocalClientIndex)
	Menu.scaleContainer = CoD.SplitscreenScaler.new(nil, CoD.Zombie.SplitscreenMultiplier)
	Menu.scaleContainer:setLeftRight(true, false, 0, 0)
	Menu.scaleContainer:setTopBottom(true, false, 0, 0)
	Menu:addElement(Menu.scaleContainer)
	local DisplayContainer = LUI.UIElement.new()
	DisplayContainer:setLeftRight(true, true, 0, 0)
	DisplayContainer:setTopBottom(true, true, 0, 0)
	local Display = CoD.SharedBuildableItemDisplay.new(DisplayContainer)
	if Display then
		Menu.scaleContainer:addElement(Display)
		if not CoD.Zombie.LocalSplitscreenMultiplePlayers then
			CoD.SharedBuildableItemDisplay.AddDisplayContainer(Display, CoD.SharedBuildableItemDisplay.GetContainerSize() / 4, false)
			Display.shouldFadeOutQuestStatus = true
			Display.highlightRecentItem = true
		end
	end
	Menu:registerEventHandler("hud_update_refresh", CoD.SharedBuildables.UpdateVisibility)
	Menu:registerEventHandler("hud_update_bit_" .. CoD.BIT_HUD_VISIBLE, CoD.SharedBuildables.UpdateVisibility)
	Menu:registerEventHandler("hud_update_bit_" .. CoD.BIT_EMP_ACTIVE, CoD.SharedBuildables.UpdateVisibility)
	Menu:registerEventHandler("hud_update_bit_" .. CoD.BIT_DEMO_CAMERA_MODE_MOVIECAM, CoD.SharedBuildables.UpdateVisibility)
	Menu:registerEventHandler("hud_update_bit_" .. CoD.BIT_DEMO_ALL_GAME_HUD_HIDDEN, CoD.SharedBuildables.UpdateVisibility)
	Menu:registerEventHandler("hud_update_bit_" .. CoD.BIT_IN_VEHICLE, CoD.SharedBuildables.UpdateVisibility)
	Menu:registerEventHandler("hud_update_bit_" .. CoD.BIT_IN_GUIDED_MISSILE, CoD.SharedBuildables.UpdateVisibility)
	Menu:registerEventHandler("hud_update_bit_" .. CoD.BIT_IN_REMOTE_KILLSTREAK_STATIC, CoD.SharedBuildables.UpdateVisibility)
	Menu:registerEventHandler("hud_update_bit_" .. CoD.BIT_AMMO_COUNTER_HIDE, CoD.SharedBuildables.UpdateVisibility)
	Menu:registerEventHandler("hud_update_bit_" .. CoD.BIT_IS_FLASH_BANGED, CoD.SharedBuildables.UpdateVisibility)
	Menu:registerEventHandler("hud_update_bit_" .. CoD.BIT_UI_ACTIVE, CoD.SharedBuildables.UpdateVisibility)
	Menu:registerEventHandler("hud_update_bit_" .. CoD.BIT_SPECTATING_CLIENT, CoD.SharedBuildables.UpdateVisibility)
	Menu:registerEventHandler("hud_update_bit_" .. CoD.BIT_SCOREBOARD_OPEN, CoD.SharedBuildables.UpdateVisibility)
	Menu:registerEventHandler("hud_update_bit_" .. CoD.BIT_PLAYER_DEAD, CoD.SharedBuildables.UpdateVisibility)
	Menu:registerEventHandler("hud_update_bit_" .. CoD.BIT_IS_SCOPED, CoD.SharedBuildables.UpdateVisibility)
	Menu.visible = true
	return Menu
end

CoD.SharedBuildables.UpdateVisibility = function(Menu, ClientInstance)
	local Controller = ClientInstance.controller
	if UIExpression.IsVisibilityBitSet(Controller, CoD.BIT_HUD_VISIBLE) == 1 and UIExpression.IsVisibilityBitSet(Controller, CoD.BIT_EMP_ACTIVE) == 0 and UIExpression.IsVisibilityBitSet(Controller, CoD.BIT_DEMO_CAMERA_MODE_MOVIECAM) == 0 and UIExpression.IsVisibilityBitSet(Controller, CoD.BIT_DEMO_ALL_GAME_HUD_HIDDEN) == 0 and UIExpression.IsVisibilityBitSet(Controller, CoD.BIT_IN_VEHICLE) == 0 and UIExpression.IsVisibilityBitSet(Controller, CoD.BIT_IN_GUIDED_MISSILE) == 0 and UIExpression.IsVisibilityBitSet(Controller, CoD.BIT_IN_REMOTE_KILLSTREAK_STATIC) == 0 and UIExpression.IsVisibilityBitSet(Controller, CoD.BIT_AMMO_COUNTER_HIDE) == 0 and UIExpression.IsVisibilityBitSet(Controller, CoD.BIT_IS_FLASH_BANGED) == 0 and UIExpression.IsVisibilityBitSet(Controller, CoD.BIT_UI_ACTIVE) == 0 and UIExpression.IsVisibilityBitSet(Controller, CoD.BIT_SCOREBOARD_OPEN) == 0 and UIExpression.IsVisibilityBitSet(Controller, CoD.BIT_IS_SCOPED) == 0 and (not CoD.IsShoutcaster(Controller) or CoD.ExeProfileVarBool(Controller, "shoutcaster_scorestreaks") and Engine.IsSpectatingActiveClient(Controller)) and CoD.FSM_VISIBILITY(Controller) == 0 then
		if Menu.visible ~= true then
			Menu:setAlpha(1)
			Menu.m_inputDisabled = nil
			Menu.visible = true
		end
	elseif Menu.visible == true then
		Menu:setAlpha(0)
		Menu.m_inputDisabled = true
		Menu.visible = nil
	end
	Menu:dispatchEventToChildren(ClientInstance)
end
