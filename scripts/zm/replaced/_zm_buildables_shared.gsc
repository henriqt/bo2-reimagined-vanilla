#include common_scripts\utility;
#include maps\mp\_utility;
#include maps\mp\zombies\_zm_utility;
#include maps\mp\gametypes_zm\_hud_util;
#include maps\mp\zombies\_zm_laststand;
#include maps\mp\zombies\_zm_equipment;
#include maps\mp\zombies\_zm_unitrigger;
#include maps\mp\zombies\_zm_buildables;
#include maps\mp\zombies\_zm_stats;
#include maps\mp\zombies\_zm_weapons;

// Shared buildable parts (MOTD/Origins style) on Tranzit, Die Rise and Buried (classic mode).
// - Picking up a part does not take the player's hand: it goes to the team inventory and lights up on the HUD and scoreboard.
// - A workbench only builds with ALL the parts (like Origins); holding the button once builds everything.
// - Keys, booze, candy, chalk and Buried easter egg parts stay held items, like vanilla.
// Each part icon uses its own world clientfield ("piece_<buildable>_<part>"), like MOTD.
// This list must stay in the SAME order as shared_buildables_clientfields in scripts\zm\_zm_reimagined.csc.

is_shared_buildables_map()
{
	if (!is_gametype_active("zclassic"))
	{
		return 0;
	}

	mapname = getdvar("mapname");

	return mapname == "zm_transit" || mapname == "zm_highrise" || mapname == "zm_buried";
}

register_shared_buildables()
{
	level.shared_buildables = [];
	level.shared_buildable_clientfields = [];

	mapname = getdvar("mapname");

	if (mapname == "zm_transit")
	{
		add_shared_buildable_piece("turbine", "p6_zm_buildable_turbine_fan", "piece_turbine_fan");
		add_shared_buildable_piece("turbine", "p6_zm_buildable_turbine_rudder", "piece_turbine_panel");
		add_shared_buildable_piece("turbine", "p6_zm_buildable_turbine_mannequin", "piece_turbine_body");
		add_shared_buildable_piece("riotshield_zm", "t6_wpn_zmb_shield_dolly", "piece_riotshield_dolly");
		add_shared_buildable_piece("riotshield_zm", "t6_wpn_zmb_shield_door", "piece_riotshield_door");
		add_shared_buildable_piece("turret", "t6_wpn_lmg_rpd_world", "piece_turret_barrel");
		add_shared_buildable_piece("turret", "p6_zm_buildable_turret_mower", "piece_turret_body");
		add_shared_buildable_piece("turret", "p6_zm_buildable_turret_ammo", "piece_turret_ammo");
		add_shared_buildable_piece("electric_trap", "p6_zm_buildable_etrap_base", "piece_etrap_spool");
		add_shared_buildable_piece("electric_trap", "p6_zm_buildable_etrap_tvtube", "piece_etrap_coil");
		add_shared_buildable_piece("electric_trap", "p6_zm_buildable_battery", "piece_etrap_battery");
		add_shared_buildable_piece("jetgun_zm", "p6_zm_buildable_jetgun_wires", "piece_jetgun_wires");
		add_shared_buildable_piece("jetgun_zm", "p6_zm_buildable_jetgun_engine", "piece_jetgun_engine");
		add_shared_buildable_piece("jetgun_zm", "p6_zm_buildable_jetgun_guages", "piece_jetgun_gauges");
		add_shared_buildable_piece("jetgun_zm", "p6_zm_buildable_jetgun_handles", "piece_jetgun_handle");
		// Bus parts stay held items, like vanilla
		add_shared_buildable_sq_common();
	}
	else if (mapname == "zm_highrise")
	{
		add_shared_buildable_springpad();
		add_shared_buildable_piece("slipgun_zm", "t6_zmb_buildable_slipgun_extinguisher", "piece_slipgun_canister");
		add_shared_buildable_piece("slipgun_zm", "t6_zmb_buildable_slipgun_cooker", "piece_slipgun_cooker");
		add_shared_buildable_piece("slipgun_zm", "t6_zmb_buildable_slipgun_foot", "piece_slipgun_foot");
		add_shared_buildable_piece("slipgun_zm", "t6_zmb_buildable_slipgun_throttle", "piece_slipgun_throttle");
		add_shared_buildable_sq_common();
	}
	else if (mapname == "zm_buried")
	{
		add_shared_buildable_piece("turbine", "p6_zm_buildable_turbine_fan", "piece_turbine_fan");
		add_shared_buildable_piece("turbine", "p6_zm_buildable_turbine_rudder", "piece_turbine_panel");
		add_shared_buildable_piece("turbine", "p6_zm_buildable_turbine_mannequin", "piece_turbine_body");
		add_shared_buildable_springpad();
		add_shared_buildable_piece("subwoofer_zm", "t6_wpn_zmb_subwoofer_parts_speaker", "piece_subwoofer_speaker");
		add_shared_buildable_piece("subwoofer_zm", "t6_wpn_zmb_subwoofer_parts_motor", "piece_subwoofer_motor");
		add_shared_buildable_piece("subwoofer_zm", "t6_wpn_zmb_subwoofer_parts_table", "piece_subwoofer_table");
		add_shared_buildable_piece("subwoofer_zm", "t6_wpn_zmb_subwoofer_parts_mount", "piece_subwoofer_mount");
		add_shared_buildable_piece("headchopper_zm", "t6_wpn_zmb_chopper_part_blade", "piece_headchopper_blade");
		add_shared_buildable_piece("headchopper_zm", "t6_wpn_zmb_chopper_part_crank", "piece_headchopper_crank");
		add_shared_buildable_piece("headchopper_zm", "t6_wpn_zmb_chopper_part_hinge", "piece_headchopper_hinge");
		add_shared_buildable_piece("headchopper_zm", "t6_wpn_zmb_chopper_part_mount", "piece_headchopper_mount");
		add_shared_buildable_sq_common();
	}

	register_shared_open_tables();
}

add_shared_buildable_springpad()
{
	add_shared_buildable_piece("springpad_zm", "p6_zm_buildable_tramplesteam_door", "piece_springpad_door");
	add_shared_buildable_piece("springpad_zm", "p6_zm_buildable_tramplesteam_bellows", "piece_springpad_flag");
	add_shared_buildable_piece("springpad_zm", "p6_zm_buildable_tramplesteam_compressor", "piece_springpad_motor");
	add_shared_buildable_piece("springpad_zm", "p6_zm_buildable_tramplesteam_flag", "piece_springpad_whistle");
}

add_shared_buildable_sq_common()
{
	add_shared_buildable_piece("sq_common", "p6_zm_buildable_sq_electric_box", "piece_sq_common_electricbox");
	add_shared_buildable_piece("sq_common", "p6_zm_buildable_sq_meteor", "piece_sq_common_meteor");
	add_shared_buildable_piece("sq_common", "p6_zm_buildable_sq_scaffolding", "piece_sq_common_scaffolding");
	add_shared_buildable_piece("sq_common", "p6_zm_buildable_sq_transceiver", "piece_sq_common_transceiver");

	precachestring(&"ZM_BUILD_SQ_COMMON_TABLE");

	// NAV table: same build/navcard trigger area as the other workbenches, plus a subtle indicator
	level thread sq_common_table_setup();
}

// ---------------------------------------------------------------------------
// NAV table (sq_common)
// The vanilla table trigger sits too high (~120 units above the floor on Tranzit) and needs precise aiming;
// the navcard trigger is a small cylinder (radius 48) starting at the tabletop.
// Both are replaced by a cylinder centered on the table, starting at the floor, with no aiming needed.
// ---------------------------------------------------------------------------

