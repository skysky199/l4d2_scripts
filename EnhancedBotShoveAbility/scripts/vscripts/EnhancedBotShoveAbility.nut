/*
	Enhanced Bot Shove Ability by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("CacheLib/Players");

local QAngleFromVector = ::HelperLib.QAngleFromVector.bindenv(::HelperLib);
local ForceButtons = ::HelperLib.ForceButtons.bindenv(::HelperLib);

::EnhancedBotShoveAbility <-
{
	Scanner = function(cache_players)
	{
		local Sur = [];
		local SurBots = [];
		local Specials = [];
		
		local player;
		foreach(idx, userid in cache_players)
		{
			player = GetPlayerFromUserID(userid);
			if(player)
			{
				if(player.IsDead() || player.IsDying())
					continue;
				
				if(player.IsSurvivor())
				{
					Sur.append(player);
					if(IsPlayerABot(player))
						SurBots.append(player);
				}
				else
				{
					Specials.append(player);
				}
			}
		}
		
		if(SurBots.len() == 0)
		{
			this.delay = 5.0;
			return true;
		}
		else
		{
			this.delay = 0.01;
		}
		
		local time = Time();
		local pos, vec;
		local infected;
		local skip;
		
		foreach(idx, bot in SurBots)
		{
			skip = false;
			
			if(bot.IsDominatedBySpecialInfected() || bot.IsIncapacitated())
				continue;
			if(NetProps.GetPropFloat(bot, "m_flNextShoveTime") > time)
				continue;
			
			pos = bot.EyePosition();
			
			foreach(idx, special in Specials)
			{
				if(special.IsStaggering())
					continue;
				
				switch(special.GetZombieType())
				{
					case 3: case 5:
					{
						if(NetProps.GetPropInt(special, "m_fFlags") & FL_ONGROUND)
							break;
						
						vec = special.GetCenter() - pos;
						vec.z += 25.0
						if(vec.LengthSqr() <= 10000.0)
						{
							bot.SnapEyeAngles(QAngleFromVector(vec));
							ForceButtons(bot, IN_ATTACK2, 0.01);
							skip = true;
						}
						break;
					}
				}
				
				if(skip)
					break;
			}
			
			if(skip)
				continue;
			
			foreach(idx, survivor in Sur)
			{
				if(survivor == bot)
					continue;
				
				infected = survivor.GetSpecialInfectedDominatingMe();
				if(!infected)
					continue;
				
				switch(infected.GetZombieType())
				{
					case 1: case 3: case 5: 
					{
						vec = survivor.GetCenter() - pos;
						if(vec.LengthSqr() <= 10000.0)
						{
							bot.SnapEyeAngles(QAngleFromVector(vec));
							ForceButtons(bot, IN_ATTACK2, 0.01);
							skip = true;
						}
						break;
					}
				}
				
				if(skip)
					break;
			}
		}
		
		return true;
	}
}

::EnhancedBotShoveAbilityEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		TimerLib.AddTimer(0.01, EnhancedBotShoveAbility.Scanner, CacheLib.Players, TIMER_REPEAT);
		
		EnhancedBotShoveAbilityEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_tongue_grab = function (params)
	{
		local Victim = GetPlayerFromUserID(params.victim);
		if(!Victim)
			return;
		if(!IsPlayerABot(Victim))
			return;
		
		local Attacker = GetPlayerFromUserID(params.userid);
		if(!Attacker)
			return;
		
		local vec = Attacker.GetCenter() - Victim.EyePosition();
		if(vec.LengthSqr() <= 10000.0)
		{
			Victim.SnapEyeAngles(QAngleFromVector(vec));
			ForceButtons(Victim, IN_ATTACK2, 0.01);
		}
	}
}

__CollectEventCallbacks(::EnhancedBotShoveAbilityEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);