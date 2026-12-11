require("T6.CoDBase")
require("T6.HUD.OffhandIcons")
require("T6.HUD.AmmoCounter")
require("T6.HUD.DeadSpectate")
require("T6.HUD.GameMessages")
require("T6.HUD.GameTimer")
require("T6.HUD.GrenadeEffect")
require("T6.HUD.InGameMenus")
require("T6.HUD.Killcam")
require("T6.HUD.ManageSegments")
require("T6.HUD.Migration")
require("T6.HUD.ReaperHUD")
require("T6.HUD.ScoreBoard")
require("T6.HUD.ScoreFeed")
require("T6.HUD.TurretHUD")
require("T6.HUD.Spectate")
require("T6.HUD.WeaponLabel")
require("T6.HUD.Loading")
if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false then
	require("T6.HUD.DemoHighlightReel")
	require("T6.HUD.DemoHUD")
	require("T6.HUD.DemoInGame")
	require("T6.HUD.DemoPopup")
end
if CoD.isZombie == true then
	require("T6.Zombie.BaseZombie")
	require("T6.Zombie.Hud3DScoreBoardZombie")
	require("T6.Zombie.HudBuildablesZombie")
	require("T6.Zombie.HudCompetitiveScoreboardZombie")
	require("T6.Zombie.HudDPadAreaZombie")
	require("T6.Zombie.HudPerksZombie")
	require("T6.Zombie.HudPowerUpsZombie")
	require("T6.Zombie.HudRoundStatusZombie")
	require("T6.Zombie.HudTimerZombie")
	require("T6.Zombie.OtherAmmoCounters")

	-- Overheated: the text pulses between white and red, like the low ammo warning of other weapons.
	-- Vanilla painted it red and, because of the "pluse_low" typo, the pulse stopped after the
	-- first cycle (solid red). It also pulses while the trigger is held at 100% (GSC warning: data 1 = on, 0/2 = off).
	CoD.OtherAmmoCounters.HeatPulseDim = function(element, event)
		if (event and event.interrupted) or not element.heatPulsing then
			return
		end
		element:beginAnimation("heat_dim", CoD.OtherAmmoCounters.LowAmmoFadeTime)
		-- pulse to red, like low ammo
		element:setRGB(1, 0, 0)
	end

	CoD.OtherAmmoCounters.HeatPulseBright = function(element, event)
		if (event and event.interrupted) or not element.heatPulsing then
			return
		end
		element:beginAnimation("heat_bright", CoD.OtherAmmoCounters.LowAmmoFadeTime)
		element:setRGB(1, 1, 1)
	end

	-- Same as the vanilla function, but ignores overheat events without heatPercent: the Jet Gun is now a weapon
	-- and the Reimagined hud_update_overheat event reached the vanilla D-pad counter and crashed it (nil .. "%").
	CoD.OtherAmmoCounters.UpdateHeat = function(Widget, ClientInstance)
		local label = Widget.ammoLabel

		if ClientInstance.data ~= nil then
			Widget.heatLatch = ClientInstance.data[1] == 1 or nil
		end

		if ClientInstance.heatPercent ~= nil then
			Widget.heatPercent = ClientInstance.heatPercent
			Widget.engineOverheat = ClientInstance.overheat == true or nil
		end

		if Widget.heatPercent == nil then
			return
		end

		local heatPercent = Widget.heatPercent
		if Widget.heatLatch then
			heatPercent = 100
		end
		label:setText(math.floor(heatPercent) .. "%")

		local overheat = Widget.heatLatch or Widget.engineOverheat

		if not label.heatHandlers then
			label.heatHandlers = true
			label:registerEventHandler("transition_complete_heat_dim", CoD.OtherAmmoCounters.HeatPulseBright)
			label:registerEventHandler("transition_complete_heat_bright", CoD.OtherAmmoCounters.HeatPulseDim)
		end

		if overheat and not label.heatPulsing then
			label.heatPulsing = true
			label:completeAnimation()
			label:setAlpha(1)
			label:setRGB(1, 1, 1)
			CoD.OtherAmmoCounters.HeatPulseDim(label)
		elseif not overheat and label.heatPulsing then
			label.heatPulsing = nil
			label:completeAnimation()
			label:setAlpha(1)
		end

		-- the color is part of the pulse: only go back to white when not pulsing
		if not label.heatPulsing then
			label:setRGB(CoD.OtherAmmoCounters.NormalColor.r, CoD.OtherAmmoCounters.NormalColor.g, CoD.OtherAmmoCounters.NormalColor.b)
		end
	end

	-- Low ammo: the whole ammo counter pulses between white and red (like Buried, MOTD and Origins),
	-- on every map and weapon. The vanilla Tranzit counter only pulsed its transparency.
	CoD.AmmoCounter.UpdateAmmoOriginal = CoD.AmmoCounter.UpdateAmmo
	CoD.AmmoCounter.UpdateAmmo = function(Widget, ClientInstance)
		local label = Widget.ammoLabel
		if label ~= nil and not label.lowAmmoRed then
			label.lowAmmoRed = true
			label:registerAnimationState("default", {
				alpha = 1,
				red = 1,
				green = 1,
				blue = 1
			})
			label:registerAnimationState("pulse_low", {
				alpha = 1,
				red = 1,
				green = 1,
				blue = 1
			})
			label:registerAnimationState("pulse_high", {
				alpha = 1,
				red = 1,
				green = 0,
				blue = 0
			})
		end
		CoD.AmmoCounter.UpdateAmmoOriginal(Widget, ClientInstance)
	end

	-- weapon switched: release the GSC 100% warning
	CoD.OtherAmmoCounters.UpdateVisibilityOriginal = CoD.OtherAmmoCounters.UpdateVisibility
	CoD.OtherAmmoCounters.UpdateVisibility = function(Widget, ClientInstance)
		if ClientInstance.weapon ~= nil and ClientInstance.weapon ~= Widget.weapon then
			Widget.heatLatch = nil
		end
		CoD.OtherAmmoCounters.UpdateVisibilityOriginal(Widget, ClientInstance)
	end

	-- With keyboard/mouse the D-pad keeps its controller look (circle, arrows and items in the
	-- D-pad positions). Vanilla hid the circle and listed the items with the key next to them.
	-- Now only the key is shown, small, on the top right corner of each item (same spot on every side).
	-- a bit smaller than the item count text (CoD.textSize.Default, 19-21 depending on resolution)
	CoD.DPadArea.KeyPromptHeight = CoD.textSize.Default - 3
	CoD.DPadArea.PositionKeyPrompt = function(Slot)
		local prompt = Slot.keyPrompt
		local h = CoD.DPadArea.KeyPromptHeight
		prompt:setLeftRight(false, true, -60, 4)
		prompt:setTopBottom(true, false, -4, h - 4)
		prompt:setAlignment(LUI.Alignment.Right)
	end

	CoD.DPadArea.ActionSlotInputSourceChanged = function(Slot, Event)
		if not CoD.isPC then
			return
		end
		Slot:animateToState("default")
		if Slot.keyPrompt == nil then
			return
		end
		if CoD.useController and Event.source == 0 then
			Slot.keyPrompt:setAlpha(0)
		else
			CoD.DPadArea.PositionKeyPrompt(Slot)
			CoD.DPadArea.SetKeyBind(Slot)
			Slot.keyPrompt:setAlpha(0.8)
		end
	end

	CoD.DPadArea.InputSourceChanged = function(Widget, Event)
		if not CoD.isPC then
			return
		end
		if Widget.carouselArrows ~= nil then
			Widget.carouselArrows:setAlpha(1)
		end
		if Widget.circleBackground ~= nil then
			Widget.circleBackground:setAlpha(1)
		end
		if Widget.actionSlots ~= nil then
			for _, Slot in pairs(Widget.actionSlots) do
				CoD.DPadArea.ActionSlotInputSourceChanged(Slot, Event)
			end
		end
	end
