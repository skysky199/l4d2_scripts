/*
	Minigun Launch Fix by skysky199 (STEAM_1:0:56199937)
*/

//IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::MinigunLaunchFix <-
{
	UpdateSurvivors = function()
	{
		MinigunLaunchFix.Survivors <- {};
		
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsSurvivor() && !IsPlayerABot(player))
			{
				MinigunLaunchFix.Survivors[player.GetPlayerUserId()] <- (NetProps.GetPropInt(player, "m_usingMountedWeapon") || NetProps.GetPropInt(player, "m_usingMountedGun"));
			}
		}
		
		return false;
	}
	
	Survivors = {}
	
	CheckUsingMountedWeapon = function()
	{
		foreach(userid, last in MinigunLaunchFix.Survivors)
		{
			local Player = GetPlayerFromUserID(userid);
			if(!Player)
				continue;
			if(!Player.IsSurvivor() || Player.IsDead() || Player.IsDying() || Player.IsIncapacitated())
				continue;
			
			local IsUsing = NetProps.GetPropInt(Player, "m_usingMountedWeapon") || NetProps.GetPropInt(Player, "m_usingMountedGun");
			
			if(last && !IsUsing)
			{
				Player.SetVelocity(Vector(0,0,0));
			}
			
			MinigunLaunchFix.Survivors[userid] = IsUsing;
		}
		
		return true;
	}
}

::MinigunLaunchFixEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{	
		TimerLib.AddTimer(1.0, MinigunLaunchFix.UpdateSurvivors);
		TimerLib.AddTimer(0.1, MinigunLaunchFix.CheckUsingMountedWeapon, null, TIMER_REPEAT);
		
		MinigunLaunchFixEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(params.isbot || params.team != 2)
			return;
		
		TimerLib.AddTimer(1.0, MinigunLaunchFix.UpdateSurvivors);
	}
}

__CollectEventCallbacks(::MinigunLaunchFixEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);