/*
	Jockey Ride Damage Delay Fix by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnTakeDamage");

::JockeyRideDamageDelayFix <-
{
	z_jockey_ride_damage = 4.0
	z_jockey_ride_damage_delay = 1.0
	z_jockey_ride_damage_interval = 1.0
	z_jockey_ride_damage_real = 4.0
	
	AllowDamage = {}
	
	Damage = function(jockey, victimid)
	{
		local victim = GetPlayerFromUserID(victimid);
		
		if(victim)
		{
			if(NetProps.GetPropEntity(victim, "m_jockeyAttacker") == jockey)
			{
				this.AllowDamage[victimid] <- true;
				victim.TakeDamage(this.z_jockey_ride_damage_real, 128, jockey);
				this.AllowDamage[victimid] <- false;
				
				DoEntFire("!self", "RunScriptCode", format("::JockeyRideDamageDelayFix.Damage(self, %d)", victimid), this.z_jockey_ride_damage_interval, null, jockey);
			}
		}
	}
}

::JockeyRideDamageDelayFix.Damage = ::JockeyRideDamageDelayFix.Damage.bindenv(::JockeyRideDamageDelayFix)

::JockeyRideDamageDelayFixEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		JockeyRideDamageDelayFix.z_jockey_ride_damage <- Convars.GetFloat("z_jockey_ride_damage");
		JockeyRideDamageDelayFix.z_jockey_ride_damage_delay <- Convars.GetFloat("z_jockey_ride_damage_delay");
		JockeyRideDamageDelayFix.z_jockey_ride_damage_interval <- Convars.GetFloat("z_jockey_ride_damage_interval");
		
		switch(GetDifficulty())
		{
			case 2:
			{
				JockeyRideDamageDelayFix.z_jockey_ride_damage_real <- JockeyRideDamageDelayFix.z_jockey_ride_damage * 2.0;
				break;
			}
			case 3:
			{
				JockeyRideDamageDelayFix.z_jockey_ride_damage_real <- JockeyRideDamageDelayFix.z_jockey_ride_damage * 3.0;
				break;
			}
			default:
			{
				JockeyRideDamageDelayFix.z_jockey_ride_damage_real <- JockeyRideDamageDelayFix.z_jockey_ride_damage.tofloat();
				break;
			}
		}
		
		DoEntFire("!self", "RunScriptCode", @"
		JockeyRideDamageDelayFix.z_jockey_ride_damage <- Convars.GetFloat(""z_jockey_ride_damage"");
		JockeyRideDamageDelayFix.z_jockey_ride_damage_delay <- Convars.GetFloat(""z_jockey_ride_damage_delay"");
		JockeyRideDamageDelayFix.z_jockey_ride_damage_interval <- Convars.GetFloat(""z_jockey_ride_damage_interval"");
		switch(GetDifficulty())
		{
			case 2:
			{
				JockeyRideDamageDelayFix.z_jockey_ride_damage_real <- JockeyRideDamageDelayFix.z_jockey_ride_damage * 2.0;
				break;
			}
			case 3:
			{
				JockeyRideDamageDelayFix.z_jockey_ride_damage_real <- JockeyRideDamageDelayFix.z_jockey_ride_damage * 3.0;
				break;
			}
			default:
			{
				JockeyRideDamageDelayFix.z_jockey_ride_damage_real <- JockeyRideDamageDelayFix.z_jockey_ride_damage.tofloat();
				break;
			}
		}", 1.0, null, Entities.First());
		
		//JockeyRideDamageDelayFixEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_difficulty_changed = function (params)
	{
		switch(params.newDifficulty)
		{
			case 2:
			{
				JockeyRideDamageDelayFix.z_jockey_ride_damage_real <- JockeyRideDamageDelayFix.z_jockey_ride_damage * 2.0;
				break;
			}
			case 3:
			{
				JockeyRideDamageDelayFix.z_jockey_ride_damage_real <- JockeyRideDamageDelayFix.z_jockey_ride_damage * 3.0;
				break;
			}
			default:
			{
				JockeyRideDamageDelayFix.z_jockey_ride_damage_real <- JockeyRideDamageDelayFix.z_jockey_ride_damage.tofloat();
				break;
			}
		}
	}
	
	OnGameEvent_jockey_ride = function (params)
	{
		local victim = params.victim;
		local userid = params.userid;
		
		local Player = GetPlayerFromUserID(victim);
		local Jockey = GetPlayerFromUserID(userid);
		
		if(!Player || !Jockey)
			return;
		
		this.AllowDamage[victim] <- false;
		DoEntFire("!self", "RunScriptCode", format("::JockeyRideDamageDelayFix.Damage(self, %d)", victim), this.z_jockey_ride_damage_delay, null, Jockey);
	}.bindenv(::JockeyRideDamageDelayFix)
	OnGameEvent_jockey_ride_end = function (params)
	{
		if(params.rawin("victim"))
		{
			local victim = params.victim;
			if(this.AllowDamage.rawin(victim))
				delete this.AllowDamage[victim];
		}
	}.bindenv(::JockeyRideDamageDelayFix)
}

__CollectEventCallbacks(::JockeyRideDamageDelayFixEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Survivor.JockeyRideDamageDelayFix <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(this.AllowDamage.rawin(VictimID))
	{
		if(this.AllowDamage[VictimID])
			return;
	}
	else 
		return;
	
	if(AttackerPlayer && NetProps.GetPropEntity(Victim, "m_jockeyAttacker") == AttackerPlayer)
	{
		damagetable.DamageDone = -1.0;
	}
}.bindenv(::JockeyRideDamageDelayFix)