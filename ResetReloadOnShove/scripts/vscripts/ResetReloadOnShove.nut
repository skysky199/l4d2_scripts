/*
	Reset Reload On Shove by skysky199 (STEAM_1:0:56199937)
*/

::ResetReloadOnShove <-
{
	CheckShove = function(Weapon, IsShotgun)
	{
		local Player = Weapon.GetOwnerEntity();
		if(!Player)
			return;
		if(Player.GetActiveWeapon() != Weapon)
			return;
		
		if(NetProps.GetPropInt(Weapon, "m_bInReload") > 0)
		{
			if(Player.GetButtonMask() & 2048) //IN_ATTACK2
			{
				local NextSecondaryAttack = NetProps.GetPropFloat(Weapon, "m_flNextSecondaryAttack");
				local NextTime = NextSecondaryAttack - Time();
				
				if(NextTime > 0.005)//Avoid floating-point errors
				{
					NetProps.SetPropInt(Weapon, "m_bInReload", 0);
					NetProps.SetPropFloat(Weapon, "m_flNextPrimaryAttack", NextSecondaryAttack + 0.2);
					
					if(IsShotgun)
					{
						NetProps.SetPropInt(Weapon, "m_reloadState", 0);
						NetProps.SetPropInt(Weapon, "m_reloadAnimState", 0);
					}
					else
					{
						local ViewModel = NetProps.GetPropEntity(Player, "m_hViewModel");
						if(ViewModel)
							NetProps.SetPropInt(ViewModel, "m_nLayer", 0);
					}
					
					DoEntFire("!self", "RunScriptCode", "::ResetReloadOnShove.ContinueReloading(self);", NextTime, null, Weapon);
					return;
				}
			}
			
			if(IsShotgun)
				DoEntFire("!self", "RunScriptCode", "::ResetReloadOnShove.CheckShove(self, true)", 0.01, null, Weapon);
			else
				DoEntFire("!self", "RunScriptCode", "::ResetReloadOnShove.CheckShove(self, false)", 0.01, null, Weapon);
		}
	}
	
	ContinueReloading = function(Weapon)
	{
		local Player = Weapon.GetOwnerEntity();
		if(!Player)
			return;
		if(Player.GetActiveWeapon() != Weapon)
			return;
		
		local NextTime = NetProps.GetPropFloat(Weapon, "m_flNextSecondaryAttack") - Time();
		if(NextTime > 0.005)//Avoid floating-point errors
		{
			DoEntFire("!self", "RunScriptCode", "::ResetReloadOnShove.ContinueReloading(self);", NextTime, null, Weapon);
		}
		else
		{
			if(Player.GetButtonMask() & 2048)//IN_ATTACK2
			{
				NetProps.SetPropInt(Weapon, "m_releasedAltFireButton", 1);
			}
			
			NetProps.SetPropFloat(Weapon, "m_flNextPrimaryAttack", 0.0);
			Weapon.Reload();
		}
	}
}

::ResetReloadOnShoveEvents <-
{
	OnGameEvent_weapon_reload = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		
		if(NetProps.HasProp(Weapon, "m_reloadState"))
			DoEntFire("!self", "RunScriptCode", "::ResetReloadOnShove.CheckShove(self, true)", 0.01, null, Weapon);
		else
			DoEntFire("!self", "RunScriptCode", "::ResetReloadOnShove.CheckShove(self, false)", 0.01, null, Weapon);
	}
}

__CollectEventCallbacks(::ResetReloadOnShoveEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);