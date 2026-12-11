#include maps\mp\_utility;
#include common_scripts\utility;
#include maps\mp\zombies\_zm_utility;

main()
{
	replaceFunc(maps\mp\zm_highrise::zclassic_preinit, scripts\zm\replaced\zm_highrise::zclassic_preinit);
	replaceFunc(maps\mp\zm_highrise::custom_vending_precaching, scripts\zm\replaced\zm_highrise::custom_vending_precaching);
	replaceFunc(maps\mp\zm_highrise::init_level_specific_audio, scripts\zm\replaced\zm_highrise::init_level_specific_audio);
	replaceFunc(maps\mp\zm_highrise::setup_leapers, scripts\zm\replaced\zm_highrise::setup_leapers);
	replaceFunc(maps\mp\zm_highrise::highrise_respawn_override, scripts\zm\replaced\zm_highrise::highrise_respawn_override);
	replaceFunc(maps\mp\zm_highrise::zm_highrise_zone_monitor_callback, scripts\zm\replaced\zm_highrise::zm_highrise_zone_monitor_callback);
	replaceFunc(maps\mp\zm_highrise::is_magic_box_in_inverted_building, scripts\zm\replaced\zm_highrise::is_magic_box_in_inverted_building);
	replaceFunc(maps\mp\zm_highrise_sq::navcomputer_waitfor_navcard, scripts\zm\replaced\zm_highrise_sq::navcomputer_waitfor_navcard);
	replaceFunc(maps\mp\zm_highrise_sq::init, scripts\zm\replaced\zm_highrise_sq::init);
	replaceFunc(maps\mp\zm_highrise_sq::start_highrise_sidequest, scripts\zm\replaced\zm_highrise_sq::start_highrise_sidequest);
	replaceFunc(maps\mp\zm_highrise_sq::sidequest_logic, scripts\zm\replaced\zm_highrise_sq::sidequest_logic);
	replaceFunc(maps\mp\zm_highrise_sq::sq_is_weapon_sniper, scripts\zm\replaced\zm_highrise_sq::sq_is_weapon_sniper);
	replaceFunc(maps\mp\zm_highrise_sq_atd::stage_logic, scripts\zm\replaced\zm_highrise_sq_atd::stage_logic);
	replaceFunc(maps\mp\zm_highrise_sq_ssp::ssp1_watch_ball, scripts\zm\replaced\zm_highrise_sq_ssp::ssp1_watch_ball);
	replaceFunc(maps\mp\zm_highrise_sq_ssp::stage_logic_2, scripts\zm\replaced\zm_highrise_sq_ssp::stage_logic_2);
	replaceFunc(maps\mp\zm_highrise_sq_ssp::ssp_2_zombie_death_check, scripts\zm\replaced\zm_highrise_sq_ssp::ssp_2_zombie_death_check);
	replaceFunc(maps\mp\zm_highrise_sq_pts::stage_logic_1, scripts\zm\replaced\zm_highrise_sq_pts::stage_logic_1);
	replaceFunc(maps\mp\zm_highrise_sq_pts::stage_logic_2, scripts\zm\replaced\zm_highrise_sq_pts::stage_logic_2);
	replaceFunc(maps\mp\zm_highrise_sq_pts::pts_should_player_create_trigs, scripts\zm\replaced\zm_highrise_sq_pts::pts_should_player_create_trigs);
	replaceFunc(maps\mp\zm_highrise_gamemodes::init, scripts\zm\replaced\zm_highrise_gamemodes::init);
	replaceFunc(maps\mp\zm_highrise_amb::main, scripts\zm\replaced\zm_highrise_amb::main);
	replaceFunc(maps\mp\zm_highrise_buildables::init_buildables, scripts\zm\replaced\zm_highrise_buildables::init_buildables);
	replaceFunc(maps\mp\zm_highrise_buildables::include_buildables, scripts\zm\replaced\zm_highrise_buildables::include_buildables);
	replaceFunc(maps\mp\zm_highrise_classic::main, scripts\zm\replaced\zm_highrise_classic::main);
	replaceFunc(maps\mp\zm_highrise_classic::escape_pod, scripts\zm\replaced\zm_highrise_classic::escape_pod);
	replaceFunc(maps\mp\zm_highrise_classic::squashed_death_init, scripts\zm\replaced\zm_highrise_classic::squashed_death_init);
	replaceFunc(maps\mp\zm_highrise_classic::insta_kill_player, scripts\zm\replaced\zm_highrise_classic::insta_kill_player);
	replaceFunc(maps\mp\zm_highrise_classic::highrise_pap_move_in, scripts\zm\replaced\zm_highrise_classic::highrise_pap_move_in);
	replaceFunc(maps\mp\zm_highrise_classic::turn_off_whoswho, scripts\zm\replaced\zm_highrise_classic::turn_off_whoswho);
	replaceFunc(maps\mp\zm_highrise_elevators::init_elevator_perks, scripts\zm\replaced\zm_highrise_elevators::init_elevator_perks);
	replaceFunc(maps\mp\zm_highrise_elevators::elevator_think, scripts\zm\replaced\zm_highrise_elevators::elevator_think);
	replaceFunc(maps\mp\zm_highrise_elevators::elevator_roof_watcher, scripts\zm\replaced\zm_highrise_elevators::elevator_roof_watcher);
	replaceFunc(maps\mp\zm_highrise_elevators::elevator_depart_early, scripts\zm\replaced\zm_highrise_elevators::elevator_depart_early);
	replaceFunc(maps\mp\zm_highrise_elevators::faller_location_logic, scripts\zm\replaced\zm_highrise_elevators::faller_location_logic);
	replaceFunc(maps\mp\zm_highrise_elevators::watch_for_elevator_during_faller_spawn, scripts\zm\replaced\zm_highrise_elevators::watch_for_elevator_during_faller_spawn);
	// no zombie gibs on the spawn escape pod floor (they floated when it moved)
	replaceFunc(maps\mp\zm_highrise_elevators::shouldsuppressgibs, ::shouldsuppressgibs);
	replaceFunc(maps\mp\zm_highrise_distance_tracking::escaped_zombies_cleanup_init, scripts\zm\replaced\zm_highrise_distance_tracking::escaped_zombies_cleanup_init);
	replaceFunc(maps\mp\zm_highrise_distance_tracking::zombies_off_building, scripts\zm\replaced\zm_highrise_distance_tracking::zombies_off_building);
	replaceFunc(maps\mp\zm_highrise_distance_tracking::delete_zombie_noone_looking, scripts\zm\replaced\zm_highrise_distance_tracking::delete_zombie_noone_looking);
	replaceFunc(maps\mp\zombies\_zm_ai_leaper::leaper_death, scripts\zm\replaced\_zm_ai_leaper::leaper_death);
	replaceFunc(maps\mp\zombies\_zm_equip_springpad::springpadthink, scripts\zm\replaced\_zm_equip_springpad::springpadthink);
	replaceFunc(maps\mp\zombies\_zm_banking::onplayerconnect_bank_deposit_box, scripts\zm\replaced\_zm_banking::onplayerconnect_bank_deposit_box);
	replaceFunc(maps\mp\zombies\_zm_banking::bank_deposit_box, scripts\zm\replaced\_zm_banking::bank_deposit_box);
	replaceFunc(maps\mp\zombies\_zm_banking::bank_deposit_unitrigger, scripts\zm\replaced\_zm_banking::bank_deposit_unitrigger);
	replaceFunc(maps\mp\zombies\_zm_banking::bank_withdraw_unitrigger, scripts\zm\replaced\_zm_banking::bank_withdraw_unitrigger);
	replaceFunc(maps\mp\zombies\_zm_weapon_locker::triggerweaponslockerisvalidweaponpromptupdate, scripts\zm\replaced\_zm_weapon_locker::triggerweaponslockerisvalidweaponpromptupdate);
	replaceFunc(maps\mp\zombies\_zm_weapon_locker::wl_set_stored_weapondata, scripts\zm\replaced\_zm_weapon_locker::wl_set_stored_weapondata);

	register_clientfields();
	door_changes();

	precachemodel("P6_zm_hr_key"); // elevator key
}

