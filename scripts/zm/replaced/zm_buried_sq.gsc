#include maps\mp\zm_buried_sq;
#include common_scripts\utility;
#include maps\mp\_utility;
#include maps\mp\zombies\_zm_utility;
#include maps\mp\zombies\_zm_sidequests;
#include maps\mp\_visionset_mgr;
#include maps\mp\zm_buried_sq_bt;
#include maps\mp\zm_buried_sq_mta;
#include maps\mp\zm_buried_sq_gl;
#include maps\mp\zm_buried_sq_ftl;
#include maps\mp\zm_buried_sq_ll;
#include maps\mp\zm_buried_sq_ts;
#include maps\mp\zm_buried_sq_ctw;
#include maps\mp\zm_buried_sq_tpo;
#include maps\mp\zm_buried_sq_ip;
#include maps\mp\zm_buried_sq_ows;
#include maps\mp\gametypes_zm\_globallogic_score;
#include maps\mp\zombies\_zm_stats;
#include maps\mp\zombies\_zm_buildables;
#include maps\mp\zombies\_zm_audio;
#include maps\mp\zombies\_zm_perks;
#include maps\mp\zombies\_zm_unitrigger;
#include maps\mp\zm_buried_amb;
#include maps\mp\zombies\_zm_powerups;
#include maps\mp\zombies\_zm_spawner;
#include maps\mp\zombies\_zm_score;

make_richtofen_zombie()
{
	self endon("death");
	level.sq_richtofen_zombie.spawned = 1;
	self setclientfield("buried_sq_maxis_ending_update_eyeball_color", 1);
	self thread richtofen_zombie_watch_death();

	self waittill("completed_emerging_into_playable_area");

	self thread richtofen_zombie_vo_watcher();
	self.deathfunction_old = self.deathfunction;
	self.deathfunction = ::richtofen_zombie_deathfunction_override;
}

// vanilla, without the 500 points: the Maxis ending zombie only drops a power-up
richtofen_zombie_deathfunction_override()
{
	if (!(isdefined(self.turning_into_ghost) && self.turning_into_ghost))
	{
		self force_random_powerup_drop();
	}

	return self [[self.deathfunction_old]]();
}

sq_give_player_rewards()
{
	level thread scripts\zm\reimagined\_zm_sq::sq_play_song();

	players = get_players();

	foreach (player in players)
	{
		if (is_player_valid(player))
		{
			player thread scripts\zm\reimagined\_zm_sq::sq_give_player_all_perks();
		}
	}
}

// Richtofen ending: only the permanent Fire Sale, no permanent 4 weapon Mule Kick
mule_kick_allows_4_weapons()
{
}

// vanilla, except the navcard trigger is bigger and on the ground (sq_common_navcard_trigger_spawn)
navcomputer_waitfor_navcard()
{
	flag_wait("sq_nav_built");
	spawn_trigger = 1;
	players = get_players();

	foreach (player in players)
	{
		card_swiped = player maps\mp\zombies\_zm_stats::get_global_stat("navcard_applied_zm_buried");

		if (card_swiped)
		{
			spawn_trigger = 0;
			break;
		}
	}

	if (!spawn_trigger)
	{
		return;
	}

	computer_buildable_trig = getent("sq_common_buildable_trigger", "targetname");
	trig_pos = getstruct("sq_common_key", "targetname");
	navcomputer_use_trig = scripts\zm\replaced\_zm_buildables_shared::sq_common_navcard_trigger_spawn(trig_pos);
	navcomputer_use_trig setcursorhint("HINT_NOICON");
	navcomputer_use_trig sethintstring(&"ZOMBIE_NAVCARD_USE");
	navcomputer_use_trig triggerignoreteam();
	level.sq_navcard_trigger_active = 1;

	while (true)
	{
		navcomputer_use_trig waittill("trigger", who);

		if (isplayer(who) && is_player_valid(who))
		{
			if (does_player_have_correct_navcard(who))
			{
				level.sq_navcard_trigger_active = 0;
				navcomputer_use_trig sethintstring(&"ZOMBIE_NAVCARD_SUCCESS");
				who playsound("zmb_sq_navcard_success");
				update_sidequest_stats("navcard_applied_zm_buried");
				who.navcard_grabbed = undefined;
				wait 1;
				navcomputer_use_trig delete();
				sq_metagame_reset_machine();
				return;
			}
			else
			{
				// different messages for a wrong navcard and no navcard
				if (scripts\zm\replaced\_zm_buildables_shared::sq_player_has_navcard(who))
				{
					navcomputer_use_trig sethintstring(&"ZM_NAVCARD_WRONG");
				}
				else
				{
					navcomputer_use_trig sethintstring(&"ZM_NAVCARD_NONE");
				}

				who playsound("zmb_sq_navcard_fail");
				wait 1;
				navcomputer_use_trig sethintstring(&"ZOMBIE_NAVCARD_USE");
			}
		}
	}
}

