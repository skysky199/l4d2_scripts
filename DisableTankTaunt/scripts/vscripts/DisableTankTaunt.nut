/*
	Disable Tank Taunt by skysky199 (STEAM_1:0:56199937)
*/

::DisableTankTaunt <-
{
	CancelTaunt = function(Tank)
	{
		if(Tank.IsIncapacitated() || Tank.IsDead() || Tank.IsDying() || Tank.GetZombieType() != 8)
			return;
		
		local Anim = Tank.GetSequence();
		if(54 <= Anim && Anim <= 60)
		{
			NetProps.SetPropFloat(Tank, "m_flPlaybackRate", 99.0);
			NetProps.SetPropFloat(Tank, "m_flCycle", 1000.0);
			NetProps.SetPropInt(Tank, "m_nSequence", 0);
		}
		
		DoEntFire("!self", "RunScriptCode", "::DisableTankTaunt.CancelTaunt(self);", 0.01, null, Tank);
	}
}

::DisableTankTauntEvents <-
{
	OnGameEvent_tank_spawn = function (params)
	{
		local Tank = GetPlayerFromUserID(params.userid);
		
		if(Tank)
		{
			DoEntFire("!self", "RunScriptCode", "::DisableTankTaunt.CancelTaunt(self);", 0.1, null, Tank);
		}
	}
	
	OnGameEvent_player_bot_replace = function (params)
	{
		local Bot = GetPlayerFromUserID(params.bot);
		
		if(Bot)
		{
			if(Bot.GetZombieType() == 8)
				DoEntFire("!self", "RunScriptCode", "::DisableTankTaunt.CancelTaunt(self);", 0.01, null, Bot);
		}
	}
	
	OnGameEvent_bot_player_replace = function (params)
	{
		local Player = GetPlayerFromUserID(params.player);
		
		if(Player)
		{
			if(Player.GetZombieType() == 8)
				DoEntFire("!self", "RunScriptCode", "::DisableTankTaunt.CancelTaunt(self);", 0.01, null, Player);
		}
	}
}

__CollectEventCallbacks(::DisableTankTauntEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);