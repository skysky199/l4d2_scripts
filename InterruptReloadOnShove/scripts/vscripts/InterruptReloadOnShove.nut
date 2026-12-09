/*
	Interrupt Reload On Shove by skysky199 (STEAM_1:0:56199937)
*/

::InterruptReloadOnShove <-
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
					NetProps.SetPropFloat(Weapon, "m_flNextPrimaryAttack", NextSecondaryAttack);
					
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
					
					return;
				}
			}
			
			if(IsShotgun)
				DoEntFire("!self", "RunScriptCode", "DirectorScript.InterruptReloadOnShove.CheckShove(self, true)", 0.01, null, Weapon);
			else
				DoEntFire("!self", "RunScriptCode", "DirectorScript.InterruptReloadOnShove.CheckShove(self, false)", 0.01, null, Weapon);
		}
	}
}

::InterruptReloadOnShoveEvents <-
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
			DoEntFire("!self", "RunScriptCode", "DirectorScript.InterruptReloadOnShove.CheckShove(self, true)", 0.01, null, Weapon);
		else
			DoEntFire("!self", "RunScriptCode", "DirectorScript.InterruptReloadOnShove.CheckShove(self, false)", 0.01, null, Weapon);
	}
}

__CollectEventCallbacks(::InterruptReloadOnShoveEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);