else
	require("T6.VcsMenu")
	require("T6.HUD.AirVehicleHUD")
	require("T6.HUD.AITank")
	require("T6.HUD.AmmoArea")
	require("T6.HUD.BombTimer")
	require("T6.HUD.ChopperGunnerHUD")
	require("T6.HUD.HUDDigit")
	require("T6.HUD.IngameVoipDock")
	require("T6.HUD.NamePlate")
	require("T6.HUD.PredatorHUD")
	require("T6.HUD.QRDrone")
	require("T6.HUD.RewardSelection")
	require("T6.HUD.ScoreArea")
	require("T6.HUD.ScoreBottomLeft")
	require("T6.HUD.ScorePopup")
	require("T6.HUD.NotificationPopups")
	require("T6.HUD.Compass")
	require("T6.HUD.gametypes.GametypeBase")
	require("T6.HUD.gametypes.ctf")
	require("T6.HUD.gametypes.dem")
	require("T6.HUD.gametypes.dom")
	require("T6.HUD.gametypes.hq")
	require("T6.HUD.gametypes.koth")
	require("T6.HUD.gametypes.oic")
	require("T6.HUD.gametypes.oneflag")
	require("T6.Menus.LiveStream")
end
if CoD.isWIIU or CoD.isPC then
	require("T6.LiveNotification")
end
if CoD.isWIIU then
	require("T6.WiiUSystemServices")
end
local HUD_OpenIngameMenu, HUD_SetupEventHandlers, HUD_KillcamUpdate, HUD_UpdateKillstreakHud, HUD_ForceKillKillstreakHud, HUD_SelectingLocationUpdate, HUD_GameEndedUpdate, HUD_ReloadShoutcasterHud, HUD_UpdateVehicleHud, HUD_FactionPopup, FactionPopupAddTextEvent, f0_local11, f0_local12 = nil

function HUD_IngameMenuClosed() end

LUI.createMenu.HUD = function(LocalClientIndex)
	local HUDWidget = CoD.Menu.NewFromState("HUD", {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0,
	})
	if not LUI.roots.UIRootFull.safeAreaOverlay then
		LUI.roots.UIRootFull.safeAreaOverlay = CoD.SetupSafeAreaOverlay()
		LUI.roots.UIRootFull:addElement(LUI.roots.UIRootFull.safeAreaOverlay)
	end
	HUDWidget:setOwner(LocalClientIndex)
	HUDWidget.controller = LocalClientIndex
	HUD_SetupEventHandlers(HUDWidget)
	HUDWidget:registerEventHandler("debug_reload", HUD_DebugReload)
	HUDWidget:registerEventHandler("update_safe_area", HUD_UpdateSafeArea)
	if CoD.isWIIU then
		HUDWidget:registerEventHandler("occlusion_change", HUD_OcclusionChange)
	end
	if CoD.isPC then
		Engine.Exec(LocalClientIndex, "ui_keyboard_cancel")
		Engine.SetForceMouseRootFull(false)
	end
	Engine.PlayMenuMusic("")
	HUDWidget.loadingMenu = LUI.createMenu.Loading(LocalClientIndex)
	HUDWidget:addElement(HUDWidget.loadingMenu)
	return HUDWidget
end

function HUD_UpdateSafeArea(HUDWidget, ClientInstance)
	if HUDWidget.SpectateHUD ~= nil then
		HUDWidget.SpectateHUD:processEvent(ClientInstance)
	end
	HUDWidget:dispatchEventToChildren(ClientInstance)
end

function HUD_OcclusionChange(HUDWidget, ClientInstance)
	CoD.Menu.OcclusionChange(HUDWidget, ClientInstance)
	Engine.EnableWiiURemotePointer(ClientInstance.controller, not ClientInstance.occluded)
end

HUD_SetupEventHandlers = function(HUDWidget)
	HUD_SetupEventHandlers_Common(HUDWidget)
	if CoD.isZombie == false then
		HUD_SetupEventHandlers_Multiplayer(HUDWidget)
	else
		HUD_SetupEventHandlers_Zombie(HUDWidget)
	end
end

function HUD_Hide(HUDWidget, ClientInstance)
	HUDWidget:setAlpha(0)
end

function HUD_Show(HUDWidget, ClientInstance)
	HUDWidget:setAlpha(1)
end

local WiiToggleFriends = function(HUDWidget, ClientInstance)
	if LUI.roots["UIRoot" .. ClientInstance.controller].ingameFriendsList then
		LUI.roots[rootName]:processEvent({
			name = "closeFriendsList",
			controller = ClientInstance.controller,
		})
		LUI.roots[rootName]:processEvent({
			name = "closeallpopups",
			controller = ClientInstance.controller,
		})
	else
		HUDWidget:openPopup("FriendsList", ClientInstance.controller)
	end
end

local PCInputSourceChanged = function(HUDWidget, ClientInstance)
	if HUDWidget.scoreBoard then
		HUDWidget.scoreBoard:processEvent(ClientInstance)
	end
	HUDWidget:dispatchEventToChildren(ClientInstance)
end

function HUD_SetupEventHandlers_Common(HUDWidget)
	HUDWidget:registerEventHandler("destroy_hud", HUD_DestroyHUD)
	HUDWidget:registerEventHandler("first_snapshot", HUD_FirstSnapshot)
	HUDWidget:registerEventHandler("open_ingame_menu", HUD_OpenIngameMenu)
	HUDWidget:registerEventHandler("close_ingame_menu", HUD_CloseInGameMenu)
	HUDWidget:registerEventHandler("open_scoreboard_menu", HUD_OpenScoreBoard)
	HUDWidget:registerEventHandler("close_scoreboard_menu", HUD_CloseScoreBoard)
	HUDWidget:registerEventHandler("open_migration_menu", HUD_StartMigration)
	HUDWidget:registerEventHandler("spectate_hide_gamehud", HUD_Hide)
	HUDWidget:registerEventHandler("spectate_show_gamehud", HUD_Show)
	HUDWidget:registerEventHandler("fullscreen_viewport_start", HUD_FullscreenStart)
	HUDWidget:registerEventHandler("fullscreen_viewport_stop", HUD_FullscreenStop)
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false then
		HUDWidget:registerEventHandler("activate_demo_information_screen", CoD.DemoHUD.ActivateInformationScreen)
		HUDWidget:registerEventHandler("open_demo_ingame_menu", CoD.DemoInGame.Open)
		HUDWidget:registerEventHandler("open_dollycam_marker_options", CoD.DemoPopup.OpenDollyCamMarkerOptionsPopup)
		HUDWidget:registerEventHandler("open_demo_save_popup", CoD.DemoPopup.OpenSavePopup)
		HUDWidget:registerEventHandler("open_demo_manage_segments", CoD.ManageSegments.Open)
	end
	if CoD.isWIIU or CoD.isPC then
		HUDWidget:registerEventHandler("live_notification", CoD.LiveNotifications.NotifyMessage)
	end
	if CoD.isWIIU then
		HUDWidget:registerEventHandler("drc_toggle_friends", WiiToggleFriends)
	end
	if CoD.isPC then
		HUDWidget:registerEventHandler("input_source_changed", PCInputSourceChanged)
	end