init()
{
	precachestring(&"ZM_HIGHRISE_KEY_REQUIRED");

	level.zombie_init_done = ::zombie_init_done;
	level.zm_traversal_override = ::zm_traversal_override;

	if (!is_gametype_active("zclassic"))
	{
		level.zombie_weapons["slipgun_zm"].is_in_box = 1;
	}

	remove_leaper_locations();
	move_marathon_origins();
	move_elevator_starting_floors();

	level thread elevator_keys_init();
	level thread elevator_call();
	level thread escape_pod_call();
	level thread powerup_moving_platforms_setup();
	level thread slide_push_watcher();
	level thread disable_pap_elevator();
	level thread elevator_zombie_walk_think();
}

// zombies walk while riding a moving elevator, like the TranZit bus does with its riders;
// when it stops or they step off, they get the normal round speed again (Classic and Survival only)
elevator_zombie_walk_think()
{
	level endon("end_game");

	if (is_encounter())
	{
		return;
	}

	while (1)
	{
		zombies = getaispeciesarray(level.zombie_team, "all");

		foreach (zombie in zombies)
		{
			if (!isalive(zombie) || !isdefined(zombie.animname) || zombie.animname != "zombie")
			{
				continue;
			}

			if (!is_true(zombie.completed_emerging_into_playable_area) || !is_true(zombie.has_legs) || is_true(zombie.is_traversing))
			{
				continue;
			}

			zombie.elevator_parent = undefined;
			on_moving_elevator = zombie maps\mp\zm_highrise_elevators::object_is_on_elevator() && isdefined(zombie.elevator_parent) && is_true(zombie.elevator_parent.is_moving);

			if (on_moving_elevator)
			{
				if (!is_true(zombie.elevator_walk) && zombie.zombie_move_speed != "walk")
				{
					zombie.elevator_walk = 1;
					zombie set_zombie_run_cycle("walk");
				}
			}
			else if (is_true(zombie.elevator_walk))
			{
				zombie.elevator_walk = undefined;

				// only if nothing else changed its speed while it was riding
				if (zombie.zombie_move_speed == "walk")
				{
					zombie set_zombie_run_cycle();
				}
			}
		}

		wait 0.2;
	}
}