sq_common_table_setup()
{
	level waittill("buildables_setup");
	wait 0.1; // after shared_open_tables_setup (same notify)

	stub = undefined;

	foreach (s in level.buildable_stubs)
	{
		if (isdefined(s.equipname) && s.equipname == "sq_common")
		{
			stub = s;
			break;
		}
	}

	if (!isdefined(stub))
	{
		return;
	}

	// all parts are built at once, so the vanilla "add part" prompt doesn't fit
	level.zombie_buildables["sq_common"].hint = &"ZM_BUILD_SQ_COMMON_TABLE";

	key = getstruct("sq_common_key", "targetname");
	center = stub.origin;

	if (isdefined(key))
	{
		center = key.origin;
	}

	// floor height is measured before the match starts: the navcard trigger can spawn together with the auto-built table
	floor_z = sq_common_table_floor(center, stub);
	level.sq_common_table_origin = (center[0], center[1], floor_z);

	flag_wait("start_zombie_round_logic");
	wait 0.5; // after the vanilla init_navcomputer (same flag)

	// table auto-built from player stats (vanilla): light up its parts on the scoreboard,
	// same as a buildable built during the match (icons stay lit after building)
	if (is_true(stub.built) && isdefined(stub.buildablezone) && isdefined(stub.buildablezone.pieces))
	{
		foreach (piece in stub.buildablezone.pieces)
		{
			// safety: vanilla already removes the table parts from the map in this case; remove any leftover
			// (no table part can be picked up again)
			if (isdefined(piece.model) || isdefined(piece.unitrigger))
			{
				piece piece_unspawn();
			}

			piece.in_shared_inventory = 0;
			piece.built = 1;
		}

		// light up after the black screen: the top-left notification shows the built table and the scoreboard lights up with it
		level thread sq_common_hud_reshow(stub);
	}
	else if (is_true(level.sq_common_hud_early) && isdefined(stub.buildablezone) && isdefined(stub.buildablezone.pieces))
	{
		// lit early but the table was not built (e.g. another player joined without the stat): turn it off again
		foreach (piece in stub.buildablezone.pieces)
		{
			clientfield = piece shared_piece_get_clientfield();

			if (isdefined(clientfield) && !is_true(piece.in_shared_inventory))
			{
				level setclientfield(clientfield, 0);
			}
		}
	}

	level.sq_common_hud_early = undefined;

	level thread sq_common_indicator_think(stub, center);

	// wait for the static unitrigger to leave the deferred list (zones), so it is not registered twice
	// (if it is not registered within 10 s, the vanilla trigger stays)
	timeout = gettime() + 10000;

	while (!is_true(stub.registered) && !is_true(stub.built) && gettime() < timeout)
	{
		wait 0.05;
	}

	if (is_true(stub.registered) && !is_true(stub.built))
	{
		stub.origin = (center[0], center[1], floor_z + 30);
		stub.script_unitrigger_type = "unitrigger_radius_use";
		stub.radius = 64;
		stub.script_height = 80;
		stub.require_look_at = 0;
		shared_reregister_unitrigger(stub, stub.trigger_func);
	}
}

// light up the icons of the stat-built table after the black screen (HUD shows the group as just built)
sq_common_hud_reshow(stub)
{
	level endon("end_game");

	flag_wait("initial_blackscreen_passed");
	wait 0.5;

	clientfields = [];

	foreach (piece in stub.buildablezone.pieces)
	{
		clientfield = piece shared_piece_get_clientfield();

		if (isdefined(clientfield))
		{
			clientfields[clientfields.size] = clientfield;
		}
	}

	foreach (clientfield in clientfields)
	{
		level setclientfield(clientfield, 1);
	}
}

// floor height around the table (median of 8 downward traces, ignoring the table itself, which is not solid yet)
sq_common_table_floor(center, stub)
{
	base_z = center[2];

	if (isdefined(stub.model))
	{
		base_z = stub.model.origin[2];
	}

	hits = [];

	for (i = 0; i < 8; i++)
	{
		p = center + anglestoforward((0, i * 45, 0)) * 56;
		trace = bullettrace((p[0], p[1], center[2] + 48), (p[0], p[1], base_z - 128), 0, undefined);

		if (trace["fraction"] < 1)
		{
			z = trace["position"][2];
			j = hits.size;

			while (j > 0 && hits[j - 1] > z)
			{
				hits[j] = hits[j - 1];
				j--;
			}

			hits[j] = z;
		}
	}

	if (hits.size == 0)
	{
		return base_z;
	}

	return hits[int(hits.size / 2)];
}

// navcard trigger (used by each map's copy of navcomputer_waitfor_navcard)
sq_common_navcard_trigger_spawn(trig_pos)
{
	// the table may have been auto-built before the floor measurement finished
	timeout = gettime() + 5000;

	while (!isdefined(level.sq_common_table_origin) && gettime() < timeout)
	{
		wait 0.05;
	}

	if (isdefined(level.sq_common_table_origin))
	{
		o = level.sq_common_table_origin;
		return spawn("trigger_radius_use", (o[0], o[1], o[2] + 30), 0, 64, 80);
	}

	return spawn("trigger_radius_use", trig_pos.origin, 0, 48, 48);
}

// Whether the player holds any navcard (vanilla keeps navcards in player stats; navcard_grabbed = picked up this match)
sq_player_has_navcard(player)
{
	if (!isdefined(player))
	{
		return 0;
	}

	if (isdefined(player.navcard_grabbed))
	{
		return 1;
	}

	if (!isdefined(level.navcards))
	{
		return 0;
	}

	foreach (navcard in level.navcards)
	{
		if (player maps\mp\zombies\_zm_stats::get_global_stat(navcard))
		{
			return 1;
		}
	}

	return 0;
}

// very subtle indicator: small transparent icon over the table, only up close and only when there is something to do
// (team has all parts and the table is not built, or the table is built and waiting for a navcard)
sq_common_indicator_think(stub, origin)
{
	level endon("end_game");

	pos = origin + (0, 0, 16);

	while (1)
	{
		show = 0;

		// shown from the start, so players know where the table is before they have the parts,
		// and after it is built while a Navcard can be inserted
		if (!is_true(stub.built))
		{
			show = 1;
		}
		else if (is_true(level.sq_navcard_trigger_active))
		{
			show = 1;
		}

		foreach (player in get_players())
		{
			player sq_common_indicator_update(show, pos);
		}

		wait 0.5;
	}
}

sq_common_indicator_update(show, pos)
{
	target = 0;

	if (show && is_player_valid(self))
	{
		dist_sq = distancesquared(self.origin, pos);

		if (dist_sq < 600 * 600 && dist_sq > 48 * 48)
		{
			target = 0.35;
		}
	}

	if (!isdefined(self.sq_common_indicator))
	{
		if (target == 0)
		{
			return;
		}

		hud = newclienthudelem(self);
		hud.x = pos[0];
		hud.y = pos[1];
		hud.z = pos[2];
		hud.alpha = 0;
		hud.archived = 1;
		hud.hidewheninmenu = 1;
		hud setshader("zm_hud_icon_sq_tranceiver", 8, 8);
		hud setwaypoint(1);
		hud.target_alpha = 0;
		self.sq_common_indicator = hud;
	}

	if (self.sq_common_indicator.target_alpha != target)
	{
		self.sq_common_indicator.target_alpha = target;
		self.sq_common_indicator fadeovertime(0.5);
		self.sq_common_indicator.alpha = target;
	}
}

add_shared_buildable_piece(buildable_name, modelname, clientfield)
{
	if (!isdefined(level.shared_buildables[buildable_name]))
	{
		level.shared_buildables[buildable_name] = [];
	}

	level.shared_buildables[buildable_name][modelname] = clientfield;

	if (!isdefined(level.shared_buildable_clientfields[clientfield]))
	{
		level.shared_buildable_clientfields[clientfield] = 1;
		registerclientfield("world", clientfield, 12000, 1, "int", undefined, 0);
	}
}

