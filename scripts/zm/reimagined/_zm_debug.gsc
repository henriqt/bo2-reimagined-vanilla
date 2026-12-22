#include common_scripts\utility;
#include maps\mp\_utility;
#include maps\mp\zombies\_zm_utility;

// Reimagined Vanilla test commands (off by default).
// To enable: in the console, before loading the map: set reimagined_debug 1
// Chat usage:    .god   .give ray_gun_zm   .money 50000   (or /god, hidden from other players)
// Console usage: set dbg "give ray_gun_zm"   (applies to the host)
// ".help" shows the list.

debug_init()
{
	setdvar("dbg", "");
	level thread debug_console_watcher();
	level thread debug_chat_watcher();
	level thread debug_player_watcher();
}

debug_enabled()
{
	return getdvarint("reimagined_debug") == 1;
}

debug_console_watcher()
{
	level endon("end_game");

	while (1)
	{
		wait 0.1;
		command = getdvar("dbg");

		if (command == "")
		{
			continue;
		}

		setdvar("dbg", "");
		players = get_players();

		if (!debug_enabled())
		{
			if (players.size > 0)
			{
				players[0] iprintln("^1Test commands are off. Use: set reimagined_debug 1");
			}

			continue;
		}

		if (players.size > 0)
		{
			players[0] thread debug_command(command);
		}
	}
}

debug_chat_watcher()
{
	level endon("end_game");

	while (1)
	{
		level waittill("say", message, player, hidden);

		if (!debug_enabled() || !isdefined(player) || !isdefined(message) || message == "")
		{
			continue;
		}

		if (getsubstr(message, 0, 1) == ".")
		{
			message = getsubstr(message, 1);
		}
		else if (getsubstr(message, 0, 1) == "/")
		{
			message = getsubstr(message, 1);
		}
		else if (!is_true(hidden))
		{
			continue;
		}

		player thread debug_command(message);
	}
}

debug_print(text)
{
	self iprintln("^3[test]^7 " + text);
}

debug_command(command_str)
{
	self endon("disconnect");

	args = strtok(command_str, " ");

	if (args.size == 0)
	{
		return;
	}

	command = tolower(args[0]);
	arg1 = undefined;
	arg2 = undefined;

	if (args.size > 1)
	{
		arg1 = tolower(args[1]);
	}

	if (args.size > 2)
	{
		arg2 = tolower(args[2]);
	}

	switch (command)
	{
		case "help":
		case "ajuda":
			self thread debug_help();
			break;

		case "god":
			self debug_god();
			break;

		case "notarget":
			self debug_notarget();
			break;

		case "noclip":
		case "ufo":
			self debug_noclip();
			break;

		case "fly":
			self debug_fly_toggle();
			break;

		case "hud":
			self debug_hud();
			break;

		case "eeportal":
			self debug_ee_portal(arg1);
			break;

		case "song":
			self debug_song();
			break;

		case "sqside":
			self debug_sq_side(arg1);
			break;

		case "navcard":
			self debug_navcard(arg1);
			break;

		case "navicon":
			self debug_navicon();
			break;

		case "bank":
			self debug_bank();
			break;

		case "tp":
			self debug_teleport_crosshair();
			break;

		case "pos":
			self debug_pos();
			break;

		case "tarp":
			self debug_tarp(args);
			break;

		// teleport in front of a perk machine (or pap)
		case "goto":
			self debug_goto_perk(arg1);
			break;

		case "box":
			self thread debug_box(arg1);
			break;

		case "money":
		case "points":
			self debug_money(arg1);
			break;

		case "infmoney":
			self debug_infmoney();
			break;

		case "give":
			self debug_give(arg1);
			break;

		// each map's wonder weapons
		case "ww":
			self debug_wonder(arg1);
			break;

		case "tactical":
			self debug_tactical(arg1);
			break;

		case "pap":
			self debug_pap();
			break;

		case "ammo":
			self debug_ammo();
			break;

		case "infammo":
			self debug_infammo();
			break;

		case "perk":
			self debug_perk(arg1);
			break;

		case "perks":
			self debug_all_perks();
			break;

		case "powerup":
			self debug_powerup(arg1);
			break;

		case "round":
			self debug_round(arg1);
			break;

		case "nextround":
			self debug_round(undefined);
			break;

		case "killall":
			debug_kill_all_zombies();
			self debug_print("Zombies killed");
			break;

		case "zombies":
			self debug_zombies(arg1);
			break;

		case "power":
			self thread debug_power();
			break;

		case "pieces":
			self thread debug_pieces(arg1);
			break;

		case "down":
			self debug_down();
			break;

		case "revive":
			self debug_revive();
			break;

		default:
			self debug_print("Unknown command: " + command + " (use help)");
			break;
	}
}

debug_help()
{
	self endon("disconnect");

	lines = [];
	lines[lines.size] = "god / notarget / noclip (enables console /noclip) / fly (mod flying) / tp / pos / hud (hides the HUD)";
	lines[lines.size] = "tarp (closest tarp position) / tarp <forward> <right> <up> [yaw] (moves it, right = toward the back)";
	lines[lines.size] = "box (lists box locations) / box <location> (moves the box and you there, e.g. box cabin)";
	lines[lines.size] = "money <amount> / infmoney / give <weapon> / pap / ammo / infammo";
	lines[lines.size] = "ww (lists wonder weapons) / ww <name>, e.g. ww jetgun, ww acidgat, ww fire_pap";
	lines[lines.size] = "tactical (lists this map's tacticals) / tactical <name>, e.g. tactical monkey, tactical tomahawk";
	lines[lines.size] = "perk <jug|speed|dtap|revive|stamin|phd|deadshot|mule|tomb|who|cherry|vulture> / perks";
	lines[lines.size] = "goto <perk|pap> (goes to the machine, e.g. goto jug, goto pap)";
	lines[lines.size] = "powerup <full_ammo|insta_kill|double_points|nuke|carpenter|fire_sale|minigun|free_perk|...>";
	lines[lines.size] = "round <n> / nextround / killall / zombies <on|off> / power / down / revive";
	lines[lines.size] = "pieces (all parts) / pieces <buildable> (e.g. pieces shield) / pieces list (buildables of this map)";
	lines[lines.size] = "eeportal <0|1|2> (Origins: Crazy Place portal of the main easter egg, 0 off, 1 closed, 2 open with the beam)";
	lines[lines.size] = "song (plays or stops this map's easter egg song)";
	lines[lines.size] = "sqside <rich|maxis|none> (TranZit, Die Rise, Buried: saves the last easter egg side completed on this map)";
	lines[lines.size] = "navcard <on|off> (TranZit, Die Rise, Buried: saves the navcard of this map as inserted or not)";
	lines[lines.size] = "navicon (TranZit, Die Rise, Buried: shows the distance and alpha of the NAV table icon; again to stop)";
	lines[lines.size] = "bank (TranZit, Die Rise, Buried: online saving, bank balance and stored weapon)";

	foreach (line in lines)
	{
		self debug_print(line);
		wait 0.5;
	}
}