register_clientfields()
{
	if (is_gametype_active("zclassic"))
	{
		return;
	}

	registerclientfield("scriptmover", "clientfield_escape_pod_tell_fx", 5000, 1, "int");
	registerclientfield("scriptmover", "clientfield_escape_pod_sparks_fx", 5000, 1, "int");
	registerclientfield("scriptmover", "clientfield_escape_pod_impact_fx", 5000, 1, "int");
	registerclientfield("scriptmover", "clientfield_escape_pod_light_fx", 5000, 1, "int");
	registerclientfield("actor", "clientfield_whos_who_clone_glow_shader", 5000, 1, "int");
	registerclientfield("toplayer", "clientfield_whos_who_audio", 5000, 1, "int");
	registerclientfield("toplayer", "clientfield_whos_who_filter", 5000, 1, "int");
	registerclientfield("toplayer", "clientfield_sq_vo", 5000, 5, "int");
}

door_changes()
{
	zombie_doors = getentarray("zombie_door", "targetname");

	for (i = 0; i < zombie_doors.size; i++)
	{
		new_target = undefined;

		if (zombie_doors[i].target == "pf1577_auto2493" || zombie_doors[i].target == "pf1577_auto2494")
		{
			new_target = "pf1577_auto2474";
		}
		else if (zombie_doors[i].target == "blocker_blue_level1b_to_level2a_parts")
		{
			new_target = "blocker_blue_level2a_to_level2c_parts";
		}
		else if (zombie_doors[i].target == "pf1577_auto2497")
		{
			new_target = "pf1577_auto2496";
		}
		else if (zombie_doors[i].target == "debris_blue_level4a_left_door_parts")
		{
			new_target = "debris_blue_level4a_right_door_parts";
		}

		if (isDefined(new_target))
		{
			targets = getentarray(zombie_doors[i].target, "targetname");
			zombie_doors[i].target = new_target;

			foreach (target in targets)
			{
				target.targetname = zombie_doors[i].target;
			}
		}
	}
}

zombie_init_done()
{
	self.allowpain = 0;
	self.zombie_path_bad = 0;
	self thread maps\mp\zm_highrise_distance_tracking::escaped_zombies_cleanup_init();
	self thread maps\mp\zm_highrise::elevator_traverse_watcher();

	if (self.classname == "actor_zm_highrise_basic_03")
	{
		health_bonus = int(self.maxhealth * 0.05);
		self.maxhealth += health_bonus;

		if (self.headmodel == "c_zom_zombie_chinese_head3_helmet")
		{
			self.maxhealth += health_bonus;
		}

		self.health = self.maxhealth;
	}

	self setphysparams(15, 0, 48);
}

highrise_special_weapon_magicbox_check(weapon)
{
	return 1;
}

zm_traversal_override(traversealias)
{
	if (traversealias == "dierise_traverse_3_high_to_low")
	{
		traversealias = "dierise_traverse_2_high_to_low";
		self.pre_traverse = ::change_dierise_traverse_2_high_to_low;
	}
	else if (traversealias == "dierise_gap17a_low_to_high")
	{
		self.pre_traverse = ::change_dierise_gap17a_low_to_high;
	}
	else if (traversealias == "dierise_gap17c_low_to_high")
	{
		self.pre_traverse = ::change_dierise_gap17c_low_to_high;
	}

	return traversealias;
}

change_dierise_traverse_2_high_to_low()
{
	self.pre_traverse = undefined;
	self.origin += anglestoforward(self.traversestartnode.angles) * -16;
	self orientmode("face angle", self.traversestartnode.angles[1] + 15);
}

change_dierise_gap17a_low_to_high()
{
	self.pre_traverse = undefined;
	self.origin += (0, 0, 16);
}

change_dierise_gap17c_low_to_high()
{
	self.pre_traverse = undefined;
	self.origin += (0, 0, 16);
}

remove_leaper_locations()
{
	leaper_locations = level.zones["zone_green_level3a"].leaper_locations;

	foreach (leaper_location in leaper_locations)
	{
		if (leaper_location.origin == (2424, 2072, 2978))
		{
			arrayremovevalue(leaper_locations, leaper_location);
			break;
		}
	}
}

move_marathon_origins()
{
	if (!is_gametype_active("zclassic"))
	{
		return;
	}

	trigs = getentarray("vending_marathon", "target");

	if (!isdefined(trigs))
	{
		return;
	}

	foreach (trig in trigs)
	{
		if (!isdefined(trig.machine))
		{
			continue;
		}

		if (isdefined(trig.clip))
		{
			trig.clip.origin += anglestoup(trig.machine.angles) * 32;
		}

		if (isdefined(trig.bump))
		{
			trig.bump.origin += anglestoup(trig.machine.angles) * 96;
		}

		trig.origin += anglestoup(trig.machine.angles) * 96;
	}
}

move_elevator_starting_floors()
{
	if (is_gametype_active("zclassic"))
	{
		return;
	}

	if (getdvar("ui_zm_mapstartlocation") == "dragon_rooftop")
	{
		level.elevators["bldg3"] thread starting_floor(1);
		level.elevators["bldg3b"] thread starting_floor(5);
	}
	else if (getdvar("ui_zm_mapstartlocation") == "sweatshop")
	{
		level.elevators["bldg3c"] thread starting_floor(0);
	}
}

