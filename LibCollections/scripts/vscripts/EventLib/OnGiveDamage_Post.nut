/*
	Event Lib - OnGiveDamage_Post by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnGiveDamage_Post" in ::EventLib)
	return;

::EventLib.OnGiveDamage_Post <- 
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
	
	Specials_Tank = {} //Smoker, Boomer, Hunter, Spitter, Jockey, Charger, and Tank
	Specials = {} //Smoker, Boomer, Hunter, Spitter, Jockey, and Charger
	
	GameEvents = 
	{
		OnGameEvent_player_incapacitated = function (params)
		{
			if (!("userid" in params))
				return;
			
			local userid = params.userid;
			
			local Victim = GetPlayerFromUserID(userid);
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
			
			if (AttackerPlayer)
			{
				switch(AttackerPlayer.GetZombieType())//Smoker = 1, Boomer = 2, Hunter = 3, Spitter = 4, Jockey = 5, Charger = 6, Witch = 7, Tank = 8, Survivor = 9
				{
					case 1:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						
						foreach(func in this.OnGiveDamage_Post.Smoker)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						break;
					}
					case 2:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						
						foreach(func in this.OnGiveDamage_Post.Boomer)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						break;
					}
					case 3:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						
						foreach(func in this.OnGiveDamage_Post.Hunter)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						break;
					}
					case 4:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						
						foreach(func in this.OnGiveDamage_Post.Spitter)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						break;
					}
					case 5:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						
						foreach(func in this.OnGiveDamage_Post.Jockey)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						break;
					}
					case 6:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						
						foreach(func in this.OnGiveDamage_Post.Charger)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						break;
					}
					case 8:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						
						foreach(func in this.OnGiveDamage_Post.Tank)
							func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						break;
					}
					case 9:
					{
						if (NetProps.GetPropInt(AttackerPlayer, "m_iTeamNum") == 2)
						{
							foreach(func in this.OnGiveDamage_Post.Survivor)
								func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						}
						else
						{
							foreach(func in this.OnGiveDamage_Post.L4D1Survivor)
								func(AttackerPlayer, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						}
						break;
					}
					default:
						break;
				}
			}
			else if (AttackerEntity)
			{
				switch(AttackerEntity.GetClassname())
				{
					case "witch":
					{
						foreach(func in this.OnGiveDamage_Post.Witch)
							func(AttackerEntity, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						break;
					}
					case "infected":
					{
						foreach(func in this.OnGiveDamage_Post.Common)
							func(AttackerEntity, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						break;
					}
					default:
					{
						foreach(func in this.OnGiveDamage_Post.Entity)
							func(AttackerEntity, AttackerID, Victim, userid, DamageDone, type, HitGroup);
						break;
					}
				}
			}
			else
			{
				AttackerEntity = Entities.First();
				foreach(func in this.OnGiveDamage_Post.Entity)
					func(AttackerEntity, 0, Victim, userid, DamageDone, type, HitGroup);
			}
		}
		
		OnGameEvent_player_hurt = function (params)
		{
			if (!("userid" in params))
				return;
			
			local userid = params.userid;
			
			local Victim = GetPlayerFromUserID(userid);
			if (!Victim)
				return;
			
			local type = "type" in params ? params.type : 0;
			local hitgroup = "hitgroup" in params ? params.hitgroup : -1;
			local dmg_health = "dmg_health" in params ? params.dmg_health : 0;
			
			local AttackerPlayer = null;
			local AttackerEntity = null;
			local AttackerID = 0;
		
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
			
			if (AttackerPlayer)
			{
				switch(AttackerPlayer.GetZombieType())//Smoker = 1, Boomer = 2, Hunter = 3, Spitter = 4, Jockey = 5, Charger = 6, Witch = 7, Tank = 8, Survivor = 9
				{
					case 1:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						
						foreach(func in this.OnGiveDamage_Post.Smoker)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						break;
					}
					case 2:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						
						foreach(func in this.OnGiveDamage_Post.Boomer)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						break;
					}
					case 3:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						
						foreach(func in this.OnGiveDamage_Post.Hunter)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						break;
					}
					case 4:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						
						foreach(func in this.OnGiveDamage_Post.Spitter)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						break;
					}
					case 5:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						
						foreach(func in this.OnGiveDamage_Post.Jockey)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						break;
					}
					case 6:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						
						foreach(func in this.OnGiveDamage_Post.Charger)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						break;
					}
					case 8:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						
						foreach(func in this.OnGiveDamage_Post.Tank)
							func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						break;
					}
					case 9:
					{
						if (NetProps.GetPropInt(AttackerPlayer, "m_iTeamNum") == 2)
						{
							foreach(func in this.OnGiveDamage_Post.Survivor)
								func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						}
						else
						{
							foreach(func in this.OnGiveDamage_Post.L4D1Survivor)
								func(AttackerPlayer, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						}
						
						break;
					}
					default:
						break;
				}
			}
			else if (AttackerEntity)
			{
				switch(AttackerEntity.GetClassname())
				{
					case "witch":
					{
						foreach(func in this.OnGiveDamage_Post.Witch)
							func(AttackerEntity, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						break;
					}
					case "infected":
					{
						foreach(func in this.OnGiveDamage_Post.Common)
							func(AttackerEntity, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						break;
					}
					default:
					{
						foreach(func in this.OnGiveDamage_Post.Entity)
							func(AttackerEntity, AttackerID, Victim, userid, dmg_health, type, hitgroup);
						break;
					}
				}
			}
			else
			{
				AttackerEntity = Entities.First();
				foreach(func in this.OnGiveDamage_Post.Entity)
					func(AttackerEntity, 0, Victim, userid, dmg_health, type, hitgroup);
			}
		}
		OnGameEvent_infected_hurt = function (params)
		{
			local entityid = params.entityid;
			
			local Victim = EntIndexToHScript(entityid);
			if (!Victim)
				return;
			
			local type = "type" in params ? params.type : 0;
			local hitgroup = "hitgroup" in params ? params.hitgroup : -1;
			local amount = "amount" in params ? params.amount : 0;
				
			local Attacker = null;
			local AttackerID = 0;
			
			if ("attacker" in params)
			{
				AttackerID = params.attacker;
				
				Attacker = GetPlayerFromUserID(AttackerID);
				if(!Attacker)
				{
					Attacker = Entities.First();
					foreach(func in this.OnGiveDamage_Post.Entity)
						func(Attacker, 0, Victim, entityid, amount, type, hitgroup);
					return;
				}
				
				switch(Attacker.GetZombieType())//Smoker = 1, Boomer = 2, Hunter = 3, Spitter = 4, Jockey = 5, Charger = 6, Witch = 7, Tank = 8, Survivor = 9
				{
					case 1:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
						
						foreach(func in this.OnGiveDamage_Post.Smoker)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
						break;
					}
					case 2:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
						
						foreach(func in this.OnGiveDamage_Post.Boomer)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
						break;
					}
					case 3:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
						
						foreach(func in this.OnGiveDamage_Post.Hunter)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
						break;
					}
					case 4:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
						
						foreach(func in this.OnGiveDamage_Post.Spitter)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
						break;
					}
					case 5:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
						
						foreach(func in this.OnGiveDamage_Post.Jockey)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
						break;
					}
					case 6:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
							
						foreach(func in this.OnGiveDamage_Post.Specials)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
						
						foreach(func in this.OnGiveDamage_Post.Charger)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
						break;
					}
					case 8:
					{
						foreach(func in this.OnGiveDamage_Post.Specials_Tank)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
						
						foreach(func in this.OnGiveDamage_Post.Tank)
							func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
						break;
					}
					case 9:
					{
						if (NetProps.GetPropInt(Attacker, "m_iTeamNum") == 2)
						{
							foreach(func in this.OnGiveDamage_Post.Survivor)
								func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
						}
						else
						{
							foreach(func in this.OnGiveDamage_Post.L4D1Survivor)
								func(Attacker, AttackerID, Victim, entityid, amount, type, hitgroup);
						}
						break;
					}
					default:
						break;
				}
			}
			else
			{
				Attacker = Entities.First();
				foreach(func in this.OnGiveDamage_Post.Entity)
					func(Attacker, 0, Victim, entityid, amount, type, hitgroup);
			}
		}
	}
}//OnGiveDamage_Post End

::EventLib.OnGiveDamage_Post.GameEvents.OnGameEvent_player_incapacitated = ::EventLib.OnGiveDamage_Post.GameEvents.OnGameEvent_player_incapacitated.bindenv(::EventLib);
::EventLib.OnGiveDamage_Post.GameEvents.OnGameEvent_player_hurt = ::EventLib.OnGiveDamage_Post.GameEvents.OnGameEvent_player_hurt.bindenv(::EventLib);
::EventLib.OnGiveDamage_Post.GameEvents.OnGameEvent_infected_hurt = ::EventLib.OnGiveDamage_Post.GameEvents.OnGameEvent_infected_hurt.bindenv(::EventLib);

__CollectEventCallbacks(::EventLib.OnGiveDamage_Post.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);