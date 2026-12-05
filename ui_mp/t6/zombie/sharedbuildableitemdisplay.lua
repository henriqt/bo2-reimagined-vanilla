-- Shared parts (MOTD/Origins style) on Tranzit, Die Rise and Buried.
-- Copy of the MOTD CraftableItemDisplay/CraftablesIcon, with each map's lists.
-- The clientfields must match scripts/zm/replaced/_zm_buildables_shared.gsc.

CoD.SharedBuildableItemDisplay = {}
CoD.SharedBuildableItemDisplay.IconSize = 48
CoD.SharedBuildableItemDisplay.FontName = "ExtraSmall"
CoD.SharedBuildableItemDisplay.IconSpacing = 5
CoD.SharedBuildableItemDisplay.ONSCREEN_DURATION = 5000
CoD.SharedBuildableItemDisplay.FADE_OUT_DURATION = 500
CoD.SharedBuildableItemDisplay.IconOffAlpha = 0.25

-- IconSize: 48 on the HUD (same as MOTD); on the scoreboard it depends on how many parts the map has
CoD.SharedBuildableItemDisplay.GetContainerSize = function(IconSize)
	if not IconSize then
		IconSize = CoD.SharedBuildableItemDisplay.IconSize
	end
	return IconSize + CoD.textSize[CoD.SharedBuildableItemDisplay.FontName] + 5
end

local Groups = {}
local Fields = {}
-- scoreboard sub-categories, like MOTD/Origins ("Quest Items" and "Buildables")
CoD.SharedBuildableItemDisplay.CATEGORY_QUEST = 1
CoD.SharedBuildableItemDisplay.CATEGORY_BUILDABLES = 2
CoD.SharedBuildableItemDisplay.CATEGORY_EQUIPMENT = 3
CoD.SharedBuildableItemDisplay.CATEGORY_TRAPS = 4
CoD.SharedBuildableItemDisplay.CategoryNames = {
	"ZM_SHARED_CATEGORY_QUEST_ITEMS",
	"ZM_SHARED_CATEGORY_RECIPES",
	"ZM_SHARED_CATEGORY_EQUIPMENT",
	"ZM_SHARED_CATEGORY_TRAPS",
}
CoD.SharedBuildableItemDisplay.CurrentCategory = CoD.SharedBuildableItemDisplay.CATEGORY_BUILDABLES
CoD.SharedBuildableItemDisplay.Groups = Groups
CoD.SharedBuildableItemDisplay.ClientFieldNames = Fields

local AddGroup = function(map, text, r, g, b)
	if not Groups[map] then
		Groups[map] = {}
		Fields[map] = {}
	end
	local index = #Groups[map] + 1
	Groups[map][index] = {
		text = text,
		category = CoD.SharedBuildableItemDisplay.CurrentCategory, -- scoreboard sub-category
		persistent = CoD.SharedBuildableItemDisplay.CurrentPersistent, -- stays on the HUD while the player holds the item
		color = {
			r,
			g,
			b,
		},
	}
	return index
end

local AddPiece = function(map, group, clientFieldName, materialName)
	Fields[map][#Fields[map] + 1] = {
		clientFieldName = clientFieldName,
		materialName = materialName,
		group = group,
	}
end

local AddTurbine = function(map)
	local group = AddGroup(map, Engine.Localize("ZM_SHARED_BUILDABLE_TURBINE"), 0.85, 0.65, 0.2)
	AddPiece(map, group, "piece_turbine_fan", "zm_hud_icon_fan")
	AddPiece(map, group, "piece_turbine_panel", "zm_hud_icon_rudder")
	AddPiece(map, group, "piece_turbine_body", "zm_hud_icon_mannequin")
end

local AddSpringpad = function(map)
	local group = AddGroup(map, Engine.Localize("ZM_SHARED_BUILDABLE_SPRINGPAD"), 0.2, 0.55, 0.85)
	AddPiece(map, group, "piece_springpad_door", "zom_hud_trample_steam_screen")
	AddPiece(map, group, "piece_springpad_flag", "zom_hud_trample_steam_bellow")
	AddPiece(map, group, "piece_springpad_motor", "zom_hud_trample_steam_compressor")
	AddPiece(map, group, "piece_springpad_whistle", "zom_hud_trample_steam_whistle")
