/*
	Event Lib - OnTakeDamage_Post_Player by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnTakeDamage_Post");

if ("OnGameEvent_player_incapacitated" in ::EventLib.OnTakeDamage_Post.GameEvents)
	return;

::EventLib.OnTakeDamage_Post.GameEvents.OnGameEvent_player_incapacitated <- function (params)
{
	if (!("userid" in params))
		return;
	
	local userid = params.userid;
	
	local type = "type" in params ? params.type : 0;
		
	local Victim = GetPlayerFromUserID(userid);
	if (!Victim)
		return;
	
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
	
	if (Victim.IsSurvivor())
	{
		foreach(func in this.OnTakeDamage_Post.Survivor)
			func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
	}
	else
	{
		foreach(func in this.OnTakeDamage_Post.Specials_Tank)
			func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
		
		foreach(func in this.OnTakeDamage_Post.Tank)
			func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, DamageDone, type, HitGroup);
	}
}.bindenv(::EventLib)
	
::EventLib.OnTakeDamage_Post.GameEvents.OnGameEvent_player_hurt <- function (params)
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
	
	switch(Victim.GetZombieType())//Smoker = 1, Boomer = 2, Hunter = 3, Spitter = 4, Jockey = 5, Charger = 6, Witch = 7, Tank = 8, Survivor = 9
	{
		case 1:
		{
			foreach(func in this.OnTakeDamage_Post.Specials_Tank)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
				
			foreach(func in this.OnTakeDamage_Post.Specials)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
			
			foreach(func in this.OnTakeDamage_Post.Smoker)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
			break;
		}
		case 2:
		{
			foreach(func in this.OnTakeDamage_Post.Specials_Tank)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
				
			foreach(func in this.OnTakeDamage_Post.Specials)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
			
			foreach(func in this.OnTakeDamage_Post.Boomer)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
			break;
		}
		case 3:
		{
			foreach(func in this.OnTakeDamage_Post.Specials_Tank)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
				
			foreach(func in this.OnTakeDamage_Post.Specials)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
			
			foreach(func in this.OnTakeDamage_Post.Hunter)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
			break;
		}
		case 4:
		{
			foreach(func in this.OnTakeDamage_Post.Specials_Tank)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
				
			foreach(func in this.OnTakeDamage_Post.Specials)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
			
			foreach(func in this.OnTakeDamage_Post.Spitter)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
			break;
		}
		case 5:
		{
			foreach(func in this.OnTakeDamage_Post.Specials_Tank)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
				
			foreach(func in this.OnTakeDamage_Post.Specials)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
			
			foreach(func in this.OnTakeDamage_Post.Jockey)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
			break;
		}
		case 6:
		{
			foreach(func in this.OnTakeDamage_Post.Specials_Tank)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
				
			foreach(func in this.OnTakeDamage_Post.Specials)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
			
			foreach(func in this.OnTakeDamage_Post.Charger)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
			break;
		}
		case 8:
		{
			foreach(func in this.OnTakeDamage_Post.Specials_Tank)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
			
			foreach(func in this.OnTakeDamage_Post.Tank)
				func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
			break;
		}
		case 9:
		{
			if (NetProps.GetPropInt(Victim, "m_iTeamNum") == 2)
			{
				foreach(func in this.OnTakeDamage_Post.Survivor)
					func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
			}
			else
			{
				foreach(func in this.OnTakeDamage_Post.L4D1Survivor)
					func(Victim, userid, AttackerPlayer, AttackerEntity, AttackerID, dmg_health, type, hitgroup);
			}
			break;
		}
		default:
			break;
	}
}.bindenv(::EventLib)

__CollectEventCallbacks(::EventLib.OnTakeDamage_Post.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);