end

function HUD_SetupEventHandlers_Multiplayer(HUDWidget)
	HUDWidget:registerEventHandler("hud_update_killstreak_hud", HUD_UpdateKillstreakHud)
	HUDWidget:registerEventHandler("hud_force_kill_killstreak_hud", HUD_ForceKillKillstreakHud)
	HUDWidget:registerEventHandler("hud_update_vehicle", HUD_UpdateVehicleHud)
	HUDWidget:registerEventHandler("faction_popup", HUD_FactionPopup)
	HUDWidget:registerEventHandler("hud_update_team_change", HUD_UpdateRefresh)
	HUDWidget:registerEventHandler("hud_update_bit_" .. CoD.BIT_SPECTATING_CLIENT, HUD_UpdateRefresh)
	HUDWidget:registerEventHandler("hud_update_bit_" .. CoD.BIT_TEAM_SPECTATOR, HUD_UpdateRefresh)
	HUDWidget:registerEventHandler("hud_update_spectate", HUD_UpdateRefresh)
	HUDWidget:registerEventHandler("hud_update_bit_" .. CoD.BIT_UI_ACTIVE, HUD_UpdateRefresh)
	HUDWidget:registerEventHandler("hud_update_bit_" .. CoD.BIT_GAME_ENDED, HUD_GameEndedUpdate)
	HUDWidget:registerEventHandler("hud_update_refresh", HUD_UpdateRefresh)
	HUDWidget:registerEventHandler("hud_update_bit_" .. CoD.BIT_IN_KILLCAM, HUD_UpdateRefresh)
	HUDWidget:registerEventHandler("hud_update_bit_" .. CoD.BIT_FINAL_KILLCAM, HUD_UpdateRefresh)
	HUDWidget:registerEventHandler("hud_update_bit_" .. CoD.BIT_ROUND_END_KILLCAM, HUD_UpdateRefresh)
	HUDWidget:registerEventHandler("hud_update_bit_" .. CoD.BIT_SELECTING_LOCATION, HUD_SelectingLocationUpdate)
	HUDWidget:registerEventHandler("reload_shoutcaster_hud", HUD_ReloadShoutcasterHud)
	if CoD.isPC then
		HUDWidget:registerEventHandler("chooseclass_hotkey", HUD_Handle_ChooseClass_HotKey)
	end
end

function HUD_SetupEventHandlers_Zombie(HUDWidget)
	CoD.Zombie.IsSurvivalUsingCIAModel = false
	HUDWidget:registerEventHandler("hud_update_survival_team", HUD_UpdateSurvivalTeamZombie)
	HUDWidget:registerEventHandler("allow_round_animation", HUD_AllowRoundAnimation)
	HUDWidget:registerEventHandler("get_dvar", HUD_GetDvar)
end

function HUD_GetDvar(HUDWidget, ClientInstance)
	local dvarKey = Engine.GetIString(ClientInstance.data[1], "CS_LOCALIZED_STRINGS")
	Engine.SendMenuResponse(HUDWidget.controller, dvarKey, UIExpression.DvarString(nil, dvarKey .. "_settings"))
end

function HUD_AllowRoundAnimation(HUDWidget, ClientInstance)
	CoD.Zombie.AllowRoundAnimation = ClientInstance.allow
end

function HUD_UpdateSurvivalTeamZombie(HUDWidget, ClientInstance)
	CoD.Zombie.IsSurvivalUsingCIAModel = ClientInstance.data[1] == 1

	local ClientNum = Engine.GetClientNum(ClientInstance.controller)
	ClientInstance.team = Engine.GetTeamID(ClientInstance.controller, ClientNum)

	HUDWidget:dispatchEventToChildren(ClientInstance)
end

function HUD_FirstSnapshot(HUDWidget, ClientInstance)
	HUDWidget:dispatchEventToChildren({
		name = "close_all_popups",
		controller = ClientInstance.controller,
	})
	HUDWidget:removeAllChildren()
	HUDWidget:setOwner(ClientInstance.controller)
	HUDWidget.controller = ClientInstance.controller
	HUD_FirstSnapshot_Common(HUDWidget, ClientInstance)
	if CoD.isZombie == false then
		HUD_FirstSnapshot_Multiplayer(HUDWidget, ClientInstance)
	else
		HUD_FirstSnapshot_Zombie(HUDWidget, ClientInstance)
	end

	HUDWidget.deadSpectateMenu = LUI.createMenu.DeadSpectate(ClientInstance.controller)
	HUDWidget.deadSpectateMenu.forceShowDeadSpectateHud = false
	HUDWidget.deadSpectateMenu:registerEventHandler("show_dead_spectate_hud", CoD.DeadSpectate.ShowDeadSpectateHud)
	HUDWidget.deadSpectateMenu:registerEventHandler("hide_dead_spectate_hud", CoD.DeadSpectate.HideDeadSpectateHud)
	HUDWidget:addElement(HUDWidget.deadSpectateMenu)

	Engine.ForceHUDRefresh(ClientInstance.controller)
end

CoD.DeadSpectate.UpdateVisibility = function(DeadSpectateWidget, ClientInstance)
	if DeadSpectateWidget.forceShowDeadSpectateHud and UIExpression.IsVisibilityBitSet(ClientInstance.controller, CoD.BIT_UI_ACTIVE) == 0 then
		if not DeadSpectateWidget.visible then
			DeadSpectateWidget:setAlpha(1)
			DeadSpectateWidget.visible = true
		end
		CoD.DeadSpectate.Update(DeadSpectateWidget, ClientInstance)
		return
	end

	if UIExpression.IsVisibilityBitSet(ClientInstance.controller, CoD.BIT_TEAM_SPECTATOR) == 0 and UIExpression.IsVisibilityBitSet(ClientInstance.controller, CoD.BIT_SPECTATING_CLIENT) == 1 and UIExpression.IsVisibilityBitSet(ClientInstance.controller, CoD.BIT_DRAW_SPECTATOR_MESSAGES) == 1 and UIExpression.IsVisibilityBitSet(ClientInstance.controller, CoD.BIT_IN_KILLCAM) == 0 and UIExpression.IsVisibilityBitSet(ClientInstance.controller, CoD.BIT_FINAL_KILLCAM) == 0 and UIExpression.IsVisibilityBitSet(ClientInstance.controller, CoD.BIT_UI_ACTIVE) == 0 then
		if not DeadSpectateWidget.visible then
			DeadSpectateWidget:setAlpha(1)
			DeadSpectateWidget.visible = true
		end
		CoD.DeadSpectate.Update(DeadSpectateWidget, ClientInstance)
	elseif DeadSpectateWidget.visible then
		DeadSpectateWidget:setAlpha(0)
		DeadSpectateWidget.visible = nil
	end
end

CoD.DeadSpectate.ShowDeadSpectateHud = function(DeadSpectateWidget, ClientInstance)
	DeadSpectateWidget.forceShowDeadSpectateHud = true
	CoD.DeadSpectate.UpdateVisibility(DeadSpectateWidget, ClientInstance)
end

CoD.DeadSpectate.HideDeadSpectateHud = function(DeadSpectateWidget, ClientInstance)
	DeadSpectateWidget.forceShowDeadSpectateHud = false
	CoD.DeadSpectate.UpdateVisibility(DeadSpectateWidget, ClientInstance)
end

