#include maps\mp\zombies\_zm_tombstone;
#include maps\mp\_utility;
#include common_scripts\utility;
#include maps\mp\zombies\_zm_utility;
#include maps\mp\zombies\_zm_melee_weapon;
#include maps\mp\zombies\_zm_weap_cymbal_monkey;
#include maps\mp\zombies\_zm_weapons;
#include maps\mp\zombies\_zm_equipment;
#include maps\mp\zombies\_zm_perks;

tombstone_player_init()
{
	self set_player_tombstone_index();

	level.tombstones[self.tombstone_index] = spawnstruct();
}

tombstone_spawn(ent)
{
	self notify("tombstone_handle_multiple_instances");

	origin = self.origin;
	angles = self.angles;

	if (isdefined(ent))
	{
		origin = ent.origin;
		angles = ent.angles;
	}

	powerup = spawn("script_model", origin + vectorScale((0, 0, 1), 40));
	powerup.angles = angles;
	powerup setmodel("tag_origin");
	icon = spawn("script_model", origin + vectorScale((0, 0, 1), 40));
	icon.angles = angles;
	icon setmodel("ch_tombstone1");
	icon linkto(powerup);
	powerup.icon = icon;
	powerup.script_noteworthy = "player_tombstone_model";
	powerup.powerup_name = "tombstone";
	powerup.player = self;
	self.tombstone_powerup = powerup; // to respawn near it
	level.active_powerups[level.active_powerups.size] = powerup;
	level notify("powerup_dropped", powerup);

	powerup endon("tombstone_grabbed");
	powerup endon("tombstone_timedout");

	self thread maps\mp\zombies\_zm_tombstone::tombstone_clear();
	powerup thread tombstone_wobble();
	powerup thread tombstone_bled_out();
	powerup thread tombstone_emp();
	powerup thread tombstone_move();
	powerup thread tombstone_handle_multiple_instances();

	result = "";

	if (!is_player_valid(self))
	{
		result = self waittill_any_return("player_revived", "spawned_player", "disconnect");
	}

	if (result == "disconnect")
	{
		powerup thread tombstone_delete();
		return;
	}

	powerup thread tombstone_waypoint();
	powerup thread tombstone_timeout();
	powerup thread tombstone_grab();
}

tombstone_wobble()
{
	self endon("tombstone_grabbed");
	self endon("tombstone_timedout");

	if (isDefined(self))
	{
		playfxontag(level._effect["powerup_on_solo"], self, "tag_origin");
		self playsound("zmb_tombstone_spawn");
		self playloopsound("zmb_tombstone_looper");
	}

	while (isDefined(self))
	{
		self rotateyaw(360, 3);
		wait 2.9;
	}
}

tombstone_bled_out()
{
	self endon("tombstone_grabbed");
	self endon("tombstone_timedout");

	if (level.scr_zm_ui_gametype != "zturned")
	{
		return;
	}

	self.player waittill("bled_out");

	self thread tombstone_delete();
}

tombstone_emp()
{
	self endon("tombstone_grabbed");
	self endon("tombstone_timedout");

	if (!should_watch_for_emp())
	{
		return;
	}

	while (1)
	{
		level waittill("emp_detonate", origin, radius);

		if (distancesquared(origin, self.origin) < (radius * radius))
		{
			playfx(level._effect["powerup_off"], self.origin);
			self thread tombstone_delete();
		}
	}
}

tombstone_move()
{
	self endon("tombstone_grabbed");
	self endon("tombstone_timedout");

	while (true)
	{
		self waittill("move_powerup", moveto, distance);
		drag_vector = moveto - self.origin;
		range_squared = lengthsquared(drag_vector);

		if (range_squared > distance * distance)
		{
			drag_vector = vectornormalize(drag_vector);
			drag_vector = distance * drag_vector;
			moveto = self.origin + drag_vector;
		}

		self.origin = moveto;
	}
}