end

local AddSqCommon = function(map)
	local group = AddGroup(map, Engine.Localize("ZM_SHARED_BUILDABLE_SQ_COMMON"), 0.6, 0.6, 0.6)
	AddPiece(map, group, "piece_sq_common_electricbox", "zm_hud_icon_sq_powerbox")
	AddPiece(map, group, "piece_sq_common_meteor", "zm_hud_icon_sq_meteor")
	AddPiece(map, group, "piece_sq_common_scaffolding", "zm_hud_icon_sq_scafold")
	AddPiece(map, group, "piece_sq_common_transceiver", "zm_hud_icon_sq_tranceiver")
end

-- -- Tranzit
-- -- Die Rise
-- -- Buried

-- -- Tranzit
-- -- Die Rise
-- -- Buried

-- categories: Equipment, Quest Items, Recipes (shield, Turbine, Jet Gun, Sliquifier) and Traps
local SetCategory = function(Category)
	CoD.SharedBuildableItemDisplay.CurrentCategory = Category
end
local Quest = CoD.SharedBuildableItemDisplay.CATEGORY_QUEST
local Recipes = CoD.SharedBuildableItemDisplay.CATEGORY_BUILDABLES
local Traps = CoD.SharedBuildableItemDisplay.CATEGORY_TRAPS
local Equipment = CoD.SharedBuildableItemDisplay.CATEGORY_EQUIPMENT

-- Tranzit
local Map = CoD.Zombie.MAP_ZM_TRANSIT
SetCategory(Quest)
local Group = nil
AddSqCommon(Map)
SetCategory(Recipes)
AddTurbine(Map)
Group = AddGroup(Map, Engine.Localize("ZM_PRISON_SHIELD"), 0.76, 0.52, 0.65)
AddPiece(Map, Group, "piece_riotshield_dolly", "zm_hud_icon_dolly")
AddPiece(Map, Group, "piece_riotshield_door", "zm_hud_icon_cardoor")
Group = AddGroup(Map, Engine.Localize("ZM_SHARED_BUILDABLE_JETGUN"), 0.95, 0.45, 0.1)
AddPiece(Map, Group, "piece_jetgun_wires", "zm_hud_icon_jetgun_wires")
AddPiece(Map, Group, "piece_jetgun_engine", "zm_hud_icon_jetgun_engine")
AddPiece(Map, Group, "piece_jetgun_gauges", "zm_hud_icon_jetgun_gauges")
AddPiece(Map, Group, "piece_jetgun_handle", "zm_hud_icon_jetgun_handles")
SetCategory(Traps)
Group = AddGroup(Map, Engine.Localize("ZM_SHARED_BUILDABLE_TURRET"), 0.8, 0.25, 0.2)
AddPiece(Map, Group, "piece_turret_barrel", "zm_hud_icon_turrethead")
AddPiece(Map, Group, "piece_turret_body", "zm_hud_icon_lawnmower")
AddPiece(Map, Group, "piece_turret_ammo", "zm_hud_icon_ammobox")
Group = AddGroup(Map, Engine.Localize("ZM_SHARED_BUILDABLE_ELECTRIC_TRAP"), 0.3, 0.75, 0.95)
AddPiece(Map, Group, "piece_etrap_spool", "zm_hud_icon_coil")
AddPiece(Map, Group, "piece_etrap_coil", "zm_hud_icon_tvtube")
AddPiece(Map, Group, "piece_etrap_battery", "zm_hud_icon_battery")

