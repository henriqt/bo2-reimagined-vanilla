#include maps\mp\zm_buried_classic;
#include maps\mp\_utility;
#include common_scripts\utility;
#include maps\mp\zombies\_zm_utility;
#include maps\mp\zombies\_zm_ai_ghost;
#include maps\mp\zombies\_zm_equip_turbine;
#include maps\mp\zombies\_zm_equip_springpad;
#include maps\mp\zombies\_zm_equip_subwoofer;
#include maps\mp\zombies\_zm_equip_headchopper;
#include maps\mp\zm_buried_fountain;
#include maps\mp\zm_buried_buildables;
#include maps\mp\gametypes_zm\_zm_gametype;
#include maps\mp\zombies\_zm_game_module;
#include maps\mp\zombies\_zm_buildables;
#include maps\mp\zm_buried_power;
#include maps\mp\zm_buried_maze;
#include maps\mp\zm_buried_ee;
#include maps\mp\zombies\_zm;
#include maps\mp\zombies\_zm_audio;
#include maps\mp\zombies\_zm_zonemgr;
#include maps\mp\zombies\_zm_blockers;
#include maps\mp\zombies\_zm_score;
#include maps\mp\zombies\_zm_magicbox;
#include maps\mp\zombies\_zm_unitrigger;
#include maps\mp\zombies\_zm_perk_vulture;
#include maps\mp\zombies\_zm_weap_time_bomb;
#include maps\mp\zombies\_zm_weapons;
#include maps\mp\zombies\_zm_ai_sloth;
#include maps\mp\zombies\_zm_laststand;

insta_kill_player(perks_can_respawn_player, kill_if_falling)
{
	self endon("disconnect");

	if (isdefined(self.is_in_fountain_transport_trigger) && self.is_in_fountain_transport_trigger)
	{
		return;
	}

	if (isdefined(self.insta_killed) && self.insta_killed)
	{
		return;
	}

	if (!is_player_killable(self))
	{
		return;
	}

	self.insta_killed = 1;

	self maps\mp\zombies\_zm_buildables::player_return_piece_to_original_spawn();

	// solo with a Quick Revive life left: back at a safe spot instead of dying (vanilla)
	if (getnumconnectedplayers() == 1 && isdefined(self.lives) && self.lives > 0 && !self hasperk("specialty_finalstand"))
	{
		self notify("chugabud_effects_cleanup");
		self solo_insta_kill_respawn();
		self.insta_killed = 0;
		return;
	}

	self playlocalsound(level.zmb_laugh_alias);

	self disableinvulnerability();
	self.lives = 0;
	self dodamage(self.health + 1000, self.origin);
	self scripts\zm\_zm_reimagined::player_suicide();

	self.insta_killed = 0;
}

solo_insta_kill_respawn()
{
	in_last_stand = self maps\mp\zombies\_zm_laststand::player_is_in_laststand();
	self.waiting_to_revive = 1;
	found_node = get_insta_kill_spawn_point_from_nodes(self.origin, 400, 2000, 1000, 1);

	if (isdefined(found_node) && found_node)
	{
		v_point = level.chugabud_spawn_struct.origin;
		v_angles = self.angles;
	}
	else
	{
		spawn_points = maps\mp\gametypes_zm\_zm_gametype::get_player_spawns_for_gametype();
		v_point = spawn_points[0].origin;
		v_angles = spawn_points[0].angles;
	}

	if (!in_last_stand)
	{
		self dodamage(self.health + 1000, (0, 0, 0));
	}

	wait 0.5;
	self freezecontrols(1);
	wait 0.25;
	self setorigin(v_point + vectorscale((0, 0, 1), 20.0));
	self.angles = v_angles;

	if (in_last_stand)
	{
		flag_set("instant_revive");
		self.stopflashingbadlytime = gettime() + 1000;
		wait_network_frame();
		flag_clear("instant_revive");
	}
	else
	{
		self thread maps\mp\zombies\_zm_laststand::auto_revive(self);
		self.waiting_to_revive = 0;
		self.solo_respawn = 0;
		self.lives = 0;
	}

	self freezecontrols(0);
}