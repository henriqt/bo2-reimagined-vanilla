#include maps\mp\zm_transit_ai_screecher;
#include common_scripts\utility;
#include maps\mp\_utility;
#include maps\mp\zombies\_zm_utility;
#include maps\mp\zombies\_zm_weapons;
#include maps\mp\zombies\_zm_ai_screecher;
#include maps\mp\zm_transit_utility;
#include maps\mp\animscripts\zm_shared;
#include maps\mp\zombies\_zm_gump;
#include maps\mp\zombies\_zm_stats;
#include maps\mp\zm_transit;

init()
{
	level.screecher_should_burrow = ::screecher_should_burrow;
	level.screecher_should_runaway = ::screecher_should_runaway;
	level.screecher_cleanup = ::transit_screecher_cleanup;
	level.screecher_init_done = ::screecher_init_done;
	level.portals = [];
}

screecher_init_done()
{
	self endon("death");

	// Reimagined 150 health kept
	self.maxhealth = 150;
	self.health = self.maxhealth;

	while (true)
	{
		ground_ent = self getgroundent();

		if (isdefined(ground_ent) && ground_ent == level.the_bus)
		{
			self dodamage(self.health + 666, self.origin);
		}

		wait 0.1;
	}
}

// lamp portals disappear again after use (vanilla); Reimagined kept them active

teleport_player(player)
{
	// random destination on every use, avoiding lamps near other players (vanilla)
	lights = getstructarray("screecher_escape", "targetname");
	lights = array_randomize(lights);
	dest_light = undefined;

	foreach (light in lights)
	{
		if (light == self)
		{
			continue;
		}

		if (light other_players_close_to_light(player))
		{
			continue;
		}

		dest_light = light;
		break;
	}

	if (isdefined(dest_light))
	{
		playsoundatposition("zmb_screecher_portal_arrive", dest_light.origin);
		player maps\mp\zombies\_zm_gump::player_teleport_blackscreen_on();
		player setorigin(dest_light.origin);
		player notify("used_screecher_hole");
		player maps\mp\zombies\_zm_stats::increment_client_stat("screecher_teleporters_used", 0);
		player maps\mp\zombies\_zm_stats::increment_player_stat("screecher_teleporters_used");
	}
}