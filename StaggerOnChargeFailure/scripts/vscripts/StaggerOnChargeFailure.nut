/*
	Stagger on Charge Failure by skysky199 (STEAM_1:0:56199937)
*/

local CarryTime = {};

::StaggerOnChargeFailureEvents <-
{
	OnGameEvent_charger_carry_end = function (params)
	{
		CarryTime[params.userid] <- Time();
	}
	
	OnGameEvent_charger_charge_end = function (params)
	{
		local PlayerID = params.userid;
		if(PlayerID in CarryTime && (Time() - CarryTime[PlayerID]) < 0.01)
		{
			delete CarryTime[PlayerID];
			return;
		}
		
		local Player = GetPlayerFromUserID(PlayerID);
		if(!Player)
			return;
		if(Player.IsStaggering())
			return;
		
		Player.Stagger(Player.GetOrigin() - Player.GetForwardVector());
	}
}

__CollectEventCallbacks(::StaggerOnChargeFailureEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);