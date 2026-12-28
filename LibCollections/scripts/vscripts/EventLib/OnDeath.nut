/*
	Event Lib - OnDeath by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnDeath" in ::EventLib)
	return;

::EventLib.OnDeath <- 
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
	Common = {}
	
	Specials_Tank = {} //Specials and Tank
	Specials = {} //Smoker, Boomer, Hunter, Spitter, Jockey, and Charger
	
	_IsAboutToDie = {}
	
	GameEvents = 
	{
		OnGameEvent_round_start_post_nav = function(params)
		{
			this.Cache._LastDamageAmount.clear();
			this.OnDeath._IsAboutToDie.clear();
		}
		
		OnGameEvent_player_death = function (params)
		{
			if("abort" in params)
			{
				if(params.abort)
					return;
			}
			
			local Victim = null;
			if ("userid" in params)
			{
				local userid = params.userid;
				
				Victim = GetPlayerFromUserID(userid);
				if (!Victim)
					return;
				
				local type = "type" in params ? params.type : 0;
				
				local AttackerPlayer = null;
				local AttackerEntity = null;
				local AttackerID = 0;
				local DamageDone = NetProps.GetPropInt(Victim, "m_lastDamageAmount");
				local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
				
				if ("attacker" in params)
				{
					AttackerPlayer = GetPlayerFromUserID(params.attacker);
					if(AttackerPlayer)
					{
						AttackerID = params.attacker;
					}
					else if ("attackerentid" in params)
					{
						AttackerEntity = EntIndexToHScript(params.attackerentid);
						if(AttackerEntity)
							AttackerID = params.attackerentid;
					}
					
				}
				else if ("attackerentid" in params)
				{
					AttackerEntity = EntIndexToHScript(params.attackerentid);
					if(AttackerEntity)
						AttackerID = params.attackerentid;
				}
	
				switch (Victim.GetZombieType())//Smoker = 1, Boomer = 2, Hunter = 3, Spitter = 4, Jockey = 5, Charger = 6, Witch = 7, Tank = 8, Survivor = 9
				{
					case 1:
					{
						foreach(func in this.OnDeath.Specials_Tank)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
							
						foreach(func in this.OnDeath.Specials)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
							
						foreach(func in this.OnDeath.Smoker)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
						break;
					}
					case 2:
					{
						foreach(func in this.OnDeath.Specials_Tank)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
							
						foreach(func in this.OnDeath.Specials)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
							
						foreach(func in this.OnDeath.Boomer)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
						break;
					}
					case 3:
					{
						foreach(func in this.OnDeath.Specials_Tank)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
							
						foreach(func in this.OnDeath.Specials)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
							
						foreach(func in this.OnDeath.Hunter)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
						break;
					}
					case 4:
					{
						foreach(func in this.OnDeath.Specials_Tank)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
							
						foreach(func in this.OnDeath.Specials)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
							
						foreach(func in this.OnDeath.Spitter)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
						break;
					}
					case 5:
					{
						foreach(func in this.OnDeath.Specials_Tank)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
							
						foreach(func in this.OnDeath.Specials)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
							
						foreach(func in this.OnDeath.Jockey)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
						break;
					}
					case 6:
					{
						foreach(func in this.OnDeath.Specials_Tank)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
							
						foreach(func in this.OnDeath.Specials)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
							
						foreach(func in this.OnDeath.Charger)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
						break;
					}
					case 8:
					{
						foreach(func in this.OnDeath.Specials_Tank)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
							
						foreach(func in this.OnDeath.Tank)
							func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
						break;
					}
					case 9:
					{
						if (NetProps.GetPropInt(Victim, "m_iTeamNum") == 2)
						{
							foreach(func in this.OnDeath.Survivor)
								func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
						}
						else
						{
							foreach(func in this.OnDeath.L4D1Survivor)
								func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
						}
						break;
					}
					default:
						break;
				}
			}
			
			if(Victim)
				return;
			
			if("entityid" in params)
			{
				local entityid = params.entityid;
				
				Victim = EntIndexToHScript(entityid);
				if (!Victim)
					return;
					
				local type = "type" in params ? params.type : 0;
				
				local AttackerPlayer = null;
				local AttackerEntity = null;
				local AttackerID = 0;
				local DamageDone = entityid in this.Cache._LastDamageAmount ? this.Cache._LastDamageAmount[entityid] : 0;
				local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
				
				if ("attacker" in params)
				{
					AttackerPlayer = GetPlayerFromUserID(params.attacker);
					if(AttackerPlayer)
					{
						AttackerID = params.attacker;
					}
					else if ("attackerentid" in params)
					{
						AttackerEntity = EntIndexToHScript(params.attackerentid);
						if(AttackerEntity)
							AttackerID = params.attackerentid;
					}
					
				}
				else if ("attackerentid" in params)
				{
					AttackerEntity = EntIndexToHScript(params.attackerentid);
					if(AttackerEntity)
						AttackerID = params.attackerentid;
				}
				
				switch(Victim.GetClassname())
				{
					case "witch"://called twice sometimes
					{
						if(!(entityid in this.OnDeath._IsAboutToDie))//Prevent multiple fires
						{
							this.OnDeath._IsAboutToDie[entityid] <- true;
							
							foreach(func in this.OnDeath.Witch)
								func(Victim, entityid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
							
							DoEntFire("!self", "RunScriptCode", format("if(%d in ::EventLib.OnDeath._IsAboutToDie){delete ::EventLib.OnDeath._IsAboutToDie[%d];}", entityid, entityid), 0.1, null, Entities.First());
						}
						
						break;
					}
					case "infected"://called twice sometimes
					{
						if(!(entityid in this.OnDeath._IsAboutToDie))//Prevent multiple fires
						{
							this.OnDeath._IsAboutToDie[entityid] <- true;
							
							foreach(func in this.OnDeath.Common)
								func(Victim, entityid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
							
							DoEntFire("!self", "RunScriptCode", format("if(%d in ::EventLib.OnDeath._IsAboutToDie){delete ::EventLib.OnDeath._IsAboutToDie[%d];}", entityid, entityid), 0.1, null, Entities.First());
						}
						
						
						break;
					}
					default:
					{
						break;
					}
				}
			}
		}
		OnGameEvent_witch_spawn = function (params)
		{
			local witchid = params.witchid;
			
			if(witchid in this.OnDeath._IsAboutToDie)
				delete this.OnDeath._IsAboutToDie[witchid];
		}
		
		/*
		Use player_death instead, though it's not a player
		OnGameEvent_witch_killed = function (params)
		{
			
		}
		*/
		/*
		Missing entity index for common/witch, shit event...
		Use player_death instead, though it's not a player
		OnGameEvent_infected_death = function (params)
		{
			
		}
		*/
	}
}//OnDeath End

::EventLib.OnDeath.GameEvents.OnGameEvent_round_start_post_nav = ::EventLib.OnDeath.GameEvents.OnGameEvent_round_start_post_nav.bindenv(::EventLib);
::EventLib.OnDeath.GameEvents.OnGameEvent_player_death = ::EventLib.OnDeath.GameEvents.OnGameEvent_player_death.bindenv(::EventLib);
::EventLib.OnDeath.GameEvents.OnGameEvent_witch_spawn = ::EventLib.OnDeath.GameEvents.OnGameEvent_witch_spawn.bindenv(::EventLib);

__CollectEventCallbacks(::EventLib.OnDeath.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);