tombstone_waypoint()
{
	players = get_players();

	foreach (player in players)
	{
		if (player scripts\zm\_zm_reimagined::get_current_spectating_player() == self.player)
		{
			player.tombstone_waypoint_player = self.player;
			player luinotifyevent(&"objective_update_tombstone_powerup", 1, self getentitynumber());
		}
	}

	self.player.tombstone_waypoint_active = true;

	self thread tombstone_waypoint_think();

	self waittill_any("tombstone_grabbed", "tombstone_timedout");

	players = get_players();

	foreach (player in players)
	{
		if (player scripts\zm\_zm_reimagined::get_current_spectating_player() == self.player)
		{
			player.tombstone_waypoint_player = undefined;
			player luinotifyevent(&"objective_update_tombstone_powerup");
		}
	}

	self.player.tombstone_waypoint_active = undefined;
}

tombstone_waypoint_think()
{
	self endon("tombstone_grabbed");
	self endon("tombstone_timedout");

	while (1)
	{
		players = get_players();

		foreach (player in players)
		{
			spectating_player = player scripts\zm\_zm_reimagined::get_current_spectating_player();

			if (spectating_player == self.player)
			{
				if (!isdefined(player.tombstone_waypoint_player) || player.tombstone_waypoint_player != spectating_player)
				{
					player.tombstone_waypoint_player = spectating_player;
					player luinotifyevent(&"objective_update_tombstone_powerup", 1, self getentitynumber());
				}
			}
			else
			{
				if (isdefined(player.tombstone_waypoint_player) && !isdefined(spectating_player.tombstone_waypoint_active))
				{
					player.tombstone_waypoint_player = undefined;
					player luinotifyevent(&"objective_update_tombstone_powerup");
				}
			}
		}

		wait 0.05;
	}
}

tombstone_timeout()
{
	self endon("tombstone_grabbed");
	self endon("tombstone_timedout");

	self thread maps\mp\zombies\_zm_tombstone::playtombstonetimeraudio();

	self.player waittill_any("player_downed", "disconnect");

	self thread tombstone_delete();
}

tombstone_handle_multiple_instances()
{
	self endon("tombstone_grabbed");
	self endon("tombstone_timedout");

	self.player waittill("tombstone_handle_multiple_instances");

	self thread tombstone_delete();
}

tombstone_grab()
{
	self endon("tombstone_timedout");

	while (isDefined(self))
	{
		if (!isDefined(self.player))
		{
			wait 0.05;
			continue;
		}

		if (!is_player_valid(self.player))
		{
			wait 0.05;
			continue;
		}

		dist = distance(self.player.origin, self.origin);

		if (dist < 64)
		{
			playfx(level._effect["powerup_grabbed_solo"], self.origin);
			playfx(level._effect["powerup_grabbed_wave_solo"], self.origin);
			self.player tombstone_give();
			wait 0.1;
			playsoundatposition("zmb_tombstone_grab", self.origin);
			self stoploopsound();
			arrayremovevalue(level.active_powerups, self, 0);
			self.icon unlink();
			self.icon delete();
			self delete();
			self notify("tombstone_grabbed");
			self.player clientnotify("dc0");
			self.player notify("dance_on_my_grave");
		}

		wait 0.05;
	}
}

tombstone_delete()
{
	self notify("tombstone_timedout");
	self.player.tombstone_savedweapon_weapons = undefined;
	arrayremovevalue(level.active_powerups, self, 0);
	self.icon unlink();
	self.icon delete();
	self delete();
}

