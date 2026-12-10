#include clientscripts\mp\_utility;
#include clientscripts\mp\zombies\_zm_utility;

main()
{
	replaceFunc(clientscripts\mp\_explosive_bolt::fx_think, scripts\zm\replaced\_explosive_bolt::fx_think);
	replaceFunc(clientscripts\mp\_sticky_grenade::start_light_fx, scripts\zm\replaced\_sticky_grenade::start_light_fx);
	replaceFunc(clientscripts\mp\zombies\_zm::zombe_gametype_premain, scripts\zm\replaced\_zm::zombe_gametype_premain);
	replaceFunc(clientscripts\mp\zombies\_zm::start_zombie_gametype, scripts\zm\replaced\_zm::start_zombie_gametype);
	replaceFunc(clientscripts\mp\zombies\_zm::precache_zombie_gametype, scripts\zm\replaced\_zm::precache_zombie_gametype);
	replaceFunc(clientscripts\mp\zombies\_zm::init_client_flag_callback_funcs, scripts\zm\replaced\_zm::init_client_flag_callback_funcs);
	replaceFunc(clientscripts\mp\zombies\_zm::init_wallbuy_fx, scripts\zm\replaced\_zm::init_wallbuy_fx);
	replaceFunc(clientscripts\mp\zombies\_zm::entityspawned, scripts\zm\replaced\_zm::entityspawned);
	replaceFunc(clientscripts\mp\zombies\_zm::player_eyes_clientfield_cb, scripts\zm\replaced\_zm::player_eyes_clientfield_cb);
	replaceFunc(clientscripts\mp\zombies\_zm::player_eye_color_clientfield_cb, scripts\zm\replaced\_zm::player_eye_color_clientfield_cb);
	replaceFunc(clientscripts\mp\zombies\_zm_audio::sndmeleeswipe, scripts\zm\replaced\_zm_audio::sndmeleeswipe);
	replaceFunc(clientscripts\mp\zombies\_zm_gump::watch_spectation_player, scripts\zm\replaced\_zm_gump::watch_spectation_player);
	replaceFunc(clientscripts\mp\zombies\_zm_gump::demo_monitor, scripts\zm\replaced\_zm_gump::demo_monitor);
	replaceFunc(clientscripts\mp\zombies\_zm_powerups::init, scripts\zm\replaced\_zm_powerups::init);
	replaceFunc(clientscripts\mp\zombies\_zm_turned::init, scripts\zm\replaced\_zm_turned::init);
	replaceFunc(clientscripts\mp\zombies\_zm_turned::zombie_turned_set_ir, scripts\zm\replaced\_zm_turned::zombie_turned_set_ir);
	replaceFunc(clientscripts\mp\zombies\_zm_weapons::init, scripts\zm\replaced\_zm_weapons::init);
	replaceFunc(clientscripts\mp\zombies\_zm_perks::perks_register_clientfield, scripts\zm\replaced\_zm_perks::perks_register_clientfield);

	perk_changes();
	powerup_changes();
	shared_buildables_clientfields();

	level thread toggle_vending_power_on_think("toggle_vending_divetonuke_power_on", "p6_zm_al_vending_nuke_on");
	level thread toggle_vending_power_off_think("toggle_vending_divetonuke_power_off", "p6_zm_al_vending_nuke_on");
	level thread toggle_vending_power_on_think("toggle_vending_deadshot_power_on", "p6_zm_al_vending_ads_on");
	level thread toggle_vending_power_off_think("toggle_vending_deadshot_power_off", "p6_zm_al_vending_ads_on");
	level thread toggle_vending_power_on_think("toggle_vending_electriccherry_power_on", "p6_zm_vending_electric_cherry_on");
	level thread toggle_vending_power_off_think("toggle_vending_electriccherry_power_off", "p6_zm_vending_electric_cherry_on");

	if (is_encounter())
	{
		scripts\zm\zencounter\zencounter_reimagined::main();
	}
}

init()
{
	setmaplatlong(0, 0, 115.5, 115.5);

	if (is_encounter())
	{
		scripts\zm\zencounter\zencounter_reimagined::init();
	}
}

perk_changes()
{
	if (!is_gametype_active("zclassic"))
	{
		return;
	}

	// Stamin-Up on MOTD (Cafeteria)
	if (getdvar("mapname") == "zm_prison")
	{
		level.zombiemode_using_marathon_perk = 1;
	}

	// PhD Flopper on Die Rise and Origins
	if (getdvar("mapname") == "zm_highrise" || getdvar("mapname") == "zm_tomb")
	{
		level.zombiemode_using_divetonuke_perk = 1;
		clientscripts\mp\zombies\_zm_perk_divetonuke::enable_divetonuke_perk_for_level();
	}

	// Deadshot on Origins
	if (getdvar("mapname") == "zm_tomb")
	{
		level.zombiemode_using_deadshot_perk = 1;
	}
}

