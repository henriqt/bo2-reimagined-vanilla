CoD.PrivateGameLobby.GameTypeSettings = {}
-- Custom Games options (Difficulty, Starting Round, Headshots Only...) same as the unmodded game
CoD.PrivateGameLobby.GameTypeSettings[1] = {}
CoD.PrivateGameLobby.GameTypeSettings[1].id = "zmDifficulty"
CoD.PrivateGameLobby.GameTypeSettings[1].name = "ZMUI_DIFFICULTY_CAPS"
CoD.PrivateGameLobby.GameTypeSettings[1].hintText = "ZMUI_DIFFICULTY_DESC"
CoD.PrivateGameLobby.GameTypeSettings[1].labels = {}
CoD.PrivateGameLobby.GameTypeSettings[1].labels[1] =  "ZMUI_DIFFICULTY_EASY_CAPS"
CoD.PrivateGameLobby.GameTypeSettings[1].labels[2] =  "ZMUI_DIFFICULTY_NORMAL_CAPS"
CoD.PrivateGameLobby.GameTypeSettings[1].values = {}
CoD.PrivateGameLobby.GameTypeSettings[1].values[1] = 0
CoD.PrivateGameLobby.GameTypeSettings[1].values[2] = 1
CoD.PrivateGameLobby.GameTypeSettings[1].gameTypes = {}
CoD.PrivateGameLobby.GameTypeSettings[1].gameTypes[1] = "zclassic"
CoD.PrivateGameLobby.GameTypeSettings[1].gameTypes[2] = "zstandard"
-- not in Grief: easy only makes zombies speed up slower each round (and turns off the easter eggs),
-- and Grief zombies have a fixed speed and never finish a round
CoD.PrivateGameLobby.GameTypeSettings[2] = {}
CoD.PrivateGameLobby.GameTypeSettings[2].id = "startRound"
CoD.PrivateGameLobby.GameTypeSettings[2].name = "ZMUI_STARTING_ROUND_CAPS"
CoD.PrivateGameLobby.GameTypeSettings[2].hintText = "ZMUI_STARTING_ROUND_DESC"
CoD.PrivateGameLobby.GameTypeSettings[2].labels = {}
CoD.PrivateGameLobby.GameTypeSettings[2].labels[1] = "1"
CoD.PrivateGameLobby.GameTypeSettings[2].labels[2] = "5"
CoD.PrivateGameLobby.GameTypeSettings[2].labels[3] = "10"
CoD.PrivateGameLobby.GameTypeSettings[2].labels[4] = "15"
CoD.PrivateGameLobby.GameTypeSettings[2].labels[5] = "20"
CoD.PrivateGameLobby.GameTypeSettings[2].labels[6] = "25"
CoD.PrivateGameLobby.GameTypeSettings[2].labels[7] = "30"
CoD.PrivateGameLobby.GameTypeSettings[2].values = {}
CoD.PrivateGameLobby.GameTypeSettings[2].values[1] = 1
CoD.PrivateGameLobby.GameTypeSettings[2].values[2] = 5
CoD.PrivateGameLobby.GameTypeSettings[2].values[3] = 10
CoD.PrivateGameLobby.GameTypeSettings[2].values[4] = 15
CoD.PrivateGameLobby.GameTypeSettings[2].values[5] = 20
CoD.PrivateGameLobby.GameTypeSettings[2].values[6] = 25
CoD.PrivateGameLobby.GameTypeSettings[2].values[7] = 30
CoD.PrivateGameLobby.GameTypeSettings[2].gameTypes = {}
CoD.PrivateGameLobby.GameTypeSettings[2].gameTypes[1] = "zclassic"
CoD.PrivateGameLobby.GameTypeSettings[2].gameTypes[2] = "zstandard"
-- not in Grief: its zombies have fixed health and speed and never finish a round, so the starting round does nothing
CoD.PrivateGameLobby.GameTypeSettings[3] = {}
CoD.PrivateGameLobby.GameTypeSettings[3].id = "magic"
CoD.PrivateGameLobby.GameTypeSettings[3].name = "ZMUI_MAGIC_CAPS"
CoD.PrivateGameLobby.GameTypeSettings[3].hintText = "ZMUI_MAGIC_DESC"
CoD.PrivateGameLobby.GameTypeSettings[3].labels = {}
CoD.PrivateGameLobby.GameTypeSettings[3].labels[1] = "MENU_ENABLED_CAPS"
CoD.PrivateGameLobby.GameTypeSettings[3].labels[2] = "MENU_DISABLED_CAPS"
CoD.PrivateGameLobby.GameTypeSettings[3].values = {}
CoD.PrivateGameLobby.GameTypeSettings[3].values[1] = 1
CoD.PrivateGameLobby.GameTypeSettings[3].values[2] = 0
CoD.PrivateGameLobby.GameTypeSettings[3].gameTypes = {}
CoD.PrivateGameLobby.GameTypeSettings[3].gameTypes[1] = "zstandard"
-- the multiplayer modes use the Magic option with 3 levels below
CoD.PrivateGameLobby.GameTypeSettings[4] = {}
CoD.PrivateGameLobby.GameTypeSettings[4].id = "headshotsonly"
CoD.PrivateGameLobby.GameTypeSettings[4].name = "ZMUI_HEADSHOTS_ONLY_CAPS"
CoD.PrivateGameLobby.GameTypeSettings[4].hintText = "ZMUI_HEADSHOTS_ONLY_DESC"
CoD.PrivateGameLobby.GameTypeSettings[4].labels = {}
CoD.PrivateGameLobby.GameTypeSettings[4].labels[1] = "MENU_DISABLED_CAPS"
CoD.PrivateGameLobby.GameTypeSettings[4].labels[2] = "MENU_ENABLED_CAPS"
CoD.PrivateGameLobby.GameTypeSettings[4].values = {}
CoD.PrivateGameLobby.GameTypeSettings[4].values[1] = 0
CoD.PrivateGameLobby.GameTypeSettings[4].values[2] = 1
CoD.PrivateGameLobby.GameTypeSettings[4].gameTypes = {}
CoD.PrivateGameLobby.GameTypeSettings[4].gameTypes[1] = "zclassic"
CoD.PrivateGameLobby.GameTypeSettings[4].gameTypes[2] = "zstandard"
CoD.PrivateGameLobby.GameTypeSettings[4].gameTypes[3] = "zgrief"
CoD.PrivateGameLobby.GameTypeSettings[5] = {}
CoD.PrivateGameLobby.GameTypeSettings[5].id = "allowdogs"
CoD.PrivateGameLobby.GameTypeSettings[5].name = "ZMUI_DOGS_CAPS"
CoD.PrivateGameLobby.GameTypeSettings[5].hintText = "ZMUI_DOGS_DESC"
CoD.PrivateGameLobby.GameTypeSettings[5].labels = {}
CoD.PrivateGameLobby.GameTypeSettings[5].labels[1] = "MENU_DISABLED_CAPS"
CoD.PrivateGameLobby.GameTypeSettings[5].labels[2] = "MENU_ENABLED_CAPS"
CoD.PrivateGameLobby.GameTypeSettings[5].values = {}
CoD.PrivateGameLobby.GameTypeSettings[5].values[1] = 0
CoD.PrivateGameLobby.GameTypeSettings[5].values[2] = 1
CoD.PrivateGameLobby.GameTypeSettings[5].gameTypes = {}
CoD.PrivateGameLobby.GameTypeSettings[5].gameTypes[1] = "zstandard"
CoD.PrivateGameLobby.GameTypeSettings[5].maps = {}
CoD.PrivateGameLobby.GameTypeSettings[5].maps[1] = "zm_transit"
CoD.PrivateGameLobby.GameTypeSettings[6] = {}
CoD.PrivateGameLobby.GameTypeSettings[6].id = "cleansedLoadout"
CoD.PrivateGameLobby.GameTypeSettings[6].name = "ZMUI_CLEANSED_LOADOUT_CAPS"
CoD.PrivateGameLobby.GameTypeSettings[6].hintText = "ZMUI_CLEANSED_LOADOUT_DESC"
CoD.PrivateGameLobby.GameTypeSettings[6].labels = {}
CoD.PrivateGameLobby.GameTypeSettings[6].labels[1] = "ZMUI_CLEANSED_LOADOUT_SHOTGUN_CAPS"
CoD.PrivateGameLobby.GameTypeSettings[6].labels[2] = "ZMUI_CLEANSED_LOADOUT_GUN_GAME_CAPS"
CoD.PrivateGameLobby.GameTypeSettings[6].values = {}
CoD.PrivateGameLobby.GameTypeSettings[6].values[1] = 0
CoD.PrivateGameLobby.GameTypeSettings[6].values[2] = 1
CoD.PrivateGameLobby.GameTypeSettings[6].gameTypes = {}
CoD.PrivateGameLobby.GameTypeSettings[6].gameTypes[1] = "zcleansed"
-- Magic in the multiplayer modes: one option with 3 levels that sets both the vanilla "magic" setting
-- and Reimagined's Pro mode (ui_gametype_pro). Enabled: everything; Pro: no Mystery Box, Pack-a-Punch
-- and Der Wunderfizz; Disabled: no perks, power-ups, Mystery Box and Pack-a-Punch
table.insert(CoD.PrivateGameLobby.GameTypeSettings, 4, {
	id = "magic",
	name = "ZMUI_MAGIC_CAPS",
	hintText = "ZMUI_MAGIC_PRO_DESC",
	labels = { "MENU_ENABLED_CAPS", "MPUI_PRO_CAPS", "MENU_DISABLED_CAPS" },
	values = { 0, 1, 2 },
	gameTypes = { "zsr", "zgrief", "zrace", "zcontain" },
	magicPro = true,
})
-- current level of the Magic option with 3 levels
CoD.PrivateGameLobby.GetMagicProValue = function()
	if Engine.GetGametypeSetting("magic") == 0 then
		return 2
	elseif UIExpression.DvarBool(nil, "ui_gametype_pro") == 1 then
		return 1
	end
	return 0
