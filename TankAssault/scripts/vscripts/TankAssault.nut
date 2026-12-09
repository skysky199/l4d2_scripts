/*
	Tank Assault by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("TimerLib/TimerLib");
IncludeScript("HelperLib/HelperLib");


::TankAssault <-
{
	GetNearestPlayer = function(target)
	{
		local ret = 
		{
			player = null,
			length = 0
		}
		
		foreach(player in HelperLib.GetAliveSurvivors())
		{
			local Dist = player.GetOrigin() - target.GetOrigin();
			Dist = Dist.LengthSqr();
			if (ret.length == 0 || Dist < ret.length)
			{
				ret.player = player;
				ret.length = Dist;
			}
		}
		return ret.player;
	}
	
	CheckVisible = function(Tank)
	{
		if(!Tank.IsValid())
		{
			printl("Tank Assault: Delete force bot move cmd. Reason: Tank ID is invalid.");
			return false;
		}
		if(!IsPlayerABot(Tank))
		{
			printl("Tank Assault: Delete force bot move cmd. Reason: Tank is not a bot.");
			return false;
		}
		if (Tank.IsDead() || Tank.IsDying() || Tank.IsIncapacitated())
		{
			printl("Tank Assault: Delete force bot move cmd. Reason: Tank has been dead.");
			return false;
		}
		
		if (NetProps.GetPropInt(Tank, "m_hasVisibleThreats"))
		{
			local commands =
			{
				bot = Tank,
				cmd = BOT_CMD_RESET
			}
			CommandABot(commands);
			
			printl("Tank Assault: Delete force bot move cmd. Reason: Tank has seen survivors.");
			return false;
		}
		else
		{
			local Nearest = TankAssault.GetNearestPlayer(Tank);
			
			if (!Nearest)
				return false;
			
			local commands =
			{
				bot = Tank,
				cmd = BOT_CMD_MOVE,
				pos = Nearest.GetOrigin()
			}
			CommandABot(commands);
		}
		
		return true;
	}
}

::TankAssaultEvents <-
{
	OnGameEvent_tank_spawn = function (params)
	{
		if (Director.IsFinale())
			return;
			
		local Tank = GetPlayerFromUserID(params.userid);
		if (!Tank)
			return;
		
		TimerLib.AddTimer(0.2, TankAssault.CheckVisible, Tank);
		TimerLib.AddTimer(2.0, TankAssault.CheckVisible, Tank, TIMER_REPEAT);
	}
}

__CollectEventCallbacks(::TankAssaultEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);