function HUD_StartMigration(HUDWidget, ClientInstance)
	HUDWidget:removeAllChildren()
	HUDWidget:addElement(LUI.createMenu.migration_ingame(ClientInstance.controller, HUDWidget))
end

function HUD_FirstSnapshot_Common(HUDWidget, ClientInstance)
	local safeArea = CoD.Menu.NewSafeAreaFromState("hud_safearea", ClientInstance.controller)
	HUDWidget:addElement(safeArea)
	HUDWidget.safeArea = safeArea

	local f17_local1 = CoD.GrenadeEffect.new()
	f17_local1:setLeftRight(true, true, 0, 0)
	f17_local1:setTopBottom(true, true, 0, 0)
	HUDWidget:addElement(f17_local1)
	if CoD.isZombie == true then
		CoD.Zombie.SoloQuestMode = false
		local f17_local2 = Engine.PartyGetPlayerCount()
		if f17_local2 == 1 and (CoD.isOnlineGame() == false or Engine.GameModeIsMode(CoD.GAMEMODE_PRIVATE_MATCH) == false) then
			CoD.Zombie.SoloQuestMode = true
		end
		if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == true and f17_local2 > 2 then
			CoD.Zombie.LocalSplitscreenMultiplePlayers = true
		end
	end
	HUD_CloseScoreBoard(HUDWidget, ClientInstance)
	HUDWidget.scoreBoard = LUI.createMenu.Scoreboard(ClientInstance.controller)
	HUDWidget.scoreboardUpdateTimer = LUI.UITimer.new(1000, {
		name = "update_scoreboard",
		controller = ClientInstance.controller,
	}, false)
end

function HUD_FirstSnapshot_Multiplayer(HUDWidget, ClientInstance)
	if Engine.GetGametypeSetting("loadoutKillstreaksEnabled") == 1 then
		HUDWidget:addElement(LUI.createMenu.RewardSelection(ClientInstance.controller))
	end
	HUDWidget:addElement(LUI.createMenu.ScoreBottomLeft(ClientInstance.controller))
	HUDWidget:addElement(LUI.createMenu.AmmoArea(ClientInstance.controller))
	local f18_local0 = "gametype_" .. UIExpression.DvarString(nil, "g_gametype")
	local f18_local1 = LUI.createMenu[f18_local0]
	if f18_local1 ~= nil then
		HUDWidget:addElement(f18_local1(ClientInstance.controller))
	else
		HUDWidget:addElement(CoD.GametypeBase.new(f18_local0, ClientInstance.controller))
	end
	local f18_local2 = nil
	if CoD.isZombie == true then
		f18_local2 = CoD.ScorePopup.new({
			leftAnchor = true,
			rightAnchor = true,
			left = 0,
			right = 0,
			topAnchor = true,
			bottomAnchor = true,
			top = 0,
			bottom = 0,
		})
	else
		f18_local2 = CoD.ScorePopup.new({
			leftAnchor = true,
			rightAnchor = true,
			left = 0,
			right = 0,
			topAnchor = true,
			bottomAnchor = true,
			top = 0,
			bottom = 0,
		})
	end
	HUDWidget:addElement(f18_local2)
	HUDWidget:addElement(LUI.createMenu.NotificationPopups(ClientInstance.controller))
	CoD.Compass.AddMinimap(HUDWidget)
	local f18_local3 = 5
	HUDWidget.ingameTalker = CoD.IngameVoipDock.New()
	HUDWidget.ingameTalker:setLeftRight(false, true, f18_local3, f18_local3 + CoD.IngameVoipDock.IconWidth)
	HUDWidget.ingameTalker:setTopBottom(true, false, 0, CoD.IngameVoipDock.IconWidth)
	HUDWidget.miniMapContainer:addElement(HUDWidget.ingameTalker)
	if not Engine.IsSplitscreen() then
		CoD.GameMessages.AddObituaryWindow(HUDWidget, {
			leftAnchor = true,
			rightAnchor = false,
			left = 13,
			right = 277,
			topAnchor = false,
			bottomAnchor = true,
			top = -249,
			bottom = -149,
		})
	end
	CoD.GameMessages.BoldGameMessagesWindow(HUDWidget, {
		leftAnchor = false,
		rightAnchor = false,
		left = 0,
		right = 0,
		topAnchor = false,
		bottomAnchor = false,
		top = 50,
		bottom = 70,
	})
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false then
		CoD.LiveStream.AddInGameStatusWidget(HUDWidget, ClientInstance.controller, {
			leftAnchor = false,
			rightAnchor = true,
			left = -200,
			right = 0,
			topAnchor = true,
			bottomAnchor = false,
			top = 0,
			bottom = 150,
		})
		CoD.DemoHUD.AddHUDWidgets(HUDWidget, ClientInstance)
	end
end

-- vanilla D-pad visibility + hidden in afterlife (MOTD)
function DPadArea_UpdateVisibilityAfterlife(Widget, Event)
	CoD.DPadArea.UpdateVisibility(Widget, Event)
	if UIExpression.IsVisibilityBitSet(Event.controller, CoD.BIT_IS_PLAYER_IN_AFTERLIFE) == 1 and Widget.visible == true then
		Widget:setAlpha(0)
		Widget.m_inputDisabled = true
		Widget.visible = nil
	end
end