tombstone_laststand()
{
	self.tombstone_savedweapon_weapons = self getweaponslistprimaries();
	self.tombstone_savedweapon_weaponsammo_clip = [];
	self.tombstone_savedweapon_weaponsammo_clip_dualwield = [];
	self.tombstone_savedweapon_weaponsammo_stock = [];
	self.tombstone_savedweapon_weaponsammo_clip_alt = [];
	self.tombstone_savedweapon_weaponsammo_stock_alt = [];
	self.tombstone_savedweapon_weaponsammo_fuel = [];
	self.tombstone_savedweapon_weaponsheat = [];
	self.tombstone_savedweapon_weaponsoverheat = [];
	self.tombstone_savedweapon_currentweapon = maps\mp\zombies\_zm_weapons::get_nonalternate_weapon(self getcurrentweapon()); // can't switch to alt weapon
	self.tombstone_savedweapon_melee = self get_player_melee_weapon();
	self.tombstone_savedweapon_grenades = self get_player_lethal_grenade();
	self.tombstone_savedweapon_tactical = self get_player_tactical_grenade();
	self.tombstone_savedweapon_mine = self get_player_placeable_mine();
	self.tombstone_savedweapon_equipment = self get_player_equipment();
	self.tombstone_hasriotshield = undefined;
	self.tombstone_hastimebomb = undefined;
	self.tombstone_perks = tombstone_save_perks(self);

	for (i = 0; i < self.tombstone_savedweapon_weapons.size; i++)
	{
		self.tombstone_savedweapon_weaponsammo_clip[i] = self getweaponammoclip(self.tombstone_savedweapon_weapons[i]);
		self.tombstone_savedweapon_weaponsammo_clip_dualwield[i] = self getweaponammoclip(weaponDualWieldWeaponName(self.tombstone_savedweapon_weapons[i]));
		self.tombstone_savedweapon_weaponsammo_stock[i] = self getweaponammostock(self.tombstone_savedweapon_weapons[i]);
		self.tombstone_savedweapon_weaponsammo_clip_alt[i] = self getweaponammoclip(weaponAltWeaponName(self.tombstone_savedweapon_weapons[i]));
		self.tombstone_savedweapon_weaponsammo_stock_alt[i] = self getweaponammostock(weaponAltWeaponName(self.tombstone_savedweapon_weapons[i]));
		self.tombstone_savedweapon_weaponsammo_fuel[i] = self getweaponammofuel(self.tombstone_savedweapon_weapons[i]); // Jet Gun, Paralyzer...
		self.tombstone_savedweapon_weaponsheat[i] = self isweaponoverheating(1, self.tombstone_savedweapon_weapons[i]);
		self.tombstone_savedweapon_weaponsoverheat[i] = self isweaponoverheating(0, self.tombstone_savedweapon_weapons[i]);
	}

	if (isDefined(self.tombstone_savedweapon_grenades))
	{
		self.tombstone_savedweapon_grenades_clip = self getweaponammoclip(self.tombstone_savedweapon_grenades);
	}

	if (isDefined(self.tombstone_savedweapon_tactical))
	{
		self.tombstone_savedweapon_tactical_clip = self getweaponammoclip(self.tombstone_savedweapon_tactical);
	}

	if (isDefined(self.tombstone_savedweapon_mine))
	{
		self.tombstone_savedweapon_mine_clip = self getweaponammoclip(self.tombstone_savedweapon_mine);
	}

	if (isDefined(self.hasriotshield) && self.hasriotshield)
	{
		self.tombstone_hasriotshield = 1;
		self.tombstone_shielddamage = self.shielddamagetaken; // how damaged the shield was
	}

	if (self hasweapon("time_bomb_zm") || self hasweapon("time_bomb_detonator_zm"))
	{
		self.tombstone_hastimebomb = 1;

		if (self hasweapon("time_bomb_detonator_zm"))
		{
			self.tombstone_savedweapon_timebomb_clip = 0;
		}
		else
		{
			self.tombstone_savedweapon_timebomb_clip = 1;
		}
	}
}

tombstone_save_perks(ent)
{
	perk_array = [];
	perks = ent.perks_active;

	if (!isdefined(perks))
	{
		return perk_array;
	}

	foreach (perk in perks)
	{
		if (perk == "specialty_scavenger")
		{
			continue;
		}

		if (perk == "specialty_finalstand")
		{
			continue;
		}

		perk_array[perk_array.size] = perk;
	}

	return perk_array;
}