end
CoD.PrivateGameLobby.MagicProSelectionChanged = function(Params)
	local Value = tonumber(Params.value)
	if Value == 2 then
		Engine.SetGametypeSetting("magic", 0)
	else
		Engine.SetGametypeSetting("magic", 1)
	end
	if Value == 1 then
		Engine.SetDvar("ui_gametype_pro", 1)
	else
		Engine.SetDvar("ui_gametype_pro", 0)
	end
	-- same mark the other game options show when they are not on their default
	Params.parentSelectorButton:showStarIcon(Value ~= 0)
end
CoD.PrivateGameLobby.DvarDefaults = {}
CoD.PrivateGameLobby.Dvars = {}
-- Score to win and starting points for the multiplayer modes. The value 0 is the mode's default
-- (shown as its number); the scripts only override the default when the value is above 0
CoD.PrivateGameLobby.AddDvarOption = function(id, name, hintText, labels, values, gameTypes)
	CoD.PrivateGameLobby.DvarDefaults[id] = 0
	CoD.PrivateGameLobby.Dvars[#CoD.PrivateGameLobby.Dvars + 1] = {
		id = id,
		name = name,
		hintText = hintText,
		labels = labels,
		values = values,
		gameTypes = gameTypes,
	}
end
-- used by every dvar option in Custom Games: sets the dvar and shows the not-default mark,
-- like the game's own options do
CoD.PrivateGameLobby.DefaultMarkedDvarSelectionChanged = function(Params)
	local Selector = Params.parentSelectorButton
	local Default = CoD.PrivateGameLobby.DvarDefaults[Selector.m_dvarName]
	Engine.SetDvar(Selector.m_dvarName, Params.value)
	if Default ~= nil then
		Selector:showStarIcon(tonumber(Params.value) ~= tonumber(Default))
	end
end
-- score to win is not in Turned: its team scores count down to 0, starting from the number of players
CoD.PrivateGameLobby.AddDvarOption("ui_zm_scorelimit", "ZMUI_ROUNDS_TO_WIN_CAPS", "ZMUI_ROUNDS_TO_WIN_DESC", { "1", "2", "3", "4", "5" }, { 1, 2, 0, 4, 5 }, { "zsr" })
CoD.PrivateGameLobby.AddDvarOption("ui_zm_scorelimit", "ZMUI_SCORE_TO_WIN_CAPS", "ZMUI_SCORE_TO_WIN_DESC", { "5", "10", "15", "20", "25" }, { 5, 0, 15, 20, 25 }, { "zgrief" })
CoD.PrivateGameLobby.AddDvarOption("ui_zm_scorelimit", "ZMUI_SCORE_TO_WIN_CAPS", "ZMUI_SCORE_TO_WIN_DESC", { "250", "500", "750", "1000" }, { 250, 0, 750, 1000 }, { "zrace" })
CoD.PrivateGameLobby.AddDvarOption("ui_zm_scorelimit", "ZMUI_SCORE_TO_WIN_CAPS", "ZMUI_SCORE_TO_WIN_DESC", { "150", "250", "350", "500" }, { 150, 0, 350, 500 }, { "zcontain" })
CoD.PrivateGameLobby.AddDvarOption("ui_zm_scorelimit", "ZMUI_SCORE_TO_WIN_CAPS", "ZMUI_SCORE_TO_WIN_DESC", { "100", "200", "300", "400" }, { 100, 0, 300, 400 }, { "zmeat" })
CoD.PrivateGameLobby.AddDvarOption("ui_zm_startingpoints", "ZMUI_STARTING_POINTS_CAPS", "ZMUI_STARTING_POINTS_DESC", { "500", "2500", "5000", "10000", "20000" }, { 500, 2500, 5000, 0, 20000 }, { "zsr", "zgrief", "zrace", "zcontain", "zmeat", "zturned" })
-- Target Assist and Cheats same as the unmodded game
CoD.PrivateGameLobby.DvarDefaults["sv_allowAimAssist"] = 1
CoD.PrivateGameLobby.DvarDefaults["sv_cheats"] = 0
CoD.PrivateGameLobby.Dvars[7] = {}
CoD.PrivateGameLobby.Dvars[7].id = "sv_allowAimAssist"
CoD.PrivateGameLobby.Dvars[7].name = "MENU_TARGET_ASSIST_CAPS"
CoD.PrivateGameLobby.Dvars[7].hintText = "Allow aim assist option for all controller players."
CoD.PrivateGameLobby.Dvars[7].labels = {}
CoD.PrivateGameLobby.Dvars[7].labels[1] = "MENU_DISABLED_CAPS"
CoD.PrivateGameLobby.Dvars[7].labels[2] = "MENU_ENABLED_CAPS"
CoD.PrivateGameLobby.Dvars[7].values = {}
CoD.PrivateGameLobby.Dvars[7].values[1] = 0
CoD.PrivateGameLobby.Dvars[7].values[2] = 1
CoD.PrivateGameLobby.Dvars[8] = {}
CoD.PrivateGameLobby.Dvars[8].id = "sv_cheats"
CoD.PrivateGameLobby.Dvars[8].name = "CHEATS"
CoD.PrivateGameLobby.Dvars[8].hintText = "Enable cheats on server."
CoD.PrivateGameLobby.Dvars[8].labels = {}
CoD.PrivateGameLobby.Dvars[8].labels[1] = "MENU_DISABLED_CAPS"
CoD.PrivateGameLobby.Dvars[8].labels[2] = "MENU_ENABLED_CAPS"
CoD.PrivateGameLobby.Dvars[8].values = {}
CoD.PrivateGameLobby.Dvars[8].values[1] = 0
CoD.PrivateGameLobby.Dvars[8].values[2] = 1
-- Meat and Turned keep Reimagined's Pro option instead of Magic: the meat and Turned's first zombie
-- both come from power-ups, so Magic disabled would break them
CoD.PrivateGameLobby.DvarDefaults["ui_gametype_pro"] = 0
table.insert(CoD.PrivateGameLobby.Dvars, 1, {
	id = "ui_gametype_pro",
	name = "MPUI_PRO_CAPS",
	hintText = "ZMUI_PRO_DESC",
	labels = { "MENU_DISABLED_CAPS", "MENU_ENABLED_CAPS" },
	values = { 0, 1 },
	gameTypes = { "zmeat", "zturned" },
})