// ---------------------------------------------------------------------------
// helpers
// ---------------------------------------------------------------------------

shared_zone_is_shared()
{
	return isdefined(self) && isdefined(self.buildable_name) && isdefined(level.shared_buildables) && isdefined(level.shared_buildables[self.buildable_name]);
}

shared_piece_get_clientfield()
{
	if (!isdefined(level.shared_buildables) || !isdefined(self) || !isdefined(self.modelname))
	{
		return undefined;
	}

	if (isdefined(self.shared_clientfield))
	{
		return self.shared_clientfield;
	}

	foreach (stub in level.buildable_stubs)
	{
		zone = stub.buildablezone;

		if (!isdefined(zone) || !zone shared_zone_is_shared() || !isdefined(zone.pieces))
		{
			continue;
		}

		if (isinarray(zone.pieces, self) && isdefined(level.shared_buildables[zone.buildable_name][self.modelname]))
		{
			self.shared_clientfield = level.shared_buildables[zone.buildable_name][self.modelname];
			return self.shared_clientfield;
		}
	}

	if (isdefined(self.buildablename) && isdefined(level.shared_buildables[self.buildablename]) && isdefined(level.shared_buildables[self.buildablename][self.modelname]))
	{
		self.shared_clientfield = level.shared_buildables[self.buildablename][self.modelname];
		return self.shared_clientfield;
	}

	return undefined;
}

shared_piece_reset()
{
	if (isdefined(self.shared_clientfield))
	{
		self.in_shared_inventory = 0;
		level setclientfield(self.shared_clientfield, 0);
	}
}

// self = buildablezone
shared_get_free_piece()
{
	if (!isdefined(self) || !isdefined(self.pieces))
	{
		return undefined;
	}

	foreach (piece in self.pieces)
	{
		if (is_true(piece.in_shared_inventory) && !is_true(piece.built) && !is_true(piece.building))
		{
			return piece;
		}
	}

	return undefined;
}

// self = buildablezone
// like Origins (need_all_pieces): only builds when the team has ALL the missing parts
shared_zone_ready()
{
	if (!isdefined(self) || !isdefined(self.pieces))
	{
		return 0;
	}

	has_free_piece = 0;

	foreach (piece in self.pieces)
	{
		if (is_true(piece.built))
		{
			continue;
		}

		if (!is_true(piece.in_shared_inventory) || is_true(piece.building))
		{
			return 0;
		}

		has_free_piece = 1;
	}

	return has_free_piece;
}

// put the team inventory part "in hand" only while building, so the rest of the vanilla code works
shared_hold_begin(piece, slot)
{
	if (!isdefined(self.shared_held_backup))
	{
		self.shared_held_backup = [];
	}

	self.shared_held_backup[slot] = self player_get_buildable_piece(slot);
	self player_set_buildable_piece(piece, slot);
	self thread shared_hold_disconnect_watch(piece);
}

// coop: if the player leaves mid-build, the part must not stay stuck as "building"
shared_hold_disconnect_watch(piece)
{
	piece endon("shared_hold_end");
	self waittill("disconnect");

	if (isdefined(piece) && !is_true(piece.built))
	{
		piece.building = undefined;
	}
}

shared_hold_end(piece, slot)
{
	if (isdefined(piece))
	{
		piece notify("shared_hold_end");
	}

	if (isdefined(piece) && is_true(piece.built))
	{
		piece.in_shared_inventory = 0;
	}

	current = self player_get_buildable_piece(slot);

	if (isdefined(current) && isdefined(piece) && current == piece)
	{
		self player_set_buildable_piece(undefined, slot);
	}

	real_piece = undefined;

	if (isdefined(self.shared_held_backup))
	{
		real_piece = self.shared_held_backup[slot];
		self.shared_held_backup[slot] = undefined;
	}

	if (isdefined(real_piece) && !isdefined(self player_get_buildable_piece(slot)))
	{
		self player_set_buildable_piece(real_piece, slot);

		if (isdefined(real_piece.client_field_state))
		{
			self set_buildable_clientfield(slot, real_piece.client_field_state);
		}

		self thread player_drop_piece_on_death(slot);
	}
}

player_take_piece(piece)
{
	if (isplayer(self))
	{
		clientfield = piece shared_piece_get_clientfield();

		if (isdefined(clientfield))
		{
			// coop: two players using the same part at the same time
			if (is_true(piece.in_shared_inventory) || is_true(piece.built))
			{
				return;
			}

			if (isdefined(piece.onpickup))
			{
				piece [[piece.onpickup]](self);
			}

			piece piece_unspawn();
			piece notify("pickup");
			piece.in_shared_inventory = 1;
			level setclientfield(clientfield, 1);
			self track_buildable_piece_pickedup(piece);
			return;
		}
	}

	// Arthur (Buried) picking up a part to build: light up the icon too
	if (!isplayer(self))
	{
		clientfield = piece shared_piece_get_clientfield();

		if (isdefined(clientfield))
		{
			level setclientfield(clientfield, 1);
		}
	}

	piece_slot = piece.buildable_slot;
	damage = piece.damage;

	if (isdefined(self player_get_buildable_piece(piece_slot)))
	{
		other_piece = self player_get_buildable_piece(piece_slot);
		self player_drop_piece(self player_get_buildable_piece(piece_slot), piece_slot);
		other_piece.damage = damage;
		self do_player_general_vox("general", "build_swap");
	}

	if (isdefined(piece.onpickup))
	{
		piece [[piece.onpickup]](self);
	}

	piece piece_unspawn();
	piece notify("pickup");

	if (isplayer(self))
	{
		if (isdefined(piece.client_field_state))
		{
			self set_buildable_clientfield(piece_slot, piece.client_field_state);
		}

		self player_set_buildable_piece(piece, piece_slot);
		self thread player_drop_piece_on_death(piece_slot);
		self track_buildable_piece_pickedup(piece);
	}
}

piecestub_update_prompt(player)
{
	if (!self anystub_update_prompt(player))
	{
		self.cursor_hint = "HINT_NOICON";
		return false;
	}

	// shared part: always "pick up", never "swap"
	if (isdefined(self.piece) && isdefined(self.piece shared_piece_get_clientfield()))
	{
		if (isdefined(self.piece.hint_grab))
		{
			self.hint_string = self.piece.hint_grab;
			self.hint_parm1 = self.piece.hint_grab_parm1;
		}
		else
		{
			self.hint_string = &"ZOMBIE_BUILD_PIECE_GRAB";
		}

		if (isdefined(self.piece.cursor_hint))
		{
			self.cursor_hint = self.piece.cursor_hint;
		}

		if (isdefined(self.piece.cursor_hint_weapon))
		{
			self.cursor_hint_weapon = self.piece.cursor_hint_weapon;
		}

		return true;
	}

	if (isdefined(player player_get_buildable_piece(self.piece.buildable_slot)))
	{
		spiece = self.piece;
		cpiece = player player_get_buildable_piece(self.piece.buildable_slot);

		if (spiece.modelname == cpiece.modelname && spiece.buildablename == cpiece.buildablename && (!isdefined(spiece.script_noteworthy) || !isdefined(cpiece.script_noteworthy) || spiece.script_noteworthy == cpiece.script_noteworthy))
		{
			self.hint_string = "";
			return false;
		}

		if (isdefined(spiece.hint_swap))
		{
			self.hint_string = spiece.hint_swap;
			self.hint_parm1 = self.piece.hint_swap_parm1;
		}
		else
		{
			self.hint_string = &"ZOMBIE_BUILD_PIECE_SWITCH";
		}

		if (isdefined(self.piece.cursor_hint))
		{
			self.cursor_hint = self.piece.cursor_hint;
		}

		if (isdefined(self.piece.cursor_hint_weapon))
		{
			self.cursor_hint_weapon = self.piece.cursor_hint_weapon;
		}
	}
	else
	{
		if (isdefined(self.piece.hint_grab))
		{
			self.hint_string = self.piece.hint_grab;
			self.hint_parm1 = self.piece.hint_grab_parm1;
		}
		else
		{
			self.hint_string = &"ZOMBIE_BUILD_PIECE_GRAB";
		}

		if (isdefined(self.piece.cursor_hint))
		{
			self.cursor_hint = self.piece.cursor_hint;
		}

		if (isdefined(self.piece.cursor_hint_weapon))
		{
			self.cursor_hint_weapon = self.piece.cursor_hint_weapon;
		}
	}

	return true;
}