-- Die Rise
Map = CoD.Zombie.MAP_ZM_HIGHRISE
SetCategory(Quest)
AddSqCommon(Map)
SetCategory(Recipes)
Group = AddGroup(Map, Engine.Localize("ZM_SHARED_BUILDABLE_SLIPGUN"), 0.55, 0.85, 0.25)
AddPiece(Map, Group, "piece_slipgun_canister", "zom_hud_icon_buildable_slip_ext")
AddPiece(Map, Group, "piece_slipgun_cooker", "zom_hud_icon_buildable_slip_cooker")
AddPiece(Map, Group, "piece_slipgun_foot", "zom_hud_icon_buildable_slip_foot")
AddPiece(Map, Group, "piece_slipgun_throttle", "zom_hud_icon_buildable_slip_handle")
SetCategory(Traps)
AddSpringpad(Map)

-- Buried
Map = CoD.Zombie.MAP_ZM_BURIED
SetCategory(Quest)
AddSqCommon(Map)
SetCategory(Recipes)
AddTurbine(Map)
SetCategory(Traps)
AddSpringpad(Map)
Group = AddGroup(Map, Engine.Localize("ZM_SHARED_BUILDABLE_SUBWOOFER"), 0.65, 0.35, 0.85)
AddPiece(Map, Group, "piece_subwoofer_speaker", "zom_hud_icon_buildable_woof_speaker")
AddPiece(Map, Group, "piece_subwoofer_motor", "zom_hud_icon_buildable_woof_motor")
AddPiece(Map, Group, "piece_subwoofer_table", "zom_hud_icon_buildable_woof_frame")
AddPiece(Map, Group, "piece_subwoofer_mount", "zom_hud_icon_buildable_woof_chains")
Group = AddGroup(Map, Engine.Localize("ZM_SHARED_BUILDABLE_HEADCHOPPER"), 0.8, 0.2, 0.2)
AddPiece(Map, Group, "piece_headchopper_blade", "zom_hud_icon_buildable_chop_a")
AddPiece(Map, Group, "piece_headchopper_crank", "zom_hud_icon_buildable_chop_b")
AddPiece(Map, Group, "piece_headchopper_hinge", "zom_hud_icon_buildable_chop_c")
AddPiece(Map, Group, "piece_headchopper_mount", "zom_hud_icon_buildable_chop_d")

CoD.SharedBuildableItemDisplay.IsSharedMap = function()
	if CoD.Zombie.GAMETYPE_ZCLASSIC ~= Dvar.ui_gametype:get() then
		return false
	end
	return Fields[CoD.Zombie.GetUIMapName()] ~= nil
end

-- state of each part (0 = missing, 1 = in the team inventory); kept for the scoreboard
CoD.SharedBuildableItemDisplay.CraftableStates = {}

-- Scoreboard: boxes the same size as MOTD (48); if the row is wider than the scoreboard,
-- shrink until the last box lines up with the scoreboard's right edge.
CoD.SharedBuildableItemDisplay.ScoreboardBackgroundOffset = 4

CoD.SharedBuildableItemDisplay.GetScoreboardRowWidth = function(IconSize)
	local MapName = CoD.Zombie.GetUIMapName()
	local MapGroups = Groups[MapName]
	local MapFields = Fields[MapName]
	if not MapGroups or not MapFields then
		return 0
	end
	local BackgroundOffset = CoD.SharedBuildableItemDisplay.ScoreboardBackgroundOffset
	local IconSpacing = CoD.SharedBuildableItemDisplay.IconSpacing
	local Spacing = CoD.SharedBuildableItemDisplay.GetContainerSize(IconSize) / 4
	local Counts = {}
	for Index = 1, #MapFields, 1 do
		local GroupIndex = MapFields[Index].group
		Counts[GroupIndex] = (Counts[GroupIndex] or 0) + 1
	end
	local Width = 0
	for GroupIndex = 1, #MapGroups, 1 do
		local Count = Counts[GroupIndex] or 0
		local GroupWidth = IconSize * Count + IconSpacing * (Count - 1)
		local TextLeft, TextTop, TextRight, TextBottom = GetTextDimensions(MapGroups[GroupIndex].text, CoD.fonts[CoD.SharedBuildableItemDisplay.FontName], CoD.textSize[CoD.SharedBuildableItemDisplay.FontName])
		if TextLeft and TextRight then
			local TextWidth = TextRight - TextLeft + 4
			if GroupWidth < TextWidth then
				GroupWidth = TextWidth
			end
		end
		Width = Width + GroupWidth + Spacing + BackgroundOffset * 2
	end
	-- same math as AddDisplayContainer: right edge of the last group's background
	return Width - Spacing
