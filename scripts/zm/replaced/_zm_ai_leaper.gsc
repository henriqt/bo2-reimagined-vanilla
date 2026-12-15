#include maps\mp\zombies\_zm_ai_leaper;
#include common_scripts\utility;
#include maps\mp\_utility;
#include maps\mp\zombies\_zm_utility;
#include maps\mp\animscripts\zm_utility;
#include maps\mp\zombies\_zm_spawner;
#include maps\mp\zombies\_zm_score;
#include maps\mp\animscripts\zm_shared;
#include maps\mp\zombies\_zm_ai_basic;
#include maps\mp\zombies\_zm_zonemgr;
#include maps\mp\gametypes_zm\_globallogic_score;
#include maps\mp\zombies\_zm_powerups;
#include maps\mp\zombies\_zm_audio;
#include maps\mp\zm_highrise_elevators;

leaper_death()
{
	self endon("leaper_cleanup");

	self waittill("death");

	self leaper_stop_trail_fx();
	self playsound("zmb_vocals_leaper_death");
	playfx(level._effect["leaper_death"], self.origin);

	if (get_current_zombie_count() == 0 && level.zombie_total == 0)
	{
		level.last_leaper_origin = self.origin;
		level notify("last_leaper_down");
	}

	if (isplayer(self.attacker))
	{
		self.deathpoints_already_given = 1;

		event = "death";

		if (issubstr(self.damageweapon, "knife_ballistic_"))
		{
			event = "ballistic_knife_death";
		}

		self.attacker thread do_player_general_vox("general", "leaper_killed", 20, 20);
		self.attacker maps\mp\zombies\_zm_score::player_add_points(event, self.damagemod, self.damagelocation, 1);
	}
}