function HUD_FirstSnapshot_Zombie(HUDWidget, ClientInstance)
	local Widget = LUI.UIElement.new()
	Widget:setLeftRight(true, true, 0, 0)
	Widget:setTopBottom(true, true, 0, 0)
	HUDWidget:addElement(Widget)

	require("T6.HUD.gametypes.GametypeBase")
	require("T6.Zombie.HudReimaginedWaypoint")
	Widget:addElement(LUI.createMenu.TombstoneWaypointArea(ClientInstance.controller))
	Widget:addElement(LUI.createMenu.PlayerAliveWaypointArea(ClientInstance.controller))
	Widget:addElement(LUI.createMenu.PlayerDownWaypointArea(ClientInstance.controller))
	Widget:addElement(LUI.createMenu.PlayerReviveWaypointArea(ClientInstance.controller))
	Widget:addElement(LUI.createMenu.PlayerCloneWaypointArea(ClientInstance.controller))
	Widget:addElement(LUI.createMenu.PlayerEnemyHeadIconArea(ClientInstance.controller))
	Widget:addElement(LUI.createMenu.PlayerEnemyAliveWaypointArea(ClientInstance.controller))
	Widget:addElement(LUI.createMenu.PlayerObjectiveWaypointArea(ClientInstance.controller))
	Widget:addElement(LUI.createMenu.GameModeObjectiveWaypointArea(ClientInstance.controller))
	Widget:addElement(LUI.createMenu.PlayerEnemyNearbyArea(ClientInstance.controller))

	if CoD.Zombie.IsDLCMap(CoD.Zombie.DLC3Maps) then
		Widget:registerEventHandler("time_bomb_hud_toggle", HUD_ToggleZombieHudContainer)
	end

	if CoD.Zombie.IsDLCMap(CoD.Zombie.DLC2Maps) then
		if CoD.Zombie.GAMETYPE_ZCLASSIC == Dvar.ui_gametype:get() then
			require("T6.Zombie.HudCraftablesZombie")
			Widget:addElement(LUI.createMenu.CraftablesArea(ClientInstance.controller))
		end
		require("T6.Zombie.HudAfterlifeDisplay")
		local f19_local1 = LUI.createMenu.AfterlifeArea(ClientInstance.controller)
		f19_local1:setUseGameTime(true)
		-- starts hidden so it does not flash when entering the map (like the D-pad)
		f19_local1:setAlpha(0)
		f19_local1.visible = nil
		Widget:addElement(f19_local1)
	elseif CoD.Zombie.IsDLCMap(CoD.Zombie.DLC4Maps) then
		if CoD.Zombie.GAMETYPE_ZCLASSIC == Dvar.ui_gametype:get() then
			require("T6.Zombie.HudCraftablesTombZombie")
			Widget:addElement(LUI.createMenu.CraftablesTombArea(ClientInstance.controller))
			require("T6.Zombie.TombCaptureZoneDisplay")
			Widget:addElement(LUI.createMenu.TombCaptureZoneDisplay(ClientInstance.controller))
			if not CoD.Zombie.LocalSplitscreenMultiplePlayers then
				require("T6.Zombie.HudChallengeMedals")
				Widget:addElement(LUI.createMenu.ChallengeMedalsArea(ClientInstance.controller))
			end
		end
	else
		Widget:addElement(LUI.createMenu.BuildablesArea(ClientInstance.controller))
		-- shared parts (MOTD/Origins style) on Tranzit, Die Rise and Buried
		require("T6.Zombie.SharedBuildableItemDisplay")
		if CoD.SharedBuildableItemDisplay.IsSharedMap() then
			require("T6.Zombie.HudSharedBuildablesZombie")
			Widget:addElement(LUI.createMenu.SharedBuildablesArea(ClientInstance.controller))
		end
	end

	Widget:addElement(LUI.createMenu.PerksArea(ClientInstance.controller))
	Widget:addElement(LUI.createMenu.PowerUpsArea(ClientInstance.controller))

	if CoD.Zombie.IsDLCMap(CoD.Zombie.DLC3Maps) then
		require("T6.Zombie.HudTimeBomb")
		Widget:addElement(LUI.createMenu.TimeBombArea(ClientInstance.controller))
	end
	-- D-pad added before the score, so the character name draws on top
	-- vanilla Tranzit D-pad and ammo counter on every map
	-- MOTD: keep the tactical icon, so the Tomahawk outline and pulse work like the vanilla MOTD ammo area
	local TacticalIcon = nil
	local OffhandIconsNew = CoD.OffhandIcons.new
	if CoD.Zombie.IsDLCMap(CoD.Zombie.DLC2Maps) then
		CoD.OffhandIcons.new = function(HudRef, InstanceRef)
			local Icon = OffhandIconsNew(HudRef, InstanceRef)
			if HudRef == "tactical" then
				TacticalIcon = Icon
			end
			return Icon
		end
	end
	local f19_local2 = LUI.createMenu.DPadArea(ClientInstance.controller)
	CoD.OffhandIcons.new = OffhandIconsNew
	if TacticalIcon then
		-- materials read by the vanilla Tomahawk handlers (CoD.OffhandIcons)
		if not CoD.AmmoAreaZombie then
			CoD.AmmoAreaZombie = {}
		end
		if not CoD.AmmoAreaZombie.TomahawkOutline then
			CoD.AmmoAreaZombie.TomahawkOutline = RegisterMaterial("hud_hatchet_outline_32")
		end
		if not CoD.AmmoAreaZombie.UpgradeTomahawkOutline then
			CoD.AmmoAreaZombie.UpgradeTomahawkOutline = RegisterMaterial("hud_hatchet_outline_32_blue")
		end
		TacticalIcon.iconOutlineImage = CoD.AmmoAreaZombie.TomahawkOutline
		TacticalIcon:registerEventHandler("tomahawk_in_use", CoD.OffhandIcons.UpdateTomahawkInUse)
		TacticalIcon:registerEventHandler("upgraded_tomahawk_in_use", CoD.OffhandIcons.UpgradeTomahawkIcon)
	end
	f19_local2:setUseGameTime(true)
	-- starts hidden so it does not flash when entering the map (Reimagined did the same in AmmoAreaZombie)
	f19_local2:setAlpha(0)
	f19_local2.visible = nil
	Widget:addElement(f19_local2)
	-- D-pad hides in the MOTD afterlife, like the vanilla ammo counter
	f19_local2:registerEventHandler("hud_update_refresh", DPadArea_UpdateVisibilityAfterlife)
	f19_local2:registerEventHandler("hud_update_bit_" .. CoD.BIT_HUD_VISIBLE, DPadArea_UpdateVisibilityAfterlife)
	f19_local2:registerEventHandler("hud_update_bit_" .. CoD.BIT_EMP_ACTIVE, DPadArea_UpdateVisibilityAfterlife)
	f19_local2:registerEventHandler("hud_update_bit_" .. CoD.BIT_DEMO_CAMERA_MODE_MOVIECAM, DPadArea_UpdateVisibilityAfterlife)
	f19_local2:registerEventHandler("hud_update_bit_" .. CoD.BIT_DEMO_ALL_GAME_HUD_HIDDEN, DPadArea_UpdateVisibilityAfterlife)
	f19_local2:registerEventHandler("hud_update_bit_" .. CoD.BIT_IN_VEHICLE, DPadArea_UpdateVisibilityAfterlife)
	f19_local2:registerEventHandler("hud_update_bit_" .. CoD.BIT_IN_GUIDED_MISSILE, DPadArea_UpdateVisibilityAfterlife)
	f19_local2:registerEventHandler("hud_update_bit_" .. CoD.BIT_IN_REMOTE_KILLSTREAK_STATIC, DPadArea_UpdateVisibilityAfterlife)
	f19_local2:registerEventHandler("hud_update_bit_" .. CoD.BIT_AMMO_COUNTER_HIDE, DPadArea_UpdateVisibilityAfterlife)
	f19_local2:registerEventHandler("hud_update_bit_" .. CoD.BIT_IS_FLASH_BANGED, DPadArea_UpdateVisibilityAfterlife)
	f19_local2:registerEventHandler("hud_update_bit_" .. CoD.BIT_UI_ACTIVE, DPadArea_UpdateVisibilityAfterlife)
	f19_local2:registerEventHandler("hud_update_bit_" .. CoD.BIT_SPECTATING_CLIENT, DPadArea_UpdateVisibilityAfterlife)
	f19_local2:registerEventHandler("hud_update_bit_" .. CoD.BIT_SCOREBOARD_OPEN, DPadArea_UpdateVisibilityAfterlife)
	f19_local2:registerEventHandler("hud_update_bit_" .. CoD.BIT_PLAYER_DEAD, DPadArea_UpdateVisibilityAfterlife)
	f19_local2:registerEventHandler("hud_update_bit_" .. CoD.BIT_IS_SCOPED, DPadArea_UpdateVisibilityAfterlife)
	f19_local2:registerEventHandler("hud_update_bit_" .. CoD.BIT_IS_PLAYER_ZOMBIE, DPadArea_UpdateVisibilityAfterlife)
	f19_local2:registerEventHandler("hud_update_bit_" .. CoD.BIT_IS_PLAYER_IN_AFTERLIFE, DPadArea_UpdateVisibilityAfterlife)

	local f19_local1 = LUI.createMenu.CompetitiveScoreboard(ClientInstance.controller)
	f19_local1:setUseGameTime(true)
	Widget:addElement(f19_local1)

	if CoD.Zombie.GAMETYPE_ZCLEANSED == Dvar.ui_gametype:get() then
		local f19_local2 = LUI.createMenu.TimerAreaZM(ClientInstance.controller)
		f19_local2:setUseGameTime(true)
		Widget:addElement(f19_local2)
	else
		local f19_local2 = LUI.createMenu.RoundStatus(ClientInstance.controller)
		f19_local2:setUseGameTime(true)
		Widget:addElement(f19_local2)
	end
	if CoD.Zombie.GAMETYPEGROUP_ZENCOUNTER == UIExpression.DvarString(nil, "ui_zm_gamemodegroup") then
		Widget:addElement(CoD.Hud3DScoreBoardZombie.new({
			leftAnchor = true,
			rightAnchor = true,
			left = 0,
			right = 0,
			topAnchor = true,
			bottomAnchor = true,
			bottom = 0,
			top = 0,
			ui3DWindow = 0,
		}))
	end
	if not Engine.IsSplitscreen() then
		CoD.GameMessages.AddObituaryWindow(HUDWidget, {
			leftAnchor = true,
			rightAnchor = false,
			left = 13,
			right = 277,
			topAnchor = false,
			bottomAnchor = true,
			top = -320,
			bottom = -220,
		})
		CoD.GameMessages.BoldGameMessagesWindow(HUDWidget, {
			leftAnchor = false,
			rightAnchor = false,
			left = 0,
			right = 0,
			topAnchor = true,
			bottomAnchor = false,
			top = 50,
			bottom = 70,
		})
	end
	if Engine.GameModeIsMode(CoD.GAMEMODE_LOCAL_SPLITSCREEN) == false then
		CoD.DemoHUD.AddHUDWidgets(HUDWidget, ClientInstance)
	end

	require("T6.Zombie.HudReimagined")
	Widget:addElement(LUI.createMenu.ReimaginedArea(ClientInstance.controller))