CoD.PrivateGameLobby.ButtonPrompt_TeamPrev = function(f1_arg0, ClientInstance)
	if Engine.PartyHostIsReadyToStart() == true then
		return
	else
		Engine.LocalPlayerPartyPrevTeam(ClientInstance.controller)
		Engine.PlaySound("cac_loadout_edit_submenu")
	end
end

CoD.PrivateGameLobby.ButtonPrompt_TeamNext = function(f2_arg0, ClientInstance)
	if Engine.PartyHostIsReadyToStart() == true then
		return
	else
		Engine.LocalPlayerPartyNextTeam(ClientInstance.controller)
		Engine.PlaySound("cac_loadout_edit_submenu")
	end
end

CoD.PrivateGameLobby.ShouldEnableTeamCycling = function(PrivateGameLobbyWidget)
	if PrivateGameLobbyWidget.panelManager == nil then
		return false
	elseif not PrivateGameLobbyWidget.panelManager:isPanelOnscreen("lobbyPane") then
		return false
	elseif Engine.PartyIsReadyToStart() == true then
		return false
	elseif Engine.PartyHostIsReadyToStart() == true then
		return false
	elseif Engine.GetGametypeSetting("autoTeamBalance") == 1 and Engine.GetGametypeSetting("allowspectating") ~= 1 then
		return false
	else
		return true
	end
end

CoD.PrivateGameLobby.SetupTeamCycling = function(PrivateGameLobbyWidget)
	if CoD.PrivateGameLobby.ShouldEnableTeamCycling(PrivateGameLobbyWidget) then
		PrivateGameLobbyWidget.cycleTeamButtonPrompt:enable()
	else
		PrivateGameLobbyWidget.cycleTeamButtonPrompt:disable()
	end
end

CoD.PrivateGameLobby.CurrentPanelChanged = function(PrivateGameLobbyWidget, f5_arg1)
	CoD.Lobby.CurrentPanelChanged(PrivateGameLobbyWidget, f5_arg1)
	CoD.PrivateGameLobby.SetupTeamCycling(PrivateGameLobbyWidget)
end

CoD.PrivateGameLobby.ButtonPrompt_PartyUpdateStatus = function(PrivateGameLobbyWidget, f6_arg1)
	CoD.GameLobby.UpdateStatusText(PrivateGameLobbyWidget, f6_arg1)
	CoD.PrivateGameLobby.SetupTeamCycling(PrivateGameLobbyWidget)
	PrivateGameLobbyWidget:dispatchEventToChildren(f6_arg1)
end

CoD.PrivateGameLobby.DoesGametypeSupportBots = function(Gametype)
	return true
end

CoD.PrivateGameLobby.BotButton_Update = function(BotsButton)
	local Gametype = UIExpression.DvarString(nil, "ui_gameType")
	local EnemyBots = UIExpression.DvarInt(nil, "bot_enemies")
	BotsButton.starImage:setAlpha(0)
	if not CoD.IsGametypeTeamBased() then
		Engine.SetDvar("bot_friends", 0)
	end
	if CoD.IsGametypeTeamBased() and EnemyBots > 9 then
		Engine.SetDvar("bot_enemies", 9)
	end
	if CoD.PrivateGameLobby.DoesGametypeSupportBots(Gametype) then
		BotsButton.hintText = Engine.Localize("MENU_BOTS_HINT")
		BotsButton:enable()
		if UIExpression.DvarInt(nil, "bot_friends") ~= 0 or EnemyBots ~= 0 then
			BotsButton.starImage:setAlpha(1)
		end
	else
		BotsButton.hintText = Engine.Localize("MENU_BOTS_NOT_SUPPORTED_" .. Gametype)
		BotsButton:disable()
	end
end

CoD.PrivateGameLobby.PopulateButtons_Project_Multiplayer = function(PrivateGameLobbyButtonPane, IsHost)
	if IsHost == true then
		local SetupGameText = Engine.Localize("MPUI_SETUP_GAME_CAPS")
		local f9_local1_1, f9_local1_2, f9_local1_3, f9_local1_4 = GetTextDimensions(SetupGameText, CoD.CoD9Button.Font, CoD.CoD9Button.TextHeight)
		PrivateGameLobbyButtonPane.body.setupGameButton = PrivateGameLobbyButtonPane.body.buttonList:addButton(SetupGameText)
		PrivateGameLobbyButtonPane.body.setupGameButton.hintText = Engine.Localize("MPUI_SETUP_GAME_DESC")
		PrivateGameLobbyButtonPane.body.setupGameButton:setActionEventName("open_setup_game_flyout")
		PrivateGameLobbyButtonPane.body.setupGameButton:registerEventHandler("button_update", CoD.PrivateGameLobby.Button_UpdateHostButton)
		if PrivateGameLobbyButtonPane.body.widestButtonTextWidth < f9_local1_3 then
			PrivateGameLobbyButtonPane.body.widestButtonTextWidth = f9_local1_3
		end
		local SetupBotsText = Engine.Localize("MENU_SETUP_BOTS_CAPS")
		local f9_local2_1, f9_local2_2, f9_local2_3, f9_local2_4 = GetTextDimensions(SetupBotsText, CoD.CoD9Button.Font, CoD.CoD9Button.TextHeight)
		PrivateGameLobbyButtonPane.body.botsButton = PrivateGameLobbyButtonPane.body.buttonList:addButton(SetupBotsText)
		PrivateGameLobbyButtonPane.body.botsButton:setActionEventName("open_bots_menu")
		PrivateGameLobbyButtonPane.body.botsButton:registerEventHandler("gamelobby_update", CoD.PrivateGameLobby.BotButton_Update)
		if PrivateGameLobbyButtonPane.body.widestButtonTextWidth < f9_local2_3 then
			PrivateGameLobbyButtonPane.body.widestButtonTextWidth = f9_local2_3
		end
		local recImage = LUI.UIImage.new()
		recImage:setLeftRight(true, false, f9_local2_3 + 5, f9_local2_3 + 5 + 30)
		recImage:setTopBottom(false, false, -15, 15)
		recImage:setAlpha(0)
		recImage:setImage(RegisterMaterial(CoD.MPZM("ui_host", "ui_host_zm")))
		PrivateGameLobbyButtonPane.body.botsButton:addElement(recImage)
		PrivateGameLobbyButtonPane.body.botsButton.starImage = recImage
		CoD.PrivateGameLobby.BotButton_Update(PrivateGameLobbyButtonPane.body.botsButton)
		PrivateGameLobbyButtonPane.body.buttonList:addSpacer(CoD.CoD9Button.Height / 2)
	end
	local CreateAClassText = Engine.Localize("MENU_CREATE_A_CLASS_CAPS")
	local f9_local3_1, f9_local3_2, f9_local3_3, f9_local3_4 = GetTextDimensions(CreateAClassText, CoD.CoD9Button.Font, CoD.CoD9Button.TextHeight)
	PrivateGameLobbyButtonPane.body.createAClassButton = PrivateGameLobbyButtonPane.body.buttonList:addButton(CreateAClassText)
	PrivateGameLobbyButtonPane.body.createAClassButton.id = "CoD9Button." .. "PrivateGameLobby." .. Engine.Localize("MENU_CREATE_A_CLASS_CAPS")
	CoD.CACUtility.SetupCACLock(PrivateGameLobbyButtonPane.body.createAClassButton)
	PrivateGameLobbyButtonPane.body.createAClassButton:registerEventHandler("button_action", CoD.GameLobby.Button_CAC)
	if PrivateGameLobbyButtonPane.body.widestButtonTextWidth < f9_local3_3 then
		PrivateGameLobbyButtonPane.body.widestButtonTextWidth = f9_local3_3
	end
	local ScorestreakText = Engine.Localize("MENU_SCORE_STREAKS_CAPS")
	local f9_local4_1, f9_local4_2, f9_local4_3, f9_local4_4 = GetTextDimensions(ScorestreakText, CoD.CoD9Button.Font, CoD.CoD9Button.TextHeight)
	PrivateGameLobbyButtonPane.body.rewardsButton = PrivateGameLobbyButtonPane.body.buttonList:addButton(ScorestreakText)
	PrivateGameLobbyButtonPane.body.rewardsButton.id = "CoD9Button." .. "PrivateGameLobby." .. Engine.Localize("MENU_SCORE_STREAKS_CAPS")
	PrivateGameLobbyButtonPane.body.rewardsButton.hintText = Engine.Localize("FEATURE_KILLSTREAKS_DESC")
	CoD.SetupButtonLock(PrivateGameLobbyButtonPane.body.rewardsButton, nil, "FEATURE_KILLSTREAKS", "FEATURE_KILLSTREAKS_DESC")
	PrivateGameLobbyButtonPane.body.rewardsButton:registerEventHandler("button_action", CoD.GameLobby.Button_Rewards)
	if PrivateGameLobbyButtonPane.body.widestButtonTextWidth < f9_local4_3 then
		PrivateGameLobbyButtonPane.body.widestButtonTextWidth = f9_local4_3
	end
	PrivateGameLobbyButtonPane.body.barracksButtonSpacer = PrivateGameLobbyButtonPane.body.buttonList:addSpacer(CoD.CoD9Button.Height / 2)
	PrivateGameLobbyButtonPane.body.barracksButton = PrivateGameLobbyButtonPane.body.buttonList:addButton(Engine.Localize("MENU_BARRACKS_CAPS"))
	PrivateGameLobbyButtonPane.body.barracksButton.id = "CoD9Button." .. "PrivateGameLobby." .. Engine.Localize("MENU_BARRACKS_CAPS")
	CoD.SetupBarracksLock(PrivateGameLobbyButtonPane.body.barracksButton)
	PrivateGameLobbyButtonPane.body.barracksButton:setActionEventName("open_barracks")
	PrivateGameLobbyButtonPane.body.buttonList:addSpacer(CoD.CoD9Button.Height / 4, 200)
	if IsHost and UIExpression.SessionMode_IsOnlineGame() == 1 then
		local ToggleDemoRecording = PrivateGameLobbyButtonPane.body.buttonList:addButton(Engine.Localize("CUSTOM_GAME_RECORDING_CAPS"))
		ToggleDemoRecording.hintText = Engine.Localize("CUSTOM_GAME_RECORDING_DESC")
		ToggleDemoRecording:registerEventHandler("button_action", CoD.PrivateGameLobby.DemoRecordingButton_ToggleDemoRecording)

		local recImage = LUI.UIImage.new()
		recImage:setLeftRight(false, true, -130, -100)
		recImage:setTopBottom(false, false, -15, 15)
		recImage:setAlpha(1)
		recImage:setImage(RegisterMaterial("codtv_recording"))

		local recText = LUI.UIText.new({
			leftAnchor = false,
			rightAnchor = true,
			left = -100,
			right = -40,
			topAnchor = false,
			bottomAnchor = false,
			top = -CoD.textSize.Condensed / 2,
			bottom = CoD.textSize.Condensed / 2,
			font = CoD.fonts.Condensed,
			alignment = LUI.Alignment.Left,
		})
		ToggleDemoRecording:addElement(recImage)
		ToggleDemoRecording.recImage = recImage

		ToggleDemoRecording:addElement(recText)
		ToggleDemoRecording.recText = recText

		CoD.PrivateGameLobby.UpdateDemoRecordingButton(ToggleDemoRecording)
	end
	if Engine.SessionModeIsMode(CoD.SESSIONMODE_SYSTEMLINK) == false and UIExpression.DvarBool(nil, "webm_encUiEnabledCustom") == 1 then
		CoD.Lobby.AddLivestreamButton(PrivateGameLobbyButtonPane, 10, IsHost)
	end
