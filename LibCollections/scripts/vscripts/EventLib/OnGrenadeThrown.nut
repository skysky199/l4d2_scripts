/*
	Event Lib - OnGrenadeThrown by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnGrenadeThrown" in ::EventLib)
	return;

IncludeScript("TimerLib/TimerLib");

::EventLib.OnGrenadeThrown <-
{
	Molotov = {}
	VomitJar = {}
	PipeBomb = {}
	Launcher = {}
	
	GameEvents =
	{
		OnGameEvent_weapon_fire = function (params)
		{
			switch(params.weaponid)
			{
				case 14://pipebomb
				{
					local userid = params.userid;
					local Player = GetPlayerFromUserID(userid);
					if(!Player)
						return;
					
					local Weapon = Player.GetActiveWeapon();
					if(!Weapon)
						return;
					
					::TimerLib.AddTimer(0.01, function()
					{
						if(!Player.IsValid())
							return false;
						if(Player.GetActiveWeapon() != Weapon)
							return false;
						if(NetProps.GetPropInt(Weapon, "m_bRedraw") <= 0)
							return true;
						
						local last = null;
						local prj = Player.GetActiveWeapon();
						while(prj = Entities.FindByClassname(prj, "pipe_bomb_projectile"))
						{
							if(prj.GetOwnerEntity() == Player)
								last = prj;
						}
						
						local idx = last ? last.GetEntityIndex() : 0;
						
						foreach(i, func in this.PipeBomb)
						{
							func(Player, userid, last, idx);
						}
						
						return false;
					}.bindenv(this), null, TIMER_REPEAT);
					
					break;
				}
				case 25://green juice
				{
					local userid = params.userid;
					local Player = GetPlayerFromUserID(userid);
					if(!Player)
						return;
					
					local Weapon = Player.GetActiveWeapon();
					if(!Weapon)
						return;
					
					::TimerLib.AddTimer(0.01, function()
					{
						if(!Player.IsValid())
							return false;
						if(Player.GetActiveWeapon() != Weapon)
							return false;
						if(NetProps.GetPropInt(Weapon, "m_bRedraw") <= 0)
							return true;
						
						local last = null;
						local prj = Player.GetActiveWeapon();
						while(prj = Entities.FindByClassname(prj, "vomitjar_projectile"))
						{
							if(prj.GetOwnerEntity() == Player)
								last = prj;
						}
						
						local idx = last ? last.GetEntityIndex() : 0;
						
						foreach(i, func in this.VomitJar)
						{
							func(Player, userid, last, idx);
						}
						
						return false;
					}.bindenv(this), null, TIMER_REPEAT);
					
					break;
				}
				case 21://GL
				{
					local userid = params.userid;
					local Player = GetPlayerFromUserID(userid);
					if(!Player)
						return;
					
					local Weapon = Player.GetActiveWeapon();
					if(!Weapon)
						return;
					
					local last = null;
					local prj = Player.GetActiveWeapon();
					while(prj = Entities.FindByClassname(prj, "grenade_launcher_projectile"))
					{
						if(prj.GetOwnerEntity() == Player)
							last = prj;
					}
					
					local idx = last ? last.GetEntityIndex() : 0;
					
					foreach(i, func in this.Launcher)
					{
						func(Player, userid, last, idx);
					}
					
					break;
				}
			}
		}
		
		OnGameEvent_molotov_thrown = function (params)
		{
			local userid = params.userid;
			local Player = GetPlayerFromUserID(userid);
			if(!Player)
				return;
			
			local last = null;
			local prj = Player.GetActiveWeapon();
			while(prj = Entities.FindByClassname(prj, "molotov_projectile"))
			{
				if(prj.GetOwnerEntity() == Player)
					last = prj;
			}
			
			local idx = last ? last.GetEntityIndex() : 0;
			
			foreach(i, func in this.Molotov)
			{
				func(Player, userid, last, idx);
			}
		}
	}
}//OnGrenadeThrown End

::EventLib.OnGrenadeThrown.GameEvents.OnGameEvent_weapon_fire = ::EventLib.OnGrenadeThrown.GameEvents.OnGameEvent_weapon_fire.bindenv(::EventLib.OnGrenadeThrown);
::EventLib.OnGrenadeThrown.GameEvents.OnGameEvent_molotov_thrown = ::EventLib.OnGrenadeThrown.GameEvents.OnGameEvent_molotov_thrown.bindenv(::EventLib.OnGrenadeThrown);

__CollectEventCallbacks(::EventLib.OnGrenadeThrown.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);