end

CoD.SharedBuildableItemDisplay.GetScoreboardIconSize = function()
	local MapName = CoD.Zombie.GetUIMapName()
	if CoD.SharedBuildableItemDisplay.ScoreboardIconSizeMap == MapName and CoD.SharedBuildableItemDisplay.ScoreboardIconSizeCache then
		return CoD.SharedBuildableItemDisplay.ScoreboardIconSizeCache
	end
	local MaxWidth = CoD.SDSafeWidth
	local IconSize = CoD.SharedBuildableItemDisplay.IconSize
	if MaxWidth and MaxWidth < CoD.SharedBuildableItemDisplay.GetScoreboardRowWidth(IconSize) then
		-- find the exact size where the row ends at the scoreboard's right edge
		local Low = 24
		local High = IconSize
		for Step = 1, 20, 1 do
			local Middle = (Low + High) / 2
			if MaxWidth < CoD.SharedBuildableItemDisplay.GetScoreboardRowWidth(Middle) then
				High = Middle
			else
				Low = Middle
			end
		end
		IconSize = Low
	end
	CoD.SharedBuildableItemDisplay.ScoreboardIconSizeMap = MapName
	CoD.SharedBuildableItemDisplay.ScoreboardIconSizeCache = IconSize
	return IconSize
end

CoD.SharedBuildableItemDisplay.new = function(Widget)
	Widget.id = Widget.id .. ".SharedBuildableItemDisplay"
	CoD.SharedBuildableItemDisplay.CurrentMapName = CoD.Zombie.GetUIMapName()
	local MapName = CoD.SharedBuildableItemDisplay.CurrentMapName
	if not Fields[MapName] then
		return
	end
	local Count = #Fields[MapName]
	-- The HUD and scoreboard are recreated every match (first_snapshot, including fast_restart):
	-- reset the stored state like the MOTD CraftableItemDisplay; otherwise the scoreboard showed the previous match's parts
	CoD.SharedBuildableItemDisplay.CraftableStates = {}
	for Index = 1, Count, 1 do
		if CoD.SharedBuildableItemDisplay.CraftableStates[Index] == nil then
			CoD.SharedBuildableItemDisplay.CraftableStates[Index] = 0
		end
		Widget:registerEventHandler(Fields[MapName][Index].clientFieldName, CoD.SharedBuildableItemDisplay.Update)
	end
	return Widget
end

