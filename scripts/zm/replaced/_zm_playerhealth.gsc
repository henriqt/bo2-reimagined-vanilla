#include maps\mp\_utility;
#include common_scripts\utility;
#include maps\mp\zombies\_zm_utility;

// vanilla health regen (2.4 s / 5 s delay, instant regen, low health = 20%)

playerhealthregen()
{
	self notify("playerHealthRegen");
	self endon("playerHealthRegen");
	self endon("death");
	self endon("disconnect");

	if (!isdefined(self.flag))
	{
		self.flag = [];
		self.flags_lock = [];
	}

	if (!isdefined(self.flag["player_has_red_flashing_overlay"]))
	{
		self player_flag_init("player_has_red_flashing_overlay");
		self player_flag_init("player_is_invulnerable");
	}

	self player_flag_clear("player_has_red_flashing_overlay");
	self player_flag_clear("player_is_invulnerable");
	self thread maps\mp\zombies\_zm_playerhealth::healthoverlay();
	oldratio = 1;
	health_add = 0;
	regenrate = 0.1;
	veryhurt = 0;
	playerjustgotredflashing = 0;
	invultime = 0;
	hurttime = 0;
	newhealth = 0;
	lastinvulratio = 1;
	self thread maps\mp\zombies\_zm_playerhealth::playerhurtcheck();

	if (!isdefined(self.veryhurt))
	{
		self.veryhurt = 0;
	}

	self.bolthit = 0;

	if (getdvar("scr_playerInvulTimeScale") == "")
	{
		setdvar("scr_playerInvulTimeScale", 1.0);
	}

	playerinvultimescale = getdvarfloat("scr_playerInvulTimeScale");

	for (;;)
	{
		wait 0.05;
		waittillframeend;

		// kept from Reimagined: players turned into zombies (Turned/Grief) don't regen here
		if (is_true(self.is_zombie))
		{
			continue;
		}

		regularregendelay = level.playerhealth_regularregendelay;
		longregendelay = level.longregentime;

		if (self.health == self.maxhealth)
		{
			if (self player_flag("player_has_red_flashing_overlay"))
			{
				player_flag_clear("player_has_red_flashing_overlay");
			}

			lastinvulratio = 1;
			playerjustgotredflashing = 0;
			veryhurt = 0;
			continue;
		}

		if (self.health <= 0)
		{
			return;
		}

		wasveryhurt = veryhurt;
		health_ratio = self.health / self.maxhealth;

		if (health_ratio <= level.healthoverlaycutoff)
		{
			veryhurt = 1;

			if (!wasveryhurt)
			{
				hurttime = gettime();
				self startfadingblur(3.6, 2); // vanilla blur
				self player_flag_set("player_has_red_flashing_overlay");
				playerjustgotredflashing = 1;
			}
		}

		if (self.hurtagain)
		{
			hurttime = gettime();
			self.hurtagain = 0;
		}

		if (health_ratio >= oldratio)
		{
			if (gettime() - hurttime < regularregendelay)
			{
				continue;
			}

			if (veryhurt)
			{
				self.veryhurt = 1;
				newhealth = health_ratio;

				if (gettime() > hurttime + longregendelay)
				{
					newhealth = newhealth + regenrate;
				}
			}
			else
			{
				newhealth = 1;
				self.veryhurt = 0;
			}

			if (newhealth > 1.0)
			{
				newhealth = 1.0;
			}

			if (newhealth <= 0)
			{
				return;
			}

			self setnormalhealth(newhealth);
			oldratio = self.health / self.maxhealth;
			continue;
		}

		invulworthyhealthdrop = lastinvulratio - health_ratio > level.worthydamageratio;

		if (self.health <= 1)
		{
			self setnormalhealth(2 / self.maxhealth);
			invulworthyhealthdrop = 1;
		}

		oldratio = self.health / self.maxhealth;
		self notify("hit_again"); // kept from Reimagined (used by Grief)
		level notify("hit_again");
		health_add = 0;
		hurttime = gettime();
		self startfadingblur(3, 0.8); // vanilla blur

		if (!invulworthyhealthdrop || playerinvultimescale <= 0.0)
		{
			continue;
		}

		if (self player_flag("player_is_invulnerable"))
		{
			continue;
		}

		self player_flag_set("player_is_invulnerable");
		level notify("player_becoming_invulnerable");

		if (playerjustgotredflashing)
		{
			invultime = level.invultime_onshield;
			playerjustgotredflashing = 0;
		}
		else if (veryhurt)
		{
			invultime = level.invultime_postshield;
		}
		else
		{
			invultime = level.invultime_preshield;
		}

		invultime = invultime * playerinvultimescale;
		lastinvulratio = self.health / self.maxhealth;
		self thread maps\mp\zombies\_zm_playerhealth::playerinvul(invultime);
	}
}
