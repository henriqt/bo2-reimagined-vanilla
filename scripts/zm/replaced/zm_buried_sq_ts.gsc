#include maps\mp\zm_buried_sq_ts;

// the held version of the knife (held_bowie_knife_zm) also counts on the signs
ts_is_bowie_knife(str_weapon)
{
	if (str_weapon == "knife_ballistic_bowie_zm" || str_weapon == "knife_ballistic_bowie_upgraded_zm" || issubstr(str_weapon, "bowie_knife_zm"))
	{
		return true;
	}

	return false;
}

// the held versions of the Galvaknuckles (held_tazer_knuckles_zm and _offhand) also count on the signs
ts_is_galvaknuckles(str_weapon)
{
	if (issubstr(str_weapon, "tazer_knuckles"))
	{
		return true;
	}

	return false;
}