// the endgame machine needs 3 lights per player in the match (12 with 4 players, as vanilla),
// so it also works with fewer players; each player only lights their own row
sq_metagame()
{
	level endon("sq_metagame_player_connected");
	flag_wait("sq_intro_vo_done");

	if (flag("sq_started"))
	{
		level waittill("buried_sidequest_achieved");
	}

	level thread sq_metagame_turn_off_watcher();
	is_blue_on = 0;
	is_orange_on = 0;
	m_endgame_machine = getstruct("sq_endgame_machine", "targetname");
	a_stat = [];
	a_stat[0] = "sq_transit_last_completed";
	a_stat[1] = "sq_highrise_last_completed";
	a_stat[2] = "sq_buried_last_completed";
	a_stat_nav = [];
	a_stat_nav[0] = "navcard_applied_zm_transit";
	a_stat_nav[1] = "navcard_applied_zm_highrise";
	a_stat_nav[2] = "navcard_applied_zm_buried";
	bulb_on = [];
	bulb_on[0] = 0;
	bulb_on[1] = 0;
	bulb_on[2] = 0;
	level.n_metagame_machine_lights_on = 0;
	flag_wait("start_zombie_round_logic");
	sq_metagame_clear_lights();
	players = get_players();

	// the machine only has 4 rows of lights
	player_count = min(players.size, 4);

	for (n_player = 0; n_player < player_count; n_player++)
	{
		for (n_stat = 0; n_stat < a_stat.size; n_stat++)
		{
			n_stat_value = 0;
			n_stat_nav_value = 0;

			if (isdefined(players[n_player]))
			{
				n_stat_value = players[n_player] maps\mp\zombies\_zm_stats::get_global_stat(a_stat[n_stat]);
				n_stat_nav_value = players[n_player] maps\mp\zombies\_zm_stats::get_global_stat(a_stat_nav[n_stat]);
			}

			if (n_stat_value == 1)
			{
				m_endgame_machine sq_metagame_machine_set_light(n_player, n_stat, "sq_bulb_blue");
				is_blue_on = 1;
			}
			else if (n_stat_value == 2)
			{
				m_endgame_machine sq_metagame_machine_set_light(n_player, n_stat, "sq_bulb_orange");
				is_orange_on = 1;
			}

			if (n_stat_nav_value)
			{
				level setclientfield("buried_sq_egm_bulb_" + n_stat, 1);
				bulb_on[n_stat] = 1;
			}
		}
	}

	if (player_count == 0 || level.n_metagame_machine_lights_on != player_count * 3)
	{
		return;
	}

	if (is_blue_on && is_orange_on)
	{
		return;
	}

	if (!bulb_on[0] || !bulb_on[1] || !bulb_on[2])
	{
		return;
	}

	m_endgame_machine.activate_trig = spawn("trigger_radius", m_endgame_machine.origin, 0, 128, 72);
	m_endgame_machine.activate_trig waittill("trigger");
	m_endgame_machine.activate_trig delete();
	m_endgame_machine.activate_trig = undefined;
	level setclientfield("buried_sq_egm_animate", 1);
	m_endgame_machine.endgame_trig = spawn("trigger_radius_use", m_endgame_machine.origin, 0, 16, 16);
	m_endgame_machine.endgame_trig setcursorhint("HINT_NOICON");
	m_endgame_machine.endgame_trig sethintstring(&"ZM_BURIED_SQ_EGM_BUT");
	m_endgame_machine.endgame_trig triggerignoreteam();
	m_endgame_machine.endgame_trig usetriggerrequirelookat();
	m_endgame_machine.endgame_trig waittill("trigger");
	m_endgame_machine.endgame_trig delete();
	m_endgame_machine.endgame_trig = undefined;
	level thread sq_metagame_clear_tower_pieces();
	playsoundatposition("zmb_endgame_mach_button", m_endgame_machine.origin);
	players = get_players();

	foreach (player in players)
	{
		for (i = 0; i < a_stat.size; i++)
		{
			player maps\mp\zombies\_zm_stats::set_global_stat(a_stat[i], 0);
			player maps\mp\zombies\_zm_stats::set_global_stat(a_stat_nav[i], 0);
		}
	}

	sq_metagame_clear_lights();

	if (is_orange_on)
	{
		level notify("end_game_reward_starts_maxis");
	}
	else
	{
		level notify("end_game_reward_starts_richtofen");
	}
}