debug_god()
{
	if (is_true(self.debug_god))
	{
		self.debug_god = 0;

		if (!is_true(self.debug_barriers_off))
		{
			self disableinvulnerability();
		}

		self debug_print("God: ^1off");
		return;
	}

	self.debug_god = 1;
	// no game invulnerability (it blocked the PhD explosion); damage is zeroed in player_damage_override
	self debug_print("God: ^2on");
}

// saves the navcard of this map as inserted or not (map list lightning)
debug_navcard(state)
{
	if (level.script != "zm_transit" && level.script != "zm_highrise" && level.script != "zm_buried")
	{
		self debug_print("Only on TranZit, Die Rise and Buried");
		return;
	}

	value = undefined;

	if (isdefined(state) && state == "on")
	{
		value = 1;
	}
	else if (isdefined(state) && state == "off")
	{
		value = 0;
	}

	if (!isdefined(value))
	{
		self debug_print("Use: navcard <on|off>");
		return;
	}

	stat_name = "navcard_applied_" + level.script;
	self maps\mp\zombies\_zm_stats::set_global_stat(stat_name, value);
	self debug_print(stat_name + " = " + value + " (saved when the match ends)");
}

// saves the last easter egg side completed on this map (map list color, side lock, Buried ending)
debug_sq_side(side)
{
	if (level.script != "zm_transit" && level.script != "zm_highrise" && level.script != "zm_buried")
	{
		self debug_print("Only on TranZit, Die Rise and Buried");
		return;
	}

	value = undefined;

	if (isdefined(side) && side == "rich")
	{
		value = 1;
	}
	else if (isdefined(side) && side == "maxis")
	{
		value = 2;
	}
	else if (isdefined(side) && side == "none")
	{
		value = 0;
	}

	if (!isdefined(value))
	{
		self debug_print("Use: sqside <rich|maxis|none>");
		return;
	}

	stat_name = "sq_" + getsubstr(level.script, 3) + "_last_completed";
	self maps\mp\zombies\_zm_stats::set_global_stat(stat_name, value);
	self debug_print(stat_name + " = " + value + " (saved when the match ends)");
}

// plays the song given by the main easter egg right away, to check its sound
debug_song()
{
	if (isdefined(level.debug_song_ent))
	{
		level.debug_song_ent stopsounds();
		wait 0.05;
		level.debug_song_ent delete();
		self debug_print("Song: ^1off");
		return;
	}

	song = scripts\zm\reimagined\_zm_sq::sq_get_song_for_map();

	if (song == "")
	{
		self debug_print("This map has no easter egg song");
		return;
	}

	level.debug_song_ent = spawn("script_origin", (0, 0, 0));
	level.debug_song_ent playsound(song);
	self debug_print("Song: ^2" + song);
}

// Origins: shows the Crazy Place portal of the main easter egg (screenshots); defined in the map script
debug_ee_portal(arg)
{
	if (!isdefined(level.debug_ee_portal_func))
	{
		self debug_print("eeportal only works on Origins");
		return;
	}

	state = 2;

	if (isdefined(arg))
	{
		state = int(arg);
	}

	if (state < 0 || state > 2)
	{
		self debug_print("Use: eeportal <0|1|2> (0 off, 1 closed, 2 open with the beam)");
		return;
	}

	[[level.debug_ee_portal_func]](state);
	self debug_print("EE portal: " + state);
}

// shows the distance to the NAV table icon and its alpha, twice per second
debug_navicon()
{
	if (is_true(self.debug_navicon))
	{
		self.debug_navicon = 0;
		self notify("debug_navicon_stop");
		self debug_print("NAV icon: ^1off");
		return;
	}

	// same position as the icon: the navcard struct, 16 units up
	key = getstruct("sq_common_key", "targetname");

	if (!isdefined(key))
	{
		self debug_print("This map has no NAV table icon");
		return;
	}

	self.debug_navicon = 1;
	self thread debug_navicon_think(key.origin + (0, 0, 16));
}

// the bank and weapon locker only save between matches in an online session (vanilla)
debug_bank()
{
	online = sessionmodeisonlinegame();
	self debug_print("Online (saves between matches): " + online);

	if (isdefined(self.account_value))
	{
		self debug_print("Bank: " + int(self.account_value * 1000));
	}

	if (!isdefined(level.weapon_locker_map))
	{
		return;
	}

	weapon = "none";

	if (online)
	{
		if (self maps\mp\zombies\_zm_stats::has_stored_weapondata(level.weapon_locker_map))
		{
			weapondata = self maps\mp\zombies\_zm_stats::get_stored_weapondata(level.weapon_locker_map);
			weapon = weapondata["name"];
		}
	}
	else if (isdefined(self.stored_weapon_data))
	{
		weapon = self.stored_weapon_data["name"];
	}

	self debug_print("Weapon locker: " + weapon);
}

debug_navicon_think(pos)
{
	self endon("disconnect");
	self endon("debug_navicon_stop");

	while (1)
	{
		alpha = 0;

		if (isdefined(self.sq_common_indicator))
		{
			alpha = self.sq_common_indicator.alpha;
		}

		self debug_print("NAV icon: dist " + int(distance(self.origin, pos)) + " alpha " + alpha);
		wait 0.5;
	}
}

