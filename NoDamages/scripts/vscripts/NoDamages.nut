/*
	No Damages by skysky199 (STEAM_1:0:56199937)
*/

/*
settings for m_takedamage
DAMAGE_NO (0)	// God mode
DAMAGE_EVENTS_ONLY (1)	// God mode, but will call hurt events (not all damage types)
DAMAGE_YES (2)	// Normal mode
*/

local gamemode = Director.GetGameModeBase();
if(gamemode != "coop" && gamemode != "realism")
	return;

local UseOnTakeDamage;
try
{
	SessionOptions;
	::ScriptedModeHooksLoader;
	::EventLib.OnTakeDamage;
	UseOnTakeDamage = true;
}
catch(a)
{
	UseOnTakeDamage = false;
}

IncludeScript("HelperLib/HelperLib");

if(UseOnTakeDamage)
{
	::NoDamages <-
	{
		Settings = 
		{
			Situation = 0
		}
		
		function LoadSettings()
		{
			local table = HelperLib.LoadTable("NoDamages/Settings");
			
			if(table == null)
				HelperLib.SaveTable("NoDamages/Settings", NoDamages.Settings);
			else
				NoDamages.Settings = table;
			
			NoDamages.Settings.Situation = NoDamages.Settings.Situation.tointeger();
			
			delete LoadSettings;
		}
	}

	::NoDamagesEvents <-
	{
		OnGameEvent_round_start_post_nav = function (params)
		{
			NoDamages.LoadSettings();
			
			NoDamagesEvents.OnGameEvent_round_start_post_nav = function (params) {}
		}
		
		OnGameEvent_door_open = function (params)
		{
			if (Director.HasAnySurvivorLeftSafeArea())
				return;
			
			if (NoDamages.Settings.Situation == 2)
			{
				if ("checkpoint" in params && params.checkpoint)
				{
					if("NoDamages" in getroottable())
					{
						delete ::NoDamages;
						delete ::NoDamagesEvents;
						delete ::EventLib.OnTakeDamage.Survivor.NoDamages;
					}
				}
			}
		}
		
		OnGameEvent_door_unlocked = function (params)
		{
			if (Director.HasAnySurvivorLeftSafeArea()) return;
			
			if (NoDamages.Settings.Situation == 1)
			{
				if ("checkpoint" in params && params.checkpoint)
				{
					if("NoDamages" in getroottable())
					{
						delete ::NoDamages;
						delete ::NoDamagesEvents;
						delete ::EventLib.OnTakeDamage.Survivor.NoDamages;
					}
				}
			}
		}
		
		OnGameEvent_player_left_safe_area = function (params)
		{
			if("NoDamages" in getroottable())
			{
				delete ::NoDamages;
				delete ::NoDamagesEvents;
				delete ::EventLib.OnTakeDamage.Survivor.NoDamages;
			}
		}
	}

	__CollectEventCallbacks(::NoDamagesEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

	::EventLib.OnTakeDamage.Survivor.NoDamages <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		if(DamageType == 0)
			return;
		if((DamageType & DMG_FALL) || (DamageType & DMG_DROWN))
			return;
		
		damagetable.DamageDone = 0.0;
	}
}
else
{
	::NoDamages <-
	{
		Settings = 
		{
			Situation = 0
		}
		
		function LoadSettings()
		{
			local table = HelperLib.LoadTable("NoDamages/Settings");
			
			if(table == null)
				HelperLib.SaveTable("NoDamages/Settings", NoDamages.Settings);
			else
				NoDamages.Settings = table;
			
			NoDamages.Settings.Situation = NoDamages.Settings.Situation.tointeger();
			
			delete LoadSettings;
		}
		
		SetGodDelay = function()
		{
			if (Director.HasAnySurvivorLeftSafeArea())
				return;
			
			foreach(player in HelperLib.GetSurvivors())
				NetProps.SetPropInt(player, "m_takedamage", DAMAGE_EVENTS_ONLY);
			return;
		}
	}

	::NoDamagesEvents <-
	{
		OnGameEvent_round_start_post_nav = function (params)
		{
			NoDamages.LoadSettings();
			
			DoEntFire("!self", "RunScriptCode", @"
			if(""NoDamages"" in getroottable() && ""SetGodDelay"" in ::NoDamages)
			{
				::NoDamages.SetGodDelay();
			}
			", 0.5, null, Entities.First());
			
			NoDamagesEvents.OnGameEvent_round_start_post_nav = function (params) {}
		}
		
		OnGameEvent_player_team = function (params)
		{
			if (Director.HasAnySurvivorLeftSafeArea())
				return;
			
			if (params.team == L4D_TEAM_SURVIVOR)
			{
				DoEntFire("!self", "RunScriptCode", @"
				if(""NoDamages"" in getroottable() && ""SetGodDelay"" in ::NoDamages)
				{
					::NoDamages.SetGodDelay();
				}
				", 0.01, null, Entities.First());
			}
		}
		
		OnGameEvent_player_hurt_concise = function (params)
		{
			if (Director.HasAnySurvivorLeftSafeArea())
				return;
			
			local Player = GetPlayerFromUserID(params.userid);
			if(Player)
			{
				local DmgType = params.type;
				
				if (DmgType & DMG_DROWN)
					NetProps.SetPropInt(Player, "m_takedamage", DAMAGE_YES);
				else
					NetProps.SetPropInt(Player, "m_takedamage", DAMAGE_EVENTS_ONLY);
			}
		}
		
		//This is a pre-event, so we can reset god mode here and set back to god mode at player_hurt event.
		OnGameEvent_player_falldamage = function (params)
		{
			if (Director.HasAnySurvivorLeftSafeArea())
				return;
			
			local Player = GetPlayerFromUserID(params.userid);
			
			if(Player)
				NetProps.SetPropInt(Player, "m_takedamage", DAMAGE_YES);
		}
		
		//m_takedamage = 1 will block healing, so...
		OnGameEvent_weapon_drop = function (params)
		{
			if (Director.HasAnySurvivorLeftSafeArea())
				return;
			
			if("item" in params && params.item == "first_aid_kit")
			{
				foreach(player in HelperLib.GetSurvivors())
				{
					NetProps.SetPropInt(player, "m_takedamage", DAMAGE_YES);
				}
				
				DoEntFire("!self", "RunScriptCode", @"
				if(""NoDamages"" in getroottable() && ""SetGodDelay"" in ::NoDamages)
				{
					::NoDamages.SetGodDelay();
				}
				", 0.0, null, Entities.First());
			}
		}
		
		OnGameEvent_door_open = function (params)
		{
			if (Director.HasAnySurvivorLeftSafeArea())
				return;
			
			if (NoDamages.Settings.Situation == 2)
			{
				if ("checkpoint" in params && params.checkpoint)
				{
					foreach(player in HelperLib.GetSurvivors())
						NetProps.SetPropInt(player, "m_takedamage", DAMAGE_YES);
					
					if("NoDamages" in getroottable())
					{
						delete ::NoDamages;
						delete ::NoDamagesEvents;
					}
				}
			}
		}
		
		OnGameEvent_door_unlocked = function (params)
		{
			if (Director.HasAnySurvivorLeftSafeArea())
				return;
			
			if (NoDamages.Settings.Situation == 1)
			{
				if ("checkpoint" in params && params.checkpoint)
				{
					foreach(player in HelperLib.GetSurvivors())
						NetProps.SetPropInt(player, "m_takedamage", DAMAGE_YES);
					
					if("NoDamages" in getroottable())
					{
						delete ::NoDamages;
						delete ::NoDamagesEvents;
					}
				}
			}
		}
		
		OnGameEvent_player_left_safe_area = function (params)
		{
			foreach(player in HelperLib.GetSurvivors())
				NetProps.SetPropInt(player, "m_takedamage", DAMAGE_YES);
			
			if("NoDamages" in getroottable())
			{
				delete ::NoDamages;
				delete ::NoDamagesEvents;
			}
		}
	}

	__CollectEventCallbacks(::NoDamagesEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
}