end

CoD.PrivateGameLobby.UpdateDemoRecordingButton = function(ToggleDemoRecording)
	if Dvar.demo_recordPrivateMatch:get() then
		ToggleDemoRecording.recImage:setRGB(1, 0, 0)
		ToggleDemoRecording.recText:setText(Engine.Localize("MENU_ON_CAPS"))
	else
		ToggleDemoRecording.recImage:setRGB(0.3, 0.3, 0.3)
		ToggleDemoRecording.recText:setText(Engine.Localize("MENU_OFF_CAPS"))
	end
end

CoD.PrivateGameLobby.DemoRecordingButton_ToggleDemoRecording = function(ToggleDemoRecording, f11_arg1)
	Dvar.demo_recordPrivateMatch:set(not Dvar.demo_recordPrivateMatch:get())
	CoD.PrivateGameLobby.UpdateDemoRecordingButton(ToggleDemoRecording)
end

CoD.PrivateGameLobby.PopulateFlyoutButtons_Project_Multiplayer = function(PrivateGameLobbyButtonPane)
	if not CoD.isZombie then
		PrivateGameLobbyButtonPane.body.setupGameFlyoutContainer.changeMapButton = PrivateGameLobbyButtonPane.body.setupGameFlyoutContainer.buttonList:addButton(Engine.Localize("MPUI_CHANGE_MAP_CAPS"))
		PrivateGameLobbyButtonPane.body.setupGameFlyoutContainer.changeMapButton.hintText = Engine.Localize("MPUI_CHANGE_MAP_DESC")
		PrivateGameLobbyButtonPane.body.setupGameFlyoutContainer.changeMapButton:setActionEventName("open_change_map")
		PrivateGameLobbyButtonPane.body.setupGameFlyoutContainer.changeMapButton:registerEventHandler("button_update", CoD.PrivateGameLobby.Button_UpdateHostButton)
		PrivateGameLobbyButtonPane.body.setupGameFlyoutContainer.changeGameModeButton = PrivateGameLobbyButtonPane.body.setupGameFlyoutContainer.buttonList:addButton(Engine.Localize("MPUI_CHANGE_GAME_MODE_CAPS"))
		PrivateGameLobbyButtonPane.body.setupGameFlyoutContainer.changeGameModeButton.hintText = Engine.Localize("MPUI_CHANGE_GAME_MODE_DESC")
		PrivateGameLobbyButtonPane.body.setupGameFlyoutContainer.changeGameModeButton:setActionEventName("open_change_game_mode")
		PrivateGameLobbyButtonPane.body.setupGameFlyoutContainer.changeGameModeButton:registerEventHandler("button_update", CoD.PrivateGameLobby.Button_UpdateHostButton)
	end
	PrivateGameLobbyButtonPane.body.setupGameFlyoutContainer.editGameOptionsButton = PrivateGameLobbyButtonPane.body.setupGameFlyoutContainer.buttonList:addButton(Engine.Localize("MPUI_EDIT_GAME_RULES_CAPS"))
	PrivateGameLobbyButtonPane.body.setupGameFlyoutContainer.editGameOptionsButton.hintText = Engine.Localize("MPUI_EDIT_GAME_RULES_DESC")
	PrivateGameLobbyButtonPane.body.setupGameFlyoutContainer.editGameOptionsButton:setActionEventName("open_editGameOptions_menu")
	PrivateGameLobbyButtonPane.body.setupGameFlyoutContainer.editGameOptionsButton:registerEventHandler("button_update", CoD.PrivateGameLobby.Button_UpdateHostButton)
end

-- how many options are shown for the current mode/map (to fit the list in the menu)
local CountGameOptionsButtons = function(GameOptions)
	local Gametype = UIExpression.DvarString(nil, "ui_gameType")
	local Mapname = UIExpression.DvarString(nil, "ui_mapname")
	local Count = 0
	for GameOptionsIndex = 1, #GameOptions, 1 do
		local GametypeIsValid = false
		if GameOptions[GameOptionsIndex].gameTypes ~= nil then
			for GametypeIndex = 1, #GameOptions[GameOptionsIndex].gameTypes, 1 do
				if GameOptions[GameOptionsIndex].gameTypes[GametypeIndex] == Gametype then
					GametypeIsValid = true
				end
			end
		else
			GametypeIsValid = true
		end
		if GameOptions[GameOptionsIndex].maps ~= nil then
			local MapIsValid = false
			for MapIndex = 1, #GameOptions[GameOptionsIndex].maps, 1 do
				if GameOptions[GameOptionsIndex].maps[MapIndex] == Mapname then
					MapIsValid = true
					break
				end
			end
			if not MapIsValid then
				GametypeIsValid = false
			end
		end
		if GametypeIsValid then
			Count = Count + 1
		end
	end
	return Count
end