end

function HUD_ToggleZombieHudContainer(HUDWidget, ClientInstance)
	if ClientInstance.newValue == 0 then
		HUDWidget:beginAnimation("fade_in", 500)
		HUDWidget:setAlpha(1)
	else
		HUDWidget:beginAnimation("fade_out", 500)
		HUDWidget:setAlpha(0)
	end
end

HUD_OpenIngameMenu = function(HUDWidget, ClientInstance)
	if HUDWidget.m_inputDisabled then
		return
	elseif ClientInstance.menuName == "class" and Engine.IsMigrating(ClientInstance.controller) == true then
		return
	elseif true == CoD.isZombie then
		if CoD.InGameMenu.m_unpauseDisabled == nil then
			CoD.InGameMenu.m_unpauseDisabled = {}
		end
		CoD.InGameMenu.m_unpauseDisabled[ClientInstance.controller + 1] = 0
		if ClientInstance.unpausable ~= nil and ClientInstance.unpausable == 0 then
			CoD.InGameMenu.m_unpauseDisabled[ClientInstance.controller + 1] = 1
		end
	end
	if ClientInstance.data ~= nil then
		ClientInstance.menuName = Engine.GetIString(ClientInstance.data[1], "CS_SCRIPT_MENUS")
	end
	if HUDWidget.SpectateHUD ~= nil and HUDWidget.SpectateHUD.m_controlsOpen then
		return
	end
	local f21_local0 = LUI.createMenu[ClientInstance.menuName]
	HUDWidget:dispatchEventToChildren(ClientInstance)
	if f21_local0 ~= nil then
		HUDWidget:openPopup(ClientInstance.menuName, ClientInstance.controller)
	end
	if HUDWidget.SpectateHUD ~= nil then
		HUDWidget.SpectateHUD:processEvent({
			name = "spectate_ingame_menu_opened",
		})
	end
end

function HUD_CloseInGameMenu(HUDWidget, ClientInstance)
	if CoD.isZombie == true then
		if CoD.InGameMenu.m_unpauseDisabled == nil then
			CoD.InGameMenu.m_unpauseDisabled = {}
		end
		CoD.InGameMenu.m_unpauseDisabled[ClientInstance.controller + 1] = 0
	end
	if HUDWidget.SpectateHUD ~= nil then
		HUDWidget.SpectateHUD:processEvent({
			name = "spectate_ingame_menu_closed",
		})
	end
	if CoD.isZombie == true then
		Engine.SetActiveMenu(ClientInstance.controller, CoD.UIMENU_NONE)
	end
end

function HUD_OpenScoreBoard(HUDWidget, ClientInstance)
	if CoD.isZombie == true and CoD.InGameMenu.m_unpauseDisabled ~= nil and CoD.InGameMenu.m_unpauseDisabled[ClientInstance.controller + 1] ~= nil and CoD.InGameMenu.m_unpauseDisabled[ClientInstance.controller + 1] > 0 then
		return
	elseif HUDWidget.scoreBoard and (HUDWidget.SpectateHUD == nil or not HUDWidget.SpectateHUD.m_controlsOpen) then
		HUDWidget:addElement(HUDWidget.scoreBoard)
		HUDWidget.scoreBoard:processEvent({
			name = "update_scoreboard",
			controller = ClientInstance.controller,
		})
		HUDWidget:addElement(HUDWidget.scoreboardUpdateTimer)
		if CoD.isZombie == true then
			if HUDWidget.scoreBoard.questItemDisplay then
				HUDWidget.scoreBoard.questItemDisplay:processEvent({
					name = "update_quest_item_display_scoreboard",
					controller = ClientInstance.controller,
				})
			end
			if HUDWidget.scoreBoard.persistentItemDisplay then
				HUDWidget.scoreBoard.persistentItemDisplay:processEvent({
					name = "update_persistent_item_display_scoreboard",
					controller = ClientInstance.controller,
				})
			end
			if HUDWidget.scoreBoard.craftableItemDisplay then
				HUDWidget.scoreBoard.craftableItemDisplay:processEvent({
					name = "update_craftable_item_display_scoreboard",
					controller = ClientInstance.controller,
				})
			end
			if HUDWidget.scoreBoard.captureZoneWheelDisplay then
				HUDWidget.scoreBoard.captureZoneWheelDisplay:processEvent({
					name = "update_capture_zone_wheel_display_scoreboard",
					controller = ClientInstance.controller,
				})
			end
		end
		if HUDWidget.SpectateHUD ~= nil then
			HUDWidget.SpectateHUD:processEvent({
				name = "spectate_scoreboard_opened",
			})
			if HUDWidget.SpectateHUD.m_selectedClientNum ~= nil then
				HUDWidget.scoreBoard:processEvent({
					name = "focus_client",
					controller = ClientInstance.controller,
					clientNum = HUDWidget.SpectateHUD.m_selectedClientNum,
				})
			end
		end
	end
end

function HUD_CloseScoreBoard(HUDWidget, ClientInstance)
	if HUDWidget.scoreBoard then
		HUDWidget.scoreBoard:close()
		HUDWidget.scoreboardUpdateTimer:close()
		HUDWidget.scoreboardUpdateTimer:reset()
		if HUDWidget.SpectateHUD ~= nil then
			HUDWidget.SpectateHUD:processEvent({
				name = "spectate_scoreboard_closed",
			})
		end
	end
end

function HUD_DebugReload(HUDWidget, ClientInstance)
	if HUDWidget.m_eventHandlers.debug_reload ~= HUD_DebugReload then
		HUDWidget:registerEventHandler("debug_reload", HUD_DebugReload)
		HUDWidget:processEvent({
			name = "debug_reload",
		})
		return
	else
		HUDWidget.chopperGunnerHUD = nil
		HUDWidget.predatorHUD = nil
		HUDWidget.reaperHUD = nil
		HUD_SetupEventHandlers(HUDWidget)
		HUD_FirstSnapshot(HUDWidget, {
			controller = HUDWidget.controller,
		})
		Engine.ForceHUDRefresh(HUDWidget.controller)
	end