// hides the whole HUD (screenshots), the same flag vanilla uses in cutscenes
debug_hud()
{
	if (is_true(self.debug_hud_hidden))
	{
		self.debug_hud_hidden = 0;
		self setclientuivisibilityflag("hud_visible", 1);
		self debug_print("HUD: ^2on");
		return;
	}

	self.debug_hud_hidden = 1;
	self debug_print("HUD: ^1off (use hud again to show it)");
	self setclientuivisibilityflag("hud_visible", 0);
}

debug_notarget()
{
	if (is_true(self.debug_notarget))
	{
		self.debug_notarget = 0;
		self.ignoreme = 0;
		self debug_print("Notarget: ^1off");
		return;
	}

	self.debug_notarget = 1;
	self thread debug_notarget_keep();
	self debug_print("Notarget: ^2on (zombies ignore you)");
}

debug_notarget_keep()
{
	self endon("disconnect");

	while (is_true(self.debug_notarget))
	{
		self.ignoreme = 1;
		wait 0.25;
	}
}

// ---------------------------------------------------------------------------
// noclip / flying without barriers
// Real noclip is an engine feature and only works from the console (/noclip with sv_cheats 1).
// While it (or .fly) is on, the mod disables the barriers that kill.
// ---------------------------------------------------------------------------

debug_player_watcher()
{
	foreach (player in get_players())
	{
		player thread debug_free_move_watcher();
	}

	while (1)
	{
		level waittill("connected", player);
		player thread debug_free_move_watcher();
	}
}

debug_free_move_watcher()
{
	self notify("debug_free_move_watcher");
	self endon("debug_free_move_watcher");
	self endon("disconnect");

	while (1)
	{
		wait 0.1;

		free_move = debug_enabled() && (is_true(self isinmovemode("ufo", "noclip")) || is_true(self.debug_flying));

		if (free_move && !is_true(self.debug_barriers_off))
		{
			self debug_barriers_off();
		}
		else if (!free_move && is_true(self.debug_barriers_off))
		{
			// left noclip outside the playable area (closed zone, inside a wall, barrier):
			// barriers only come back once the player is back inside the map
			if (self debug_outside_playable_area())
			{
				if (!is_true(self.debug_outside_warned))
				{
					self.debug_outside_warned = 1;
					self debug_print("You are outside the playable area: barriers stay ^1off ^7until you get back in");
				}
			}
			else
			{
				self.debug_outside_warned = 0;
				self debug_barriers_on();
			}
		}

		if (is_true(self.debug_barriers_off))
		{
			self.insta_killed = 1;
		}
	}
}

// same check as the game's "outside playable area" monitor
debug_outside_playable_area()
{
	if (self maps\mp\zombies\_zm::in_life_brush())
	{
		return 0;
	}

	if (self maps\mp\zombies\_zm::in_kill_brush() || !self maps\mp\zombies\_zm::in_enabled_playable_area())
	{
		return 1;
	}

	return self debug_in_death_trigger();
}

// instant death barriers (Die Rise/Buried: "instant_death"; Tranzit: "transit_falling_death") and damage triggers
debug_in_death_trigger()
{
	triggers = getentarray("trigger_hurt", "classname");

	if (isdefined(level.insta_kill_triggers))
	{
		triggers = arraycombine(triggers, level.insta_kill_triggers, 0, 0);
	}

	transit_trigger = getent("transit_falling_death", "targetname");

	if (isdefined(transit_trigger))
	{
		triggers[triggers.size] = transit_trigger;
	}

	foreach (trigger in triggers)
	{
		if (isdefined(trigger) && self istouching(trigger))
		{
			return 1;
		}
	}

	return 0;
}

// no killing barriers: "outside playable area" monitor, instant death barriers (falls, lava,
// holes: they ignore players already "insta_killed") and map damage (invulnerable)
debug_barriers_off()
{
	self.debug_barriers_off = 1;
	self notify("stop_player_out_of_playable_area_monitor");
	self.insta_killed = 1;
	self debug_print("Map barriers: ^1off ^7(noclip/fly)");
}

debug_barriers_on()
{
	self.debug_barriers_off = 0;
	self.insta_killed = 0;

	if (!is_true(self.debug_god))
	{
		self disableinvulnerability();
	}

	// if they stop outside the map, the game kills them as usual
	self thread maps\mp\zombies\_zm::player_out_of_playable_area_monitor();
	self debug_print("Map barriers: ^2on");
}

debug_noclip()
{
	setdvar("sv_cheats", 1);
	self debug_print("Open the console and type ^3/noclip ^7(again to turn it off). Barriers turn off automatically.");
	self debug_print("If noclip doesn't work, use ^3.fly^7 (mod flying).");
}

debug_fly_toggle()
{
	if (is_true(self.debug_flying))
	{
		self notify("debug_fly_stop");
		return;
	}

	self thread debug_fly();
}

// mod flying: does not attach the player to anything, just repositions them every frame (passes through walls)
debug_fly()
{
	self endon("disconnect");
	self endon("debug_fly_stop");

	self.debug_flying = 1;
	self debug_barriers_off();
	self thread debug_fly_cleanup();
	self debug_print("Fly: ^2on ^7(sprint = fast, jump = up, crouch = down)");

	position = self.origin;

	while (1)
	{
		move = self getnormalizedmovement();
		angles = self getplayerangles();
		speed = 15;

		if (self sprintbuttonpressed())
		{
			speed = 50;
		}

		direction = vectorscale(anglestoforward(angles), move[0]) + vectorscale(anglestoright(angles), move[1]);

		if (self jumpbuttonpressed())
		{
			direction = direction + (0, 0, 1);
		}

		if (self stancebuttonpressed())
		{
			direction = direction - (0, 0, 1);
		}

		position = position + vectorscale(direction, speed);
		self setorigin(position);
		self setvelocity((0, 0, 0));
		wait 0.05;
	}
}