local AddGameOptionsButtons = function(PrivateGameLobbyButtonPane, GameOptions, GameOptionsType, RowHeight)
	local Gametype = UIExpression.DvarString(nil, "ui_gameType")
	local f13_local1 = 220
	if Gametype == "zcleansed" then
		f13_local1 = 170
	end
	local Mapname = UIExpression.DvarString(nil, "ui_mapname")
	local GametypeIsValid = false
	local MapIsValid = false
	for GameOptionsIndex = 1, #GameOptions, 1 do
		GametypeIsValid = false
		if GameOptions[GameOptionsIndex].gameTypes ~= nil then
			for GametypeIndex = 1, #GameOptions[GameOptionsIndex].gameTypes, 1 do
				if GameOptions[GameOptionsIndex].gameTypes[GametypeIndex] == Gametype then
					GametypeIsValid = true
				end
			end
		else
			GametypeIsValid = true
		end
		if GameOptions[GameOptionsIndex].maps ~= nil then
			for MapIndex = 1, #GameOptions[GameOptionsIndex].maps, 1 do
				if GameOptions[GameOptionsIndex].maps[MapIndex] == Mapname then
					MapIsValid = true
					break
				end
			end
			if not MapIsValid then
				GametypeIsValid = false
			end
		end
		if GametypeIsValid then
			local GameOptionsButton = nil
			local ChoiceCallback = nil
			if GameOptionsType == "dvar" then
				ChoiceCallback = CoD.PrivateGameLobby.DefaultMarkedDvarSelectionChanged
			end
			if GameOptions[GameOptionsIndex].magicPro then
				-- built as a dvar selector (Pro dvar), but its value and choices handle both settings
				GameOptionsButton = PrivateGameLobbyButtonPane.body.buttonList:addDvarLeftRightSelector(PrivateGameLobbyButtonPane.panelManager.m_ownerController, Engine.Localize(GameOptions[GameOptionsIndex].name), "ui_gametype_pro", Engine.Localize(GameOptions[GameOptionsIndex].hintText), f13_local1)
				GameOptionsButton.getCurrentValue = CoD.PrivateGameLobby.GetMagicProValue
				GameOptionsButton.currentValue = CoD.PrivateGameLobby.GetMagicProValue()
				ChoiceCallback = CoD.PrivateGameLobby.MagicProSelectionChanged
			elseif GameOptionsType == "gts" then
				GameOptionsButton = PrivateGameLobbyButtonPane.body.buttonList:addGametypeSettingLeftRightSelector(PrivateGameLobbyButtonPane.panelManager.m_ownerController, Engine.Localize(GameOptions[GameOptionsIndex].name), GameOptions[GameOptionsIndex].id, Engine.Localize(GameOptions[GameOptionsIndex].hintText), f13_local1)
			elseif GameOptionsType == "dvar" then
				GameOptionsButton = PrivateGameLobbyButtonPane.body.buttonList:addDvarLeftRightSelector(PrivateGameLobbyButtonPane.panelManager.m_ownerController, Engine.Localize(GameOptions[GameOptionsIndex].name), GameOptions[GameOptionsIndex].id, Engine.Localize(GameOptions[GameOptionsIndex].hintText), f13_local1)
			end
			-- slightly shorter rows when there are many options (Survival/Grief), so they do not go under the map image
			if RowHeight and RowHeight < CoD.CoD9Button.Height then
				-- setTopBottom alone was not enough: the button's "default" state (normal height) came back and the list
				-- kept the old spacing; now the "default" state itself has the shorter height
				GameOptionsButton:registerAnimationState("default", {
					leftAnchor = true,
					rightAnchor = true,
					left = 0,
					right = 0,
					topAnchor = true,
					bottomAnchor = false,
					top = 0,
					bottom = RowHeight
				})
				GameOptionsButton:animateToState("default")
				-- option font shrinks with the row (before only the row shrank and the text got cramped)
				local OptionTextHeight = CoD.CoD9Button.TextHeight * RowHeight / CoD.CoD9Button.Height
				if GameOptionsButton.label then
					GameOptionsButton.label:setTopBottom(false, false, -OptionTextHeight / 2, OptionTextHeight / 2)
				end
				if GameOptionsButton.choiceText then
					GameOptionsButton.choiceText:setTopBottom(false, false, -OptionTextHeight / 2, OptionTextHeight / 2)
				end
				if GameOptionsButton.leftArrow then
					GameOptionsButton.leftArrow:setTopBottom(false, false, -OptionTextHeight / 2, OptionTextHeight / 2)
				end
				if GameOptionsButton.rightArrow then
					GameOptionsButton.rightArrow:setTopBottom(false, false, -OptionTextHeight / 2, OptionTextHeight / 2)
				end
				-- the selection brackets are sized from the label width at the normal font size, so they ended up
				-- wider than the smaller text; the width scales with the font, and focus/unfocus reuse textWidth
				local BracketContainer = GameOptionsButton.container
				if BracketContainer and BracketContainer.textWidth then
					BracketContainer.textWidth = BracketContainer.textWidth * OptionTextHeight / CoD.CoD9Button.TextHeight
					local BracketOffset = BracketContainer.leftOffset or 0
					local BracketGap = CoD.CoD9Button.BracketSpacer + CoD.CoD9Button.BracketAnimDistance
					BracketContainer:setLeftRight(true, false, BracketOffset - BracketGap, BracketOffset + BracketContainer.textWidth + BracketGap)
				end
				-- the X shown when an option is changed (24 px, 5 px left of the row) shrinks with the font too;
				-- vanilla creates it only when shown, so it is resized each time it is shown
				local StarScale = OptionTextHeight / CoD.CoD9Button.TextHeight
				local ResizeStarIcon = function(Button)
					if Button.starIcon then
						local StarSize = 24 * StarScale
						Button.starIcon:setLeftRight(true, false, -5 * StarScale - StarSize, -5 * StarScale)
						Button.starIcon:setTopBottom(false, false, -StarScale - StarSize / 2, -StarScale + StarSize / 2)
					end
				end
				local ShowStarIcon = GameOptionsButton.showStarIcon
				if ShowStarIcon then
					GameOptionsButton.showStarIcon = function(Button, Show)
						ShowStarIcon(Button, Show)
						ResizeStarIcon(Button)
					end
				end
				ResizeStarIcon(GameOptionsButton)
			end
			for LabelIndex = 1, #GameOptions[GameOptionsIndex].labels, 1 do
				GameOptionsButton:addChoice(PrivateGameLobbyButtonPane.panelManager.m_ownerController, Engine.Localize(GameOptions[GameOptionsIndex].labels[LabelIndex]), GameOptions[GameOptionsIndex].values[LabelIndex], nil, ChoiceCallback)
			end
			GameOptionsButton:registerEventHandler("gain_focus", CoD.PrivateGameLobby.ButtonGainFocusZombie)
			GameOptionsButton:registerEventHandler("lose_focus", CoD.PrivateGameLobby.ButtonLoseFocusZombie)
			GameOptionsButton:registerEventHandler("start_game", GameOptionsButton.disable)
			GameOptionsButton:registerEventHandler("cancel_start_game", GameOptionsButton.enable)
			GameOptionsButton:registerEventHandler("gamelobby_update", CoD.PrivateGameLobby.ButtonGameLobbyUpdate_Zombie)
		end
	end
end

