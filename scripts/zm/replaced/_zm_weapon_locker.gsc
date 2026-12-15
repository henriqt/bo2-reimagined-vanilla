#include maps\mp\zombies\_zm_weapon_locker;
#include common_scripts\utility;
#include maps\mp\_utility;
#include maps\mp\zombies\_zm_utility;
#include maps\mp\zombies\_zm_magicbox;
#include maps\mp\zombies\_zm_weapons;
#include maps\mp\zombies\_zm_stats;
#include maps\mp\zombies\_zm_unitrigger;
#include maps\mp\zombies\_zm_audio;

triggerweaponslockerisvalidweaponpromptupdate(player, weaponname)
{
	retrievingweapon = player wl_has_stored_weapondata();

	if (!retrievingweapon)
	{
		weaponname = player get_nonalternate_weapon(weaponname);

		if (!triggerweaponslockerisvalidweapon(weaponname))
		{
			self sethintstring(&"ZOMBIE_WEAPON_LOCKER_DENY");
		}
		else
		{
			self sethintstring(&"ZOMBIE_WEAPON_LOCKER_STORE");
		}
	}
	else
	{
		weapondata = player wl_get_stored_weapondata();

		if (isdefined(level.remap_weapon_locker_weapons))
		{
			weapondata = remap_weapon(weapondata, level.remap_weapon_locker_weapons);
		}

		weapontogive = weapondata["name"];
		primaries = player getweaponslistprimaries();
		maxweapons = get_player_weapon_limit(player);
		weaponname = player get_nonalternate_weapon(weaponname);

		if (isdefined(primaries) && primaries.size >= maxweapons || weapontogive == weaponname)
		{
			if (!triggerweaponslockerisvalidweapon(weaponname))
			{
				self sethintstring(&"ZOMBIE_WEAPON_LOCKER_DENY");
				return;
			}
		}

		self sethintstring(&"ZOMBIE_WEAPON_LOCKER_GRAB");
	}
}

wl_set_stored_weapondata(weapondata)
{
	name = weapondata["name"];
	dw_name = weaponDualWieldWeaponName(name);
	alt_name = weaponAltWeaponName(name);

	clip_missing = weaponClipSize(name) - weapondata["clip"];

	if (clip_missing > weapondata["stock"])
	{
		clip_missing = weapondata["stock"];
	}

	weapondata["clip"] += clip_missing;
	weapondata["stock"] -= clip_missing;

	if (dw_name != "none")
	{
		clip_dualwield_missing = weaponClipSize(dw_name) - weapondata["lh_clip"];

		if (clip_dualwield_missing > weapondata["stock"])
		{
			clip_dualwield_missing = weapondata["stock"];
		}

		weapondata["lh_clip"] += clip_dualwield_missing;
		weapondata["stock"] -= clip_dualwield_missing;
	}

	if (alt_name != "none")
	{
		clip_alt_missing = weaponClipSize(alt_name) - weapondata["alt_clip"];

		if (clip_alt_missing > weapondata["alt_stock"])
		{
			clip_alt_missing = weapondata["alt_stock"];
		}

		weapondata["alt_clip"] += clip_alt_missing;
		weapondata["alt_stock"] -= clip_alt_missing;
	}

	if (level.weapon_locker_online)
	{
		self set_stored_weapondata(weapondata, level.weapon_locker_map);
	}
	else
	{
		self.stored_weapon_data = weapondata;
	}
}