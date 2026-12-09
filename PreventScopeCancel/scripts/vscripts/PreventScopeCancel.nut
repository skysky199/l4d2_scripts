/*
	Prevent Scope Cancel by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnPlayerRunCmd");

::PreventScopeCancel <-
{
	Settings = 
	{
		Targets = 31
		Unscope = 3
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("PreventScopeCancel/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Targets = 31"
				"Unscope = 3"
			]
			HelperLib.SaveTable("PreventScopeCancel/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in PreventScopeCancel.Settings)
				{
					PreventScopeCancel.Settings[name] = val;
				}
			}
		}
		
		PreventScopeCancel.Settings.Targets = PreventScopeCancel.Settings.Targets.tointeger();
		
		if(!(PreventScopeCancel.Settings.Targets & 1))
			delete PreventScopeCancel.DefaultFOV.weapon_rifle_sg552;
		if(!(PreventScopeCancel.Settings.Targets & 2))
			delete PreventScopeCancel.DefaultFOV.weapon_hunting_rifle;
		if(!(PreventScopeCancel.Settings.Targets & 4))
			delete PreventScopeCancel.DefaultFOV.weapon_sniper_military;
		if(!(PreventScopeCancel.Settings.Targets & 8))
			delete PreventScopeCancel.DefaultFOV.weapon_sniper_scout;
		if(!(PreventScopeCancel.Settings.Targets & 16))
			delete PreventScopeCancel.DefaultFOV.weapon_sniper_awp;
		
		PreventScopeCancel.Settings.Unscope = PreventScopeCancel.Settings.Unscope.tointeger();
		
		delete LoadSettings;
	}
	
	DefaultFOV = 
	{
		weapon_rifle_sg552 = 55
		weapon_hunting_rifle = 30
		weapon_sniper_military = 30
		weapon_sniper_scout = 40
		weapon_sniper_awp = 40
	}
	
	ZoomData = {}
}

::PreventScopeCancelEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		PreventScopeCancel.LoadSettings();
		
		TimerLib.AddTimerByName("PreventScopeCancel", 0.01, function()
		{
			local player, weapon, zooming;
			foreach(userid, data in clone(this.ZoomData))
			{
				player = GetPlayerFromUserID(userid);
				if(!player)
				{
					delete this.ZoomData[userid];
					continue;
				}
				
				zooming = data.IsZooming;
				
				if(this.Settings.Unscope & 4)
				{
					if(zooming)
					{
						if(!(NetProps.GetPropInt(player, "m_fFlags") & FL_ONGROUND))
						{
							zooming = false;
							data.IsZooming = false;
							data.ActiveWeapon = null;
							data.FOV = 0;
						}
					}
				}
				
				if(zooming)
				{
					weapon = player.GetActiveWeapon();
					if(!weapon || weapon != data.ActiveWeapon)
					{
						zooming = false;
						data.IsZooming = false;
						data.ActiveWeapon = null;
						data.FOV = 0;
					}
				}
				
				if(zooming)
				{
					if(NetProps.GetPropEntity(player, "m_hZoomOwner") == null)
					{
						NetProps.SetPropEntity(player, "m_hZoomOwner", player);
						NetProps.SetPropFloat(player, "m_flFOVTime", Time());
						NetProps.SetPropFloat(player, "m_flFOVRate", 0.3);
						NetProps.SetPropInt(player, "m_iFOV", data.FOV);
					}
				}
				else
				{
					if(NetProps.GetPropEntity(player, "m_hZoomOwner") != null)
					{
						NetProps.SetPropEntity(player, "m_hZoomOwner", null);
						NetProps.SetPropFloat(player, "m_flFOVTime", 0.0);
						NetProps.SetPropFloat(player, "m_flFOVRate", 0.0);
						NetProps.SetPropInt(player, "m_iFOV", 0);
					}
				}
			}
			
			return true;
		}.bindenv(::PreventScopeCancel), null, TIMER_REPEAT);
		
		PreventScopeCancelEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_weapon_reload = function (params)
	{
		if(this.Settings.Unscope & 1)
		{
			local userid = params.userid;
			if(userid in this.ZoomData)
			{
				this.ZoomData[userid] =
				{
					IsZooming = false
					ActiveWeapon = null
					FOV = 0
				}
			}
		}
	}.bindenv(::PreventScopeCancel)
	
	OnGameEvent_player_hurt_concise = function (params)
	{
		if(this.Settings.Unscope & 8)
		{
			local userid = params.userid;
			if(userid in this.ZoomData)
			{
				this.ZoomData[userid] =
				{
					IsZooming = false
					ActiveWeapon = null
					FOV = 0
				}
			}
		}
	}.bindenv(::PreventScopeCancel)
}

__CollectEventCallbacks(::PreventScopeCancelEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnPlayerRunCmd.Scanner.PreventScopeCancel <- function(Player, PlayerID, Button)
{
	if(Button & IN_ZOOM)
	{
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		
		local Name = Weapon.GetClassname();
		if(!(Name in this.DefaultFOV))
		{
			if(PlayerID in this.ZoomData)
			{
				delete this.ZoomData[PlayerID];
			}
			
			return;
		}
		
		if(this.Settings.Unscope & 1)
		{
			if(NetProps.GetPropInt(Weapon, "m_bInReload"))
				return;
		}
		
		if(this.Settings.Unscope & 4)
		{
			if(!(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND))
				return;
		}
		
		// For some reason, if the gun's FOV differs from the default value,
		// you won't be able to unscope unless you switch weapons.
		local FOV = this.DefaultFOV[Name]+1;
		
		if(PlayerID in this.ZoomData)
		{
			local data = this.ZoomData[PlayerID];
			if(data.IsZooming)
			{
				data.IsZooming = false;
				data.ActiveWeapon = null;
				data.FOV = 0;
				
				NetProps.SetPropEntity(Player, "m_hZoomOwner", null);
				NetProps.SetPropFloat(Player, "m_flFOVTime", 0.0);
				NetProps.SetPropFloat(Player, "m_flFOVRate", 0.0);
				NetProps.SetPropInt(Player, "m_iFOV", 0);
			}
			else
			{
				data.IsZooming = true;
				data.ActiveWeapon = Weapon;
				data.FOV = FOV;
				
				NetProps.SetPropEntity(Player, "m_hZoomOwner", Player);
				NetProps.SetPropFloat(Player, "m_flFOVTime", Time());
				NetProps.SetPropFloat(Player, "m_flFOVRate", 0.3);
				NetProps.SetPropInt(Player, "m_iFOV", FOV);
			}
		}
		else
		{
			this.ZoomData[PlayerID] <-
			{
				IsZooming = true
				ActiveWeapon = Weapon
				FOV = FOV
			}
			
			NetProps.SetPropEntity(Player, "m_hZoomOwner", Player);
			NetProps.SetPropFloat(Player, "m_flFOVTime", Time());
			NetProps.SetPropFloat(Player, "m_flFOVRate", 0.3);
			NetProps.SetPropInt(Player, "m_iFOV", FOV);
		}
	}
	
	if(this.Settings.Unscope & 2 && Button & IN_ATTACK2)
	{
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		
		if(PlayerID in this.ZoomData)
		{
			local Name = Weapon.GetClassname();
			if(!(Name in this.DefaultFOV))
			{
				delete this.ZoomData[PlayerID];
				return;
			}
		}
		else
		{
			return;
		}
		
		local NextSecondaryAttack = NetProps.GetPropFloat(Weapon, "m_flNextSecondaryAttack");
		local NextTime = NextSecondaryAttack - Time();
		
		if(NextTime > 0.005)
		{
			if(PlayerID in this.ZoomData)
			{
				this.ZoomData[PlayerID] =
				{
					IsZooming = false
					ActiveWeapon = null
					FOV = 0
				}
				
				NetProps.SetPropEntity(Player, "m_hZoomOwner", null);
				NetProps.SetPropFloat(Player, "m_flFOVTime", 0.0);
				NetProps.SetPropFloat(Player, "m_flFOVRate", 0.0);
				NetProps.SetPropInt(Player, "m_iFOV", 0);
			}
		}
	}
}.bindenv(::PreventScopeCancel)