starting_floor(floor)
{
	self waittill("floor_changed");
	self.body.force_starting_floor = floor;
	self.body notify("forcego");
}

elevator_call()
{
	trigs = getentarray("elevator_key_console_trigger", "targetname");

	foreach (trig in trigs)
	{
		elevatorname = trig.script_noteworthy;

		if (isdefined(elevatorname) && isdefined(trig.script_parameters))
		{
			elevator = level.elevators[elevatorname];
			floor = int(trig.script_parameters);
			flevel = elevator maps\mp\zm_highrise_elevators::elevator_level_for_floor(floor);
			trig.elevator = elevator;
			trig.floor = flevel;
		}

		// spawned before trigger_off, which moves the trigger 10000 units down
		trig elevator_console_unitrigger_spawn();
		trig trigger_off();
		trig elevator_console_set_hint(&"ZOMBIE_NEED_POWER", &"ZOMBIE_NEED_POWER");
	}

	flag_wait("power_on");

	foreach (trig in trigs)
	{
		trig thread elevator_call_think();
		trig thread watch_elevator_prompt();
		trig thread watch_elevator_body_prompt();
	}

	foreach (elevator in level.elevators)
	{
		elevator thread watch_elevator_lights();
	}
}

elevator_call_think()
{
	self notify("elevator_call_think");
	self endon("elevator_call_think");

	while (1)
	{
		if (isdefined(self.disable_call_trigger_while_moving_to_floor) && self.elevator.body.is_moving && self.elevator maps\mp\zm_highrise_elevators::elevator_is_on_floor("" + self.disable_call_trigger_while_moving_to_floor))
		{
			self elevator_console_set_hint(&"ZM_HIGHRISE_ELEVATOR_ON_THE_WAY", &"ZM_HIGHRISE_ELEVATOR_ON_THE_WAY");
			return;
		}

		self.disable_call_trigger_while_moving_to_floor = undefined;

		if (self.elevator.body.is_moving && self.elevator maps\mp\zm_highrise_elevators::elevator_is_on_floor(self.floor) && !is_true(self.elevator.body.start_location_wait))
		{
			self elevator_console_set_hint(&"ZM_HIGHRISE_ELEVATOR_ON_THE_WAY", &"ZM_HIGHRISE_ELEVATOR_ON_THE_WAY");
			return;
		}

		self elevator_console_set_hint(&"ZM_HIGHRISE_BUILD_KEYS", &"ZM_HIGHRISE_KEY_REQUIRED");

		self waittill("trigger", who);

		if (!is_true(who.is_zombie))
		{
			if (!is_player_valid(who))
			{
				continue;
			}

			// each player needs their own key
			if (!who player_has_elevator_key())
			{
				play_sound_at_pos("no_purchase", self.unitrigger_stub.origin);
				continue;
			}

			// like vanilla: no point cost and the key is consumed (it returns to a key spot)
			who notify("elevator_key_used");
		}

		// the map trigger is turned off (moved away), so the sounds play at the console
		play_sound_at_pos("purchase", self.unitrigger_stub.origin);
		playsoundatposition("zmb_elevator_ding", self.unitrigger_stub.origin);

		self.elevator.body.elevator_stop = 0;
		self.elevator.body.elevator_force_go = 1;

		floor = int(self.script_parameters);

		if (self.elevator maps\mp\zm_highrise_elevators::elevator_is_on_floor(self.floor))
		{
			floor = self.elevator elevator_floor_below(floor);
			self.disable_call_trigger_while_moving_to_floor = (floor + 1) % self.elevator.floors.size;
		}

		if (self.elevator.name != "3c" && floor == self.elevator.floors.size - 2 && self.elevator maps\mp\zm_highrise_elevators::elevator_is_on_floor("0"))
		{
			floor = 0;
		}

		self.elevator.body.force_starting_floor = floor;
		self.elevator.body notify("forcego");

		self elevator_console_set_hint(&"ZM_HIGHRISE_ELEVATOR_ON_THE_WAY", &"ZM_HIGHRISE_ELEVATOR_ON_THE_WAY");

		return;
	}
}

// the console uses a unitrigger with one trigger per player (like the vanilla key console), so each player
// sees the prompt that matches whether they hold a key; the map trigger only keeps the console state
elevator_console_unitrigger_spawn()
{
	angles = self.script_angles;

	if (!isdefined(angles))
	{
		angles = (0, 0, 0);
	}

	stub = spawnstruct();
	stub.origin = self.origin + anglestoright(angles) * -6;
	stub.angles = self.angles;

	if (isdefined(self.script_angles))
	{
		stub.angles = self.script_angles;
	}

	stub.script_width = 100;
	stub.script_length = 32;
	stub.script_height = 64;

	if (isdefined(self.script_width))
	{
		stub.script_width = self.script_width;
	}

	if (isdefined(self.script_length))
	{
		stub.script_length = self.script_length;
	}

	if (isdefined(self.script_height))
	{
		stub.script_height = self.script_height;
	}

	stub.script_unitrigger_type = "unitrigger_box_use";
	stub.cursor_hint = "HINT_NOICON";
	stub.require_look_at = 1;
	stub.console = self;
	stub.prompt_and_visibility_func = ::elevator_console_prompt;
	maps\mp\zombies\_zm_unitrigger::unitrigger_force_per_player_triggers(stub, 1);
	maps\mp\zombies\_zm_unitrigger::register_static_unitrigger(stub, ::elevator_console_unitrigger_think);
	self.unitrigger_stub = stub;

	if (!isdefined(level.elevator_console_stubs))
	{
		level.elevator_console_stubs = [];
	}

	level.elevator_console_stubs[level.elevator_console_stubs.size] = stub;
}