debug_fly_cleanup()
{
	self waittill_any("debug_fly_stop", "disconnect", "death", "player_downed");

	if (isdefined(self))
	{
		self.debug_flying = 0;
		self notify("debug_fly_stop");
		self debug_print("Fly: ^1off");
	}
}

debug_teleport_crosshair()
{
	eye = self geteye();
	forward = anglestoforward(self getplayerangles());
	trace = bullettrace(eye, eye + vectorscale(forward, 20000), 0, self);
	position = trace["position"] - vectorscale(forward, 24);
	self setorigin(position);
	self debug_print("Teleported to " + position);
}

// move the Mystery Box to a location and teleport the player in front of it
debug_box(name)
{
	self endon("disconnect");

	if (!isdefined(level.chests) || level.chests.size == 0)
	{
		self debug_print("No Mystery Box in this mode");
		return;
	}

	if (!isdefined(name))
	{
		names = "";

		foreach (chest in level.chests)
		{
			names += chest.script_noteworthy + " ";
		}

		self debug_print("Locations: " + names);
		return;
	}

	index = -1;

	for (i = 0; i < level.chests.size; i++)
	{
		if (level.chests[i].script_noteworthy == name || level.chests[i].script_noteworthy == name + "_chest")
		{
			index = i;
			break;
		}
	}

	if (index < 0)
	{
		self debug_print("Location not found: " + name + " (use box to list)");
		return;
	}

	chest = level.chests[index];

	if (flag("moving_chest_now") || is_true(level.chests[level.chest_index]._box_open) || is_true(level.zombie_vars["zombie_powerup_fire_sale_on"]))
	{
		self debug_print("Wait for the box to close / finish moving");
		return;
	}

	if (index != level.chest_index)
	{
		level.chests[level.chest_index] maps\mp\zombies\_zm_magicbox::hide_chest(0);
		level.chest_index = index;
		chest thread maps\mp\zombies\_zm_magicbox::show_chest();
	}

	// box front = -anglesToRight
	self setorigin(chest.zbarrier.origin + vectorscale(anglestoright(chest.zbarrier.angles), -80) + (0, 0, 8));
	self setplayerangles(vectortoangles(chest.zbarrier.origin - self.origin));
	self debug_print("Box at " + chest.script_noteworthy + " " + chest.zbarrier.origin);
}

debug_pos()
{
	text = "Position: " + self.origin + "  Angles: " + self getplayerangles();
	self debug_print(text);
}

// moves the closest script tarp in its own axes: tarp <forward> <right> <up> [yaw]
debug_tarp(args)
{
	tarp = undefined;
	best = 400;

	foreach (ent in getentarray())
	{
		if (!isdefined(ent.model) || (ent.model != "p6_zm_buildable_bench_tarp" && ent.model != "p6_zm_bu_buildable_bench_tarp"))
		{
			continue;
		}

		dist = distance(self.origin, ent.origin);

		if (dist < best)
		{
			tarp = ent;
			best = dist;
		}
	}

	if (!isdefined(tarp))
	{
		self debug_print("No tarp within 400 units");
		return;
	}

	if (args.size >= 4)
	{
		move = vectorscale(anglestoforward(tarp.angles), float(args[1]));
		move += vectorscale(anglestoright(tarp.angles), float(args[2]));
		move += (0, 0, float(args[3]));
		tarp.origin += move;

		if (args.size >= 5)
		{
			tarp.angles += (0, float(args[4]), 0);
		}
	}

	self debug_print("Tarp: " + tarp.origin + "  Angles: " + tarp.angles);
}

debug_money(amount_str)
{
	amount = 100000;

	if (isdefined(amount_str))
	{
		amount = int(amount_str);
	}

	if (amount <= 0)
	{
		self debug_print("Use: money <amount>");
		return;
	}

	self maps\mp\zombies\_zm_score::add_to_player_score(amount);
	self debug_print("+" + amount + " points");
}

debug_infmoney()
{
	if (is_true(self.debug_infmoney))
	{
		self.debug_infmoney = 0;
		self debug_print("Infinite money: ^1off");
		return;
	}

	self.debug_infmoney = 1;
	self thread debug_infmoney_keep();
	self debug_print("Infinite money: ^2on");
}

debug_infmoney_keep()
{
	self endon("disconnect");

	while (is_true(self.debug_infmoney))
	{
		if (self.score < 500000)
		{
			self maps\mp\zombies\_zm_score::add_to_player_score(500000 - self.score);
		}

		wait 0.5;
	}
}

debug_give(weapon)
{
	if (!isdefined(weapon))
	{
		self debug_print("Use: give <weapon>  (e.g. give ray_gun_zm, give raygun_mark2_upgraded_zm)");
		return;
	}

	is_upgrade = 0;

	// accepts a weapon with attachment (e.g. hamr_upgraded_zm+acog): looks up the name without the attachment
	name = strtok(weapon, "+")[0];

	if (isdefined(level.zombie_weapons_upgraded) && isdefined(level.zombie_weapons_upgraded[name]))
	{
		is_upgrade = 1;
	}
	else if (!isdefined(level.zombie_weapons) || !isdefined(level.zombie_weapons[name]))
	{
		self debug_print("Weapon doesn't exist on this map: " + name);
		return;
	}

	if (name != weapon)
	{
		if (!is_upgrade)
		{
			self debug_print("Attachments only on Pack-a-Punched weapons: " + name);
			return;
		}

		att = getsubstr(weapon, name.size + 1);
		base = level.zombie_weapons_upgraded[name];
		valid = isdefined(level.zombie_weapons[base].default_attachment) && level.zombie_weapons[base].default_attachment == att;
		options = "";

		if (isdefined(level.zombie_weapons[base].default_attachment))
		{
			options = level.zombie_weapons[base].default_attachment;
		}

		if (isdefined(level.zombie_weapons[base].addon_attachments))
		{
			foreach (addon in level.zombie_weapons[base].addon_attachments)
			{
				if (addon == att)
				{
					valid = 1;
				}

				options = options + " " + addon;
			}
		}

		if (!valid)
		{
			self debug_print("Attachment " + att + " doesn't exist for " + name + ". Options: " + options);
			return;
		}
	}

	// upgraded weapons come with the default Pack-a-Punch attachment, like the machine
	if (is_upgrade && !issubstr(weapon, "+"))
	{
		base = level.zombie_weapons_upgraded[weapon];

		if (isdefined(base) && isdefined(level.zombie_weapons[base]) && isdefined(level.zombie_weapons[base].default_attachment))
		{
			weapon = weapon + "+" + level.zombie_weapons[base].default_attachment;
		}
	}

	if (is_equipment(weapon))
	{
		self maps\mp\zombies\_zm_equipment::equipment_give(weapon);
		self debug_print("Equipment: " + weapon);
		return;
	}

	self maps\mp\zombies\_zm_weapons::weapon_give(weapon, is_upgrade, 0);
	self debug_print("Weapon: " + weapon);
}