// Exact weapons and equipment from when the player went down, without perks (used when respawning with Tombstone).
// The Mule Kick extra weapon is left out (it comes back with Mule Kick when the tombstone is picked up).
tombstone_give_loadout(exclude_weapon, keep_saved)
{
	if (!isDefined(self.tombstone_savedweapon_weapons))
	{
		return;
	}

	primary_weapons = self getWeaponsListPrimaries();

	foreach (weapon in primary_weapons)
	{
		self takeWeapon(weapon);
	}

	if (isDefined(self get_player_melee_weapon()))
	{
		self takeWeapon(self get_player_melee_weapon());
	}

	if (isDefined(self get_player_lethal_grenade()))
	{
		self takeWeapon(self get_player_lethal_grenade());
	}

	if (isDefined(self get_player_tactical_grenade()))
	{
		self takeWeapon(self get_player_tactical_grenade());
	}

	if (isDefined(self get_player_placeable_mine()))
	{
		self takeWeapon(self get_player_placeable_mine());
	}

	primary_weapons_given = 0;
	i = 0;

	while (i < self.tombstone_savedweapon_weapons.size)
	{
		if (isdefined(exclude_weapon) && self.tombstone_savedweapon_weapons[i] == exclude_weapon)
		{
			i++;
			continue;
		}

		if (primary_weapons_given >= get_player_weapon_limit(self))
		{
			break;
		}

		primary_weapons_given++;

		self giveweapon(self.tombstone_savedweapon_weapons[i], 0, self maps\mp\zombies\_zm_weapons::get_pack_a_punch_weapon_options(self.tombstone_savedweapon_weapons[i]));

		if (isdefined(self.tombstone_savedweapon_weaponsammo_clip[i]))
		{
			self setweaponammoclip(self.tombstone_savedweapon_weapons[i], self.tombstone_savedweapon_weaponsammo_clip[i]);
		}

		if (isdefined(self.tombstone_savedweapon_weaponsammo_clip_dualwield[i]))
		{
			self setweaponammoclip(weaponDualWieldWeaponName(self.tombstone_savedweapon_weapons[i]), self.tombstone_savedweapon_weaponsammo_clip_dualwield[i]);
		}

		if (isdefined(self.tombstone_savedweapon_weaponsammo_stock[i]))
		{
			self setweaponammostock(self.tombstone_savedweapon_weapons[i], self.tombstone_savedweapon_weaponsammo_stock[i]);
		}

		if (isdefined(self.tombstone_savedweapon_weaponsammo_clip_alt[i]))
		{
			self setweaponammoclip(weaponAltWeaponName(self.tombstone_savedweapon_weapons[i]), self.tombstone_savedweapon_weaponsammo_clip_alt[i]);
		}

		if (isdefined(self.tombstone_savedweapon_weaponsammo_stock_alt[i]))
		{
			self setweaponammostock(weaponAltWeaponName(self.tombstone_savedweapon_weapons[i]), self.tombstone_savedweapon_weaponsammo_stock_alt[i]);
		}

		// weapons with heat/fuel come back the same way
		if (isdefined(self.tombstone_savedweapon_weaponsammo_fuel) && isdefined(self.tombstone_savedweapon_weaponsammo_fuel[i]))
		{
			self setweaponammofuel(self.tombstone_savedweapon_weapons[i], self.tombstone_savedweapon_weaponsammo_fuel[i]);
		}

		if (isdefined(self.tombstone_savedweapon_weaponsheat) && isdefined(self.tombstone_savedweapon_weaponsheat[i]) && isdefined(self.tombstone_savedweapon_weaponsoverheat[i]))
		{
			self setweaponoverheating(self.tombstone_savedweapon_weaponsoverheat[i], self.tombstone_savedweapon_weaponsheat[i], self.tombstone_savedweapon_weapons[i]);
		}

		i++;
	}

	if (isDefined(self.tombstone_savedweapon_melee))
	{
		self giveweapon(self.tombstone_savedweapon_melee);
		self set_player_melee_weapon(self.tombstone_savedweapon_melee);
		self giveweapon("held_" + self.tombstone_savedweapon_melee);
	}

	if (isDefined(self.tombstone_savedweapon_grenades))
	{
		self giveweapon(self.tombstone_savedweapon_grenades);
		self set_player_lethal_grenade(self.tombstone_savedweapon_grenades);

		if (isDefined(self.tombstone_savedweapon_grenades_clip))
		{
			self setweaponammoclip(self.tombstone_savedweapon_grenades, self.tombstone_savedweapon_grenades_clip);
		}
	}

	if (isDefined(self.tombstone_savedweapon_tactical))
	{
		self giveweapon(self.tombstone_savedweapon_tactical);
		self set_player_tactical_grenade(self.tombstone_savedweapon_tactical);

		if (isDefined(self.tombstone_savedweapon_tactical_clip))
		{
			self setweaponammoclip(self.tombstone_savedweapon_tactical, self.tombstone_savedweapon_tactical_clip);
		}
	}

	if (isDefined(self.tombstone_savedweapon_mine))
	{
		self giveweapon(self.tombstone_savedweapon_mine);
		self set_player_placeable_mine(self.tombstone_savedweapon_mine);
		self setactionslot(4, "weapon", self.tombstone_savedweapon_mine);
		self setweaponammoclip(self.tombstone_savedweapon_mine, self.tombstone_savedweapon_mine_clip);
	}

	if (isDefined(self.current_equipment))
	{
		self maps\mp\zombies\_zm_equipment::equipment_take(self.current_equipment);
	}

	if (isDefined(self.tombstone_savedweapon_equipment))
	{
		self.do_not_display_equipment_pickup_hint = 1;
		self maps\mp\zombies\_zm_equipment::equipment_give(self.tombstone_savedweapon_equipment);
		self.do_not_display_equipment_pickup_hint = undefined;
	}

	if (isDefined(self.tombstone_hasriotshield) && self.tombstone_hasriotshield)
	{
		if (isDefined(self.player_shield_reset_health))
		{
			self [[self.player_shield_reset_health]]();
		}

		self shield_restore_damage(self.tombstone_shielddamage);
	}

	if (is_true(self.tombstone_hastimebomb))
	{
		if (self.tombstone_savedweapon_timebomb_clip == 1)
		{
			self giveweapon("time_bomb_zm");
			self setactionslot(2, "weapon", "time_bomb_zm");
		}
		else
		{
			self giveweapon("time_bomb_detonator_zm");
			self setweaponammoclip("time_bomb_detonator_zm", 0);
			self setweaponammostock("time_bomb_detonator_zm", 0);
			self setactionslot(2, "weapon", "time_bomb_detonator_zm");
		}
	}

	if (self.is_drinking)
	{
		if (isdefined(self.pre_temp_weapon))
		{
			self.pre_temp_weapon = self.tombstone_savedweapon_currentweapon;
		}
	}
	else
	{
		switched = 0;
		primaries = self getweaponslistprimaries();

		foreach (weapon in primaries)
		{
			if (isDefined(self.tombstone_savedweapon_currentweapon) && self.tombstone_savedweapon_currentweapon == weapon)
			{
				switched = 1;
				self switchtoweapon(weapon);
			}
		}

		if (!switched)
		{
			if (primaries.size > 0)
			{
				self switchtoweapon(primaries[0]);
			}
			else
			{
				self maps\mp\zombies\_zm_weapons::give_fallback_weapon();
			}
		}
	}

	self thread overheat_hud_refresh();

	if (!is_true(keep_saved))
	{
		self.tombstone_savedweapon_weapons = undefined;
	}
}