// the part returns to the map (buildable destroyed/taken apart): turn off the icon
piece_spawn_at(origin, angles)
{
	self shared_piece_reset();

	if (self.spawns.size < 1)
	{
		return;
	}

	if (isdefined(self.managed_spawn) && self.managed_spawn)
	{
		if (!isdefined(self.current_spawn) && !isdefined(origin))
		{
			self piece_allocate_spawn(self.piecespawn);
			spawndef = self.spawns[self.current_spawn];
			self.start_origin = spawndef.origin;
			self.start_angles = spawndef.angles;
		}
	}
	else if (!isdefined(self.current_spawn))
	{
		self.current_spawn = 0;
	}

	unitrigger_offset = vectorscale((0, 0, 1), 12.0);

	if (!isdefined(origin))
	{
		origin = self.start_origin;
	}
	else
	{
		origin = origin + (0, 0, self.drop_offset);
		unitrigger_offset = unitrigger_offset - (0, 0, self.drop_offset);
	}

	if (!isdefined(angles))
	{
		angles = self.start_angles;
	}

	self.model = spawn("script_model", origin);

	if (isdefined(angles))
	{
		self.model.angles = angles;
	}

	self.model setmodel(self.modelname);

	if (isdefined(level.equipment_safe_to_drop))
	{
		if (![[level.equipment_safe_to_drop]](self.model))
		{
			origin = self.start_origin;
			angles = self.start_angles;
			self.model.origin = origin;
			self.model.angles = angles;
		}
	}

	self.unitrigger = generate_piece_unitrigger("trigger_radius_use", origin + unitrigger_offset, angles, 0, self.radius, self.height, isdefined(self.model.canmove) && self.model.canmove);
	self.unitrigger.piece = self;
	self.model.hud_icon = self.hud_icon;
	self.unitrigger.origin_parent = self.model;
	self.building = undefined;

	if (isdefined(self.onspawn))
	{
		self [[self.onspawn]]();
	}
}

// team inventory parts never drop when the player goes down
onplayerlaststand()
{
	pieces = [];
	held_pieces = self player_get_buildable_pieces();

	foreach (piece in held_pieces)
	{
		if (isdefined(piece) && !is_true(piece.in_shared_inventory))
		{
			pieces[pieces.size] = piece;
		}
	}

	spawn_pos = [];
	spawn_pos[0] = self.origin;

	if (pieces.size >= 2)
	{
		nodes = getnodesinradiussorted(self.origin + vectorscale((0, 0, 1), 30.0), 120, 30, 72, "path", 5);

		for (i = 0; i < pieces.size; i++)
		{
			if (i < nodes.size && check_point_in_playable_area(nodes[i].origin))
			{
				spawn_pos[i] = nodes[i].origin;
				continue;
			}

			spawn_pos[i] = self.origin + vectorscale((1, 1, 0), 5.0);
		}
	}

	spawnidx = 0;

	foreach (piece in pieces)
	{
		slot = piece.buildable_slot;

		if (isdefined(piece))
		{
			return_to_start_pos = 0;

			if (isdefined(level.safe_place_for_buildable_piece))
			{
				if (!self [[level.safe_place_for_buildable_piece]](piece))
				{
					return_to_start_pos = 1;
				}
			}

			if (return_to_start_pos)
			{
				piece piece_spawn_at();
			}
			else if (pieces.size < 2)
			{
				piece piece_spawn_at(self.origin + vectorscale((1, 1, 0), 5.0), self.angles);
			}
			else
			{
				piece piece_spawn_at(spawn_pos[spawnidx], self.angles);
			}

			if (isdefined(piece.ondrop))
			{
				piece [[piece.ondrop]](self);
			}

			self clear_buildable_clientfield(slot);
			spawnidx++;
		}

		self player_set_buildable_piece(undefined, slot);
		self notify("piece_released" + slot);
	}
}

buildablestub_update_prompt(player)
{
	if (!self anystub_update_prompt(player))
	{
		return false;
	}

	can_use = 1;

	if (isdefined(self.buildablestub_reject_func))
	{
		rval = self [[self.buildablestub_reject_func]](player);

		if (rval)
		{
			return false;
		}
	}

	if (isdefined(self.custom_buildablestub_update_prompt) && !self [[self.custom_buildablestub_update_prompt]](player))
	{
		return false;
	}

	self.cursor_hint = "HINT_NOICON";
	self.cursor_hint_weapon = undefined;

	if (!(isdefined(self.built) && self.built))
	{
		slot = self.buildablestruct.buildable_slot;

		if (self.buildablezone shared_zone_is_shared())
		{
			if (!self.buildablezone shared_zone_ready())
			{
				if (isdefined(level.zombie_buildables[self.equipname].hint_more))
				{
					self.hint_string = level.zombie_buildables[self.equipname].hint_more;
				}
				else
				{
					self.hint_string = &"ZOMBIE_BUILD_PIECE_MORE";
				}

				return false;
			}

			if (isdefined(level.zombie_buildables[self.equipname].hint))
			{
				self.hint_string = level.zombie_buildables[self.equipname].hint;
			}
			else
			{
				self.hint_string = "Missing buildable hint";
			}
		}
		else if (!isdefined(player player_get_buildable_piece(slot)))
		{
			if (isdefined(level.zombie_buildables[self.equipname].hint_more))
			{
				self.hint_string = level.zombie_buildables[self.equipname].hint_more;
			}
			else
			{
				self.hint_string = &"ZOMBIE_BUILD_PIECE_MORE";
			}

			return false;
		}
		else if (!self.buildablezone buildable_has_piece(player player_get_buildable_piece(slot)))
		{
			if (isdefined(level.zombie_buildables[self.equipname].hint_wrong))
			{
				self.hint_string = level.zombie_buildables[self.equipname].hint_wrong;
			}
			else
			{
				self.hint_string = &"ZOMBIE_BUILD_PIECE_WRONG";
			}

			return false;
		}
		else
		{
			if (isdefined(level.zombie_buildables[self.equipname].hint))
			{
				self.hint_string = level.zombie_buildables[self.equipname].hint;
			}
			else
			{
				self.hint_string = "Missing buildable hint";
			}
		}
	}
	else if (self.persistent == 1)
	{
		if (maps\mp\zombies\_zm_equipment::is_limited_equipment(self.weaponname) && maps\mp\zombies\_zm_equipment::limited_equipment_in_use(self.weaponname))
		{
			self.hint_string = &"ZOMBIE_BUILD_PIECE_ONLY_ONE";
			return false;
		}

		if (player has_player_equipment(self.weaponname))
		{
			self.hint_string = &"ZOMBIE_BUILD_PIECE_HAVE_ONE";
			return false;
		}

		if (getdvarint("tu12_zombies_allow_hint_weapon_from_script"))
		{
			self.cursor_hint = "HINT_WEAPON";
			self.cursor_hint_weapon = self.weaponname;
		}

		self.hint_string = self.trigger_hintstring;
	}
	else if (self.persistent == 2)
	{
		if (!maps\mp\zombies\_zm_weapons::limited_weapon_below_quota(self.weaponname, undefined))
		{
			self.hint_string = &"ZOMBIE_GO_TO_THE_BOX_LIMITED";
			return false;
		}
		else if (isdefined(self.bought) && self.bought)
		{
			self.hint_string = &"ZOMBIE_GO_TO_THE_BOX";
			return false;
		}

		self.hint_string = self.trigger_hintstring;
	}
	else
	{
		self.hint_string = "";
		return false;
	}

	return true;
}

