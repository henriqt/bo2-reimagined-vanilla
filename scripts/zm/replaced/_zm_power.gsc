#include maps\mp\zombies\_zm_power;
#include maps\mp\_utility;
#include common_scripts\utility;
#include maps\mp\zombies\_zm_utility;

standard_powered_items()
{
	flag_wait("start_zombie_round_logic");
	vending_triggers = getentarray("zombie_vending", "targetname");
	i = 0;

	while (i < vending_triggers.size)
	{
		if (vending_triggers[i].script_noteworthy == "specialty_weapupgrade")
		{
			i++;
			continue;
		}

		powered_on = maps\mp\zombies\_zm_perks::get_perk_machine_start_state(vending_triggers[i].script_noteworthy);
		add_powered_item(::perk_power_on, ::perk_power_off, ::perk_range, ::cost_low_if_local, 0, powered_on, vending_triggers[i]);
		i++;
	}

	pack_a_punch = getentarray("specialty_weapupgrade", "script_noteworthy");

	foreach (trigger in pack_a_punch)
	{
		powered_on = maps\mp\zombies\_zm_perks::get_perk_machine_start_state(trigger.script_noteworthy);
		trigger.powered = add_powered_item(::pap_power_on, ::pap_power_off, ::pap_range, ::cost_low_if_local, 0, powered_on, trigger);
	}

	zombie_doors = getentarray("zombie_door", "targetname");

	foreach (door in zombie_doors)
	{
		if (isDefined(door.script_noteworthy) && door.script_noteworthy == "electric_door")
		{
			add_powered_item(::door_power_on, ::door_power_off, ::door_range, ::cost_door, 0, 0, door);
		}

		if (isDefined(door.script_noteworthy) && door.script_noteworthy == "local_electric_door")
		{
			// Power Station lab hatch (TranZit): the Turbine must charge it for a few seconds;
			// once open it stays open forever and the Turbine can be taken
			if (level.script == "zm_transit" && is_classic() && isDefined(door.target) && door.target == "lab_secret_hatch")
			{
				add_powered_item(::lab_hatch_power_on, ::lab_hatch_power_off, ::door_range, ::cost_door, 1, 0, door);
				continue;
			}

			power_sources = 0;

			if (!is_true(level.power_local_doors_globally))
			{
				power_sources = 1;
			}

			add_powered_item(::door_local_power_on, ::door_local_power_off, ::door_range, ::cost_door, power_sources, 0, door);
		}
	}

	thread watch_global_power();
}

perk_power_off(origin, radius)
{
	// vanilla: Quick Revive in solo is never paused
	notify_name = self.target maps\mp\zombies\_zm_perks::getvendingmachinenotify();

	if (isdefined(notify_name) && notify_name == "revive")
	{
		if (level flag_exists("solo_game") && flag("solo_game"))
		{
			return;
		}
	}

	self.target notify("death");
	self.target thread maps\mp\zombies\_zm_perks::vending_trigger_think();

	if (isDefined(self.target.perk_hum))
	{
		self.target.perk_hum delete();
	}

	maps\mp\zombies\_zm_perks::perk_pause(self.target.script_noteworthy);
	level notify(self.target maps\mp\zombies\_zm_perks::getvendingmachinenotify() + "_off");
}

// Power Station lab hatch (TranZit)
lab_hatch_power_on(origin, radius)
{
	door = self.target;

	if (is_true(door.lab_hatch_unlocked))
	{
		return;
	}

	door notify("lab_hatch_charge_stop");
	door thread lab_hatch_charge();
}

lab_hatch_power_off(origin, radius)
{
	door = self.target;

	// once open, the hatch never closes again
	if (is_true(door.lab_hatch_unlocked))
	{
		return;
	}

	door notify("lab_hatch_charge_stop");
}

lab_hatch_charge()
{
	self endon("lab_hatch_charge_stop");

	// map power must be on first; only then the Turbine starts charging
	while (1)
	{
		flag_wait("power_on");

		snd = spawn("script_origin", self.origin);
		self thread lab_hatch_charge_cleanup(snd);
		snd playsound("zmb_power_rise_start");
		snd playloopsound("zmb_power_rise_loop");

		charge_time = 0;

		while (charge_time < 10 && flag("power_on"))
		{
			wait 0.05;
			charge_time += 0.05;
		}

		if (charge_time >= 10)
		{
			break;
		}

		// power went out mid-charge: stop the sound and wait for it to come back
		self notify("lab_hatch_charge_reset");
	}

	self.lab_hatch_unlocked = 1;
	self notify("lab_hatch_charge_done");

	self thread lab_hatch_open_fx();

	// open the hatch through the normal local power door path (door_think)
	self.local_power_on = 1;
	self notify("local_power_on");
}

// big power surge when the hatch opens
lab_hatch_open_fx()
{
	origin = self.origin;

	playsoundatposition("zmb_power_rise_stop", origin);
	playsoundatposition("zmb_bolt", origin);
	playsoundatposition("wpn_zmb_electrap_zap", origin);
	// screen shake for nearby players (no damage)
	earthquake(0.6, 1.5, origin, 750);

	foreach (player in get_players())
	{
		if (!is_player_valid(player) || distancesquared(player.origin, origin) > 600 * 600)
		{
			continue;
		}

		player shellshock("explosion", 1.25);
		player playrumbleonentity("damage_heavy");
	}

	foreach (fx in array("sq_common_lightning", "fx_zmb_tranzit_power_pulse", "switch_sparks"))
	{
		if (isDefined(level._effect[fx]))
		{
			playfx(level._effect[fx], origin);
		}
	}

	wait 0.3;

	if (isDefined(level._effect["switch_sparks"]))
	{
		playfx(level._effect["switch_sparks"], origin + (0, 0, 40));
	}

	playsoundatposition("wpn_zmb_electrap_zap", origin);
}

lab_hatch_charge_cleanup(snd)
{
	self waittill_any("lab_hatch_charge_stop", "lab_hatch_charge_done", "lab_hatch_charge_reset");

	if (isDefined(snd))
	{
		snd stoploopsound(0.5);
		wait 0.5;
		snd delete();
	}
}
