#include maps\mp\zm_highrise_sq_ssp;
#include common_scripts\utility;
#include maps\mp\_utility;
#include maps\mp\zombies\_zm_utility;
#include maps\mp\zombies\_zm_sidequests;
#include maps\mp\zombies\_zm_spawner;
#include maps\mp\zm_highrise_sq;

ssp1_watch_ball(str_complete_flag)
{
	self watch_model_sliquification(20, str_complete_flag); // 20 Sliquifier shots (vanilla)
	self thread ssp1_rotate_ball();
	self playloopsound("zmb_sq_ball_rotate_loop", 0.25);
}

watch_model_sliquification(n_end_limit, str_complete_flag)
{
	n_count = 0;
	self setcandamage(1);

	while (!flag(str_complete_flag))
	{
		self waittill("damage", amount, attacker, direction, point, mod, tagname, modelname, partname, weaponname);

		if (issubstr(weaponname, "slipgun") && !flag("sq_ball_picked_up"))
		{
			n_count++;

			if (n_count >= n_end_limit)
			{
				self notify("sq_sliquified");

				if (isdefined(self.t_pickup))
				{
					self.t_pickup delete();
				}

				flag_set(str_complete_flag);
			}
			else if (n_count == 1)
			{
				level notify("ssp1_ball_first_sliquified");
			}
			else if (n_count == 10)
			{
				level notify("ssp1_ball_sliquified_2");
			}
		}
	}
}

stage_logic_2()
{
	level thread ssp2_advance_dragon();
	corpse_room_watcher();
	stage_completed("sq_2", "ssp_2");
}

ssp_2_zombie_death_check()
{
	self waittill("death");

	if (!isdefined(self))
	{
		return;
	}

	t_corpse_room = getent("corpse_room_trigger", "targetname");

	if (self istouching(t_corpse_room))
	{
		level notify("ssp2_corpse_made", 1);
	}
	else
	{
		// a zombie killed outside the room resets the count (vanilla)
		level notify("ssp2_corpse_made", 0);
	}
}

corpse_room_watcher()
{
	t_corpse_room = getent("corpse_room_trigger", "targetname");
	n_count = 0;

	while (!flag("ssp2_resurrection_done"))
	{
		level waittill("ssp2_corpse_made", is_in_room);

		if (is_in_room)
		{
			n_count++;
		}
		else
		{
			n_count = 0;
		}

		if (n_count == 1 && !flag("ssp2_maxis_keep_going_said"))
		{
			flag_set("ssp2_maxis_keep_going_said");
			level thread maps\mp\zm_highrise_sq::maxissay("vox_maxi_sidequest_reincar_zombie_0");
		}
		else if (n_count >= 15)
		{
			// the corpse pile must be hit with the upgraded Ballistic Knife again (vanilla)
			level thread vo_maxis_ssp_reincarnate();
			flag_set("ssp2_corpses_in_place");
			corpse_room_revive_watcher();
			level notify("end_revive_watcher");
		}
	}
}
// any upgraded Ballistic Knife counts (also the Bowie and Galvaknuckles versions); vanilla only took the plain one
corpse_room_revive_watcher()
{
	level endon("end_revive_watcher");
	weaponname = "none";
	str_type = "none";
	t_corpse_room_dmg = getent("corpse_room_trigger", "targetname");

	while (!is_upgraded_ballistic_knife(weaponname) || str_type != "MOD_IMPACT")
	{
		t_corpse_room_dmg waittill("damage", amount, inflictor, direction, point, type);

		if (isplayer(inflictor))
		{
			weaponname = inflictor.currentweapon;
			str_type = type;
		}
	}

	vo_maxis_ssp_complete();
	flag_set("ssp2_resurrection_done");
}

is_upgraded_ballistic_knife(weaponname)
{
	return isdefined(weaponname) && issubstr(weaponname, "knife_ballistic") && issubstr(weaponname, "upgraded");
}