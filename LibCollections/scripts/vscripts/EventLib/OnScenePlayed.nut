/*
	Event Lib - OnScenePlayed by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnScenePlayed" in ::EventLib)
	return;

IncludeScript("EventLib/OnThink");

::EventLib.OnScenePlayed <- 
{	
	Scanner = {}
	
	_Cache = {}//Store survivor userid and the last played scene instance
	
	_UpdateTable = function()
	{
		this._Cache.clear();
		
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsValid())
			{
				if(player.IsSurvivor())
					this._Cache[player.GetPlayerUserId()] <- player.GetCurrentScene();
			}
		}
	}
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function (params)
		{
			DoEntFire("!self", "RunScriptCode", "::EventLib.OnScenePlayed._UpdateTable()", 0.1, null, Entities.First());
		}
		
		OnGameEvent_player_team = function (params)
		{
			if(params.team == 2)
				DoEntFire("!self", "RunScriptCode", "::EventLib.OnScenePlayed._UpdateTable()", 0.01, null, Entities.First());
		}
	}
}//OnScenePlayed End

::EventLib.OnThink.Scanner.OnScenePlayed <- function()
{
	local Player, cur_Scene;
	foreach(UserID, Scene in this._Cache)
	{
		Player = GetPlayerFromUserID(UserID);
		
		if(Player)
		{
			cur_Scene = Player.GetCurrentScene();
			if(cur_Scene && cur_Scene != Scene)
			{
				foreach(func in this.Scanner)
					func(Player, UserID, cur_Scene, cur_Scene.GetEntityIndex());
			}
			
			this._Cache[UserID] = cur_Scene;
		}
	}
}.bindenv(::EventLib.OnScenePlayed)

__CollectEventCallbacks(::EventLib.OnScenePlayed.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);