-- frame like the MOTD/Origins CraftablesIcon (materials included in mod.ff via includes/craftables_hud.zone)
CoD.SharedBuildableItemDisplay.AddIconFrame = function(IconContainer, Color, IconSize)
	if CoD.Zombie.LocalSplitscreenMultiplePlayers then
		IconContainer.highlight = LUI.UIElement.new()
		IconContainer.highlight:setLeftRight(false, false, 0, 0)
		IconContainer.highlight:setTopBottom(false, false, 0, 0)
		return
	end
	local Scale = IconSize / 48
	local TextHeight = CoD.textSize[CoD.SharedBuildableItemDisplay.FontName] + 4
	local Background = LUI.UIImage.new()
	Background:setLeftRight(true, true, 0, 0)
	Background:setTopBottom(true, true, 0, 0)
	Background:setRGB(0, 0, 0)
	Background:setAlpha(0.3)
	Background:setPriority(-110)
	IconContainer:addElement(Background)
	local Gradient = LUI.UIImage.new()
	Gradient:setLeftRight(true, true, 2, -2)
	Gradient:setTopBottom(true, true, 1, -(TextHeight * Scale) - 1)
	Gradient:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
	Gradient:setRGB(0, 0, 0)
	Gradient:setAlpha(1)
	Gradient:setPriority(-80)
	IconContainer:addElement(Gradient)
	IconContainer.glowGradBack = LUI.UIImage.new()
	IconContainer.glowGradBack:setLeftRight(true, true, 1, -1)
	IconContainer.glowGradBack:setTopBottom(false, true, -1 - 60 * Scale, -1)
	IconContainer.glowGradBack:setImage(RegisterMaterial("menu_mp_cac_grad_stretch_add"))
	IconContainer.glowGradBack:setRGB(1, 1, 1)
	IconContainer.glowGradBack:setAlpha(0.05)
	IconContainer.glowGradBack:setPriority(-80)
	IconContainer:addElement(IconContainer.glowGradBack)
	IconContainer.glowGradFront = LUI.UIImage.new()
	IconContainer.glowGradFront:setLeftRight(true, true, 1, -1)
	IconContainer.glowGradFront:setTopBottom(false, true, -(TextHeight * Scale) - 1 - 30 * Scale, -(TextHeight * Scale) - 1)
	IconContainer.glowGradFront:setImage(RegisterMaterial("menu_mp_cac_grad_stretch_add_v2"))
	IconContainer.glowGradFront:setRGB(1, 1, 1)
	IconContainer.glowGradFront:setAlpha(0.05)
	IconContainer.glowGradFront:setPriority(-80)
	IconContainer:addElement(IconContainer.glowGradFront)
	local Shine = LUI.UIImage.new()
	Shine:setLeftRight(true, true, 5 * Scale, -5 * Scale)
	Shine:setTopBottom(true, true, 4 * Scale, -4 * Scale)
	Shine:setImage(RegisterMaterial("menu_mp_cac_grad_stretch"))
	Shine:setPriority(100)
	Shine:setAlpha(0.1)
	IconContainer:addElement(Shine)
	if not CoD.SharedBuildableItemDisplay.GrungeMaterial then
		CoD.SharedBuildableItemDisplay.GrungeMaterial = RegisterMaterial("zom_hud_craftable_grunge")
	end
	IconContainer.grunge = LUI.UIImage.new()
	IconContainer.grunge:setLeftRight(true, true, 5 * Scale, -5 * Scale)
	IconContainer.grunge:setTopBottom(true, true, 4 * Scale, -4 * Scale)
	IconContainer.grunge:setImage(CoD.SharedBuildableItemDisplay.GrungeMaterial)
	IconContainer.grunge:setRGB(Color[1], Color[2], Color[3])
	IconContainer.grunge:setAlpha(0)
	IconContainer:addElement(IconContainer.grunge)
	IconContainer.highlight = CoD.Border.new(1, 1, 1, 1, 0.1)
	IconContainer.highlight:setPriority(100)
	IconContainer.highlight:setLeftRight(true, true, 0, 0)
	IconContainer.highlight:setTopBottom(true, true, 0, 0)
	IconContainer:addElement(IconContainer.highlight)
end

