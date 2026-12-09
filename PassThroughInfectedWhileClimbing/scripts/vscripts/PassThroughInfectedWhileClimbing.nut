/*
	Pass Through Infected While Climbing by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::PassThroughInfectedWhileClimbing <-
{
	LadderCheck = function(player)
	{
		if(!player.IsValid())
			return false;
		if(!player.IsSurvivor())
			return false;
		
		if(NetProps.GetPropInt(player, "movetype") == MOVETYPE_LADDER)
		{
			local infected = null;
			local entityid = 0;
			
			while(infected = Entities.FindByClassnameWithin(infected, "infected", player.GetCenter(), 50.0))
			{
				entityid = infected.GetEntityIndex();
				if(!(entityid in PassThroughInfectedWhileClimbing.OriginalCG))
					PassThroughInfectedWhileClimbing.OriginalCG[entityid] <- NetProps.GetPropInt(infected, "m_CollisionGroup");
				
				NetProps.SetPropInt(infected, "m_CollisionGroup", COLLISION_GROUP_DISSOLVING);
				
				TimerLib.AddTimerByName("PTIWCL_" + infected.GetEntityIndex(), 0.5, PassThroughInfectedWhileClimbing.ResetInfected, {entityid = entityid, infected = infected});
			}
		}
		
		return true;
	}
	
	ResetInfected = function(args)
	{
		if(args.infected.IsValid())
		{
			if(args.entityid in PassThroughInfectedWhileClimbing.OriginalCG)
			{
				NetProps.SetPropInt(args.infected, "m_CollisionGroup", PassThroughInfectedWhileClimbing.OriginalCG[args.entityid]);
				delete PassThroughInfectedWhileClimbing.OriginalCG[args.entityid];
			}
			else
				NetProps.SetPropInt(args.infected, "m_CollisionGroup", COLLISION_GROUP_PLAYER);
		}
		return false;
	}
	
	OriginalCG = {}
}

::PassThroughInfectedWhileClimbingEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		foreach(player in HelperLib.GetPlayers())
		{
			TimerLib.AddTimerByName("PTIWC_LadderCheck" + player.GetPlayerUserId().tostring(), 0.01, PassThroughInfectedWhileClimbing.LadderCheck, player, TIMER_REPEAT);
		}
		
		PassThroughInfectedWhileClimbingEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_player_transitioned = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(Player)
			TimerLib.AddTimerByName("PTIWC_LadderCheck" + params.userid.tostring(), 0.01, PassThroughInfectedWhileClimbing.LadderCheck, Player, TIMER_REPEAT);
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(params.team == 2 || params.team == 4)
		{
			local Player = GetPlayerFromUserID(params.userid);
			if(Player)
				TimerLib.AddTimerByName("PTIWC_LadderCheck" + params.userid.tostring(), 0.01, PassThroughInfectedWhileClimbing.LadderCheck, Player, TIMER_REPEAT);
		}
	}
}

__CollectEventCallbacks(::PassThroughInfectedWhileClimbingEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