// place the team's other parts on the workbench (the first one was already built by holding the button)
shared_build_remaining_pieces(player, stub, slot)
{
	prompt = undefined;

	while (!is_true(stub.built))
	{
		piece = stub.buildablezone shared_get_free_piece();

		if (!isdefined(piece))
		{
			break;
		}

		player shared_hold_begin(piece, slot);

		if (isdefined(stub.onuse))
		{
			stub [[stub.onuse]](player);
		}

		prompt = player player_build(stub.buildablezone);
		player shared_hold_end(piece, slot);
	}

	return prompt;
}

buildable_place_think()
{
	self endon("kill_trigger");
	player_built = undefined;

	while (!(isdefined(self.stub.built) && self.stub.built))
	{
		self waittill("trigger", player);

		if (player != self.parent_player)
		{
			continue;
		}

		if (isdefined(player.screecher_weapon))
		{
			continue;
		}

		if (!is_player_valid(player))
		{
			player thread ignore_triggers(0.5);
			continue;
		}

		slot = self.stub.buildablestruct.buildable_slot;
		shared_piece = undefined;

		if (self.stub.buildablezone shared_zone_is_shared() && self.stub.buildablezone shared_zone_ready())
		{
			shared_piece = self.stub.buildablezone shared_get_free_piece();

			if (isdefined(shared_piece))
			{
				player shared_hold_begin(shared_piece, slot);
			}
		}

		status = player player_can_build(self.stub.buildablezone);

		if (!status)
		{
			if (isdefined(shared_piece))
			{
				player shared_hold_end(shared_piece, slot);
			}

			self.stub.hint_string = "";
			self sethintstring(self.stub.hint_string);

			if (isdefined(self.stub.oncantuse))
			{
				self.stub [[self.stub.oncantuse]](player);
			}
		}
		else
		{
			if (isdefined(self.stub.onbeginuse))
			{
				self.stub [[self.stub.onbeginuse]](player);
			}

			result = self buildable_use_hold_think(player);

			// coop: the player may have left while holding the button (the part stays in the team inventory)
			if (!isdefined(player))
			{
				if (isdefined(shared_piece))
				{
					shared_piece.building = undefined;
				}

				continue;
			}

			team = player.pers["team"];

			if (isdefined(self.stub.onenduse))
			{
				self.stub [[self.stub.onenduse]](team, player, result);
			}

			if (!result)
			{
				if (isdefined(shared_piece))
				{
					player shared_hold_end(shared_piece, slot);
				}

				continue;
			}

			if (isdefined(self.stub.onuse))
			{
				self.stub [[self.stub.onuse]](player);
			}

			if (isdefined(player player_get_buildable_piece(slot)))
			{
				prompt = player player_build(self.stub.buildablezone);
				player_built = player;
				self.stub.hint_string = prompt;
			}

			if (isdefined(shared_piece))
			{
				player shared_hold_end(shared_piece, slot);
				prompt = shared_build_remaining_pieces(player, self.stub, slot);

				if (isdefined(prompt))
				{
					self.stub.hint_string = prompt;
				}
			}

			self sethintstring(self.stub.hint_string);
		}
	}

	switch (self.stub.persistent)
	{
		case 1:
			self bptrigger_think_persistent(player_built);
			break;

		case 0:
			self bptrigger_think_one_time(player_built);
			break;

		case 3:
			self bptrigger_think_unbuild(player_built);
			break;

		case 2:
			self bptrigger_think_one_use_and_fly(player_built);
			break;

		case 4:
			self [[self.stub.custom_completion_callback]](player_built);
			break;
	}
}

// same as vanilla; Arthur (Buried) also uses team inventory parts when building
player_build(buildable, pieces)
{
	if (isdefined(pieces))
	{
		if (!isplayer(self) && buildable shared_zone_is_shared())
		{
			foreach (piece in buildable.pieces)
			{
				if (is_true(piece.in_shared_inventory) && !is_true(piece.built) && !isinarray(pieces, piece))
				{
					pieces[pieces.size] = piece;
				}
			}
		}

		for (i = 0; i < pieces.size; i++)
		{
			buildable buildable_set_piece_built(pieces[i]);
			player_destroy_piece(pieces[i]);

			if (is_true(pieces[i].in_shared_inventory))
			{
				pieces[i].in_shared_inventory = 0;
			}
		}
	}
	else
	{
		buildable buildable_set_piece_built(self player_get_buildable_piece(buildable.buildable_slot));
		player_destroy_piece(self player_get_buildable_piece(buildable.buildable_slot));
	}

	if (isdefined(buildable.stub.model))
	{
		for (i = 0; i < buildable.pieces.size; i++)
		{
			if (isdefined(buildable.pieces[i].part_name))
			{
				buildable.stub.model notsolid();

				if (!(isdefined(buildable.pieces[i].built) && buildable.pieces[i].built))
				{
					buildable.stub.model hidepart(buildable.pieces[i].part_name);
					continue;
				}

				buildable.stub.model show();
				buildable.stub.model showpart(buildable.pieces[i].part_name);
			}
		}
	}

	if (isplayer(self))
	{
		self track_buildable_pieces_built(buildable);
	}

	if (buildable buildable_all_built())
	{
		self player_finish_buildable(buildable);
		buildable.stub buildablestub_finish_build(self);

		if (isplayer(self))
		{
			self track_buildables_built(buildable);
		}

		if (isdefined(level.buildable_built_custom_func))
		{
			self thread [[level.buildable_built_custom_func]](buildable);
		}

		alias = sndbuildablecompletealias(buildable.buildable_name);
		self playsound(alias);
	}
	else
	{
		self playsound("zmb_buildable_piece_add");

		if (isdefined(level.zombie_buildables[buildable.buildable_name].building))
		{
			return level.zombie_buildables[buildable.buildable_name].building;
		}
	}

	return "";
}

// ---------------------------------------------------------------------------
// Open workbenches: any equipment can be built on any equipment workbench of the map
// (like Origins: [{+actionslot 1}] / [{+actionslot 2}] change what will be built)
// Tranzit: Turbine, Shield, Turret, Electric Trap and Jet Gun
// Die Rise: Trample Steam and Sliquifier
// Buried: Turbine, Trample Steam, Resonator and Head Chopper
// The NAV table, bus parts and Diner hatch stay in their own places.
// ---------------------------------------------------------------------------

register_shared_open_tables()
{
	level.shared_open_buildables = [];
	mapname = getdvar("mapname");

	if (mapname == "zm_transit")
	{
		level.shared_open_buildables = array("turbine", "riotshield_zm", "turret", "electric_trap", "jetgun_zm");
	}
	else if (mapname == "zm_highrise")
	{
		level.shared_open_buildables = array("springpad_zm", "slipgun_zm");
	}
	else if (mapname == "zm_buried")
	{
		level.shared_open_buildables = array("turbine", "springpad_zm", "subwoofer_zm", "headchopper_zm");
	}

	precachestring(&"ZM_SHARED_BUILDABLE_CHANGE");
	level thread shared_open_tables_setup();
}

shared_open_tables_setup()
{
	level waittill("buildables_setup");
	wait 0.05; // after Buried randomizes its workbenches (same notify)

	pool = spawnstruct();
	pool.stubs = [];

	foreach (stub in level.buildable_stubs)
	{
		if (!isdefined(stub.equipname) || !isinarray(level.shared_open_buildables, stub.equipname))
		{
			continue;
		}

		if (!isdefined(stub.buildablezone) || !stub.buildablezone shared_zone_is_shared() || is_true(stub.built))
		{
			continue;
		}

		pool.stubs[pool.stubs.size] = stub;
	}

	if (pool.stubs.size < 2)
	{
		return;
	}

	level.shared_open_pool = pool;

	foreach (stub in pool.stubs)
	{
		stub shared_open_table_add(pool);
	}

	foreach (stub in pool.stubs)
	{
		stub thread shared_table_measure();
	}
}

