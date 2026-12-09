/*
	Event Lib - On Flashlight by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnFlashlight" in ::EventLib)
	return;

IncludeScript("EventLib/OnThink");

::EventLib.OnFlashlight <- 
{	
	Scanner = {}
	
	_Cache = {}//Store human survivors' userid and the flashlight state.
	
	_UpdateTable = function()
	{
		this._Cache.clear();
		
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsValid())
			{
				if(!player.IsSurvivor())
					continue;
				if(IsPlayerABot(player))
					continue;
				
				this._Cache[player.GetPlayerUserId()] <- ((NetProps.GetPropInt(player, "m_fEffects") & 4) == 4);
			}
		}
	}
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function (params)
		{
			DoEntFire("!self", "RunScriptCode", "::EventLib.OnFlashlight._UpdateTable()", 0.1, null, Entities.First());
		}
		
		OnGameEvent_player_team = function (params)
		{
			if(!params.isbot)
				DoEntFire("!self", "RunScriptCode", "::EventLib.OnFlashlight._UpdateTable()", 0.01, null, Entities.First());
		}
	}
	
}//OnFlashlight End

::EventLib.OnThink.Scanner.OnFlashlight <- function ()
{
	local Player, cur_state;
	foreach(UserID, state in this._Cache)
	{
		Player = GetPlayerFromUserID(UserID);
		
		if(Player)
		{
			cur_state = (NetProps.GetPropInt(Player, "m_fEffects") & 4) == 4;
			
			if(cur_state != state)
			{
				foreach(func in this.Scanner)
					func(Player, UserID, cur_state);
			}
			
			this._Cache[UserID] = cur_state;
		}
	}
}.bindenv(::EventLib.OnFlashlight)

__CollectEventCallbacks(::EventLib.OnFlashlight.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);