elevator_console_prompt(player)
{
	console = self.stub.console;
	hint = console.console_hint;

	if (!player player_has_elevator_key())
	{
		hint = console.console_no_key_hint;
	}

	self sethintstring(hint);
	return 1;
}

// the console state machine waits on the map trigger, so each use is passed on to it
elevator_console_unitrigger_think()
{
	self endon("kill_trigger");

	while (1)
	{
		self waittill("trigger", who);

		self.stub.console notify("trigger", who);
	}
}

// hint for players with a key and without one
elevator_console_set_hint(hint, no_key_hint)
{
	self.console_hint = hint;
	self.console_no_key_hint = no_key_hint;

	if (isdefined(self.unitrigger_stub))
	{
		self.unitrigger_stub maps\mp\zombies\_zm_unitrigger::run_visibility_function_for_all_triggers();
	}
}

// a player got or lost a key: update the console prompts they see
elevator_consoles_update_prompts()
{
	if (!isdefined(level.elevator_console_stubs))
	{
		return;
	}

	foreach (stub in level.elevator_console_stubs)
	{
		stub maps\mp\zombies\_zm_unitrigger::run_visibility_function_for_all_triggers();
	}
}

elevator_floor_below(floor)
{
	floors_above = self.floors.size - floor;

	if (floors_above == 2)
	{
		return 1;
	}

	if (floors_above == 4 || floors_above == 5)
	{
		return floor + 1;
	}

	return floor - 1;
}

watch_elevator_prompt()
{
	while (1)
	{
		self.elevator waittill("floor_changed");

		self thread do_watch_elevator_prompt();
	}
}

do_watch_elevator_prompt()
{
	self notify("do_watch_elevator_prompt");
	self endon("do_watch_elevator_prompt");
	self endon("do_watch_elevator_body_prompt");

	if (is_true(self.elevator.body.elevator_force_go))
	{
		while (!is_true(self.elevator.body.is_moving) && !is_true(self.elevator.body.start_location_wait))
		{
			wait 0.05;
		}

		if (is_true(self.elevator.body.start_location_wait))
		{
			while (is_true(self.elevator.body.start_location_wait))
			{
				wait 0.05;
			}

			self.elevator.body.elevator_force_go = 0;
			self thread elevator_call_think();
		}
		else
		{
			self thread elevator_call_think();
		}
	}
	else
	{
		self thread elevator_call_think();
	}
}

watch_elevator_body_prompt()
{
	while (1)
	{
		msg = self.elevator.body waittill_any_return("movedone", "startwait");

		self thread do_watch_elevator_body_prompt(msg);
	}
}

do_watch_elevator_body_prompt(msg)
{
	self notify("do_watch_elevator_body_prompt");
	self endon("do_watch_elevator_body_prompt");
	self endon("do_watch_elevator_prompt");

	if (msg == "movedone")
	{
		while (is_true(self.elevator.body.is_moving))
		{
			wait 0.05;
		}

		self.elevator.body.elevator_force_go = 0;
		self thread elevator_call_think();
	}
	else
	{
		self thread elevator_call_think();
	}
}

watch_elevator_lights()
{
	set = 1;
	dir = "_d";

	while (1)
	{
		if (is_true(self.body.elevator_stop))
		{
			if (set)
			{
				set = 0;

				dir = self.dir;
			}

			clientnotify(self.name + dir);

			if (dir == "_d")
			{
				dir = "_u";
			}
			else
			{
				dir = "_d";
			}
		}
		else if (!set)
		{
			set = 1;

			clientnotify(self.name + self.dir);
		}

		wait 0.1;
	}
}

escape_pod_call()
{
	trig = getent("escape_pod_key_console_trigger", "targetname");

	trig.cost = 750;
	trig usetriggerrequirelookat();

	// the escape pod can no longer be called with a key: it only returns by itself (escape_pod_auto_return)
	trig trigger_off();
	level thread escape_pod_auto_return(trig);
	level thread escape_pod_return_safety();
}

// Players standing on the escape pod roof when it returns up got lifted out of the map.
// While it returns, crush them like the other elevators do.
escape_pod_return_safety()
{
	escape_pod = getent("elevator_bldg1a_body", "targetname");

	if (!isdefined(escape_pod))
	{
		return;
	}

	// like the other elevators on the map: anyone lifted by the pod (on its roof) gets crushed
	while (1)
	{
		level waittill("escape_pod_moving_back_to_start_position");
		escape_pod thread escape_pod_crush_players();
		escape_pod thread escape_pod_arrival_ding();
	}
}

