#include maps\mp\zombies\_zm_weap_emp_bomb;
#include common_scripts\utility;
#include maps\mp\_utility;
#include maps\mp\zombies\_zm_utility;

// vanilla, without setempjammed: the jam hid the crosshair for the whole EMP time (90 s) and looked like a bug
player_emp_on()
{
	self.empgrenaded = 1;
	self shellshock("frag_grenade_mp", 2);
}

player_emp_off()
{
	if (isdefined(self))
	{
		self stopshellshock();
		self.empgrenaded = undefined;
	}
}