CoD.PrivateGameLobby.PopulateButtons_Project_Zombie = function(PrivateGameLobbyButtonPane, IsHost)
	if IsHost == true then
		-- the vanilla code creates Start Match enabled and only disables it on the next lobby update,
		-- so it showed up enabled for a moment when the match can't start (e.g. Grief with one player)
		local StartMatchButton = PrivateGameLobbyButtonPane.body.startMatchButton
		if StartMatchButton ~= nil and Engine.PartyHostIsReadyToStart() ~= true and Engine.DoesPartyHaveDLCForMap(Dvar.ui_mapname:get()) == true then
			if CoD.PrivateGameLobby.ShouldDisableStartButton_Zombie(StartMatchButton) then
				StartMatchButton:disable()
			end
		end
		PrivateGameLobbyButtonPane.body.changeMapButton = PrivateGameLobbyButtonPane.body.buttonList:addButton(Engine.Localize("MPUI_CHANGE_MAP_CAPS"))
		PrivateGameLobbyButtonPane.body.changeMapButton.hintText = Engine.Localize("MPUI_CHANGE_MAP_DESC")
		PrivateGameLobbyButtonPane.body.changeMapButton:setActionEventName("open_change_map")
		PrivateGameLobbyButtonPane.body.changeMapButton:registerEventHandler("button_update", CoD.PrivateGameLobby.Button_UpdateHostButton)
		PrivateGameLobbyButtonPane.body.changeGameModeButton = PrivateGameLobbyButtonPane.body.buttonList:addButton(Engine.Localize("MPUI_CHANGE_GAME_MODE_CAPS"))
		PrivateGameLobbyButtonPane.body.changeGameModeButton.hintText = Engine.Localize("MPUI_CHANGE_GAME_MODE_DESC")
		PrivateGameLobbyButtonPane.body.changeGameModeButton:setActionEventName("open_change_game_mode")
		PrivateGameLobbyButtonPane.body.changeGameModeButton:registerEventHandler("button_update", CoD.PrivateGameLobby.Button_UpdateHostButton)
		-- The spacing between the buttons and the options, and the option height, depend on how many options the mode has:
		-- up to 4 options fit with the full spacing; with more options the rows shrink
		local OptionsIsCustomGame = Engine.GameModeIsMode(CoD.GAMEMODE_PRIVATE_MATCH) == true and UIExpression.DvarBool(nil, "party_solo") == 0
		local OptionsDvars = {}
		for DvarIndex = 1, #CoD.PrivateGameLobby.Dvars, 1 do
			if OptionsIsCustomGame then
				OptionsDvars[#OptionsDvars + 1] = CoD.PrivateGameLobby.Dvars[DvarIndex]
			end
		end
		local OptionsCount = CountGameOptionsButtons(OptionsDvars)
		if OptionsIsCustomGame then
			OptionsCount = OptionsCount + CountGameOptionsButtons(CoD.PrivateGameLobby.GameTypeSettings)
		end
		-- options fit in the space of 4 rows, so the description ends above the "Game starting" countdown
		local OptionsMaxRows = 4
		local OptionsRowHeight = CoD.CoD9Button.Height
		local OptionsBaseHint = nil
		-- Spacer after Change Game Mode only when options follow (Solo Play has none, so the description
		-- stays right below the buttons, as in vanilla); with more than 4 options, the rows, their font
		-- and the description shrink to fit the same space as 4 options
		if OptionsCount > 0 then
			PrivateGameLobbyButtonPane.body.buttonList:addSpacer(CoD.CoD9Button.Height * 1)
		end
		if OptionsCount > OptionsMaxRows then
			-- same total height as 4 options, counting the spacing between list rows
			local OptionsSpacing = CoD.ButtonList.ButtonSpacing or 0
			-- options and description (2 lines) scaled together by the same ratio, so they end where
			-- 4 options + normal description end: the same bottom for every game mode
			local OptionsHintLines = 2
			local OptionsMaxHeight = OptionsMaxRows * (CoD.CoD9Button.Height + OptionsSpacing) + OptionsHintLines * CoD.HintText.Height
			-- base = rows in the space of 4 options and a description 4 smaller; everything scaled by the same factor
			local OptionsBaseRow = (CoD.CoD9Button.Height + OptionsSpacing) * OptionsMaxRows / OptionsCount - OptionsSpacing
			OptionsBaseHint = CoD.HintText.Height - 4
			local OptionsFactor = (OptionsMaxHeight - OptionsCount * OptionsSpacing) / (OptionsCount * OptionsBaseRow + OptionsHintLines * OptionsBaseHint)
			OptionsRowHeight = OptionsBaseRow * OptionsFactor
			OptionsBaseHint = OptionsBaseHint * OptionsFactor
		end
		local OptionsHint = PrivateGameLobbyButtonPane.body.buttonList.hintText
		if OptionsHint and OptionsHint.hint and OptionsHint.hintArrow then
			local OptionsHintHeight = CoD.HintText.Height
			if OptionsBaseHint then
				OptionsHintHeight = OptionsBaseHint
			end
			local OptionsHintArrow = OptionsHintHeight - 8
			OptionsHint.hintArrow:setLeftRight(true, false, -5, -5 + OptionsHintArrow)
			OptionsHint.hintArrow:setTopBottom(false, false, -OptionsHintArrow / 2, OptionsHintArrow / 2)
			OptionsHint.hint:setLeftRight(true, true, -5 + OptionsHintArrow, 0)
			OptionsHint.hint:setTopBottom(true, false, 0, OptionsHintHeight)
		end
		-- local SetupGameText = Engine.Localize("MPUI_SETUP_GAME_CAPS")
		-- local f9_local1_1, f9_local1_2, f9_local1_3, f9_local1_4 = GetTextDimensions(SetupGameText, CoD.CoD9Button.Font, CoD.CoD9Button.TextHeight)
		-- PrivateGameLobbyButtonPane.body.setupGameButton = PrivateGameLobbyButtonPane.body.buttonList:addButton(SetupGameText)
		-- PrivateGameLobbyButtonPane.body.setupGameButton.hintText = Engine.Localize("MPUI_SETUP_GAME_DESC")
		-- PrivateGameLobbyButtonPane.body.setupGameButton:setActionEventName("open_setup_game_flyout")
		-- PrivateGameLobbyButtonPane.body.setupGameButton:registerEventHandler("button_update", CoD.PrivateGameLobby.Button_UpdateHostButton)
		-- if PrivateGameLobbyButtonPane.body.widestButtonTextWidth < f9_local1_3 then
		-- 	PrivateGameLobbyButtonPane.body.widestButtonTextWidth = f9_local1_3
		-- end
		-- Custom Games options only show in Custom Games (solo and online use the defaults)
		local IsCustomGame = Engine.GameModeIsMode(CoD.GAMEMODE_PRIVATE_MATCH) == true and UIExpression.DvarBool(nil, "party_solo") == 0
		-- dvars that don't exist yet (first time in the lobby) start at the default, so the selector shows it
		for DvarId, DvarDefault in pairs(CoD.PrivateGameLobby.DvarDefaults) do
			if UIExpression.DvarString(nil, DvarId) == "" then
				Engine.SetDvar(DvarId, DvarDefault)
			end
		end
		local LobbyDvars = {}
		for DvarIndex = 1, #CoD.PrivateGameLobby.Dvars, 1 do
			local DvarId = CoD.PrivateGameLobby.Dvars[DvarIndex].id
			if IsCustomGame then
				LobbyDvars[#LobbyDvars + 1] = CoD.PrivateGameLobby.Dvars[DvarIndex]
			else
				Engine.SetDvar(DvarId, CoD.PrivateGameLobby.DvarDefaults[DvarId])
			end
		end
		if IsCustomGame then
			AddGameOptionsButtons(PrivateGameLobbyButtonPane, CoD.PrivateGameLobby.GameTypeSettings, "gts", OptionsRowHeight)
		else
			for SettingIndex = 1, #CoD.PrivateGameLobby.GameTypeSettings, 1 do
				local SettingId = CoD.PrivateGameLobby.GameTypeSettings[SettingIndex].id
				Engine.SetGametypeSetting(SettingId, Engine.GetGametypeSetting(SettingId, true))
			end
			-- Pro is part of the Magic option, which only exists in Custom Games
			Engine.SetDvar("ui_gametype_pro", 0)
		end
		AddGameOptionsButtons(PrivateGameLobbyButtonPane, LobbyDvars, "dvar", OptionsRowHeight)
		PrivateGameLobbyButtonPane:registerEventHandler("enable_sliding_zm", CoD.PrivateGameLobby.EnableSlidingZombie)
		PrivateGameLobbyButtonPane.defaultFocusButton = PrivateGameLobbyButtonPane.body.startMatchButton
		PrivateGameLobbyButtonPane.body.buttonList.hintText:setAlpha(1)
		if CoD.useController == true and not PrivateGameLobbyButtonPane:restoreState() then
			PrivateGameLobbyButtonPane.body.buttonList:selectElementIndex(1)
		end
		-- local ToggleDemoRecording = PrivateGameLobbyButtonPane.body.buttonList:addButton(Engine.Localize("CUSTOM_GAME_RECORDING_CAPS"))
		-- ToggleDemoRecording.hintText = Engine.Localize("CUSTOM_GAME_RECORDING_DESC")
		-- ToggleDemoRecording:registerEventHandler("button_action", CoD.PrivateGameLobby.DemoRecordingButton_ToggleDemoRecording)
		-- local recImage = LUI.UIImage.new()
		-- recImage:setLeftRight(false, true, -130, -100)
		-- recImage:setTopBottom(false, false, -15, 15)
		-- recImage:setAlpha(1)
		-- recImage:setImage(RegisterMaterial("codtv_recording"))
		-- local recText = LUI.UIText.new({
		-- 	leftAnchor = false,
		-- 	rightAnchor = true,
		-- 	left = -100,
		-- 	right = -40,
		-- 	topAnchor = false,
		-- 	bottomAnchor = false,
		-- 	top = -CoD.textSize.Condensed / 2,
		-- 	bottom = CoD.textSize.Condensed / 2,
		-- 	font = CoD.fonts.Condensed,
		-- 	alignment = LUI.Alignment.Left
		-- })
		-- ToggleDemoRecording:addElement(recImage)
		-- ToggleDemoRecording.recImage = recImage
		-- ToggleDemoRecording:addElement(recText)
		-- ToggleDemoRecording.recText = recText
		-- CoD.PrivateGameLobby.UpdateDemoRecordingButton(ToggleDemoRecording)
	else
		PrivateGameLobbyButtonPane.defaultFocusButton = nil
		PrivateGameLobbyButtonPane.body.buttonList.hintText:setAlpha(0)
	end
	if PrivateGameLobbyButtonPane.menuName ~= "TheaterLobby" then
		CoD.GameGlobeZombie.MoveToUpDirectly()
	end
end

CoD.PrivateGameLobby.ButtonGameLobbyUpdate_Zombie = function(GametypeSettingButton, f14_arg1)
	GametypeSettingButton:refreshChoice()
	GametypeSettingButton:dispatchEventToChildren(f14_arg1)
end

CoD.PrivateGameLobby.ButtonGainFocusZombie = function(GametypeSettingButton, ClientInstance)
	CoD.CoD9Button.GainFocus(GametypeSettingButton, ClientInstance)
	GametypeSettingButton:dispatchEventToParent({
		name = "enable_sliding_zm",
		enableSliding = false,
		controller = ClientInstance.controller,
	})
end

CoD.PrivateGameLobby.ButtonLoseFocusZombie = function(GametypeSettingButton, ClientInstance)
	CoD.CoD9Button.LoseFocus(GametypeSettingButton, ClientInstance)
	GametypeSettingButton:dispatchEventToParent({
		name = "enable_sliding_zm",
		enableSliding = true,
		controller = ClientInstance.controller,
	})
end

CoD.PrivateGameLobby.EnableSlidingZombie = function(f17_arg0, f17_arg1)
	f17_arg0.panelManager.slidingEnabled = f17_arg1.enableSliding
end

CoD.PrivateGameLobby.PopulateButtons_Project = function(PrivateGameLobbyButtonPane, IsHost)
	if CoD.isZombie == true then
		CoD.PrivateGameLobby.PopulateButtons_Project_Zombie(PrivateGameLobbyButtonPane, IsHost)
	else
		CoD.PrivateGameLobby.PopulateButtons_Project_Multiplayer(PrivateGameLobbyButtonPane, IsHost)
	end
end

local LobbyTeamChangeAllowed = function()
	if Engine.GetGametypeSetting("allowSpectating") == 1 then
		return true
	elseif Engine.GetGametypeSetting("autoTeamBalance") == 1 then
		return false
	elseif CoD.IsGametypeTeamBased() == true then
		if CoD.isZombie == true and Engine.GetGametypeSetting("teamCount") == 1 then
			return false
		else
			return true
		end
	else
		return false
	end
end

CoD.PrivateGameLobby.PopulateButtonPrompts_Project = function(PrivateGameLobbyWidget)
	if PrivateGameLobbyWidget.cycleTeamButtonPrompt ~= nil then
		PrivateGameLobbyWidget.cycleTeamButtonPrompt:close()
	end
	if LobbyTeamChangeAllowed() then
		PrivateGameLobbyWidget.cycleTeamButtonPrompt = CoD.DualButtonPrompt.new("shoulderl", Engine.Localize("MPUI_CHANGE_ROLE"), "shoulderr", PrivateGameLobbyWidget, "button_prompt_team_prev", "button_prompt_team_next", false, nil, nil, nil, nil, "A", "D")
		CoD.PrivateGameLobby.SetupTeamCycling(PrivateGameLobbyWidget)
		PrivateGameLobbyWidget:addRightButtonPrompt(PrivateGameLobbyWidget.cycleTeamButtonPrompt)
		PrivateGameLobbyWidget:registerEventHandler("button_prompt_team_prev", CoD.PrivateGameLobby.ButtonPrompt_TeamPrev)
		PrivateGameLobbyWidget:registerEventHandler("button_prompt_team_next", CoD.PrivateGameLobby.ButtonPrompt_TeamNext)
		PrivateGameLobbyWidget:registerEventHandler("current_panel_changed", CoD.PrivateGameLobby.CurrentPanelChanged)
		PrivateGameLobbyWidget:registerEventHandler("party_update_status", CoD.PrivateGameLobby.ButtonPrompt_PartyUpdateStatus)
	else
		PrivateGameLobbyWidget:registerEventHandler("party_update_status", CoD.GameLobby.UpdateStatusText)
	end
end

CoD.PrivateGameLobby.LeaveLobby_Project_Multiplayer = function(PrivateGameLobbyWidget, ClientInstance)
	Engine.SetDvar("invite_visible", 1)
	Engine.SetGametype(Dvar.ui_gametype:get())
	if Engine.SessionModeIsMode(CoD.SESSIONMODE_OFFLINE) == true or Engine.SessionModeIsMode(CoD.SESSIONMODE_SYSTEMLINK) == true then
		Engine.ExecNow(ClientInstance.controller, "xstopallparties")
		CoD.resetGameModes()
	elseif Engine.SessionModeIsMode(CoD.SESSIONMODE_PRIVATE) == true then
		if UIExpression.PrivatePartyHost(ClientInstance.controller) == 0 or ClientInstance.name ~= nil and ClientInstance.name == "confirm_leave_alone" then
			Engine.ExecNow(ClientInstance.controller, "xstopallparties")
		else
			Engine.ExecNow(ClientInstance.controller, "xstoppartykeeptogether")
		end
		CoD.resetGameModes()
		CoD.StartMainLobby(ClientInstance.controller)
	elseif Engine.IsSignedInToDemonware(ClientInstance.controller) == true and Engine.HasMPPrivileges(ClientInstance.controller) == true then
		Engine.ExecNow(ClientInstance.controller, "xstoppartykeeptogether")
		CoD.resetGameModes()
		CoD.StartMainLobby(ClientInstance.controller)
	else
		Engine.ExecNow(ClientInstance.controller, "xstopprivateparty")
		CoD.resetGameModes()
	end
	Engine.SessionModeSetPrivate(false)
	PrivateGameLobbyWidget:processEvent({
		name = "lose_host",
	})
	PrivateGameLobbyWidget:goBack(ClientInstance)
end

CoD.PrivateGameLobby.LeaveLobby_Project_Zombie_After_Animation = function(PrivateGameLobbyWidget, ClientInstance)
	CoD.PrivateGameLobby.LeaveLobby_Project_Multiplayer(PrivateGameLobbyWidget, {
		name = PrivateGameLobbyWidget.leaveType,
		controller = ClientInstance.controller,
	})
	PrivateGameLobbyWidget.leaveType = nil
end

CoD.PrivateGameLobby.LeaveLobby_Project_Zombie = function(PrivateGameLobbyWidget, ClientInstance)
	PrivateGameLobbyWidget.leaveType = ClientInstance.name
	CoD.GameGlobeZombie.gameGlobe.currentMenu = PrivateGameLobbyWidget
	if PrivateGameLobbyWidget.menuName == "TheaterLobby" then
		CoD.GameGlobeZombie.MoveToCornerFromUp(ClientInstance.controller, false)
	else
		CoD.GameGlobeZombie.MoveToCornerFromUp(ClientInstance.controller)
	end
	CoD.PrivateGameLobby.LeaveLobby_Project_Zombie_After_Animation(PrivateGameLobbyWidget, ClientInstance)
end

CoD.PrivateGameLobby.LeaveLobby_Project = function(PrivateGameLobbyWidget, ClientInstance)
	if CoD.isZombie == true then
		CoD.PrivateGameLobby.LeaveLobby_Project_Zombie(PrivateGameLobbyWidget, ClientInstance)
	else
		CoD.PrivateGameLobby.LeaveLobby_Project_Multiplayer(PrivateGameLobbyWidget, ClientInstance)
	end
end

CoD.PrivateGameLobby.OpenChangeStartLoc = function(PrivateGameLobbyWidget, ClientInstance)
	Engine.PartyHostSetUIState(CoD.PARTYHOST_STATE_SELECTING_GAMETYPE)
	local f27_local0 = PrivateGameLobbyWidget:openMenu("SelectStartLocZM", ClientInstance.controller)
	f27_local0:setPreviousMenu("SelectMapZM")
	CoD.SelectStartLocZombie.GoToPreChoices(f27_local0, ClientInstance)
	PrivateGameLobbyWidget:close()
end

CoD.PrivateGameLobby.OpenChangeMapZM = function(PrivateGameLobbyWidget, ClientInstance)
	Engine.PartyHostSetUIState(CoD.PARTYHOST_STATE_SELECTING_MAP)
	PrivateGameLobbyWidget:openPopup("SelectMapListZM", ClientInstance.controller)
end

CoD.PrivateGameLobby.OpenChangeGameModeZM = function(PrivateGameLobbyWidget, ClientInstance)
	Engine.PartyHostSetUIState(CoD.PARTYHOST_STATE_SELECTING_GAMETYPE)
	PrivateGameLobbyWidget:openPopup("SelectGameModeListZM", ClientInstance.controller)
end

CoD.PrivateGameLobby.OpenSetupGameFlyout = function(PrivateGameLobbyWidget, f28_arg1)
	if PrivateGameLobbyWidget.buttonPane ~= nil and PrivateGameLobbyWidget.buttonPane.body ~= nil then
		CoD.PrivateGameLobby.RemoveSetupGameFlyout(PrivateGameLobbyWidget.buttonPane)
		CoD.PrivateGameLobby.AddSetupGameFlyout(PrivateGameLobbyWidget.buttonPane)
		PrivateGameLobbyWidget.panelManager.slidingEnabled = false
		CoD.ButtonList.DisableInput(PrivateGameLobbyWidget.buttonPane.body.buttonList)
		PrivateGameLobbyWidget.buttonPane.body.buttonList:animateToState("disabled")
		PrivateGameLobbyWidget.buttonPane.body.setupGameFlyoutContainer:processEvent({
			name = "gain_focus",
		})
		PrivateGameLobbyWidget:registerEventHandler("button_prompt_back", CoD.PrivateGameLobby.CloseSetupGameFlyout)
	end
end

CoD.PrivateGameLobby.CloseSetupGameFlyout = function(PrivateGameLobbyWidget, f29_arg1)
	if PrivateGameLobbyWidget.buttonPane ~= nil and PrivateGameLobbyWidget.buttonPane.body ~= nil and PrivateGameLobbyWidget.buttonPane.body.setupGameFlyoutContainer ~= nil then
		CoD.PrivateGameLobby.RemoveSetupGameFlyout(PrivateGameLobbyWidget.buttonPane)
		CoD.ButtonList.EnableInput(PrivateGameLobbyWidget.buttonPane.body.buttonList)
		PrivateGameLobbyWidget.buttonPane.body.buttonList:animateToState("default")
		PrivateGameLobbyWidget:registerEventHandler("button_prompt_back", CoD.PrivateGameLobby.ButtonBack)
		PrivateGameLobbyWidget.panelManager.slidingEnabled = true
		Engine.PlaySound("cac_cmn_backout")
	end
end

CoD.PrivateGameLobby.OpenBotsMenu = function(PrivateGameLobbyWidget, ClientInstance)
	Engine.PartyHostSetUIState(CoD.PARTYHOST_STATE_EDITING_GAME_OPTIONS)
	PrivateGameLobbyWidget:openPopup("EditBotOptions", ClientInstance.controller)
	Engine.PlaySound("cac_screen_fade")
end

CoD.PrivateGameLobby.OpenChangeMap = function(PrivateGameLobbyWidget, ClientInstance)
	Engine.PartyHostSetUIState(CoD.PARTYHOST_STATE_SELECTING_MAP)
	PrivateGameLobbyWidget:openPopup("ChangeMap", ClientInstance.controller)
	Engine.PlaySound("cac_screen_fade")
end

CoD.PrivateGameLobby.OpenChangeGameMode = function(PrivateGameLobbyWidget, ClientInstance)
	Engine.PartyHostSetUIState(CoD.PARTYHOST_STATE_SELECTING_GAMETYPE)
	PrivateGameLobbyWidget:openPopup("ChangeGameMode", ClientInstance.controller)
	Engine.PlaySound("cac_screen_fade")
end

CoD.PrivateGameLobby.OpenEditGameOptionsMenu = function(PrivateGameLobbyWidget, ClientInstance)
	Engine.PartyHostSetUIState(CoD.PARTYHOST_STATE_EDITING_GAME_OPTIONS)
	PrivateGameLobbyWidget:openPopup("EditGameOptions", ClientInstance.controller)
	Engine.PlaySound("cac_screen_fade")
end

CoD.PrivateGameLobby.OpenViewGameOptionsMenu = function(PrivateGameLobbyWidget, ClientInstance)
	Engine.PartyHostSetUIState(CoD.PARTYHOST_STATE_EDITING_GAME_OPTIONS)
	PrivateGameLobbyWidget:openPopup("ViewGameOptions", ClientInstance.controller)
end

CoD.PrivateGameLobby.CloseAllPopups = function(PrivateGameLobbyWidget, ClientInstance)
	CoD.PrivateGameLobby.CloseSetupGameFlyout(PrivateGameLobbyWidget, ClientInstance)
	CoD.Menu.MenuChanged(PrivateGameLobbyWidget, ClientInstance)
end

CoD.PrivateGameLobby.RegisterEventHandler_Project = function(PrivateGameLobbyWidget)
	if CoD.isZombie == true then
		PrivateGameLobbyWidget:registerEventHandler("open_change_startLoc", CoD.PrivateGameLobby.OpenChangeStartLoc)
		PrivateGameLobbyWidget:registerEventHandler("open_setup_game_flyout", CoD.PrivateGameLobby.OpenSetupGameFlyout)
		PrivateGameLobbyWidget:registerEventHandler("open_change_map", CoD.PrivateGameLobby.OpenChangeMapZM)
		PrivateGameLobbyWidget:registerEventHandler("open_change_game_mode", CoD.PrivateGameLobby.OpenChangeGameModeZM)
		PrivateGameLobbyWidget:registerEventHandler("open_editGameOptions_menu", CoD.PrivateGameLobby.OpenEditGameOptionsMenu)
		PrivateGameLobbyWidget:registerEventHandler("open_viewGameOptions_menu", CoD.PrivateGameLobby.OpenViewGameOptionsMenu)
	else
		PrivateGameLobbyWidget:registerEventHandler("open_setup_game_flyout", CoD.PrivateGameLobby.OpenSetupGameFlyout)
		PrivateGameLobbyWidget:registerEventHandler("open_bots_menu", CoD.PrivateGameLobby.OpenBotsMenu)
		PrivateGameLobbyWidget:registerEventHandler("open_change_map", CoD.PrivateGameLobby.OpenChangeMap)
		PrivateGameLobbyWidget:registerEventHandler("open_change_game_mode", CoD.PrivateGameLobby.OpenChangeGameMode)
		PrivateGameLobbyWidget:registerEventHandler("open_editGameOptions_menu", CoD.PrivateGameLobby.OpenEditGameOptionsMenu)
		PrivateGameLobbyWidget:registerEventHandler("open_viewGameOptions_menu", CoD.PrivateGameLobby.OpenViewGameOptionsMenu)
		PrivateGameLobbyWidget:registerEventHandler("close_all_popups", CoD.PrivateGameLobby.CloseAllPopups)
	end
end