// escape pod center (half height inside) at the top and bottom of the shaft
// pod origin = its center; floor is 52 above the origin (measured from the map path nodes)
escape_pod_sound_spots()
{
	spots = [];

	if (isdefined(self.home_origin))
	{
		spots[spots.size] = self.home_origin + (0, 0, 52 + 56);
	}

	bottom = undefined;

	if (isdefined(self.target))
	{
		bottom = getstruct(self.target, "targetname");
	}

	if (isdefined(bottom))
	{
		spots[spots.size] = bottom.origin + (0, 0, 52 + 56);
	}

	return spots;
}

// when the pod arrives at the top: "ding ding" at its center at the top and bottom of the shaft
escape_pod_arrival_ding()
{
	self notify("escape_pod_arrival_ding");
	self endon("escape_pod_arrival_ding");

	self waittill("movedone");

	spots = self escape_pod_sound_spots();

	for (i = 0; i < 2; i++)
	{
		foreach (spot in spots)
		{
			playsoundatposition("zmb_elevator_ding", spot);
		}

		wait 0.4;
	}
}

// Like the other elevators on the map ("instant_death" triggers at the top of the shafts): anyone lifted by the
// pod or by the door attached to it (which passes the top door ledge) gets crushed as soon as they rise above
// the top floor, before entering the ceiling. Players inside the pod are not affected; pod movement is unchanged.
// Players jumping into the empty shaft are already killed by the vanilla instant_death_escape_pod_shaft trigger.
escape_pod_crush_players()
{
	self notify("escape_pod_crush_players");
	self endon("escape_pod_crush_players");

	if (!isdefined(self.home_origin))
	{
		return;
	}

	door_clip = getent("elevator_bldg1a_body_door_clip", "targetname");
	home = self.home_origin;
	top_floor = home[2] + 52;
	arrived_time = undefined;

	while (1)
	{
		if (!isdefined(arrived_time) && distancesquared(self.origin, home) < 16)
		{
			arrived_time = gettime();
		}

		// keep going for 1 s after arriving (players already being lifted)
		if (isdefined(arrived_time) && gettime() - arrived_time > 1000)
		{
			return;
		}

		// inside the pod the player is ~52 above its origin (up to ~95 when jumping)
		inside_limit = self.origin[2] + 52 + 64;

		foreach (player in get_players())
		{
			if (player.sessionstate != "playing" || is_true(player.insta_killed))
			{
				continue;
			}

			pos = player.origin;
			crushed = 0;

			ground = player getgroundent();

			// standing on the pod roof or on the door attached to it
			if (isdefined(ground))
			{
				if (ground == self && pos[2] > inside_limit)
				{
					crushed = 1;
				}
				else if (isdefined(door_clip) && ground == door_clip)
				{
					crushed = 1;
				}
			}

			// lifted above the top floor inside the shaft opening (including the door ledge, +x side)
			if (!crushed && pos[2] > top_floor + 48 && pos[2] > inside_limit)
			{
				if (pos[0] > home[0] - 80 && pos[0] < home[0] + 120 && pos[1] > home[1] - 72 && pos[1] < home[1] + 72)
				{
					crushed = 1;
				}
			}

			if (crushed)
			{
				player thread maps\mp\zm_highrise_classic::insta_kill_player(1, 1);
			}
		}

		wait 0.05;
	}
}

// After power is on, an escape pod that fell returns up by itself after 1 minute at the bottom
// (normal rise animation, like when a key is used).
escape_pod_auto_return(trig)
{
	escape_pod = getent("elevator_bldg1a_body", "targetname");

	if (!isdefined(escape_pod))
	{
		return;
	}

	flag_wait("power_on");

	while (1)
	{
		flag_wait("escape_pod_needs_reset");

		// only while it is at the bottom (state 5 = fell); at the top it waits for players to get in
		if (!isdefined(escape_pod.escape_pod_state) || escape_pod.escape_pod_state != 5)
		{
			wait 1;
			continue;
		}

		time = 0;

		while (time < 60 && flag("escape_pod_needs_reset"))
		{
			wait 1;
			time++;
		}

		if (!flag("escape_pod_needs_reset"))
		{
			continue;
		}

		if (isdefined(trig))
		{
			trig sethintstring(&"ZM_HIGHRISE_ELEVATOR_ON_THE_WAY");
		}

		level notify("reset_escape_pod");

		// alarm only at the end: during the last seconds before it starts rising
		level thread escape_pod_rise_alarm();

		flag_waitopen("escape_pod_needs_reset");
	}
}

// Once called, the pod shakes for 6 s at the bottom and only then rises (vanilla).
// The alarm bell rings during the last 3 s before rising and stops when it starts moving.
// It plays at the pod center at the top and bottom of the shaft, doubled to be louder.
escape_pod_rise_alarm()
{
	level endon("escape_pod_moving_back_to_start_position");
	level endon("end_game");

	wait 3;

	spots = array((1142.59, 1279.55, 3392.13 + 48), (1117.43, 1281.93, 1456.13 + 48)); // fallback
	escape_pod = getent("elevator_bldg1a_body", "targetname");

	if (isdefined(escape_pod))
	{
		center_spots = escape_pod escape_pod_sound_spots();

		if (center_spots.size == 2)
		{
			spots = center_spots;
		}
	}
	alarms = [];

	foreach (spot in spots)
	{
		for (i = 0; i < 2; i++)
		{
			alarm = spawn("script_origin", spot);
			alarm playloopsound("amb_alarm_bell", 0.1);
			alarms[alarms.size] = alarm;
		}
	}

	level thread escape_pod_rise_alarm_cleanup(alarms);

	wait 5; // safety: stop anyway if the rise takes too long
	level notify("escape_pod_rise_alarm_stop");
}