shared_open_table_add(pool)
{
	self.shared_open_pool = pool;
	self.shared_choice = [];
	self.shared_choosing = [];
	self.shared_choose_hud = [];

	// on Buried the workbench was already in the vanilla group: keep its "already built" prompt function
	if (!isdefined(self.original_prompt_and_visibility_func))
	{
		self.original_prompt_and_visibility_func = self.prompt_and_visibility_func;
	}

	self.prompt_and_visibility_func = ::shared_open_trigger_update_prompt;
	shared_reregister_unitrigger(self, ::shared_open_place_think);
}

shared_reregister_unitrigger(unitrigger_stub, new_trigger_func)
{
	static = 0;

	if (isdefined(unitrigger_stub.in_zone))
	{
		static = 1;
	}

	maps\mp\zombies\_zm_unitrigger::unregister_unitrigger(unitrigger_stub);
	unitrigger_stub.trigger_func = new_trigger_func;

	if (static)
	{
		maps\mp\zombies\_zm_unitrigger::register_static_unitrigger(unitrigger_stub, new_trigger_func, 0);
	}
	else
	{
		maps\mp\zombies\_zm_unitrigger::register_unitrigger(unitrigger_stub, new_trigger_func);
	}
}

// self = workbench stub; buildables that can be built here now (team has all parts)
shared_open_get_candidates()
{
	candidates = [];

	if (!isdefined(self.shared_open_pool) || is_true(self.built))
	{
		return candidates;
	}

	// workbench already used by a buildable (cannot happen when building with all parts, but stays safe)
	if (isdefined(self.bound_to_buildable))
	{
		if (self.buildablezone shared_zone_ready())
		{
			candidates[0] = self;
		}

		return candidates;
	}

	// the workbench's own buildable comes first
	if (self.buildablezone shared_zone_ready())
	{
		candidates[candidates.size] = self;
	}

	foreach (stub in self.shared_open_pool.stubs)
	{
		if (stub == self || is_true(stub.built) || isdefined(stub.bound_to_buildable))
		{
			continue;
		}

		if (!stub.buildablezone shared_zone_ready())
		{
			continue;
		}

		candidates[candidates.size] = stub;
	}

	return candidates;
}

shared_open_get_choice_index(player, candidates)
{
	n = player getentitynumber();

	if (isdefined(self.shared_choice[n]))
	{
		for (i = 0; i < candidates.size; i++)
		{
			if (candidates[i].equipname == self.shared_choice[n])
			{
				return i;
			}
		}
	}

	if (candidates.size > 0)
	{
		self.shared_choice[n] = candidates[0].equipname;
	}

	return 0;
}

shared_open_get_hint(bind_to)
{
	if (isdefined(level.zombie_buildables[bind_to.equipname].hint))
	{
		return level.zombie_buildables[bind_to.equipname].hint;
	}

	return "Missing buildable hint";
}

shared_open_trigger_update_prompt(player)
{
	can_use = self.stub shared_open_stub_update_prompt(player, self);
	self sethintstring(self.stub.hint_string);

	if (isdefined(self.stub.cursor_hint))
	{
		if (self.stub.cursor_hint == "HINT_WEAPON" && isdefined(self.stub.cursor_hint_weapon))
		{
			self setcursorhint(self.stub.cursor_hint, self.stub.cursor_hint_weapon);
		}
		else
		{
			self setcursorhint(self.stub.cursor_hint);
		}
	}

	return can_use;
}

shared_open_stub_update_prompt(player, trigger)
{
	n = player getentitynumber();

	if (is_true(self.built))
	{
		self shared_open_choose_stop(n);
		return trigger [[self.original_prompt_and_visibility_func]](player);
	}

	if (!self anystub_update_prompt(player))
	{
		self shared_open_choose_stop(n);
		return 0;
	}

	if (isdefined(self.custom_buildablestub_update_prompt) && !self [[self.custom_buildablestub_update_prompt]](player))
	{
		self shared_open_choose_stop(n);
		return 0;
	}

	self.cursor_hint = "HINT_NOICON";
	self.cursor_hint_weapon = undefined;
	candidates = self shared_open_get_candidates();

	if (candidates.size == 0)
	{
		self shared_open_choose_stop(n);
		self.hint_string = &"ZOMBIE_BUILD_PIECE_MORE";

		if (isdefined(level.custom_buildable_need_part_vo))
		{
			player thread [[level.custom_buildable_need_part_vo]]();
		}

		return 0;
	}

	index = self shared_open_get_choice_index(player, candidates);
	self.hint_string = shared_open_get_hint(candidates[index]);

	if (candidates.size >= 2)
	{
		if (!is_true(self.shared_choosing[n]))
		{
			self thread shared_open_choose(player);
		}
	}
	else
	{
		self shared_open_choose_stop(n);
	}

	return 1;
}

// change what will be built (like Origins' choose_open_craftable)
shared_open_choose(player)
{
	n = player getentitynumber();
	self.shared_choosing[n] = 1;
	self endon("kill_shared_open_choose" + n);
	self thread shared_open_choose_disconnect_watch(player, n);

	hud = newclienthudelem(player);
	hud.alignx = "center";
	hud.aligny = "middle";
	hud.horzalign = "center";
	hud.vertalign = "bottom";
	hud.y = -100;

	if (player issplitscreen())
	{
		hud.y = -50;
	}

	hud.foreground = 1;
	hud.hidewheninmenu = 1;
	hud.font = "default";
	hud.fontscale = 1.0;
	hud.alpha = 0;
	hud.color = (1, 1, 1);
	hud settext(&"ZM_SHARED_BUILDABLE_CHANGE");
	self.shared_choose_hud[n] = hud;

	last_next = player actionslotonebuttonpressed();
	last_prev = player actionslottwobuttonpressed();

	while (isdefined(player) && isdefined(self.playertrigger) && isdefined(self.playertrigger[n]) && !is_true(self.built))
	{
		pressed_next = player actionslotonebuttonpressed();
		pressed_prev = player actionslottwobuttonpressed();

		// same area as the build prompt (inside the workbench trigger, looking at it), like the MOTD/Origins open tables;
		// the unitrigger already exists a bit farther away, where the prompt does not show yet
		if (!player istouching(self.playertrigger[n]) || !player is_player_looking_at(self.playertrigger[n].origin, 0.76) || player issprinting() || player isthrowinggrenade())
		{
			hud.alpha = 0;
			last_next = pressed_next;
			last_prev = pressed_prev;
			wait 0.05;
			continue;
		}

		// hidden on the scoreboard, like the MOTD/Origins one
		hud.alpha = !is_true(player.scoreboard_open);
		change = 0;

		if (pressed_next && !last_next)
		{
			change = 1;
		}
		else if (pressed_prev && !last_prev)
		{
			change = -1;
		}

		last_next = pressed_next;
		last_prev = pressed_prev;

		if (change != 0)
		{
			candidates = self shared_open_get_candidates();

			if (candidates.size > 0)
			{
				index = self shared_open_get_choice_index(player, candidates) + change;

				if (index >= candidates.size)
				{
					index = 0;
				}
				else if (index < 0)
				{
					index = candidates.size - 1;
				}

				self.shared_choice[n] = candidates[index].equipname;
				self.hint_string = shared_open_get_hint(candidates[index]);
				self.playertrigger[n] sethintstring(self.hint_string);
			}
		}

		wait 0.05;
	}

	self shared_open_choose_stop(n);
}

