/*
	Event Lib - OnShoved by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnShoved" in ::EventLib)
	return;

::EventLib.OnShoved <- 
{	
	Smoker = {}
	Boomer = {}
	Hunter = {}
	Spitter = {}
	Jockey = {}
	Charger = {}
	Witch = {}
	Tank = {}
	Common = {}
	Survivor = {}
	L4D1Survivor = {}
	Entity = {}
	
	Specials_Tank = {} //Specials and Tank
	Specials = {}//Smoker, Boomer, Hunter, Spitter, Jockey, and Charger
	
	GameEvents =
	{
		OnGameEvent_player_shoved = function (params)
		{
			if (!("userid" in params))
				return;
			
			local userid = params.userid;
			local Victim = GetPlayerFromUserID(userid);
			if(!Victim)
				return;
			
			local attacker = params.attacker;
			local Attacker = GetPlayerFromUserID(attacker);
			if(!Attacker)
				return;
			
			switch(Victim.GetZombieType())//Smoker = 1, Boomer = 2, Hunter = 3, Spitter = 4, Jockey = 5, Charger = 6, Witch = 7, Tank = 8, Survivor = 9
			{
				case 1:
				{
					foreach(func in this.Specials_Tank)
						func(Victim, userid, Attacker, attacker);
						
					foreach(func in this.Specials)
						func(Victim, userid, Attacker, attacker);
						
					foreach(func in this.Smoker)
						func(Victim, userid, Attacker, attacker);
					break;
				}
				case 2:
				{
					foreach(func in this.Specials_Tank)
						func(Victim, userid, Attacker, attacker);
						
					foreach(func in this.Specials)
						func(Victim, userid, Attacker, attacker);
						
					foreach(func in this.Boomer)
						func(Victim, userid, Attacker, attacker);
					break;
				}
				case 3:
				{
					foreach(func in this.Specials_Tank)
						func(Victim, userid, Attacker, attacker);
						
					foreach(func in this.Specials)
						func(Victim, userid, Attacker, attacker);
						
					foreach(func in this.Hunter)
						func(Victim, userid, Attacker, attacker);
					break;
				}
				case 4:
				{
					foreach(func in this.Specials_Tank)
						func(Victim, userid, Attacker, attacker);
						
					foreach(func in this.Specials)
						func(Victim, userid, Attacker, attacker);
						
					foreach(func in this.Spitter)
						func(Victim, userid, Attacker, attacker);
					break;
				}
				case 5:
				{
					foreach(func in this.Specials_Tank)
						func(Victim, userid, Attacker, attacker);
						
					foreach(func in this.Specials)
						func(Victim, userid, Attacker, attacker);
						
					foreach(func in this.Jockey)
						func(Victim, userid, Attacker, attacker);
					break;
				}
				case 6:
				{
					foreach(func in this.Specials_Tank)
						func(Victim, userid, Attacker, attacker);
						
					foreach(func in this.Specials)
						func(Victim, userid, Attacker, attacker);
						
					foreach(func in this.Charger)
						func(Victim, userid, Attacker, attacker);
					break;
				}
				case 8:
				{
					foreach(func in this.Specials_Tank)
						func(Victim, userid, Attacker, attacker);
						
					foreach(func in this.Tank)
						func(Victim, userid, Attacker, attacker);
					break;
				}
				case 9:
				{
					if (NetProps.GetPropInt(Victim, "m_iTeamNum") == 2)
					{
						foreach(func in this.Survivor)
							func(Victim, userid, Attacker, attacker);
					}
					else
					{
						foreach(func in this.L4D1Survivor)
							func(Victim, userid, Attacker, attacker);
					}
					break;
				}
				default:
					return;
			}
		}
		
		OnGameEvent_entity_shoved = function (params)
		{
			if (!("entityid" in params))
				return;
			
			local entityid = params.entityid;
			local Victim = EntIndexToHScript(entityid);
			if(!Victim)
				return;
			
			local attacker = params.attacker;
			local Attacker = GetPlayerFromUserID(attacker);
			if(!Attacker)
				return;
			
			switch(Victim.GetClassname())
			{
				case "witch":
				{
					foreach(func in this.Witch)
						func(Victim, entityid, Attacker, attacker);
					break;
				}
				case "infected":
				{
					foreach(func in this.Common)
						func(Victim, entityid, Attacker, attacker);
					break;
				}
				default:
				{
					foreach(func in this.Entity)
						func(Victim, entityid, Attacker, attacker);
					break;
				}
			}
		}
	}
}//OnShoved End

::EventLib.OnShoved.GameEvents.OnGameEvent_player_shoved = ::EventLib.OnShoved.GameEvents.OnGameEvent_player_shoved.bindenv(::EventLib.OnShoved);
::EventLib.OnShoved.GameEvents.OnGameEvent_entity_shoved = ::EventLib.OnShoved.GameEvents.OnGameEvent_entity_shoved.bindenv(::EventLib.OnShoved);

__CollectEventCallbacks(::EventLib.OnShoved.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);