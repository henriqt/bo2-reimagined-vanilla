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
	level thread scripts\zm\reimagined\_zm_sq::sq_complete_time_hud();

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