end

function HUD_UpdateRefresh(HUDWidget, ClientInstance)
	HUD_KillcamUpdate(HUDWidget, ClientInstance)
	HUD_GameEndedUpdate(HUDWidget, ClientInstance)
end

function HUD_FullscreenStart(HUDWidget, ClientInstance)
	HUDWidget.scoreBoard:processEvent(ClientInstance)
	HUDWidget:dispatchEventToChildren(ClientInstance)
end

function HUD_FullscreenStop(HUDWidget, ClientInstance)
	HUDWidget.scoreBoard:processEvent(ClientInstance)
	HUDWidget:dispatchEventToChildren(ClientInstance)
end

function HUD_StartKillcamHud(HUDWidget, ClientInstance)
	if not HUDWidget.killcamHUD then
		HUDWidget.killcamHUD = LUI.createMenu.Killcam(ClientInstance.controller)
		HUDWidget:addElement(HUDWidget.killcamHUD)
		local f29_local0 = LUI.roots.UIRootDrc
		if f29_local0 then
			f29_local0:processEvent({
				name = "killcam_open",
				controller = ClientInstance.controller,
			})
		end
	end
end

function HUD_StopKillcamHud(HUDWidget, ClientInstance)
	if HUDWidget.killcamHUD then
		HUDWidget.killcamHUD:close()
		HUDWidget.killcamHUD = nil
		local f30_local0 = LUI.roots.UIRootDrc
		if f30_local0 then
			f30_local0:processEvent({
				name = "killcam_close",
				controller = ClientInstance.controller,
			})
		end
	end
end

HUD_KillcamUpdate = function(HUDWidget, ClientInstance)
	if UIExpression.IsVisibilityBitSet(ClientInstance.controller, CoD.BIT_IN_KILLCAM) == 1 then
		if HUDWidget.killcamHUD then
			if HUDWidget.killcamHUD.isFinalKillcam ~= UIExpression.IsVisibilityBitSet(ClientInstance.controller, CoD.BIT_FINAL_KILLCAM) then
				HUD_StopKillcamHud(HUDWidget, ClientInstance)
			elseif HUDWidget.killcamHUD.isRoundEndKillcam ~= UIExpression.IsVisibilityBitSet(ClientInstance.controller, CoD.BIT_ROUND_END_KILLCAM) then
				HUD_StopKillcamHud(HUDWidget, ClientInstance)
			end
		end
		HUD_StartKillcamHud(HUDWidget, ClientInstance)
	else
		HUD_StopKillcamHud(HUDWidget, ClientInstance)
	end
	HUDWidget:dispatchEventToChildren(ClientInstance)
end

local f0_local18 = function(f32_arg0)
	local f32_local0
	if Engine.IsSplitscreen() ~= false or Engine.IsDemoShoutcaster() ~= true and (UIExpression.IsVisibilityBitSet(f32_arg0, CoD.BIT_SPECTATING_CLIENT) ~= 1 or UIExpression.IsVisibilityBitSet(f32_arg0, CoD.BIT_TEAM_SPECTATOR) ~= 1 or UIExpression.IsVisibilityBitSet(f32_arg0, CoD.BIT_GAME_ENDED) ~= 0 or UIExpression.IsVisibilityBitSet(f32_arg0, CoD.BIT_UI_ACTIVE) ~= 0) then
		f32_local0 = false
	else
		f32_local0 = true
	end
	return f32_local0
end

HUD_GameEndedUpdate = function(HUDWidget, ClientInstance)
	if f0_local18(ClientInstance.controller) then
		if HUDWidget.SpectateHUD == nil then
			local f33_local0 = CoD.SpectateHUD.new(ClientInstance)
			LUI.roots.UIRootFull:addElement(f33_local0)
			HUDWidget.SpectateHUD = f33_local0
			HUDWidget.SpectateHUD.m_gameHUD = HUDWidget
		end
		CoD.SpectateHUD.update(HUDWidget.SpectateHUD, ClientInstance)
	elseif HUDWidget.SpectateHUD ~= nil then
		HUDWidget.SpectateHUD:close()
		HUDWidget.SpectateHUD = nil
	end
	HUDWidget:dispatchEventToChildren(ClientInstance)
end

HUD_ReloadShoutcasterHud = function(HUDWidget, ClientInstance)
	if HUDWidget.SpectateHUD ~= nil then
		HUDWidget.SpectateHUD:close()
		HUDWidget.SpectateHUD = nil
	end
	HUD_GameEndedUpdate(HUDWidget, ClientInstance)
end

local f0_local19 = function(f35_arg0)
	local f35_local0
	if UIExpression.IsVisibilityBitSet(f35_arg0, CoD.BIT_SELECTING_LOCATION) ~= 1 or UIExpression.IsVisibilityBitSet(f35_arg0, CoD.BIT_SPECTATING_CLIENT) ~= 0 or UIExpression.IsVisibilityBitSet(f35_arg0, CoD.BIT_IS_DEMO_PLAYING) ~= 0 or UIExpression.IsVisibilityBitSet(f35_arg0, CoD.BIT_SCOREBOARD_OPEN) ~= 0 then
		f35_local0 = false
	else
		f35_local0 = true
	end
	return f35_local0
end

HUD_SelectingLocationUpdate = function(HUDWidget, ClientInstance)
	if f0_local19(ClientInstance.controller) then
		if HUDWidget.locationSelectorMap == nil then
			if HUDWidget.selectorContainer == nil then
				HUDWidget.selectorContainer = CoD.SplitscreenScaler.new(nil, 1.3)
				HUDWidget.selectorContainer:setLeftRight(false, false, 0, 0)
				HUDWidget.selectorContainer:setTopBottom(false, false, 0, 0)
				HUDWidget.safeArea:addElement(HUDWidget.selectorContainer)
			end
			HUDWidget.locationSelectorMap = CoD.Compass.new({
				leftAnchor = false,
				rightAnchor = false,
				left = -275,
				right = 275,
				topAnchor = false,
				bottomAnchor = false,
				top = -275,
				bottom = 275,
			}, CoD.COMPASS_TYPE_FULL)
			HUDWidget.selectorContainer:addElement(HUDWidget.locationSelectorMap)
			Engine.BlurWorld(ClientInstance.controller, 2)
		end
	elseif HUDWidget.locationSelectorMap ~= nil then
		HUDWidget.selectorContainer:close()
		HUDWidget.selectorContainer = nil
		HUDWidget.locationSelectorMap:close()
		HUDWidget.locationSelectorMap = nil
		Engine.BlurWorld(ClientInstance.controller, 0)
	end
	HUDWidget:dispatchEventToChildren(ClientInstance)
end

HUD_UpdateKillstreakHud = function(HUDWidget, ClientInstance)
	if ClientInstance.chopperGunner == true then
		if HUDWidget.chopperGunnerHUD == nil then
			local predatorHUD = CoD.ChopperGunnerHUD.new(ClientInstance.controller)
			HUDWidget:addElement(predatorHUD)
			HUDWidget.chopperGunnerHUD = predatorHUD
		end
	else
		HUDWidget.chopperGunnerHUD = nil
	end
	if ClientInstance.reaper == true then
		if HUDWidget.reaperHUD == nil then
			local predatorHUD = CoD.ReaperHUD.new(ClientInstance.controller)
			HUDWidget:addElement(predatorHUD)
			HUDWidget.reaperHUD = predatorHUD
		end
	else
		HUDWidget.reaperHUD = nil
	end
	if ClientInstance.predator == true then
		if HUDWidget.predatorHUD == nil then
			local predatorHUD = CoD.PredatorHUD.new(ClientInstance.controller)
			HUDWidget:addElement(predatorHUD)
			HUDWidget.predatorHUD = predatorHUD
		end
	else
		HUDWidget.predatorHUD = nil
	end
	HUDWidget:dispatchEventToChildren(ClientInstance)
