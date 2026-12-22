#include maps\mp\zombies\_zm_ai_mechz;
#include maps\mp\zombies\_zm_zonemgr;
#include common_scripts\utility;
#include maps\mp\_utility;
#include maps\mp\zombies\_zm_net;
#include maps\mp\zombies\_zm_utility;
#include maps\mp\animscripts\zm_utility;
#include maps\mp\zm_tomb_tank;
#include maps\mp\zombies\_zm_ai_mechz_dev;
#include maps\mp\zombies\_zm_ai_mechz_claw;
#include maps\mp\zombies\_zm_ai_mechz_ft;
#include maps\mp\zombies\_zm_ai_mechz_booster;
#include maps\mp\zombies\_zm_ai_mechz_ffotd;
#include maps\mp\zombies\_zm_spawner;
#include maps\mp\animscripts\zm_shared;
#include maps\mp\zombies\_zm_audio;
#include maps\mp\zombies\_zm_score;
#include maps\mp\zombies\_zm_stats;
#include maps\mp\zombies\_zm_powerups;
#include maps\mp\zm_tomb_chamber;
#include maps\mp\zombies\_zm_ai_basic;

mechz_set_starting_health()
{
	// multiplayer modes: vanilla health at round 20 (its 5th round), set on every spawn
	if (is_encounter())
	{
		players = getplayers();
		n_player_modifier = 1;

		if (players.size > 1)
		{
			n_player_modifier = players.size * 0.75;
		}

		level.mechz_health = int(n_player_modifier * (level.mechz_base_health + level.mechz_health_increase * 4));

		if (level.mechz_health >= (22500 * n_player_modifier))
		{
			level.mechz_health = int(22500 * n_player_modifier);
		}
	}

	self.maxhealth = level.mechz_health;
	self.helmet_dmg = 0;
	self.helmet_dmg_for_removal = self.maxhealth * level.mechz_helmet_health_percentage;
	self.powerplant_cover_dmg = 0;
	self.powerplant_cover_dmg_for_removal = self.maxhealth * level.mechz_powerplant_expose_health_percentage;
	self.powerplant_dmg = 0;
	self.powerplant_dmg_for_destroy = self.maxhealth * level.mechz_powerplant_destroyed_health_percentage;
	level.mechz_explosive_dmg_to_cancel_claw = self.maxhealth * level.mechz_explosive_dmg_to_cancel_claw_percentage;

	self.health = level.mechz_health;
	self.non_attacker_func = ::mechz_non_attacker_damage_override;
	self.non_attack_func_takes_attacker = 1;
	self.actor_damage_func = ::mechz_damage_override;
	self.instakill_func = ::mechz_instakill_override;
	self.nuke_damage_func = ::mechz_nuke_override;
}

mechz_non_attacker_damage_override(damage, weapon, attacker)
{
	if (is_classic() && attacker == level.vh_tank)
	{
		self thread mechz_tank_hit_callback();
	}

	return false;
}

