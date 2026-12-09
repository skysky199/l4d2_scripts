/*
	Event Lib - OnReloadFinished by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnReloadFinished" in ::EventLib)
	return;

IncludeScript("TimerLib/TimerLib");

::EventLib.OnReloadFinished <- 
{
	Scanner = {}
	
	_CheckReload = function(Weapon)
	{
		if(NetProps.GetPropInt(Weapon, "m_bInReload") > 0)
		{
			return true;
		}
		else if(Weapon.Clip1() == Weapon.GetMaxClip1())
		{
			local Owner = Weapon.GetOwnerEntity();
			if(Owner)
			{
				if(Weapon == Owner.GetActiveWeapon())
				{
					local ID = Owner.GetPlayerUserId();
					foreach(func in this.Scanner)
						func(Owner, ID, Weapon, false);
				}
			}
		}
		
		return false;
	}
	
	_CheckReload_Shotgun = function(Weapon)
	{
		if(NetProps.GetPropInt(Weapon, "m_reloadState") > 0)
		{
			local scope = Weapon.GetScriptScope();
			local clip = Weapon.Clip1();
			if(scope.OnReloadFinished_Clip1 < clip)
			{
				scope.OnReloadFinished_Clip1 = clip;
				
				local Owner = Weapon.GetOwnerEntity();
				if(Owner)
				{
					if(Weapon == Owner.GetActiveWeapon())
					{
						local ID = Owner.GetPlayerUserId();
						foreach(func in this.Scanner)
							func(Owner, ID, Weapon, true);
					}
				}
			}
			
			return true;
		}
		
		return false;
	}
	
	GameEvents =
	{
		OnGameEvent_weapon_reload = function (params)
		{
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			
			local Weapon = Player.GetActiveWeapon();
			if(!Weapon)
				return;
			if(NetProps.HasProp(Weapon, "m_reloadState")) //CBaseShotgun
			{
				if(Weapon.ValidateScriptScope())
				{
					Weapon.GetScriptScope().OnReloadFinished_Clip1 <- Weapon.Clip1();
					::TimerLib.AddTimerByName("OnReloadFinished_Check" + params.userid.tostring(), 0.001, 
						this._CheckReload_Shotgun, Weapon, TIMER_REPEAT);
				}
			}
			else
			{
				::TimerLib.AddTimerByName("OnReloadFinished_Check" + params.userid.tostring(), 0.001, 
					this._CheckReload, Weapon, TIMER_REPEAT);
			}
		}
	}
}

::EventLib.OnReloadFinished._CheckReload = ::EventLib.OnReloadFinished._CheckReload.bindenv(::EventLib.OnReloadFinished);
::EventLib.OnReloadFinished._CheckReload_Shotgun = ::EventLib.OnReloadFinished._CheckReload_Shotgun.bindenv(::EventLib.OnReloadFinished);
::EventLib.OnReloadFinished.GameEvents.OnGameEvent_weapon_reload = ::EventLib.OnReloadFinished.GameEvents.OnGameEvent_weapon_reload.bindenv(::EventLib.OnReloadFinished);

__CollectEventCallbacks(::EventLib.OnReloadFinished.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);