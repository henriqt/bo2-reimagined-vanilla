#include maps\mp\zombies\_zm_weap_blundersplat;
#include common_scripts\utility;
#include maps\mp\_utility;
#include maps\mp\zombies\_zm_utility;
#include maps\mp\zombies\_zm_net;
#include maps\mp\zombies\_zm_weapons;
#include maps\mp\zombies\_zm_spawner;
#include maps\mp\animscripts\zm_shared;

// vanilla, but Deadshot reduces the random spread of darts that have no target,
// by the same multiplier the game uses for the spread of the other weapons
_titus_locate_target(is_not_upgraded)
{
	if (!isdefined(is_not_upgraded))
	{
		is_not_upgraded = 1;
	}

	fire_angles = self getplayerangles();
	fire_origin = self getplayercamerapos();
	a_targets = arraycombine(getaiarray("axis"), getvehiclearray("axis"), 0, 0);
	a_targets = get_array_of_closest(self.origin, a_targets, undefined, undefined, 1500);

	if (is_not_upgraded)
	{
		n_fuse_timer = randomfloatrange(1.0, 2.5);
	}
	else
	{
		n_fuse_timer = randomfloatrange(3.0, 4.0);
	}

	foreach (target in a_targets)
	{
		if (within_fov(fire_origin, fire_angles, target.origin, cos(30)))
		{
			if (isai(target))
			{
				if (!isdefined(target.titusmarked))
				{
					a_tags = [];
					a_tags[0] = "j_hip_le";
					a_tags[1] = "j_hip_ri";
					a_tags[2] = "j_spine4";
					a_tags[3] = "j_elbow_le";
					a_tags[4] = "j_elbow_ri";
					a_tags[5] = "j_clavicle_le";
					a_tags[6] = "j_clavicle_ri";
					str_tag = a_tags[randomint(a_tags.size)];
					b_trace_pass = bullettracepassed(fire_origin, target gettagorigin(str_tag), 1, self, target);

					if (b_trace_pass)
					{
						target thread _titus_marked();
						e_dart = magicbullet("blundersplat_bullet_zm", fire_origin, target gettagorigin(str_tag), self);
						e_dart thread _titus_reset_grenade_fuse(n_fuse_timer, is_not_upgraded);
						return;
					}
				}
			}
		}
	}

	n_spread = 80;

	if (self hasperk("specialty_deadshot"))
	{
		n_multiplier = getdvarfloat("perk_weapSpreadMultiplier");

		if (n_multiplier > 0 && n_multiplier < 1)
		{
			n_spread = int(n_spread * n_multiplier);
		}
	}

	vec = anglestoforward(fire_angles);
	trace_end = fire_origin + vec * 20000;
	trace = bullettrace(fire_origin, trace_end, 1, self);
	offsetpos = trace["position"] + _titus_get_spread(n_spread);
	e_dart = magicbullet("blundersplat_bullet_zm", fire_origin, offsetpos, self);
	e_dart thread _titus_reset_grenade_fuse(n_fuse_timer);
}

_titus_target_animate_and_die(n_fuse_timer, inflictor)
{
	self endon("death");
	self endon("titus_target_timeout");
	self thread _titus_target_timeout(n_fuse_timer);
	self thread _titus_check_for_target_death(inflictor);
	self thread _blundersplat_target_acid_stun_anim();
	wait(n_fuse_timer);
	self notify("killed_by_a_blundersplat", inflictor);
	self dodamage(self.health + 1000, self.origin, inflictor);
}