/*
	Event Lib - OnPlayerRunCmd by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnPlayerRunCmd" in ::EventLib)
	return;

IncludeScript("EventLib/OnThink");

::EventLib.OnPlayerRunCmd <- 
{	
	Scanner = {}
	
	_Cache = {}//Store humans' userid and the last button pressed
	
	_UpdateTable = function()
	{
		this._Cache.clear();
		
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsValid())
			{
				if(IsPlayerABot(player))
					continue;
				
				this._Cache[player.GetPlayerUserId()] <- player.GetButtonMask();
			}
		}
	}
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function (params)
		{
			DoEntFire("!self", "RunScriptCode", "::EventLib.OnPlayerRunCmd._UpdateTable()", 0.1, null, Entities.First());
		}
		
		OnGameEvent_player_team = function (params)
		{
			if(!params.isbot)
				DoEntFire("!self", "RunScriptCode", "::EventLib.OnPlayerRunCmd._UpdateTable()", 0.01, null, Entities.First());
		}
	}
	
}//OnPlayerRunCmd End

::EventLib.OnThink.Scanner.OnPlayerRunCmd <- function ()
{
	local Player, cur_button, button_cal;
	foreach(UserID, button in this._Cache)
	{
		Player = GetPlayerFromUserID(UserID);
		
		if(Player)
		{
			cur_button = Player.GetButtonMask();
			button_cal = (~button) & cur_button;
			
			if(button_cal)
			{
				foreach(func in this.Scanner)
					func(Player, UserID, button_cal);
			}
			
			this._Cache[UserID] = cur_button;
		}
	}
}.bindenv(::EventLib.OnPlayerRunCmd)

__CollectEventCallbacks(::EventLib.OnPlayerRunCmd.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);