mechz_damage_override(inflictor, attacker, damage, flags, meansofdeath, weapon, vpoint, vdir, shitloc, poffsettime, boneindex)
{
	num_tiers = level.mechz_armor_info.size + 1;
	old_health_tier = int(num_tiers * self.health / self.maxhealth);
	bonename = getpartname("c_zom_mech_body", boneindex);

	if (isdefined(attacker) && isalive(attacker) && isplayer(attacker) && (level.zombie_vars[attacker.team]["zombie_insta_kill"] || isdefined(attacker.personal_instakill) && attacker.personal_instakill))
	{
		n_mechz_damage_percent = 1.0;
		n_mechz_headshot_modifier = 2.0;
	}
	else
	{
		n_mechz_damage_percent = level.mechz_damage_percent;
		n_mechz_headshot_modifier = 1.0;
	}

	if (isdefined(weapon) && is_weapon_shotgun(weapon))
	{
		n_mechz_damage_percent *= level.mechz_shotgun_damage_mod;
		n_mechz_headshot_modifier *= level.mechz_shotgun_damage_mod;
	}

	if (damage <= 10)
	{
		n_mechz_damage_percent = 1.0;
	}

	if (is_explosive_damage(meansofdeath) || issubstr(weapon, "staff"))
	{
		if (n_mechz_damage_percent < 0.5)
		{
			n_mechz_damage_percent = 0.5;
		}

		if (!(isdefined(self.has_helmet) && self.has_helmet) && issubstr(weapon, "staff") && n_mechz_damage_percent < 1.0)
		{
			n_mechz_damage_percent = 1.0;
		}

		final_damage = damage * n_mechz_damage_percent;

		if (!isdefined(self.explosive_dmg_taken))
		{
			self.explosive_dmg_taken = 0;
		}

		self.explosive_dmg_taken += final_damage;
		self.helmet_dmg += final_damage;

		if (isdefined(self.explosive_dmg_taken_on_grab_start))
		{
			if (isdefined(self.e_grabbed) && self.explosive_dmg_taken - self.explosive_dmg_taken_on_grab_start > level.mechz_explosive_dmg_to_cancel_claw)
			{
				if (isdefined(self.has_helmet) && self.has_helmet && self.helmet_dmg < self.helmet_dmg_for_removal || !(isdefined(self.has_helmet) && self.has_helmet))
				{
					self thread mechz_claw_shot_pain_reaction();
				}

				self thread ent_released_from_claw_grab_achievement(attacker, self.e_grabbed);
				self thread mechz_claw_release();
			}
		}
	}
	else if (shitloc != "head" && shitloc != "helmet")
	{
		if (bonename == "tag_powersupply")
		{
			final_damage = damage * n_mechz_damage_percent;

			if (!(isdefined(self.powerplant_covered) && self.powerplant_covered))
			{
				self.powerplant_dmg += final_damage;
			}
			else
			{
				self.powerplant_cover_dmg += final_damage;
			}
		}

		if (isdefined(self.e_grabbed) && (shitloc == "left_hand" || shitloc == "left_arm_lower" || shitloc == "left_arm_upper"))
		{
			if (isdefined(self.e_grabbed))
			{
				self thread mechz_claw_shot_pain_reaction();
			}

			self thread ent_released_from_claw_grab_achievement(attacker, self.e_grabbed);
			self thread mechz_claw_release(1);
		}

		final_damage = damage * n_mechz_damage_percent;
	}
	else if (!(isdefined(self.has_helmet) && self.has_helmet))
	{
		final_damage = damage * n_mechz_headshot_modifier;
	}
	else
	{
		final_damage = damage * n_mechz_damage_percent;
		self.helmet_dmg += final_damage;
	}

	if (!isdefined(weapon) || weapon == "none")
	{
		if (!isplayer(attacker))
		{
			final_damage = 0;
		}
	}

	new_health_tier = int(num_tiers * (self.health - final_damage) / self.maxhealth);

	if (old_health_tier > new_health_tier)
	{
		while (old_health_tier > new_health_tier)
		{
			if (old_health_tier < num_tiers)
			{
				self mechz_launch_armor_piece();
			}

			old_health_tier--;
		}
	}

	if (isdefined(self.has_helmet) && self.has_helmet && self.helmet_dmg >= self.helmet_dmg_for_removal)
	{
		self.has_helmet = 0;
		self detach("c_zom_mech_faceplate", "J_Helmet");

		if (sndmechzisnetworksafe("destruction"))
		{
			self playsound("zmb_ai_mechz_destruction");
		}

		if (sndmechzisnetworksafe("angry"))
		{
			self playsound("zmb_ai_mechz_vox_angry");
		}

		self.fx_field |= 1024;
		self.fx_field &= ~2048;
		self setclientfield("mechz_fx", self.fx_field);

		if (!(isdefined(self.not_interruptable) && self.not_interruptable) && !(isdefined(self.is_traversing) && self.is_traversing))
		{
			self mechz_interrupt();
			self animscripted(self.origin, self.angles, "zm_pain_faceplate");
			self maps\mp\animscripts\zm_shared::donotetracks("pain_anim_faceplate");
		}

		self thread shoot_mechz_head_vo();
	}

	if (isdefined(self.powerplant_covered) && self.powerplant_covered && self.powerplant_cover_dmg >= self.powerplant_cover_dmg_for_removal)
	{
		self.powerplant_covered = 0;
		self detach("c_zom_mech_powersupply_cap", "tag_powersupply");
		cap_model = spawn("script_model", self gettagorigin("tag_powersupply"));
		cap_model.angles = self gettagangles("tag_powersupply");
		cap_model setmodel("c_zom_mech_powersupply_cap");
		cap_model physicslaunch(cap_model.origin, anglestoforward(cap_model.angles));
		cap_model thread mechz_delayed_item_delete();

		if (sndmechzisnetworksafe("destruction"))
		{
			self playsound("zmb_ai_mechz_destruction");
		}

		if (!(isdefined(self.not_interruptable) && self.not_interruptable) && !(isdefined(self.is_traversing) && self.is_traversing))
		{
			self mechz_interrupt();
			self animscripted(self.origin, self.angles, "zm_pain_powercore");
			self maps\mp\animscripts\zm_shared::donotetracks("pain_anim_powercore");
		}
	}
	else if (!(isdefined(self.powerplant_covered) && self.powerplant_covered) && (isdefined(self.has_powerplant) && self.has_powerplant) && self.powerplant_dmg >= self.powerplant_dmg_for_destroy)
	{
		self.has_powerplant = 0;
		self thread mechz_stun(level.mechz_powerplant_stun_time);

		if (sndmechzisnetworksafe("destruction"))
		{
			self playsound("zmb_ai_mechz_destruction");
		}
	}

	return final_damage;
}