// the map's tactical grenades (Monkey Bomb, EMP, Time Bomb, G-Strike, Tomahawk)
debug_tactical(name)
{
	if (!isdefined(name))
	{
		names = "";

		foreach (weapon in debug_tactical_list())
		{
			if (isdefined(level.zombie_weapons[weapon]))
			{
				names += weapon + " ";
			}
		}

		if (names == "")
		{
			names = "none";
		}

		self debug_print("Tacticals: " + names);
		self debug_print("Short names: monkey emp timebomb gstrike tomahawk tomahawk_pap");
		return;
	}

	weapon = name;

	switch (name)
	{
		case "monkey":
			weapon = "cymbal_monkey_zm";
			break;

		case "emp":
			weapon = "emp_grenade_zm";
			break;

		case "timebomb":
			weapon = "time_bomb_zm";
			break;

		case "gstrike":
		case "beacon":
			weapon = "beacon_zm";
			break;

		case "tomahawk":
			weapon = "bouncing_tomahawk_zm";
			break;

		case "tomahawk_pap":
		case "redeemer":
			weapon = "upgraded_tomahawk_zm";
			break;
	}

	// the Tomahawk is not registered as a tactical grenade, so the check uses this list and the map's weapons
	if (!isinarray(debug_tactical_list(), weapon) || !isdefined(level.zombie_weapons[weapon]))
	{
		self debug_print("Tactical doesn't exist on this map: " + name + " (use: tactical)");
		return;
	}

	if (weapon == "bouncing_tomahawk_zm" || weapon == "upgraded_tomahawk_zm")
	{
		self debug_tomahawk(weapon);
	}
	else
	{
		self maps\mp\zombies\_zm_weapons::weapon_give(weapon, 0, 0);
	}

	self debug_print("Tactical: " + weapon);
}

debug_tactical_list()
{
	return array("cymbal_monkey_zm", "emp_grenade_zm", "time_bomb_zm", "beacon_zm", "bouncing_tomahawk_zm", "upgraded_tomahawk_zm");
}

// same steps as the vanilla Tomahawk pick up (MOTD)
debug_tomahawk(weapon)
{
	old_tactical = self get_player_tactical_grenade();

	if (isdefined(old_tactical) && old_tactical != "")
	{
		self takeweapon(old_tactical);
	}

	self takeweapon("bouncing_tomahawk_zm");
	self takeweapon("upgraded_tomahawk_zm");
	self.current_tomahawk_weapon = weapon;
	self giveweapon(weapon);
	self set_player_tactical_grenade(weapon);
	self notify("tomahawk_picked_up");
	self setclientfieldtoplayer("tomahawk_in_use", 1);
	self setclientfieldtoplayer("upgraded_tomahawk_in_use", weapon == "upgraded_tomahawk_zm");
}

// each map's special wonder weapons
debug_wonder(name)
{
	if (!isdefined(name))
	{
		self debug_print("Tranzit: jetgun / Die Rise: slipgun, slipgun_pap / Buried: paralyzer, paralyzer_pap");
		self debug_print("MOTD: blundergat, blundergat_pap, acidgat, vitriolic");
		self debug_print("Origins: fire, ice, wind, lightning (add _pap for upgraded, e.g. fire_pap)");
		return;
	}

	weapon = undefined;
	staff = 0;

	switch (name)
	{
		case "jetgun":
			weapon = "jetgun_zm";
			break;

		case "slipgun":
		case "sliquifier":
			weapon = "slipgun_zm";
			break;

		case "slipgun_pap":
		case "sliquifier_pap":
			weapon = "slipgun_upgraded_zm";
			break;

		case "paralyzer":
		case "slowgun":
			weapon = "slowgun_zm";
			break;

		case "paralyzer_pap":
		case "slowgun_pap":
			weapon = "slowgun_upgraded_zm";
			break;

		case "blundergat":
			weapon = "blundergat_zm";
			break;

		case "blundergat_pap":
			weapon = "blundergat_upgraded_zm";
			break;

		case "acidgat":
			weapon = "blundersplat_zm";
			break;

		case "vitriolic":
		case "acidgat_pap":
			weapon = "blundersplat_upgraded_zm";
			break;

		case "fire":
			weapon = "staff_fire_zm";
			staff = 1;
			break;

		case "fire_pap":
			weapon = "staff_fire_upgraded_zm";
			staff = 1;
			break;

		case "ice":
		case "water":
			weapon = "staff_water_zm";
			staff = 1;
			break;

		case "ice_pap":
		case "water_pap":
			weapon = "staff_water_upgraded_zm";
			staff = 1;
			break;

		case "wind":
		case "air":
			weapon = "staff_air_zm";
			staff = 1;
			break;

		case "wind_pap":
		case "air_pap":
			weapon = "staff_air_upgraded_zm";
			staff = 1;
			break;

		case "lightning":
			weapon = "staff_lightning_zm";
			staff = 1;
			break;

		case "lightning_pap":
			weapon = "staff_lightning_upgraded_zm";
			staff = 1;
			break;
	}

	if (!isdefined(weapon))
	{
		self debug_print("Unknown wonder weapon: " + name + " (use ww to see the list)");
		return;
	}

	included = isdefined(level.zombie_include_weapons) && isdefined(level.zombie_include_weapons[weapon]);
	included = included || (isdefined(level.zombie_weapons) && isdefined(level.zombie_weapons[weapon]));
	included = included || (isdefined(level.zombie_weapons_upgraded) && isdefined(level.zombie_weapons_upgraded[weapon]));

	if (!included)
	{
		self debug_print("Doesn't exist on this map: " + weapon);
		return;
	}

	if (self hasweapon(weapon))
	{
		self debug_print("You already have: " + weapon);
		return;
	}

	registered = (isdefined(level.zombie_weapons) && isdefined(level.zombie_weapons[weapon])) || (isdefined(level.zombie_weapons_upgraded) && isdefined(level.zombie_weapons_upgraded[weapon]));

	if (registered && !staff)
	{
		self maps\mp\zombies\_zm_weapons::weapon_give(weapon, issubstr(weapon, "upgraded"), 0);
	}
	else
	{
		// weapon outside the buy list (staffs): give it directly, replacing the weapon in hand if at the limit
		current = self maps\mp\zombies\_zm_weapons::switch_from_alt_weapon(self getcurrentweapon());

		if (self getweaponslistprimaries().size >= get_player_weapon_limit(self) && isdefined(current) && current != "none" && !is_melee_weapon(current) && !is_placeable_mine(current) && !is_equipment(current))
		{
			self takeweapon(current);
		}

		self giveweapon(weapon);
		self givestartammo(weapon);
		self switchtoweapon(weapon);
	}

	if (staff && isdefined(level.debug_give_staff_func))
	{
		self [[level.debug_give_staff_func]](weapon);
	}

	self debug_print("Wonder weapon: " + weapon);
}

