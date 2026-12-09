/*
	Block Kill Input Kick Humans by skysky199 (STEAM_1:0:56199937)
*/
/*
::BlockKillInputKickHumans <-
{
	
}
*/
::BlockKillInputKickHumansEvents <-
{
    OnGameEvent_player_team = function (params)
    {
		if (params.disconnect)
			return;
		
		if (!params.isbot)
		{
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
	
	OnGameEvent_player_transitioned = function (params)
    {
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(IsPlayerABot(Player))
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

__CollectEventCallbacks(::BlockKillInputKickHumansEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);