-- IsScoreboard = true: all groups side by side (scoreboard)
-- IsScoreboard = false: groups stacked, only the group of the last picked part is shown (HUD)
CoD.SharedBuildableItemDisplay.AddDisplayContainer = function(Widget, Spacing, IsScoreboard, BackgroundOffset)
	local MapName = CoD.SharedBuildableItemDisplay.CurrentMapName
	if not Fields[MapName] then
		return 0
	end
	local IconSize = CoD.SharedBuildableItemDisplay.IconSize
	if IsScoreboard then
		IconSize = CoD.SharedBuildableItemDisplay.GetScoreboardIconSize()
	end
	local IconSpacing = CoD.SharedBuildableItemDisplay.IconSpacing
	local ContainerSize = CoD.SharedBuildableItemDisplay.GetContainerSize(IconSize)
	for GroupIndex, GroupInfo in ipairs(Groups[MapName]) do
		GroupInfo.count = 0
	end
	for Index = 1, #Fields[MapName], 1 do
		local FieldInfo = Fields[MapName][Index]
		FieldInfo.material = RegisterMaterial(FieldInfo.materialName)
		Groups[MapName][FieldInfo.group].count = Groups[MapName][FieldInfo.group].count + 1
	end
	local Left = 0
	local TotalWidth = 0
	Widget.craftGroups = {}
	Widget.craftItems = {}
	Widget.isScoreboard = IsScoreboard
	for GroupIndex = 1, #Groups[MapName], 1 do
		local GroupInfo = Groups[MapName][GroupIndex]
		local GroupWidth = IconSize * GroupInfo.count + IconSpacing * (GroupInfo.count - 1)
		-- the group is at least as wide as its name, so the name does not wrap over the icons
		local TextLeft, TextTop, TextRight, TextBottom = GetTextDimensions(GroupInfo.text, CoD.fonts[CoD.SharedBuildableItemDisplay.FontName], CoD.textSize[CoD.SharedBuildableItemDisplay.FontName])
		if TextLeft and TextRight then
			local TextWidth = TextRight - TextLeft + 4
			if GroupWidth < TextWidth then
				GroupWidth = TextWidth
			end
		end
		local GroupContainer = LUI.UIElement.new()
		GroupContainer:setLeftRight(true, false, Left, Left + GroupWidth)
		GroupContainer:setTopBottom(true, false, 0, ContainerSize)
		if not IsScoreboard then
			GroupContainer:setAlpha(0)
		end
		GroupContainer.id = GroupContainer.id .. ".CraftGroupContainer"
		Widget:addElement(GroupContainer)
		GroupContainer:registerEventHandler("craft_group_fade_out", CoD.SharedBuildableItemDisplay.FadeoutGroupContainer)
		if IsScoreboard and BackgroundOffset then
			local GroupBackground = LUI.UIImage.new()
			GroupBackground:setLeftRight(true, true, -BackgroundOffset, BackgroundOffset)
			GroupBackground:setTopBottom(true, true, -BackgroundOffset, BackgroundOffset)
			GroupBackground:setRGB(0, 0, 0)
			GroupBackground:setAlpha(0.7)
			GroupContainer:addElement(GroupBackground)
			TotalWidth = TotalWidth + BackgroundOffset
		end
		local GroupText = LUI.UIText.new()
		GroupText:setLeftRight(true, true, 0, 0)
		GroupText:setTopBottom(true, false, 0, CoD.textSize[CoD.SharedBuildableItemDisplay.FontName])
		GroupText:setFont(CoD.fonts[CoD.SharedBuildableItemDisplay.FontName])
		GroupText:setAlignment(LUI.Alignment.Left)
		GroupText:setText(GroupInfo.text)
		GroupContainer:addElement(GroupText)
		GroupContainer.color = GroupInfo.color
		GroupContainer.category = GroupInfo.category
		GroupContainer.persistent = GroupInfo.persistent
		GroupContainer.groupIndex = GroupIndex
		GroupContainer.ownerWidget = Widget
		Widget.craftGroups[GroupIndex] = GroupContainer
		-- group background bounds on the scoreboard (for the sub-category headers)
		if IsScoreboard then
			local Pad = 0
			if BackgroundOffset then
				Pad = BackgroundOffset * 2
			end
			GroupContainer.boundLeft = Left
			GroupContainer.boundRight = Left + GroupWidth + Pad
		end
		local IconLeft = 0
		for Index = 1, #Fields[MapName], 1 do
			local FieldInfo = Fields[MapName][Index]
			if FieldInfo.group == GroupIndex then
				local IconContainer = LUI.UIElement.new()
				IconContainer:setLeftRight(true, false, IconLeft, IconLeft + IconSize)
				IconContainer:setTopBottom(false, true, -IconSize, 0)
				IconContainer.id = IconContainer.id .. ".IconContainer"
				IconContainer.groupID = GroupIndex
				GroupContainer:addElement(IconContainer)
				IconContainer.iconScale = IconSize / 48
				CoD.SharedBuildableItemDisplay.AddIconFrame(IconContainer, GroupInfo.color, IconSize)
				local Icon = LUI.UIImage.new()
				Icon:setLeftRight(true, true, 0, 0)
				Icon:setTopBottom(true, true, 0, 0)
				Icon:setImage(FieldInfo.material)
				Icon:setAlpha(CoD.SharedBuildableItemDisplay.IconOffAlpha)
				IconContainer.icon = Icon
				IconContainer:addElement(Icon)
				Widget.craftItems[Index] = IconContainer
				IconLeft = IconLeft + IconSize + IconSpacing
			end
		end
		if IsScoreboard then
			Left = Left + GroupWidth + Spacing
			if BackgroundOffset then
				Left = Left + BackgroundOffset * 2
			end
		end
		TotalWidth = TotalWidth + GroupWidth + Spacing
	end
	Widget.visible = true
	if IsScoreboard then
		-- width taken by the groups (with each background), for the scoreboard header
		return Left - Spacing
	end
	return TotalWidth