debug_pap()
{
	weapon = self getcurrentweapon();

	if (!isdefined(weapon) || weapon == "none" || !maps\mp\zombies\_zm_weapons::can_upgrade_weapon(weapon))
	{
		self debug_print("This weapon has no Pack-a-Punch");
		return;
	}

	upgraded = maps\mp\zombies\_zm_weapons::get_upgrade_weapon(weapon);

	if (!isdefined(upgraded) || upgraded == weapon)
	{
		self debug_print("This weapon has no Pack-a-Punch");
		return;
	}

	self takeweapon(weapon);
	self maps\mp\zombies\_zm_weapons::weapon_give(upgraded, 1, 0);
	self debug_print("Pack-a-Punch: " + upgraded);
}

debug_ammo()
{
	foreach (weapon in self getweaponslist())
	{
		self givemaxammo(weapon);
		self setweaponammoclip(weapon, weaponclipsize(weapon));
	}

	self debug_print("Ammo refilled");
}

debug_infammo()
{
	if (is_true(self.debug_infammo))
	{
		self.debug_infammo = 0;
		self debug_print("Infinite ammo: ^1off");
		return;
	}

	self.debug_infammo = 1;
	self thread debug_infammo_keep();
	self debug_print("Infinite ammo: ^2on");
}

debug_infammo_keep()
{
	self endon("disconnect");

	while (is_true(self.debug_infammo))
	{
		weapon = self getcurrentweapon();

		if (isdefined(weapon) && weapon != "none")
		{
			self setweaponammoclip(weapon, weaponclipsize(weapon));
			self givemaxammo(weapon);
		}

		wait 0.1;
	}
}

// go to a perk machine of this map/mode (goto jug, goto pap); with no name it lists the machines
debug_goto_perk(name)
{
	triggers = getentarray("zombie_vending", "targetname");
	pap = getentarray("specialty_weapupgrade", "script_noteworthy");

	foreach (trig in pap)
	{
		if (!isinarray(triggers, trig))
		{
			triggers[triggers.size] = trig;
		}
	}

	if (!isdefined(name))
	{
		list = "";

		foreach (trig in triggers)
		{
			if (isdefined(trig.script_noteworthy))
			{
				list += trig.script_noteworthy + " ";
			}
		}

		self debug_print("Machines: " + list);
		return;
	}

	perk = "specialty_weapupgrade";

	if (name != "pap")
	{
		perk = debug_perk_name(name);
	}

	if (!isdefined(perk))
	{
		self debug_print("Unknown perk: " + name);
		return;
	}

	foreach (trig in triggers)
	{
		if (isdefined(trig.script_noteworthy) && trig.script_noteworthy == perk)
		{
			machine = trig;

			if (isdefined(trig.machine))
			{
				machine = trig.machine;
			}

			// find a free side of the machine (front first)
			dirs = [];
			dirs[0] = anglestoforward(machine.angles);
			dirs[1] = vectorscale(anglestoright(machine.angles), -1);
			dirs[2] = anglestoright(machine.angles);
			dirs[3] = vectorscale(anglestoforward(machine.angles), -1);
			position = machine.origin + vectorscale(dirs[0], 64);

			foreach (dir in dirs)
			{
				cand = machine.origin + vectorscale(dir, 64);

				if (bullettracepassed(machine.origin + (0, 0, 48), cand + (0, 0, 48), 0, machine))
				{
					position = cand;
					break;
				}
			}

			position = playerphysicstrace(position + (0, 0, 32), position - (0, 0, 64));
			self setorigin(position);
			self setplayerangles(vectortoangles(machine.origin - position));
			self debug_print(name + ": " + machine.origin);
			return;
		}
	}

	self debug_print("No " + name + " on this map/mode");
}

debug_perk_name(name)
{
	switch (name)
	{
		case "jug":
		case "juggernog":
			return "specialty_armorvest";

		case "speed":
		case "speedcola":
			return "specialty_fastreload";

		case "dtap":
		case "doubletap":
			return "specialty_rof";

		case "revive":
		case "quick":
			return "specialty_quickrevive";

		case "stamin":
		case "staminup":
			return "specialty_longersprint";

		case "phd":
			return "specialty_flakjacket";

		case "deadshot":
			return "specialty_deadshot";

		case "mule":
			return "specialty_additionalprimaryweapon";

		case "tomb":
		case "tombstone":
			return "specialty_scavenger";

		case "who":
		case "whoswho":
			return "specialty_finalstand";

		case "cherry":
			return "specialty_grenadepulldeath";

		case "vulture":
			return "specialty_nomotionsensor";
	}

	return name;
}

