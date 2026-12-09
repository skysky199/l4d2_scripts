/*
	Event Lib - OnAbilityUse by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnAbilityUse" in ::EventLib)
	return;

::EventLib.OnAbilityUse <- 
{	
	Smoker = {}
	Boomer = {}
	Hunter = {}
	Spitter = {}
	Jockey = {}
	Charger = {}
	Tank = {}
	
	GameEvents =
	{
		OnGameEvent_ability_use = function (params)
		{
			local userid = params.userid;
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			
			switch(params.ability)
			{
				case "ability_vomit":
				{
					foreach(func in this.Boomer)
						func(Player, userid);
					break;
				}
				case "ability_lunge":
				{
					foreach(func in this.Hunter)
						func(Player, userid);
					break;
				}
				case "ability_charge":
				{
					foreach(func in this.Charger)
						func(Player, userid);
					break;
				}
				case "ability_spit":
				{
					foreach(func in this.Spitter)
						func(Player, userid);
					break;
				}
				case "ability_throw":
				{
					foreach(func in this.Tank)
						func(Player, userid);
					break;
				}
				case "ability_tongue":
				{
					foreach(func in this.Smoker)
						func(Player, userid);
					break;
				}
			}
		}
		OnGameEvent_player_jump = function (params)
		{
			local userid = params.userid;
			local Player = GetPlayerFromUserID(userid);
			if(!Player)
				return;
			if(Player.GetZombieType() != 5)
				return;
			
			foreach(func in this.Jockey)
				func(Player, userid);
		}
	}
}//OnAbilityUse End

::EventLib.OnAbilityUse.GameEvents.OnGameEvent_ability_use = ::EventLib.OnAbilityUse.GameEvents.OnGameEvent_ability_use.bindenv(::EventLib.OnAbilityUse);
::EventLib.OnAbilityUse.GameEvents.OnGameEvent_player_jump = ::EventLib.OnAbilityUse.GameEvents.OnGameEvent_player_jump.bindenv(::EventLib.OnAbilityUse);

__CollectEventCallbacks(::EventLib.OnAbilityUse.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);