end

CoD.SharedBuildableItemDisplay.Update = function(Widget, ClientInstance)
	local Index = CoD.SharedBuildableItemDisplay.GetCraftItemIndexFromClientField(ClientInstance.name)
	if Index <= 0 then
		return
	end
	CoD.SharedBuildableItemDisplay.CraftableStates[Index] = ClientInstance.newValue
	if ClientInstance.newValue == 1 then
		CoD.SharedBuildableItemDisplay.SetItemOn(Widget, Index, true)
	else
		CoD.SharedBuildableItemDisplay.SetItemOff(Widget, Index)
	end
end

CoD.SharedBuildableItemDisplay.SetItemOn = function(Widget, Index, IsNew)
	if not Widget.craftItems then
		return
	end
	local IconContainer = Widget.craftItems[Index]
	if not IconContainer then
		return
	end
	IconContainer.icon:setAlpha(1)
	local GroupContainer = Widget.craftGroups[IconContainer.groupID]
	if IconContainer.grunge and GroupContainer then
		-- like CraftablesIcon "picked_up": grunge in the group color covering the whole frame
		IconContainer.grunge:setLeftRight(true, true, 0, 0)
		IconContainer.grunge:setTopBottom(true, true, 0, 0)
		IconContainer.grunge:setRGB(GroupContainer.color[1], GroupContainer.color[2], GroupContainer.color[3])
		IconContainer.grunge:setAlpha(1)
	end
	if not IsNew then
		return
	end
	if Widget.highlightRecentItem and IconContainer.highlight and IconContainer.highlight.alternateStates then
		IconContainer.highlight:alternateStates(CoD.SharedBuildableItemDisplay.ONSCREEN_DURATION, CoD.SharedBuildableItemDisplay.PulseRedBright, CoD.SharedBuildableItemDisplay.PulseRedLow, 500, 500, CoD.SharedBuildableItemDisplay.PulseWhite)
	end
	if GroupContainer and not Widget.isScoreboard then
		-- HUD: only show the group of the part that was just picked up
		for GroupIndex, OtherGroup in ipairs(Widget.craftGroups) do
			if OtherGroup ~= GroupContainer then
				OtherGroup:setAlpha(0)
			end
		end
		GroupContainer:beginAnimation("fade_in", CoD.SharedBuildableItemDisplay.FADE_OUT_DURATION)
		GroupContainer:setAlpha(1)
		-- persistent group (booze/candy): does not fade by itself, only when the item is used
		if Widget.shouldFadeOutQuestStatus and not GroupContainer.persistent then
			CoD.SharedBuildableItemDisplay.AddFadeOutTimer(GroupContainer)
		end
	end
end

CoD.SharedBuildableItemDisplay.SetItemOff = function(Widget, Index)
	if not Widget.craftItems then
		return
	end
	local IconContainer = Widget.craftItems[Index]
	if not IconContainer then
		return
	end
	IconContainer.icon:setAlpha(CoD.SharedBuildableItemDisplay.IconOffAlpha)
	if IconContainer.grunge then
		local Scale = IconContainer.iconScale or 1
		IconContainer.grunge:setLeftRight(true, true, 5 * Scale, -5 * Scale)
		IconContainer.grunge:setTopBottom(true, true, 4 * Scale, -4 * Scale)
		IconContainer.grunge:setAlpha(0)
	end
	-- HUD: a persistent group disappears when the player no longer holds any of its items
	if not Widget.isScoreboard and Widget.craftGroups then
		local GroupContainer = Widget.craftGroups[IconContainer.groupID]
		if GroupContainer and GroupContainer.persistent and not CoD.SharedBuildableItemDisplay.GroupHasItemOn(Widget, IconContainer.groupID) then
			GroupContainer:beginAnimation("off_fade_out", CoD.SharedBuildableItemDisplay.FADE_OUT_DURATION)
			GroupContainer:setAlpha(0)
		end
	end
