#include clientscripts\mp\zombies\_zm_perk_vulture;
#include clientscripts\mp\_utility;
#include clientscripts\mp\zombies\_zm_utility;

// vanilla, except it only uses the perk machine structs of the current mode
// (the map also has the Survival and Grief perk structs, so the glow showed up at their spots)
vulture_vision_init(localclientnumber, b_first_run)
{
	if (!isdefined(b_first_run))
	{
		b_first_run = 0;
	}

	if (!isdefined(level.perk_vulture.vulture_vision))
	{
		level.perk_vulture.vulture_vision = spawnstruct();
		level.perk_vulture.vulture_vision.perk_machines = [];
		level.perk_vulture.vulture_vision.mystery_box = [];
		level.perk_vulture.vulture_vision.powerups = [];
		level.perk_vulture.vulture_vision.actors_eye_glow = [];
		level.perk_vulture.vulture_vision.custom = [];
		vulture_vision_update_wallbuy_list(localclientnumber, b_first_run);
		setup_perk_machine_fx();
		a_perk_machines = getstructarray("zm_perk_machine", "targetname");

		foreach (struct in a_perk_machines)
		{
			if (vulture_perk_struct_in_current_mode(struct))
			{
				level.perk_vulture.vulture_vision.perk_machines[struct.script_noteworthy] = struct;
			}
		}

		level.perk_vulture.vulture_vision_enabled = 1;
		level thread wallbuy_update_listener(localclientnumber);
	}
}

// same rule the server uses to spawn the machines (perk_machine_spawn_init)
vulture_perk_struct_in_current_mode(struct)
{
	if (!isdefined(struct.script_string))
	{
		return 1;
	}

	gametype = level.scr_zm_ui_gametype;
	location = level.scr_zm_map_start_location;

	if (is_encounter())
	{
		gametype = "zgrief";
	}

	if (location == "default" || location == "")
	{
		location = "processing";
	}

	match_string = gametype + "_perks_" + location;
	tokens = strtok(struct.script_string, " ");

	foreach (token in tokens)
	{
		if (token == match_string)
		{
			return 1;
		}
	}

	return 0;
}