debug_map_perks()
{
	perks = [];
	vending_triggers = getentarray("zombie_vending", "targetname");

	foreach (trigger in vending_triggers)
	{
		if (isdefined(trigger.script_noteworthy) && !isinarray(perks, trigger.script_noteworthy))
		{
			perks[perks.size] = trigger.script_noteworthy;
		}
	}

	// perks that only come from Der Wunderfizz (Origins: Double Tap, Deadshot, PhD, Electric Cherry...)
	if (isdefined(level._random_perk_machine_perk_list))
	{
		foreach (perk in level._random_perk_machine_perk_list)
		{
			if (isdefined(perk) && !isinarray(perks, perk))
			{
				perks[perks.size] = perk;
			}
		}
	}

	return perks;
}

debug_perk(name)
{
	if (!isdefined(name))
	{
		self debug_print("Use: perk <name>  (help shows the names)");
		return;
	}

	perk = debug_perk_name(name);

	if (!isinarray(debug_map_perks(), perk))
	{
		self debug_print("This perk doesn't exist on this map: " + perk);
		return;
	}

	// a paused perk (machine without power) is still owned
	if (self hasperk(perk) || self maps\mp\zombies\_zm_perks::has_perk_paused(perk))
	{
		self debug_print("You already have " + perk);
		return;
	}

	self maps\mp\zombies\_zm_perks::give_perk(perk, 0);
	self debug_print("Perk: " + perk);
}

debug_all_perks()
{
	foreach (perk in debug_map_perks())
	{
		if (!self hasperk(perk) && !self maps\mp\zombies\_zm_perks::has_perk_paused(perk))
		{
			self maps\mp\zombies\_zm_perks::give_perk(perk, 0);
			wait 0.1;
		}
	}

	self debug_print("All perks on the map (ignores the limit)");
}

debug_powerup(name)
{
	if (!isdefined(name) || !isdefined(level.zombie_powerups) || !isdefined(level.zombie_powerups[name]))
	{
		text = "";

		if (isdefined(level.zombie_powerups))
		{
			foreach (key, value in level.zombie_powerups)
			{
				text = text + key + " ";
			}
		}

		self debug_print("Use: powerup <name>. On this map: " + text);
		return;
	}

	origin = self.origin + vectorscale(anglestoforward((0, self.angles[1], 0)), 80);
	level thread maps\mp\zombies\_zm_powerups::specific_powerup_drop(name, origin);
	self debug_print("Powerup: " + name);
}

debug_kill_all_zombies()
{
	zombies = get_round_enemy_array();

	foreach (zombie in zombies)
	{
		if (isdefined(zombie) && isalive(zombie))
		{
			zombie dodamage(zombie.health + 666, zombie.origin);
		}
	}
}

// round <n>: ends the current round and the next one starts at round n (no n: just skips to the next)
debug_round(round_str)
{
	if (isdefined(round_str))
	{
		target = int(round_str);

		if (target < 1)
		{
			self debug_print("Use: round <number>");
			return;
		}

		level.round_number = target - 1;
	}

	level.zombie_total = 0;
	debug_kill_all_zombies();
	self debug_print("Going to the next round (" + (level.round_number + 1) + ")");
}

debug_zombies(state)
{
	if (isdefined(state) && state == "on")
	{
		flag_set("spawn_zombies");
		self debug_print("Zombies: ^2spawning");
		return;
	}

	if (isdefined(state) && state == "off")
	{
		flag_clear("spawn_zombies");
		debug_kill_all_zombies();
		self debug_print("Zombies: ^1stopped");
		return;
	}

	self debug_print("Use: zombies <on|off>");
}

// turn on the power: use the map's switch when it exists, otherwise notify the machines directly
debug_power()
{
	switch_trigger = getent("use_elec_switch", "targetname");

	if (isdefined(switch_trigger))
	{
		switch_trigger notify("trigger", self);
	}

	wait 0.5;

	if (!flag("power_on"))
	{
		flag_set("power_on");
		level notify("power_on");
	}

	notifies = array("sleight_on", "revive_on", "juggernog_on", "doubletap_on", "marathon_on", "deadshot_on", "tombstone_on", "additionalprimaryweapon_on", "chugabud_on", "Pack_A_Punch_on");

	foreach (notify_name in notifies)
	{
		level notify(notify_name);
	}

	if (isdefined(level._custom_perks))
	{
		foreach (perk, value in level._custom_perks)
		{
			level notify(perk + "_power_on");
		}
	}

	// MOTD: shock every shock box (perks, gondola, laundry...) and the afterlife door shock boxes,
	// the same way vanilla powers them from script
	if (level.script == "zm_prison")
	{
		shockboxes = arraycombine(getentarray("afterlife_interact", "targetname"), getentarray("afterlife_door_shock_box", "script_noteworthy"), 0, 0);

		foreach (shockbox in shockboxes)
		{
			if (shockbox.model != "p6_zm_al_shock_box_off")
			{
				continue;
			}

			if (shockbox.targetname == "afterlife_interact" && !isdefined(shockbox.script_string))
			{
				continue;
			}

			shockbox notify("damage", 1, level);
			wait 0.05;
		}
	}

	// Origins: capture every generator (defined in the map script, this file runs on every map)
	if (isdefined(level.debug_power_map))
	{
		[[level.debug_power_map]]();
	}

	self debug_print("Power on");
}