mechz_round_tracker()
{
	if (level.scr_zm_map_start_location == "crazy_place")
	{
		return;
	}

	maps\mp\zombies\_zm_ai_mechz_ffotd::mechz_round_tracker_start();
	level.num_mechz_spawned = 0;
	old_spawn_func = level.round_spawn_func;
	old_wait_func = level.round_wait_func;

	while (!isdefined(level.zombie_mechz_locations))
	{
		wait 0.05;
	}

	if (is_classic())
	{
		flag_wait("activate_zone_nml");
	}

	mech_start_round_num = 8;

	while (level.round_number < mech_start_round_num)
	{
		level waittill("between_round_over");
	}

	level.next_mechz_round = level.round_number;
	level thread debug_print_mechz_round();

	while (true)
	{
		maps\mp\zombies\_zm_ai_mechz_ffotd::mechz_round_tracker_loop_start();

		if (level.num_mechz_spawned > 0)
		{
			level.mechz_should_drop_powerup = 1;
		}

		if (level.next_mechz_round <= level.round_number)
		{
			a_zombies = getaispeciesarray(level.zombie_team, "all");

			foreach (zombie in a_zombies)
			{
				if (isdefined(zombie.is_mechz) && zombie.is_mechz && isalive(zombie))
				{
					level.next_mechz_round++;
					break;
				}
			}
		}

		// vanilla amount per round
		if (level.mechz_left_to_spawn == 0 && level.next_mechz_round <= level.round_number && !ee_mech_zombie_fight_active())
		{
			mechz_health_increases();

			if (isdefined(level.is_forever_solo_game) && level.is_forever_solo_game)
			{
				level.mechz_zombie_per_round = 1;
			}
			else if (level.mechz_round_count < 2)
			{
				level.mechz_zombie_per_round = 1;
			}
			else if (level.mechz_round_count < 5)
			{
				level.mechz_zombie_per_round = 2;
			}
			else
			{
				level.mechz_zombie_per_round = 3;
			}

			level.mechz_left_to_spawn = level.mechz_zombie_per_round;
			mechz_spawning = level.mechz_left_to_spawn;
			wait(randomfloatrange(10.0, 15.0));
			level notify("spawn_mechz");
			if (isdefined(level.is_forever_solo_game) && level.is_forever_solo_game)
			{
				n_round_gap = randomintrange(level.mechz_min_round_fq_solo, level.mechz_max_round_fq_solo);
			}
			else
			{
				n_round_gap = randomintrange(level.mechz_min_round_fq, level.mechz_max_round_fq);
			}
			level.next_mechz_round = level.round_number + n_round_gap;
			level.mechz_round_count++;
			level thread debug_print_mechz_round();
			level.num_mechz_spawned += mechz_spawning;
		}

		maps\mp\zombies\_zm_ai_mechz_ffotd::mechz_round_tracker_loop_end();

		level waittill("between_round_over");

		mechz_clear_spawns();
	}
}