// coop: if the player leaves, free that workbench selector for whoever joins in their place
shared_open_choose_disconnect_watch(player, n)
{
	self endon("kill_shared_open_choose" + n);
	player waittill("disconnect");
	self.shared_choose_hud[n] = undefined; // the game deletes the HUD of players who left
	self.shared_choice[n] = undefined;
	self.shared_choosing[n] = 0;
	self notify("kill_shared_open_choose" + n);
}

shared_open_choose_stop(n)
{
	if (isdefined(self.shared_choose_hud) && isdefined(self.shared_choose_hud[n]))
	{
		self.shared_choose_hud[n] destroy();
		self.shared_choose_hud[n] = undefined;
	}

	if (isdefined(self.shared_choosing) && is_true(self.shared_choosing[n]))
	{
		self.shared_choosing[n] = 0;
		self notify("kill_shared_open_choose" + n);
	}
}

shared_open_place_think()
{
	self endon("kill_trigger");

	if (isdefined(self.stub.built) && self.stub.built)
	{
		return buildable_place_think();
	}

	player_built = undefined;

	while (!(isdefined(self.stub.built) && self.stub.built))
	{
		self waittill("trigger", player);

		if (player != self.parent_player)
		{
			continue;
		}

		if (isdefined(player.screecher_weapon))
		{
			continue;
		}

		if (!is_player_valid(player))
		{
			player thread ignore_triggers(0.5);
			continue;
		}

		candidates = self.stub shared_open_get_candidates();

		if (candidates.size == 0)
		{
			self.stub.hint_string = "";
			self sethintstring(self.stub.hint_string);

			if (isdefined(self.stub.oncantuse))
			{
				self.stub [[self.stub.oncantuse]](player);
			}

			continue;
		}

		bind_to = candidates[self.stub shared_open_get_choice_index(player, candidates)];
		slot = bind_to.buildablestruct.buildable_slot;
		shared_piece = bind_to.buildablezone shared_get_free_piece();

		if (!isdefined(shared_piece))
		{
			continue;
		}

		player shared_hold_begin(shared_piece, slot);
		status = player player_can_build(bind_to.buildablezone);

		if (!status)
		{
			player shared_hold_end(shared_piece, slot);
			self.stub.hint_string = "";
			self sethintstring(self.stub.hint_string);

			if (isdefined(bind_to.oncantuse))
			{
				bind_to [[bind_to.oncantuse]](player);
			}

			continue;
		}

		if (isdefined(bind_to.onbeginuse))
		{
			self.stub [[bind_to.onbeginuse]](player);
		}

		result = self buildable_use_hold_think(player, bind_to);

		// coop: the player may have left while holding the button (the part stays in the team inventory)
		if (!isdefined(player))
		{
			shared_piece.building = undefined;
			continue;
		}

		team = player.pers["team"];

		// another workbench may have built this buildable while the button was held
		if (result)
		{
			if (is_true(bind_to.built) || is_true(self.stub.built))
			{
				result = 0;
			}

			if (isdefined(self.stub.bound_to_buildable) && self.stub.bound_to_buildable != bind_to)
			{
				result = 0;
			}

			if (bind_to != self.stub && isdefined(bind_to.bound_to_buildable))
			{
				result = 0;
			}
		}

		if (isdefined(bind_to.onenduse))
		{
			self.stub [[bind_to.onenduse]](team, player, result);
		}

		if (!result)
		{
			player shared_hold_end(shared_piece, slot);
			continue;
		}

		self.stub shared_open_choose_stop(player getentitynumber());

		if (bind_to != self.stub)
		{
			shared_swap_buildable_fields(self.stub, bind_to);
		}

		self.stub.bound_to_buildable = self.stub;

		if (isdefined(self.stub.onuse))
		{
			self.stub [[self.stub.onuse]](player);
		}

		if (isdefined(player player_get_buildable_piece(slot)))
		{
			prompt = player player_build(self.stub.buildablezone);
			player_built = player;
			self.stub.hint_string = prompt;
		}

		player shared_hold_end(shared_piece, slot);
		prompt = shared_build_remaining_pieces(player, self.stub, slot);

		if (isdefined(prompt))
		{
			self.stub.hint_string = prompt;
		}

		self sethintstring(self.stub.hint_string);
	}

	foreach (player in get_players())
	{
		self.stub shared_open_choose_stop(player getentitynumber());
	}

	switch (self.stub.persistent)
	{
		case 1:
			self bptrigger_think_persistent(player_built);
			break;

		case 0:
			self bptrigger_think_one_time(player_built);
			break;

		case 3:
			self bptrigger_think_unbuild(player_built);
			break;

		case 2:
			self bptrigger_think_one_use_and_fly(player_built);
			break;

		case 4:
			self [[self.stub.custom_completion_callback]](player_built);
			break;
	}
}

shared_find_bench(bench_name)
{
	return getent(bench_name, "targetname");
}

// swap buildables between two workbenches (copy of Buried's swap_buildable_fields, which only exists there)
shared_swap_buildable_fields(stub1, stub2)
{
	tbz = stub2.buildablezone;
	stub2.buildablezone = stub1.buildablezone;
	stub2.buildablezone.stub = stub2;
	stub1.buildablezone = tbz;
	stub1.buildablezone.stub = stub1;
	tbs = stub2.buildablestruct;
	stub2.buildablestruct = stub1.buildablestruct;
	stub1.buildablestruct = tbs;
	te = stub2.equipname;
	stub2.equipname = stub1.equipname;
	stub1.equipname = te;
	th = stub2.hint_string;
	stub2.hint_string = stub1.hint_string;
	stub1.hint_string = th;
	ths = stub2.trigger_hintstring;
	stub2.trigger_hintstring = stub1.trigger_hintstring;
	stub1.trigger_hintstring = ths;
	tp = stub2.persistent;
	stub2.persistent = stub1.persistent;
	stub1.persistent = tp;
	tobu = stub2.onbeginuse;
	stub2.onbeginuse = stub1.onbeginuse;
	stub1.onbeginuse = tobu;
	tocu = stub2.oncantuse;
	stub2.oncantuse = stub1.oncantuse;
	stub1.oncantuse = tocu;
	toeu = stub2.onenduse;
	stub2.onenduse = stub1.onenduse;
	stub1.onenduse = toeu;
	tou = stub2.onuse;
	stub2.onuse = stub1.onuse;
	stub1.onuse = tou;
	tt = stub2.target;
	stub2.target = stub1.target;
	stub1.target = tt;
	ttn = stub2.targetname;
	stub2.targetname = stub1.targetname;
	stub1.targetname = ttn;
	twn = stub2.weaponname;
	stub2.weaponname = stub1.weaponname;
	stub1.weaponname = twn;
	pav = stub2.original_prompt_and_visibility_func;
	stub2.original_prompt_and_visibility_func = stub1.original_prompt_and_visibility_func;
	stub1.original_prompt_and_visibility_func = pav;
	tzwu = stub2.zombie_weapon_upgrade;
	stub2.zombie_weapon_upgrade = stub1.zombie_weapon_upgrade;
	stub1.zombie_weapon_upgrade = tzwu;
	bench1 = undefined;
	bench2 = undefined;
	transfer_pos_as_is = 1;

	if (isdefined(stub1.model) && isdefined(stub2.model) && isdefined(stub1.model.target) && isdefined(stub2.model.target))
	{
		bench1 = shared_find_bench(stub1.model.target);
		bench2 = shared_find_bench(stub2.model.target);

		if (isdefined(bench1) && isdefined(bench2))
		{
			transfer_pos_as_is = 0;
			w2lo1 = bench1 worldtolocalcoords(stub1.model.origin);
			w2la1 = stub1.model.angles - bench1.angles;
			w2lo2 = bench2 worldtolocalcoords(stub2.model.origin);
			w2la2 = stub2.model.angles - bench2.angles;
			stub1.model.origin = bench2 localtoworldcoords(w2lo1);
			stub1.model.angles = bench2.angles + w2la1;
			stub2.model.origin = bench1 localtoworldcoords(w2lo2);
			stub2.model.angles = bench1.angles + w2la2;
		}

		tmt = stub2.model.target;
		stub2.model.target = stub1.model.target;
		stub1.model.target = tmt;
	}

	tm = stub2.model;
	stub2.model = stub1.model;
	stub1.model = tm;

	// Tranzit and Die Rise have no workbench entity: use the measurement taken at match start
	if (transfer_pos_as_is && isdefined(stub1.model) && isdefined(stub2.model) && stub1 shared_table_can_place() && stub2 shared_table_can_place())
	{
		transfer_pos_as_is = 0;
		stub1 shared_table_place_model();
		stub2 shared_table_place_model();
	}

	if (transfer_pos_as_is && isdefined(stub1.model) && isdefined(stub2.model))
	{
		tmo = stub2.model.origin;
		tma = stub2.model.angles;
		stub2.model.origin = stub1.model.origin;
		stub2.model.angles = stub1.model.angles;
		stub1.model.origin = tmo;
		stub1.model.angles = tma;
	}

	// references the map keeps directly from the workbench (Turbine/Jet Gun voice lines)
	foreach (stub in array(stub1, stub2))
	{
		if (stub.equipname == "turbine")
		{
			level.turbine_buildable = stub;
		}
		else if (stub.equipname == "jetgun_zm")
		{
			level.jetgun_buildable = stub;
		}
	}
}