end

HUD_ForceKillKillstreakHud = function(HUDWidget, ClientInstance)
	Engine.DisableSceneFilter(HUDWidget:getOwner(), 4)
end

HUD_UpdateVehicleHud = function(HUDWidget, ClientInstance)
	if HUDWidget.vehicleHUD then
		if HUDWidget.vehicleHUD.vehicleType == ClientInstance.vehicleType then
			return
		end
		HUDWidget.vehicleHUD:close()
		HUDWidget.vehicleHUD = nil
		Engine.DisableSceneFilter(HUDWidget:getOwner(), 4)
	end
	if not ClientInstance.vehicleType then
		return
	end
	local f39_local0 = LUI.createMenu[ClientInstance.vehicleType]
	if f39_local0 then
		HUDWidget.vehicleHUD = f39_local0(HUDWidget:getOwner())
		HUDWidget.vehicleHUD:setPriority(-10)
		HUDWidget.vehicleHUD.vehicleType = ClientInstance.vehicleType
		HUDWidget:addElement(HUDWidget.vehicleHUD)
	end
end

HUD_FactionPopup = function(HUDWidget, ClientInstance)
	local f40_local0 = UIExpression.Team(ClientInstance.controller, "name")
	local f40_local1, f40_local2, f40_local3, f40_local4, f40_local5 = nil
	if f40_local0 == "TEAM_ALLIES" then
		f40_local1 = RegisterMaterial(UIExpression.DvarString(nil, "g_TeamIcon_Allies"))
		f40_local2 = CoD.ScoreFeed.Color1
		f40_local3 = CoD.ScoreFeed.Color2
		f40_local4 = CoD.ScoreFeed.Color3
		f40_local5 = UIExpression.ToUpper(nil, Engine.Localize(Engine.GetIString(ClientInstance.data[1], "CS_LOCALIZED_STRINGS"), Dvar.g_TeamName_Allies:get()))
	elseif f40_local0 == "TEAM_AXIS" then
		f40_local1 = RegisterMaterial(UIExpression.DvarString(nil, "g_TeamIcon_Axis"))
		f40_local2 = CoD.ScoreFeed.ScoreStreakColor1
		f40_local3 = CoD.ScoreFeed.ScoreStreakColor2
		f40_local4 = CoD.ScoreFeed.ScoreStreakColor3
		f40_local5 = UIExpression.ToUpper(nil, Engine.Localize(Engine.GetIString(ClientInstance.data[1], "CS_LOCALIZED_STRINGS"), Dvar.g_TeamName_Axis:get()))
	else
		return
	end
	local f40_local6 = 128
	local f40_local7 = 0
	local Widget = LUI.UIElement.new({
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = true,
		top = 0,
		bottom = 0,
	})
	HUDWidget.safeArea:addElement(Widget)

	local darkSplash = LUI.UIImage.new()
	darkSplash:setLeftRight(false, false, -f40_local6 / 2, f40_local6 / 2)
	darkSplash:setTopBottom(true, false, f40_local7, f40_local7 + f40_local6)
	darkSplash:setImage(RegisterMaterial("ks_menu_background"))
	darkSplash:setAlpha(0.5)
	Widget:addElement(darkSplash)
	Widget.darkSplash = darkSplash

	local f40_local10 = CoD.textSize.Condensed
	Widget.text = CoD.AdditiveTextOverlay.newWithText(f40_local5, "Condensed", f40_local2, f40_local3, f40_local4, {
		leftAnchor = true,
		rightAnchor = true,
		left = 0,
		right = 0,
		topAnchor = true,
		bottomAnchor = false,
		top = f40_local6,
		bottom = f40_local6 + f40_local10,
	})
	Widget.text.label:setRGB(CoD.offWhite.r, CoD.offWhite.g, CoD.offWhite.b)
	Widget.image = LUI.UIImage.new({
		leftAnchor = false,
		rightAnchor = false,
		left = -f40_local6 / 2,
		right = f40_local6 / 2,
		topAnchor = true,
		bottomAnchor = false,
		top = f40_local7,
		bottom = f40_local7 + f40_local6,
		material = f40_local1,
	})
	Widget:addElement(Widget.image)
	local f40_local11 = f40_local6 + f40_local10
	local f40_local12 = f40_local6
	Widget.imageGlow = CoD.AdditiveTextOverlay.new(f40_local6, f40_local6, f40_local2, f40_local3, f40_local4, {
		leftAnchor = false,
		rightAnchor = false,
		left = -f40_local6 / 2,
		right = f40_local6 / 2,
		topAnchor = true,
		bottomAnchor = false,
		top = 0,
		bottom = f40_local6,
	})
	Widget:addElement(Widget.imageGlow)
	Widget:registerEventHandler("add_text", FactionPopupAddTextEvent)
	Widget:registerEventHandler("out", f0_local11)
	Widget:registerEventHandler("out2", f0_local12)
	Widget:addElement(LUI.UITimer.new(500, "add_text", true))
	Widget:addElement(LUI.UITimer.new(2000, "out", true))
end

FactionPopupAddTextEvent = function(HUDWidget, ClientInstance)
	HUDWidget:addElement(HUDWidget.text)
end

f0_local11 = function(HUDWidget, ClientInstance)
	HUDWidget.text:out()
	HUDWidget:addElement(LUI.UITimer.new(CoD.AdditiveTextOverlay.PulseOutTime, "out2", true))
	HUDWidget:addElement(LUI.UITimer.new(CoD.AdditiveTextOverlay.PulseOutTime * 2, "close", true))
end

f0_local12 = function(HUDWidget, ClientInstance)
	HUDWidget.imageGlow:out()
	HUDWidget.image:close()
	HUDWidget.darkSplash:close()
end

function HUD_IsFFA()
	local IsFFa = false
	if CoD.isZombie == true then
		local GamemodeGroup = UIExpression.DvarString(nil, "ui_zm_gamemodegroup")
		if GamemodeGroup ~= CoD.Zombie.GAMETYPEGROUP_ZCLASSIC and GamemodeGroup ~= CoD.Zombie.GAMETYPEGROUP_ZSURVIVAL then
			IsFFa = true
		end
	elseif UIExpression.DvarString(nil, "ui_gametype") == "dm" or UIExpression.DvarString(nil, "ui_gametype") == "hcdm" or UIExpression.DvarString(nil, "ui_gametype") == "hack" then
		IsFFa = true
	end
	return IsFFa
end

function HUD_Handle_ChooseClass_HotKey(HUDWidget, ClientInstance)
	if UIExpression.Team(ClientInstance.controller, "name") ~= "TEAM_SPECTATOR" and CoD.IsWagerMode() == false and not (Engine.GetGametypeSetting("disableClassSelection") == 1) then
		HUD_OpenIngameMenu(HUDWidget, {
			menuName = "changeclass",
			controller = ClientInstance.controller,
		})
	end
end

DisableGlobals()
Engine.StopEditingPresetClass()