escape_pod_rise_alarm_cleanup(alarms)
{
	level waittill_any("escape_pod_moving_back_to_start_position", "escape_pod_rise_alarm_stop", "end_game");

	foreach (alarm in alarms)
	{
		alarm stoploopsound(0.2);
	}

	wait 0.3;

	foreach (alarm in alarms)
	{
		alarm delete();
	}
}

// Individual keys: 4 keys spawn at the vanilla key spots.
// Each player picks up their own; using it on an elevator consumes it (no point cost) and it respawns where it was picked up.
// If the player dies or leaves, their key also returns to that spot.
elevator_keys_init()
{
	if (!is_classic())
	{
		return;
	}

	flag_wait("initial_blackscreen_passed");

	spots = getstructarray("keys_zm_P6_zm_hr_key", "targetname");

	if (spots.size == 0)
	{
		spots = getstructarray("keys_zm_p6_zm_hr_key", "targetname");
	}

	if (spots.size == 0)
	{
		// no spawn points found: do not break the map
		level.elevator_keys_disabled = 1;
		return;
	}

	spots = array_randomize(spots);

	// 4 keys on the map (like vanilla); the remaining spots stay free for keys to respawn
	level.elevator_key_free_spots = [];

	for (i = 0; i < spots.size; i++)
	{
		if (i < 4)
		{
			spots[i] thread elevator_key_spawn();
		}
		else
		{
			level.elevator_key_free_spots[level.elevator_key_free_spots.size] = spots[i];
		}
	}
}

player_has_elevator_key()
{
	if (!is_classic() || is_true(level.elevator_keys_disabled))
	{
		return 1;
	}

	return is_true(self.has_elevator_key);
}

elevator_key_spawn()
{
	angles = (0, 0, 0);

	if (isdefined(self.angles))
	{
		angles = self.angles;
	}

	model = spawn("script_model", self.origin);
	model.angles = angles;
	model setmodel("P6_zm_hr_key");

	if (isdefined(level._effect["elevator_glint"]))
	{
		playfxontag(level._effect["elevator_glint"], model, "tag_origin");
	}

	trig = spawn("trigger_radius_use", self.origin + (0, 0, 16), 0, 64, 64);
	trig setcursorhint("HINT_NOICON");
	trig sethintstring(&"ZOMBIE_BUILD_PIECE_GRAB");
	trig triggerignoreteam();

	// players who already have a key do not see the pickup prompt of the other keys
	if (!isdefined(level.elevator_key_trigs))
	{
		level.elevator_key_trigs = [];
	}

	level.elevator_key_trigs[level.elevator_key_trigs.size] = trig;

	foreach (player in get_players())
	{
		if (is_true(player.has_elevator_key))
		{
			trig setinvisibletoplayer(player);
		}
	}

	while (1)
	{
		trig waittill("trigger", who);

		if (is_player_valid(who) && !is_true(who.has_elevator_key))
		{
			break;
		}
	}

	who playsound("zmb_buildable_piece_add");
	who.has_elevator_key = 1;
	who elevator_key_hud(1);
	elevator_consoles_update_prompts();

	arrayremovevalue(level.elevator_key_trigs, trig);
	trig delete();
	model delete();

	// the key stays held by the player (bottom right, like vanilla) until used
	who thread elevator_key_card_think();

	who waittill_any("elevator_key_used", "bled_out", "disconnect", "spawned_spectator");

	if (isdefined(who))
	{
		who.has_elevator_key = undefined;
		who elevator_key_hud(0);
		elevator_consoles_update_prompts();
	}

	// used or lost: respawns at the same spot it was picked up from
	// (it can be used multiple times, but the player has to go back for it)
	self thread elevator_key_spawn();
}

// key icon in the bottom right part slot (state 9 = Die Rise key)
elevator_key_card_think()
{
	self endon("disconnect");
	self notify("elevator_key_card_think");
	self endon("elevator_key_card_think");

	while (is_true(self.has_elevator_key))
	{
		if (!isdefined(self maps\mp\zombies\_zm_buildables::player_get_buildable_piece(0)))
		{
			self maps\mp\zombies\_zm_buildables::set_buildable_clientfield(0, 9);
		}

		wait 0.5;
	}

	if (!isdefined(self maps\mp\zombies\_zm_buildables::player_get_buildable_piece(0)))
	{
		self maps\mp\zombies\_zm_buildables::clear_buildable_clientfield(0);
	}
}

// hide the other keys' pickup prompt from players who already have one
elevator_key_hud(has_key)
{
	if (!isdefined(level.elevator_key_trigs))
	{
		return;
	}

	foreach (trig in level.elevator_key_trigs)
	{
		if (!isdefined(trig))
		{
			continue;
		}

		if (has_key)
		{
			trig setinvisibletoplayer(self);
		}
		else
		{
			trig setvisibletoplayer(self);
		}
	}
}

