#include maps\mp\zm_alcatraz_gamemodes;
#include common_scripts\utility;
#include maps\mp\_utility;
#include maps\mp\zombies\_zm_utility;
#include maps\mp\zombies\_zm_game_module;
#include maps\mp\gametypes_zm\_zm_gametype;
#include maps\mp\zm_prison;
#include maps\mp\zm_alcatraz_grief_cellblock;
#include maps\mp\zm_alcatraz_classic;

init()
{
	level.custom_vending_precaching = ::custom_vending_precaching_motd;

	add_map_gamemode("zclassic", maps\mp\zm_prison::zclassic_preinit, undefined, undefined);
	add_map_gamemode("zstandard", ::zstandard_preinit, undefined, undefined);
	add_map_gamemode("zgrief", maps\mp\zm_alcatraz_grief_cellblock::zgrief_preinit, undefined, undefined);

	add_map_location_gamemode("zclassic", "prison", maps\mp\zm_alcatraz_classic::precache, maps\mp\zm_alcatraz_classic::main);

	add_map_location_gamemode("zstandard", "cellblock", maps\mp\zm_alcatraz_grief_cellblock::precache, maps\mp\zm_alcatraz_grief_cellblock::main);
	add_map_location_gamemode("zstandard", "docks", scripts\zm\locs\zm_prison_loc_docks::precache, scripts\zm\locs\zm_prison_loc_docks::main);

	add_map_location_gamemode("zgrief", "cellblock", maps\mp\zm_alcatraz_grief_cellblock::precache, maps\mp\zm_alcatraz_grief_cellblock::main);
	add_map_location_gamemode("zgrief", "docks", scripts\zm\locs\zm_prison_loc_docks::precache, scripts\zm\locs\zm_prison_loc_docks::main);

	scripts\zm\replaced\utility::add_struct_location_gamemode_func("zstandard", "docks", scripts\zm\locs\zm_prison_loc_docks::struct_init);
	scripts\zm\replaced\utility::add_struct_location_gamemode_func("zgrief", "docks", scripts\zm\locs\zm_prison_loc_docks::struct_init);
}

// vanilla MOTD perk machines; the Cafeteria Stamin-Up (not in vanilla MOTD) gets their smoke and flicker
custom_vending_precaching_motd()
{
	maps\mp\zm_prison::custom_vending_precaching();

	// vanilla Electric Cherry machine has no power effect
	if (isdefined(level.machine_assets["electriccherry"]))
	{
		level.machine_assets["electriccherry"].power_on_callback = undefined;
		level.machine_assets["electriccherry"].power_off_callback = undefined;
	}

	if (isdefined(level.machine_assets["marathon"]))
	{
		// powered model with the MOTD machine material (smoke, flicker), made for the mod
		// same model when off, like the other MOTD machines (gray, no glow until powered)
		precachemodel("p6_zm_al_vending_marathon_on");
		level.machine_assets["marathon"].off_model = "p6_zm_al_vending_marathon_on";
		level.machine_assets["marathon"].on_model = "p6_zm_al_vending_marathon_on";
		level._effect["marathon_light"] = loadfx("maps/zombie_alcatraz/fx_alcatraz_perk_smk");
		level.machine_assets["marathon"].power_on_callback = maps\mp\zm_prison::custom_vending_power_on;
		level.machine_assets["marathon"].power_off_callback = maps\mp\zm_prison::custom_vending_power_off;
	}
}

zstandard_preinit()
{
	level.force_team_characters = 1;
	level.should_use_cia = 0;

	if (randomint(100) >= 50)
	{
		level.should_use_cia = 1;
	}

	level.givecustomloadout = maps\mp\zm_prison::givecustomloadout;
	level.precachecustomcharacters = ::precache_team_characters;
	level.givecustomcharacters = ::give_team_characters;
	level.gamemode_post_spawn_logic = ::give_player_shiv;

	flag_wait("start_zombie_round_logic");
}