ee_mech_zombie_fight_active()
{
	return flag("ee_quadrotor_disabled") && !flag("ee_mech_zombie_fight_completed");
}

mechz_death()
{
	self endon("mechz_cleanup");
	thread mechz_cleanup();
	self waittill("death");
	death_origin = self.origin;

	if (isdefined(self.robot_stomped) && self.robot_stomped)
	{
		death_origin = death_origin + vectorscale((0, 0, 1), 90.0);
	}

	self mechz_claw_detach();
	self release_flamethrower_trigger();
	self.fx_field = 0;
	self setclientfield("mechz_fx", self.fx_field);
	self thread maps\mp\zombies\_zm_spawner::zombie_eye_glow_stop();
	self mechz_interrupt();

	if (isdefined(self.favoriteenemy))
	{
		if (isdefined(self.favoriteenemy.hunted_by))
		{
			self.favoriteenemy.hunted_by--;
		}
	}

	self thread mechz_explode("tag_powersupply", death_origin);

	if (get_current_zombie_count() == 0 && level.zombie_total == 0)
	{
		level.last_mechz_origin = self.origin;
		level notify("last_mechz_down");
	}

	if (isplayer(self.attacker))
	{
		event = "death";

		if (issubstr(self.damageweapon, "knife_ballistic_"))
		{
			event = "ballistic_knife_death";
		}

		self.attacker delay_thread(4.0, maps\mp\zombies\_zm_audio::create_and_play_dialog, "general", "mech_defeated");
		self.attacker maps\mp\zombies\_zm_score::player_add_points(event, self.damagemod, self.damagelocation, 1);
		self.attacker maps\mp\zombies\_zm_stats::increment_client_stat("tomb_mechz_killed", 0);
		self.attacker maps\mp\zombies\_zm_stats::increment_player_stat("tomb_mechz_killed");

		if (!is_classic())
		{
			level.mechz_should_drop_powerup = 1;
		}

		if (isdefined(level.mechz_should_drop_powerup) && level.mechz_should_drop_powerup)
		{
			wait_network_frame();
			wait_network_frame();
			level.mechz_should_drop_powerup = 0;

			if (level.powerup_drop_count >= level.zombie_vars["zombie_powerup_drop_max_per_round"])
			{
				level.powerup_drop_count = level.zombie_vars["zombie_powerup_drop_max_per_round"] - 1;
			}

			level.zombie_vars["zombie_drop_item"] = 1;
			level thread maps\mp\zombies\_zm_powerups::powerup_drop(self.origin);
		}
	}
}

mechz_explode(str_tag, death_origin)
{
	wait 2.0;

	v_origin = self gettagorigin(str_tag);
	level notify("mechz_exploded", v_origin);
	playsoundatposition("zmb_ai_mechz_death_explode", v_origin);
	playfx(level._effect["mechz_death"], v_origin);

	// death explosion doesn't kill zombies; damage 100-25 (vanilla)
	radiusdamage(v_origin, 128, 100, 25, undefined, "MOD_GRENADE_SPLASH");

	earthquake(0.5, 1.0, v_origin, 256);
	playrumbleonposition("grenade_rumble", v_origin);
	level notify("mechz_killed", death_origin);
}