is_weapon_available_in_tombstone(weapon, ignore_player)
{
	count = 0;
	upgradedweapon = weapon;

	if (isdefined(level.zombie_weapons[weapon]) && isdefined(level.zombie_weapons[weapon].upgrade_name))
	{
		upgradedweapon = level.zombie_weapons[weapon].upgrade_name;
	}

	players = getplayers();

	if (isdefined(players))
	{
		for (player_index = 0; player_index < players.size; player_index++)
		{
			player = players[player_index];

			if (isdefined(ignore_player) && player == ignore_player)
			{
				continue;
			}

			if (isdefined(player.tombstone_savedweapon_weapons))
			{
				for (i = 0; i < player.tombstone_savedweapon_weapons.size; i++)
				{
					tombstone_weapon = player.tombstone_savedweapon_weapons[i];

					if (isdefined(tombstone_weapon) && (tombstone_weapon == weapon || tombstone_weapon == upgradedweapon))
					{
						count++;
					}
				}
			}
		}
	}

	return count;
}

// ---------------------------------------------------------------------------
// Tombstone rework (solo and coop, independent of other perks)
// - On going down, the tombstone appears immediately (as Reimagined already did).
// - If revived (Quick Revive in solo or a teammate in coop), the player keeps their weapons; the tombstone gives back
//   the perks, the equipment (if missing) and the Mule Kick extra weapon.
// - If they bleed out (solo without Quick Revive, or nobody revived in coop), they respawn a few seconds later with the
//   exact weapons and equipment from when they went down, without perks: in solo near the tombstone, in coop next to the
//   player closest to it. The tombstone stays there to give back the perks.
// ---------------------------------------------------------------------------

