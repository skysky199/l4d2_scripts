/*
	No Grenade Throwing by skysky199 (STEAM_1:0:56199937)
*/

/*
::NoGrenadeThrowing <-
{
	
}
*/

::NoGrenadeThrowingEvents <-
{
	OnGameEvent_weapon_fire = function (params)
	{
		local weaponid = params.weaponid;
		//    molotov           pipebomb        green juice
		if(weaponid == 13 || weaponid == 14 || weaponid == 25)
		{
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			
			local Weapon = Player.GetActiveWeapon();
			if(!Weapon)
				return;
			
			//NetProps.SetPropFloat(Weapon, "m_flNextPrimaryAttack", 999999.9); //No need for grenades.
			NetProps.SetPropEntity(Player, "m_hActiveWeapon", null);
			Player.SwitchToItem(Weapon.GetClassname());
		}
	}
}

__CollectEventCallbacks(::NoGrenadeThrowingEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);