init_chugabud()
{
	clientscripts\mp\_visionset_mgr::vsmgr_register_visionset_info("zm_whos_who", 5000, 1, "zm_whos_who", "zm_whos_who");
	level thread clientscripts\mp\zombies\_zm_perks::chugabud_setup_afterlife_filters();
}

// Shared parts (MOTD/Origins style) on Tranzit, Die Rise and Buried (classic mode)
// must stay in the SAME order as scripts\zm\replaced\_zm_buildables_shared.gsc (register_shared_buildables)
shared_buildables_clientfields()
{
	if (!is_gametype_active("zclassic"))
	{
		return;
	}

	mapname = getdvar("mapname");
	names = [];

	if (mapname == "zm_transit")
	{
		names[names.size] = "piece_turbine_fan";
		names[names.size] = "piece_turbine_panel";
		names[names.size] = "piece_turbine_body";
		names[names.size] = "piece_riotshield_dolly";
		names[names.size] = "piece_riotshield_door";
		names[names.size] = "piece_turret_barrel";
		names[names.size] = "piece_turret_body";
		names[names.size] = "piece_turret_ammo";
		names[names.size] = "piece_etrap_spool";
		names[names.size] = "piece_etrap_coil";
		names[names.size] = "piece_etrap_battery";
		names[names.size] = "piece_jetgun_wires";
		names[names.size] = "piece_jetgun_engine";
		names[names.size] = "piece_jetgun_gauges";
		names[names.size] = "piece_jetgun_handle";
		// bus parts stay held items (same list as the server)
		names[names.size] = "piece_sq_common_electricbox";
		names[names.size] = "piece_sq_common_meteor";
		names[names.size] = "piece_sq_common_scaffolding";
		names[names.size] = "piece_sq_common_transceiver";
	}
	else if (mapname == "zm_highrise")
	{
		names[names.size] = "piece_springpad_door";
		names[names.size] = "piece_springpad_flag";
		names[names.size] = "piece_springpad_motor";
		names[names.size] = "piece_springpad_whistle";
		names[names.size] = "piece_slipgun_canister";
		names[names.size] = "piece_slipgun_cooker";
		names[names.size] = "piece_slipgun_foot";
		names[names.size] = "piece_slipgun_throttle";
		names[names.size] = "piece_sq_common_electricbox";
		names[names.size] = "piece_sq_common_meteor";
		names[names.size] = "piece_sq_common_scaffolding";
		names[names.size] = "piece_sq_common_transceiver";
	}
	else if (mapname == "zm_buried")
	{
		names[names.size] = "piece_turbine_fan";
		names[names.size] = "piece_turbine_panel";
		names[names.size] = "piece_turbine_body";
		names[names.size] = "piece_springpad_door";
		names[names.size] = "piece_springpad_flag";
		names[names.size] = "piece_springpad_motor";
		names[names.size] = "piece_springpad_whistle";
		names[names.size] = "piece_subwoofer_speaker";
		names[names.size] = "piece_subwoofer_motor";
		names[names.size] = "piece_subwoofer_table";
		names[names.size] = "piece_subwoofer_mount";
		names[names.size] = "piece_headchopper_blade";
		names[names.size] = "piece_headchopper_crank";
		names[names.size] = "piece_headchopper_hinge";
		names[names.size] = "piece_headchopper_mount";
		names[names.size] = "piece_sq_common_electricbox";
		names[names.size] = "piece_sq_common_meteor";
		names[names.size] = "piece_sq_common_scaffolding";
		names[names.size] = "piece_sq_common_transceiver";
	}

	foreach (name in names)
	{
		registerclientfield("world", name, 12000, 1, "int", undefined, 0);
	}

	foreach (name in names)
	{
		setupclientfieldcodecallbacks("world", 1, name);
	}
}

powerup_changes()
{
	// the multiplayer modes keep the Reimagined lists; Classic and Survival use the vanilla lists
	if (!is_encounter())
	{
		return;
	}

	if (getDvar("mapname") == "zm_transit" || getDvar("mapname") == "zm_highrise")
	{
		include_powerup("fire_sale");
	}
}

toggle_vending_power_on_think(notify_str, model)
{
	while (1)
	{
		level waittill(notify_str);

		ents = getentarray(0);

		foreach (ent in ents)
		{
			if (isdefined(ent.model) && ent.model == model)
			{
				ent mapshaderconstant(0, 1, "ScriptVector0");
				ent setshaderconstant(0, 1, 0, 0.5, 0, 0);
			}
		}
	}
}

toggle_vending_power_off_think(notify_str, model)
{
	while (1)
	{
		level waittill(notify_str);

		ents = getentarray(0);

		foreach (ent in ents)
		{
			if (isdefined(ent.model) && ent.model == model)
			{
				ent mapshaderconstant(0, 1, "ScriptVector0");
				ent setshaderconstant(0, 1, 0, 0, 0, 0);
			}
		}
	}
}

disable_navcards()
{
	level._no_navcards = 1;
}