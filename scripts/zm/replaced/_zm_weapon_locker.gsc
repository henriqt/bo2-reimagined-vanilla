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
