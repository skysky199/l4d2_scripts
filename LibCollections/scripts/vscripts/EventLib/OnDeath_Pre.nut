/*
	Event Lib - OnDeath_Pre_Player by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");
	
if ("OnDeath_Pre" in ::EventLib)
	return;

::EventLib.OnDeath_Pre <- 
{
	Smoker = {}
	Boomer = {}
	Hunter = {}
	Spitter = {}
	Jockey = {}
	Charger = {}
	Witch = {}
	Tank = {}
	Survivor = {}
	Common = {}
	
	Specials_Tank = {} //Specials and Tank
	Specials = {} //Smoker, Boomer, Hunter, Spitter, Jockey, and Charger
	
	_IsAboutToDie = {}//Prevent multiple prints
	
	GameEvents = 
	{
		OnGameEvent_round_start_post_nav = function(params)
		{
			this.OnDeath_Pre._IsAboutToDie.clear();
		}
	
		OnGameEvent_player_death = function (params)
		{
			if ("userid" in params)
			{
				local userid = params.userid;
				if (userid in this.OnDeath_Pre._IsAboutToDie)
					delete this.OnDeath_Pre._IsAboutToDie[userid];
			}
			else if ("entityid" in params)
			{
				local entityid = params.entityid;
				if (entityid in this.OnDeath_Pre._IsAboutToDie)
					delete this.OnDeath_Pre._IsAboutToDie[entityid];
			}
		}
	}
}//OnDeath_Pre End

::EventLib.OnDeath_Pre.GameEvents.OnGameEvent_round_start_post_nav = ::EventLib.OnDeath_Pre.GameEvents.OnGameEvent_round_start_post_nav.bindenv(::EventLib);
::EventLib.OnDeath_Pre.GameEvents.OnGameEvent_player_death = ::EventLib.OnDeath_Pre.GameEvents.OnGameEvent_player_death.bindenv(::EventLib);

__CollectEventCallbacks(::EventLib.OnDeath_Pre.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);