// pick up the parts of every buildable, or of one (debug_buildable_name alias or internal name)
debug_pieces(name)
{
	self endon("disconnect");

	if (isdefined(name) && name == "list")
	{
		self debug_pieces_list();
		return;
	}

	target = undefined;

	if (isdefined(name))
	{
		target = debug_buildable_name(name);
	}

	taken = 0;
	unavailable = 0;
	personal = 0;

	// Tranzit, Die Rise and Buried (story mode): shared parts
	if (isdefined(level.shared_buildables) && isdefined(level.buildable_stubs))
	{
		foreach (stub in level.buildable_stubs)
		{
			if (!isdefined(stub.buildablezone) || !isdefined(stub.buildablezone.pieces))
			{
				continue;
			}

			if (isdefined(target) && (!isdefined(stub.equipname) || stub.equipname != target))
			{
				continue;
			}

			foreach (piece in stub.buildablezone.pieces)
			{
				if (is_true(piece.built) || is_true(piece.in_shared_inventory))
				{
					continue;
				}

				if (!isdefined(piece scripts\zm\replaced\_zm_buildables_shared::shared_piece_get_clientfield()))
				{
					continue;
				}

				if (!isdefined(piece.unitrigger))
				{
					unavailable++;
					continue;
				}

				self maps\mp\zombies\_zm_buildables::player_take_piece(piece);
				taken++;
				wait 0.05;
			}
		}
	}

	// MOTD and Origins: craftable parts (only shared parts, a personal part would drop the one already held)
	// _zm_craftables is not loaded on the other maps, so its function comes from the map script
	if (isdefined(level.a_uts_craftables) && isdefined(level.debug_take_craftable_piece))
	{
		foreach (uts_craftable in level.a_uts_craftables)
		{
			if (!isdefined(uts_craftable.craftablestub) || !isdefined(uts_craftable.craftablespawn) || !isdefined(uts_craftable.craftablespawn.a_piecespawns))
			{
				continue;
			}

			if (isdefined(target) && uts_craftable.craftablestub.name != target)
			{
				continue;
			}

			foreach (piecespawn in uts_craftable.craftablespawn.a_piecespawns)
			{
				if (is_true(piecespawn.crafted) || is_true(piecespawn.in_shared_inventory))
				{
					continue;
				}

				if (!is_true(piecespawn.piecestub.is_shared))
				{
					personal++;
					continue;
				}

				if (!isdefined(piecespawn.unitrigger))
				{
					unavailable++;
					continue;
				}

				self [[level.debug_take_craftable_piece]](piecespawn);
				taken++;
				wait 0.05;
			}
		}
	}

	text = taken + " parts picked up";

	if (unavailable > 0)
	{
		text += ", " + unavailable + " not spawned yet";
	}

	if (personal > 0)
	{
		text += ", " + personal + " personal parts skipped";
	}

	if (taken == 0 && isdefined(name))
	{
		text += " (use: pieces list)";
	}

	self debug_print(text);
}

// short names for the pieces command
debug_buildable_name(name)
{
	switch (name)
	{
		case "shield":
			if (level.script == "zm_prison")
			{
				return "alcatraz_shield_zm";
			}

			if (level.script == "zm_tomb")
			{
				return "tomb_shield_zm";
			}

			return "riotshield_zm";

		case "trap":
			return "electric_trap";

		case "jetgun":
			return "jetgun_zm";

		case "trample":
		case "springpad":
			return "springpad_zm";

		case "sliquifier":
		case "slipgun":
			return "slipgun_zm";

		case "resonator":
		case "subwoofer":
			return "subwoofer_zm";

		case "chopper":
		case "headchopper":
			return "headchopper_zm";

		case "nav":
			return "sq_common";

		case "acid":
		case "acidgat":
			return "packasplat";

		case "fuel":
			return "refuelable_plane";

		case "drone":
			return "equip_dieseldrone_zm";

		case "fire":
		case "air":
		case "lightning":
		case "water":
			return "elemental_staff_" + name;

		case "wind":
			return "elemental_staff_air";

		case "ice":
			return "elemental_staff_water";
	}

	return name;
}

debug_pieces_list()
{
	names = [];

	if (isdefined(level.shared_buildables) && isdefined(level.buildable_stubs))
	{
		foreach (stub in level.buildable_stubs)
		{
			if (!isdefined(stub.equipname) || !isdefined(stub.buildablezone) || !isdefined(stub.buildablezone.pieces))
			{
				continue;
			}

			foreach (piece in stub.buildablezone.pieces)
			{
				if (isdefined(piece scripts\zm\replaced\_zm_buildables_shared::shared_piece_get_clientfield()))
				{
					if (!isinarray(names, stub.equipname))
					{
						names[names.size] = stub.equipname;
					}

					break;
				}
			}
		}
	}

	if (isdefined(level.a_uts_craftables))
	{
		foreach (uts_craftable in level.a_uts_craftables)
		{
			if (!isdefined(uts_craftable.craftablestub) || !isdefined(uts_craftable.craftablespawn) || !isdefined(uts_craftable.craftablespawn.a_piecespawns) || uts_craftable.craftablespawn.a_piecespawns.size == 0)
			{
				continue;
			}

			if (!isinarray(names, uts_craftable.craftablestub.name))
			{
				names[names.size] = uts_craftable.craftablestub.name;
			}
		}
	}

	if (names.size == 0)
	{
		self debug_print("No buildable parts on this map/mode");
		return;
	}

	text = "";

	foreach (name in names)
	{
		if (text != "")
		{
			text += ", ";
		}

		text += name;
	}

	self debug_print("Buildables: " + text);
	self debug_print("Short names: shield trap jetgun trample sliquifier resonator chopper nav acid fuel drone fire air lightning water");
}

debug_down()
{
	if (self maps\mp\zombies\_zm_laststand::player_is_in_laststand())
	{
		return;
	}

	if (is_true(self.debug_flying))
	{
		self notify("debug_fly_stop");
		wait 0.05;
	}

	if (is_true(self.debug_barriers_off))
	{
		self debug_barriers_on();
	}

	if (is_true(self.debug_god))
	{
		self debug_god();
	}

	self disableinvulnerability();
	self dodamage(self.health + 1000, self.origin);
}

debug_revive()
{
	if (!self maps\mp\zombies\_zm_laststand::player_is_in_laststand())
	{
		self debug_print("You are not downed");
		return;
	}

	self maps\mp\zombies\_zm_laststand::auto_revive(self);
	self debug_print("Revived");
}
