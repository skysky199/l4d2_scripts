/*
	Input Kill Prevention by skysky199 (STEAM_1:0:56199937)
*/

/*
::InputKillPreventiont <-
{
	
}
*/

::InputKillPreventionEvents <-
{
	OnGameEvent_player_team = function (params)
	{
		if(params.isbot || params.disconnect)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		
		if(!Player)
			return;
		if(!Player.ValidateScriptScope())
			return;
		
		local Scope = Player.GetScriptScope();
		
		Scope.InputKill <- function()
		{
			return false;
		}
		Scope.Inputkill <- function()
		{
			return false;
		}
	}
}

__CollectEventCallbacks(::InputKillPreventionEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);