// picking up the tombstone: everything as it was when going down (checkpoint) + perks; the Mule Kick weapon comes back with Mule Kick
tombstone_give()
{
	// checkpoint: weapons, ammo, grenades, equipment and shield exactly as they were when going down
	had_saved_weapons = isDefined(self.tombstone_savedweapon_weapons);

	if (had_saved_weapons)
	{
		exclude_weapon = undefined;

		if (isdefined(self.additionalprimaryweapon_data))
		{
			exclude_weapon = self.additionalprimaryweapon_data["name"]; // comes back with Mule Kick, right below
		}

		self tombstone_give_loadout(exclude_weapon, 0);
	}

	if (isDefined(self.tombstone_perks) && self.tombstone_perks.size > 0)
	{
		for (i = 0; i < self.tombstone_perks.size; i++)
		{
			perk = self.tombstone_perks[i];

			if (self hasperk(perk) || self maps\mp\zombies\_zm_perks::has_perk_paused(perk))
			{
				continue;
			}

			// in solo Quick Revive does not come back from the tombstone (it would be a free Quick Revive on every down)
			if (perk == "specialty_quickrevive" && flag("solo_game"))
			{
				continue;
			}

			self maps\mp\zombies\_zm_perks::give_perk(perk);
		}

		self scripts\zm\_zm_reimagined::update_perk_order();
	}

	if (!had_saved_weapons && !isDefined(self get_player_equipment()) && isDefined(self.tombstone_savedweapon_equipment))
	{
		self.do_not_display_equipment_pickup_hint = 1;
		self maps\mp\zombies\_zm_equipment::equipment_give(self.tombstone_savedweapon_equipment);
		self.do_not_display_equipment_pickup_hint = undefined;

		if (is_true(self.tombstone_hasriotshield) && isdefined(level.riotshield_name) && self.tombstone_savedweapon_equipment == level.riotshield_name)
		{
			if (isDefined(self.player_shield_reset_health))
			{
				self [[self.player_shield_reset_health]]();
			}

			self shield_restore_damage(self.tombstone_shielddamage);
		}
	}

	self.tombstone_perks = undefined;
	self.tombstone_savedweapon_weapons = undefined;
	self.tombstone_savedweapon_equipment = undefined;
	self.tombstone_hasriotshield = undefined;
	self.tombstone_shielddamage = undefined;
}

// shield with the same damage as before (no sound or shake)
shield_restore_damage(damage)
{
	if (!isdefined(damage) || damage <= 0 || !is_true(self.hasriotshield))
	{
		return;
	}

	damagemax = level.zombie_vars["riotshield_hit_points"];

	if (!isdefined(damagemax) || damage >= damagemax)
	{
		return;
	}

	self.shielddamagetaken = damage;

	if (isdefined(level.zm_shield_set_health_func))
	{
		self [[level.zm_shield_set_health_func]](damage, damagemax);
	}
}

