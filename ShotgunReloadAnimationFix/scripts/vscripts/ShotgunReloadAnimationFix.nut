/*
	Shotgun Reload Animation Fix by skysky199 (STEAM_1:0:56199937)
*/

::ShotgunReloadAnimationFix <-
{
	Check = function(player, weapon, scope)
	{
		if(!player)
			return;
		if(player.GetActiveWeapon() != weapon)
			return;
		
		local clip = weapon.Clip1();
		if(scope.ShotgunReloadAnimationFix_last < clip)
		{
			local shellsInserted = NetProps.GetPropInt(weapon, "m_shellsInserted");
			if(shellsInserted > 15)
			{
				local reloadNumShells = NetProps.GetPropInt(weapon, "m_reloadNumShells");
				
				NetProps.SetPropInt(weapon, "m_reloadNumShells", reloadNumShells-15);
				NetProps.SetPropInt(weapon, "m_shellsInserted", shellsInserted-15);
				
				local dif = NetProps.GetPropFloat(weapon, "m_reloadStartDuration") - NetProps.GetPropFloat(weapon, "m_reloadInsertDuration");
				NetProps.SetPropFloat(weapon, "m_reloadStartTime", Time() - dif);
			}
		}
		else if(scope.ShotgunReloadAnimationFix_last > clip)
		{
			return;
		}
		
		scope.ShotgunReloadAnimationFix_last = clip;
		
		DoEntFire("!self", "RunScriptCode", "::ShotgunReloadAnimationFix.Check(activator, self, this);", 0.01, player, weapon);
	}
}

::ShotgunReloadAnimationFixEvents <-
{
	OnGameEvent_weapon_reload = function (params)
    {
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		if(!Weapon.ValidateScriptScope())
			return;
		if(Weapon.GetMaxClip1() <= 15)
			return;
		if(!NetProps.HasProp(Weapon, "m_shellsInserted"))
			return;
		
		Weapon.GetScriptScope().ShotgunReloadAnimationFix_last <- Weapon.Clip1();
		
		DoEntFire("!self", "RunScriptCode", "::ShotgunReloadAnimationFix.Check(activator, self, this);", 0.01, Player, Weapon);
    }
}

__CollectEventCallbacks(::ShotgunReloadAnimationFixEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);