teleporters()
{
	flag_wait("initial_blackscreen_passed");

	teleporters = [];

	teleporter = spawnstruct();
	teleporter.start_origin = (2866, 215, 2704);
	teleporter.end_origin = (2830, 240, 2704);
	teleporters[teleporters.size] = teleporter;

	teleporter = spawnstruct();
	teleporter.start_origin = (3228, 563, 1120);
	teleporter.end_origin = (3220, 548, 1300);
	teleporters[teleporters.size] = teleporter;

	teleporter = spawnstruct();
	teleporter.start_origin = (2730, 851, 1120);
	teleporter.end_origin = (2721, 836, 1300);
	teleporters[teleporters.size] = teleporter;

	foreach (teleporter in teleporters)
	{
		level thread teleporter_think(teleporter.start_origin, teleporter.end_origin);
	}
}

teleporter_think(teleporter_start_origin, teleporter_end_origin)
{
	trig = spawn("trigger_radius", teleporter_start_origin, 0, 8, 64);

	while (1)
	{
		trig waittill("trigger", player);

		height_diff = player.origin[2] - groundpos(player.origin)[2];

		playsoundatposition("evt_teleport_3d", player.origin);
		player setorigin(teleporter_end_origin + (0, 0, height_diff));
	}
}

slide_push_watcher()
{
	trig = spawn("trigger_box", (2640, 2544, 2948), 0, 64, 64, 64);
	trig.angles = (0, 0, 0);

	while (1)
	{
		trig waittill("trigger", ent);

		if (isplayer(ent) && !isdefined(ent.being_pushed_by_slide))
		{
			ent thread slide_push_and_wait(trig.angles);
		}
	}
}

slide_push_and_wait(angles)
{
	self.being_pushed_by_slide = 1;
	self setvelocity(anglestoforward(angles) * getDvarInt("player_sliding_wishspeed"));

	wait 0.05;

	self.being_pushed_by_slide = undefined;
}

disable_pap_elevator()
{
	flag_wait("initial_blackscreen_passed");
	wait 1;

	if (!is_true(level.scr_zm_ui_gametype_pro))
	{
		return;
	}

	pap_elevator = undefined;

	foreach (elevator in level.elevators)
	{
		if (elevator.body.perk_type == "specialty_weapupgrade")
		{
			pap_elevator = elevator;
			break;
		}
	}

	machine_triggers = getentarray("vending_packapunch", "target");
	machine_trigger = machine_triggers[0];
	pap_elevator.body.lock_doors = 1;
	pap_elevator.body perkelevatordoor(0);
	machine_trigger unlink();
	machine_trigger.origin = machine_trigger.origin + vectorscale((0, 0, -1), 10000.0);
}

// Like vanilla (no gibs inside the moving elevators), plus the spawn escape pod wherever it is.
// Checks more often to catch zombies that just entered it.
shouldsuppressgibs()
{
	elevator_volumes = [];
	elevator_volumes[elevator_volumes.size] = getent("elevator_1b", "targetname");
	elevator_volumes[elevator_volumes.size] = getent("elevator_1c", "targetname");
	elevator_volumes[elevator_volumes.size] = getent("elevator_1d", "targetname");
	elevator_volumes[elevator_volumes.size] = getent("elevator_3a", "targetname");
	elevator_volumes[elevator_volumes.size] = getent("elevator_3b", "targetname");
	elevator_volumes[elevator_volumes.size] = getent("elevator_3c", "targetname");
	elevator_volumes[elevator_volumes.size] = getent("elevator_3d", "targetname");

	escape_pod = getent("elevator_bldg1a_body", "targetname");

	while (true)
	{
		zombies = get_round_enemy_array();

		if (isdefined(zombies))
		{
			foreach (zombie in zombies)
			{
				shouldnotgib = 0;

				foreach (zone in elevator_volumes)
				{
					if (is_true(shouldnotgib) || !isdefined(zone))
					{
						continue;
					}

					if (zombie istouching(zone))
					{
						shouldnotgib = 1;
					}
				}

				// pod: origin at the center, floor 52 above the origin, ~140 x 110 (with margin)
				if (!shouldnotgib && isdefined(escape_pod))
				{
					rel = zombie.origin - escape_pod.origin;

					if (abs(rel[0]) < 96 && abs(rel[1]) < 80 && rel[2] > 52 - 40 && rel[2] < 52 + 96)
					{
						shouldnotgib = 1;
					}
				}

				zombie.dont_throw_gib = shouldnotgib;
			}
		}

		wait 0.25;
	}
}

// powerups stay attached to the elevators and the spawn escape pod
powerup_moving_platforms_setup()
{
	flag_wait("initial_blackscreen_passed");

	level.powerup_moving_platforms = [];

	if (isdefined(level.elevators))
	{
		foreach (elevator in level.elevators)
		{
			if (isdefined(elevator.body))
			{
				level.powerup_moving_platforms[level.powerup_moving_platforms.size] = elevator.body;
			}
		}
	}

	escape_pod = getent("elevator_bldg1a_body", "targetname");

	if (isdefined(escape_pod))
	{
		level.powerup_moving_platforms[level.powerup_moving_platforms.size] = escape_pod;
	}

	level thread scripts\zm\_zm_reimagined::attach_powerups_to_moving_platforms();
}
