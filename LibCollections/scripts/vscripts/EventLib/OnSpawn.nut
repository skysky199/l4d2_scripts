/*
	Event Lib - OnSpawn by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnSpawn" in ::EventLib)
	return;

::EventLib.OnSpawn <- 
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
	L4D1Survivor = {}
	
	Infecteds = {} //Specials, Tank, and Witch
	Specials_Tank = {} //Specials and Tank
	Specials = {} //Smoker, Boomer, Hunter, Spitter, Jockey, and Charger
	
	GameEvents =
	{
		OnGameEvent_player_spawn = function (params)
		{
			local userid = params.userid;
			local Player = GetPlayerFromUserID(userid);
			if (!Player)
				return;
			
			switch(Player.GetZombieType())//Smoker = 1, Boomer = 2, Hunter = 3, Spitter = 4, Jockey = 5, Charger = 6, Witch = 7, Tank = 8, Survivor = 9
			{
				case 1:
				{
					foreach(func in this.Infecteds)
						func(Player, userid);
					
					foreach(func in this.Specials_Tank)
						func(Player, userid);
					
					foreach(func in this.Specials)
						func(Player, userid);
					
					foreach(func in this.Smoker)
						func(Player, userid);
					break;
				}
				case 2:
				{
					foreach(func in this.Infecteds)
						func(Player, userid);
					
					foreach(func in this.Specials_Tank)
						func(Player, userid);
					
					foreach(func in this.Specials)
						func(Player, userid);
					
					foreach(func in this.Boomer)
						func(Player, userid);
					break;
				}
				case 3:
				{
					foreach(func in this.Infecteds)
						func(Player, userid);
					
					foreach(func in this.Specials_Tank)
						func(Player, userid);
					
					foreach(func in this.Specials)
						func(Player, userid);
					
					foreach(func in this.Hunter)
						func(Player, userid);
					break;
				}
				case 4:
				{
					foreach(func in this.Infecteds)
						func(Player, userid);
					
					foreach(func in this.Specials_Tank)
						func(Player, userid);
						
					foreach(func in this.Specials)
						func(Player, userid);
					
					foreach(func in this.Spitter)
						func(Player, userid);
					break;
				}
				case 5:
				{
					foreach(func in this.Infecteds)
						func(Player, userid);
					
					foreach(func in this.Specials_Tank)
						func(Player, userid);
					
					foreach(func in this.Specials)
						func(Player, userid);
					
					foreach(func in this.Jockey)
						func(Player, userid);
					break;
				}
				case 6:
				{
					foreach(func in this.Infecteds)
						func(Player, userid);
					
					foreach(func in this.Specials_Tank)
						func(Player, userid);
					
					foreach(func in this.Specials)
						func(Player, userid);
					
					foreach(func in this.Charger)
						func(Player, userid);
					break;
				}
				case 8:
				{
					foreach(func in this.Infecteds)
						func(Player, userid);
					
					foreach(func in this.Specials_Tank)
						func(Player, userid);
					
					foreach(func in this.Tank)
						func(Player, userid);
					break;
				}
				case 9:
				{
					if (NetProps.GetPropInt(Player, "m_iTeamNum") == 2)
					{
						foreach(func in this.Survivor)
							func(Player, userid);
					}
					else
					{
						foreach(func in this.L4D1Survivor)
							func(Player, userid);
					}
					break;
				}
				default:
					return;
			}
		}
		OnGameEvent_witch_spawn = function (params)
		{
			local witchid = params.witchid;
			local Witch = EntIndexToHScript(witchid);
			if (!Witch)
				return;
			
			foreach(func in this.Infecteds)
				func(Witch, witchid);
			
			foreach(func in this.Witch)
				func(Witch, witchid);
		}
	}
}

::EventLib.OnSpawn.GameEvents.OnGameEvent_player_spawn = ::EventLib.OnSpawn.GameEvents.OnGameEvent_player_spawn.bindenv(::EventLib.OnSpawn);
::EventLib.OnSpawn.GameEvents.OnGameEvent_witch_spawn = ::EventLib.OnSpawn.GameEvents.OnGameEvent_witch_spawn.bindenv(::EventLib.OnSpawn);

__CollectEventCallbacks(::EventLib.OnSpawn.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);