end

-- does the player/team hold any item of the group?
CoD.SharedBuildableItemDisplay.GroupHasItemOn = function(Widget, GroupIndex)
	if not Widget.craftItems then
		return false
	end
	for Index, IconContainer in pairs(Widget.craftItems) do
		if IconContainer.groupID == GroupIndex and CoD.SharedBuildableItemDisplay.CraftableStates[Index] == 1 then
			return true
		end
	end
	return false
end

-- show again the persistent groups that still have items (after another group faded)
CoD.SharedBuildableItemDisplay.ShowPersistentGroups = function(Widget)
	if not Widget or Widget.isScoreboard or not Widget.craftGroups then
		return
	end
	for GroupIndex, GroupContainer in ipairs(Widget.craftGroups) do
		if GroupContainer.persistent and CoD.SharedBuildableItemDisplay.GroupHasItemOn(Widget, GroupIndex) then
			GroupContainer:beginAnimation("fade_in", CoD.SharedBuildableItemDisplay.FADE_OUT_DURATION)
			GroupContainer:setAlpha(1)
			return
		end
	end
end

CoD.SharedBuildableItemDisplay.GetCraftItemIndexFromClientField = function(ClientFieldName)
	local MapName = CoD.SharedBuildableItemDisplay.CurrentMapName
	if not MapName or not Fields[MapName] then
		return -1
	end
	for Index = 1, #Fields[MapName], 1 do
		if Fields[MapName][Index].clientFieldName == ClientFieldName then
			return Index
		end
	end
	return -1
end

CoD.SharedBuildableItemDisplay.AddFadeOutTimer = function(GroupContainer)
	if GroupContainer.fadeOutTimer then
		GroupContainer.fadeOutTimer:close()
		GroupContainer.fadeOutTimer:reset()
	end
	GroupContainer.fadeOutTimer = LUI.UITimer.new(CoD.SharedBuildableItemDisplay.ONSCREEN_DURATION, "craft_group_fade_out", true, GroupContainer)
	GroupContainer:addElement(GroupContainer.fadeOutTimer)
end

CoD.SharedBuildableItemDisplay.FadeoutGroupContainer = function(GroupContainer, Event)
	GroupContainer:beginAnimation("off_fade_out", CoD.SharedBuildableItemDisplay.FADE_OUT_DURATION)
	GroupContainer:setAlpha(0)
	-- if the player still holds the booze/candy, show it again
	if not GroupContainer.persistent then
		CoD.SharedBuildableItemDisplay.ShowPersistentGroups(GroupContainer.ownerWidget)
	end
end

-- scoreboard: copy the stored state
CoD.SharedBuildableItemDisplay.ScoreboardUpdate = function(Widget, Event)
	for Index, State in pairs(CoD.SharedBuildableItemDisplay.CraftableStates) do
		if State == 1 then
			CoD.SharedBuildableItemDisplay.SetItemOn(Widget, Index, false)
		else
			CoD.SharedBuildableItemDisplay.SetItemOff(Widget, Index)
		end
	end
end

CoD.SharedBuildableItemDisplay.PulseRedBright = function(Element, Duration)
	Element:beginAnimation("turn_red", Duration)
	Element:setAlpha(1)
	Element:setRGB(1, 0, 0)
end

CoD.SharedBuildableItemDisplay.PulseRedLow = function(Element, Duration)
	Element:beginAnimation("turn_red", Duration)
	Element:setAlpha(0.1)
	Element:setRGB(1, 0, 0)
end

CoD.SharedBuildableItemDisplay.PulseWhite = function(Element, Duration)
	Element:beginAnimation("turn_white", Duration)
	Element:setAlpha(0.1)
	Element:setRGB(1, 1, 1)
end