// called when the player goes down with Tombstone (outside Encounter modes, which have their own respawn)
tombstone_respawn_watch()
{
	self notify("tombstone_respawn_watch");
	self endon("tombstone_respawn_watch");
	self endon("disconnect");
	level endon("end_game");

	result = self waittill_any_return("player_revived", "bled_out");

	if (result == "player_revived")
	{
		// keeps their weapons; the tombstone gives everything back as it was when going down (checkpoint)
		return;
	}

	// espera virar espectador
	timeout = gettime() + 5000;

	while (self.sessionstate != "spectator" && gettime() < timeout)
	{
		wait 0.05;
	}

	wait 3;

	if (is_true(level.intermission) || is_true(level.gameended))
	{
		return;
	}

	spot = self tombstone_respawn_spot();

	if (self.sessionstate == "spectator" && isdefined(self.spectator_respawn))
	{
		// same as the multiplayer modes respawn (zencounter player_wait_and_respawn)
		self.sessionstate = "playing";
		self maps\mp\zombies\_zm::spectator_respawn();

		if (isdefined(spot))
		{
			self setorigin(spot.origin);

			if (isdefined(spot.angles))
			{
				self setplayerangles(spot.angles);
			}
		}
	}

	wait 0.1; // after the respawn starting weapons

	if (self.sessionstate != "playing")
	{
		return;
	}

	exclude_weapon = undefined;

	if (isdefined(self.additionalprimaryweapon_data))
	{
		exclude_weapon = self.additionalprimaryweapon_data["name"];
	}

	self tombstone_give_loadout(exclude_weapon, 1); // the tombstone still gives everything back later
}

// solo: respawn point closest to the tombstone; coop: closest to the player nearest the tombstone
tombstone_respawn_spot()
{
	ref_origin = self.origin;

	if (isdefined(self.tombstone_powerup))
	{
		ref_origin = self.tombstone_powerup.origin;
	}

	closest_player = undefined;
	closest_player_dist = undefined;

	foreach (player in get_players())
	{
		if (player == self || !is_player_valid(player))
		{
			continue;
		}

		dist = distancesquared(player.origin, ref_origin);

		if (!isdefined(closest_player_dist) || dist < closest_player_dist)
		{
			closest_player = player;
			closest_player_dist = dist;
		}
	}

	if (isdefined(closest_player))
	{
		ref_origin = closest_player.origin;
	}

	spawn_points = maps\mp\gametypes_zm\_zm_gametype::get_player_spawns_for_gametype();

	if (!isdefined(spawn_points) || spawn_points.size == 0)
	{
		return undefined;
	}

	closest_group = undefined;
	closest_dist = undefined;

	for (j = 0; j < spawn_points.size; j++)
	{
		if (is_true(spawn_points[j].locked))
		{
			continue;
		}

		dist = distancesquared(ref_origin, spawn_points[j].origin);

		if (!isdefined(closest_dist) || dist < closest_dist)
		{
			closest_group = j;
			closest_dist = dist;
		}
	}

	if (!isdefined(closest_group))
	{
		return undefined;
	}

	return scripts\zm\replaced\_zm::get_valid_spawn_location(self, spawn_points, closest_group, 1);
}

// Jet Gun that came back overheated: the HUD shows the overheat warning again (the game already locks the weapon
// until it cools down, like before going down)
overheat_hud_refresh()
{
	self notify("overheat_hud_refresh");
	self endon("overheat_hud_refresh");
	self endon("disconnect");

	self waittill_any_timeout(1, "weapon_change");
	wait 0.05;

	weapon = self getcurrentweapon();

	if (!isdefined(weapon) || !issubstr(weapon, "jetgun"))
	{
		return;
	}

	if (self isweaponoverheating(0, weapon))
	{
		self luinotifyevent(&"hud_update_overheat", 2, 2, int(self isweaponoverheating(1, weapon)));
	}
}