// ---------------------------------------------------------------------------
// Model placement on Tranzit and Die Rise workbenches
// On Buried each workbench is an entity (p6_zm_work_bench) and vanilla uses it to move the model.
// On Tranzit and Die Rise the workbenches are part of the map, so at match start each one is measured
// (tabletop height, direction, center and front side) and each model stores its position relative to
// its own workbench. That way any buildable sits on another workbench the same way it sits on its own.
// ---------------------------------------------------------------------------

// yaw of each model relative to the workbench front, taken from the Buried workbenches
// (turbine: workbench 180 / model 0; trample steam: workbench 0 / model 0)
shared_table_known_local_yaw(equipname)
{
	if (equipname == "turbine")
	{
		return -180;
	}

	if (equipname == "springpad_zm")
	{
		return 0;
	}

	return undefined;
}

shared_table_dir(yaw)
{
	return (cos(yaw), sin(yaw), 0);
}

// how far the tabletop extends from "origin" in the "yaw" direction
shared_table_reach(origin, surface, yaw, model, step, max_dist)
{
	dir = shared_table_dir(yaw);
	reach = 0;

	for (dist = step; dist <= max_dist; dist += step)
	{
		point = origin + vectorscale(dir, dist);
		trace = bullettrace((point[0], point[1], surface + 10), (point[0], point[1], surface - 6), 0, model);

		if (trace["fraction"] >= 1)
		{
			break;
		}

		z = trace["position"][2];

		if (z < surface - 3 || z > surface + 9)
		{
			break;
		}

		reach = dist;
	}

	return reach;
}

// free space in front of one side of the workbench (wall = back of the workbench)
shared_table_openness(origin, surface, yaw, model)
{
	start = (origin[0], origin[1], surface + 30);
	trace = bullettrace(start, start + vectorscale(shared_table_dir(yaw), 128), 0, model);
	return trace["fraction"] * 128;
}

shared_table_measure()
{
	self endon("shared_table_measure_stop");

	if (!isdefined(self.model) || isdefined(self.model.target))
	{
		return;
	}

	model = self.model;
	origin = model.origin;
	angles = model.angles;
	equipname = self.equipname;

	trace = bullettrace(origin + (0, 0, 8), origin - (0, 0, 256), 0, model);

	if (trace["fraction"] >= 1)
	{
		return;
	}

	surface = trace["position"][2];
	flat_origin = (origin[0], origin[1], surface);

	// workbench length direction (average of the directions where the tabletop extends the farthest)
	reach = [];

	for (i = 0; i < 72; i++)
	{
		reach[i] = shared_table_reach(flat_origin, surface, i * 5, model, 6, 72);

		if (i % 4 == 3)
		{
			wait 0.05;
		}
	}

	if (!isdefined(model) || !isdefined(self.model) || self.model != model)
	{
		return;
	}

	min_reach = reach[0] + reach[36];

	for (i = 0; i < 36; i++)
	{
		if (reach[i] + reach[i + 36] < min_reach)
		{
			min_reach = reach[i] + reach[i + 36];
		}
	}

	sum_x = 0;
	sum_y = 0;

	for (i = 0; i < 36; i++)
	{
		weight = reach[i] + reach[i + 36] - min_reach;
		weight = weight * weight;
		sum_x += weight * cos(i * 10);
		sum_y += weight * sin(i * 10);
	}

	known_yaw = shared_table_known_local_yaw(equipname);

	if (isdefined(known_yaw))
	{
		forward = angles[1] - known_yaw;
	}
	else
	{
		if (sum_x == 0 && sum_y == 0)
		{
			axis = angles[1] + 90;
		}
		else
		{
			axis = vectortoangles((sum_x, sum_y, 0))[1] * 0.5;
		}

		side1 = axis + 90;
		side2 = axis - 90;
		open1 = shared_table_openness(flat_origin, surface, side1, model);
		open2 = shared_table_openness(flat_origin, surface, side2, model);
		to_trigger = (self.origin[0] - origin[0], self.origin[1] - origin[1], 0);

		if (abs(open1 - open2) >= 24)
		{
			if (open1 > open2)
			{
				forward = side1;
			}
			else
			{
				forward = side2;
			}
		}
		else if (length(to_trigger) > 2)
		{
			if (vectordot(to_trigger, shared_table_dir(side1)) >= 0)
			{
				forward = side1;
			}
			else
			{
				forward = side2;
			}
		}
		else
		{
			forward = side1;
		}
	}

	// tabletop center
	axis = forward + 90;
	along_pos = shared_table_reach(flat_origin, surface, axis, model, 2, 80);
	along_neg = shared_table_reach(flat_origin, surface, axis + 180, model, 2, 80);
	across_pos = shared_table_reach(flat_origin, surface, forward, model, 2, 80);
	across_neg = shared_table_reach(flat_origin, surface, forward + 180, model, 2, 80);
	center = flat_origin;

	if (along_pos + along_neg > 0 && across_pos + across_neg > 0)
	{
		center = flat_origin + vectorscale(shared_table_dir(axis), (along_pos - along_neg) * 0.5) + vectorscale(shared_table_dir(forward), (across_pos - across_neg) * 0.5);
	}

	frame = spawnstruct();
	frame.origin = center;
	frame.yaw = forward;
	self.shared_frame = frame;

	// position of the original model relative to its own workbench
	offset = origin - center;
	model.shared_local_origin = (offset[0] * cos(forward) + offset[1] * sin(forward), offset[1] * cos(forward) - offset[0] * sin(forward), offset[2]);
	model.shared_local_angles = (angles[0], angles[1] - forward, angles[2]);

}

shared_table_can_place()
{
	return isdefined(self.shared_frame) && isdefined(self.model) && isdefined(self.model.shared_local_origin) && isdefined(self.model.shared_local_angles);
}

shared_table_place_model()
{
	frame = self.shared_frame;
	local_origin = self.model.shared_local_origin;
	local_angles = self.model.shared_local_angles;
	forward = frame.yaw;
	world_offset = (local_origin[0] * cos(forward) - local_origin[1] * sin(forward), local_origin[0] * sin(forward) + local_origin[1] * cos(forward), local_origin[2]);
	self.model.origin = frame.origin + world_offset;
	self.model.angles = (local_angles[0], forward + local_angles[1], local_angles[2]);
}
