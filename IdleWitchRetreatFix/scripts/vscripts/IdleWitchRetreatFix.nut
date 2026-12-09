/*
	Idle Witch Retreat Fix by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::IdleWitchRetreatFix <-
{
	WitchCount = 0
	WitchAttackTarget = {}
	BotOfIdlePlayer = {}
	
	ChangeGrenadeOwner = function (Owner, Target)
	{
		//local ProjectileList = ["molotov_projectile", "pipe_bomb_projectile", "vomitjar_projectile", "grenade_launcher_projectile"];
		local ProjectileList = ["molotov_projectile", "vomitjar_projectile"];
		local FirePropList = ["inferno", "fire_cracker_blast"];
		
		for(local i = 0; i < 2; i++)
		{
			foreach (ent in HelperLib.GetEntities(ProjectileList[i]))
			{
				if(NetProps.GetPropEntity(ent, "m_hThrower") == Owner)
					NetProps.SetPropEntity(ent, "m_hThrower", Target);
			}
		}
		for(local i = 0; i < 1; i++)
		{
			foreach (ent in HelperLib.GetEntities(FirePropList[i]))
			{
				if(NetProps.GetPropEntity(ent, "m_hOwnerEntity") == Owner)
					NetProps.SetPropEntity(ent, "m_hOwnerEntity", Target);
			}
		}
	}
}

::IdleWitchRetreatFixEvents <-
{
	/*
	OnGameEvent_round_start_post_nav = function (params)
	{
		IdleWitchRetreatFixEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	*/
	OnGameEvent_witch_spawn = function (params)
	{
		IdleWitchRetreatFix.WitchCount++;
	}
	
	OnGameEvent_witch_harasser_set = function (params)
	{
		local Survivor = GetPlayerFromUserID(params.userid);
		
		IdleWitchRetreatFix.WitchAttackTarget[params.witchid] <- Survivor;
	}
	OnGameEvent_witch_killed = function (params)
	{
		IdleWitchRetreatFix.WitchCount--;
		
		if (params.witchid in IdleWitchRetreatFix.WitchAttackTarget)
			delete IdleWitchRetreatFix.WitchAttackTarget[params.witchid];
	}
	
	OnGameEvent_player_bot_replace = function (params)
	{
		local Survivor = GetPlayerFromUserID(params.player);
		local Bot = GetPlayerFromUserID(params.bot);
		
		IdleWitchRetreatFix.ChangeGrenadeOwner(Survivor, Bot);
		
		IdleWitchRetreatFix.BotOfIdlePlayer[params.player] <- Bot;
		
		if (Survivor.IsIncapacitated() || Survivor.IsHangingFromLedge())
		{
			foreach(witchid, harasser in IdleWitchRetreatFix.WitchAttackTarget)
			{
				if (harasser == Survivor)
				{
					local Witch = EntIndexToHScript(witchid);
					
					if(!Witch)
						continue;
					
					HelperLib.ForceWitchAttackSurvivor(Witch, Bot);
					IdleWitchRetreatFix.WitchAttackTarget[witchid] <- Bot;
				}
			}
		}
	}
	OnGameEvent_bot_player_replace = function (params)
	{
		local Survivor = GetPlayerFromUserID(params.player);
		local Bot = GetPlayerFromUserID(params.bot);
		
		IdleWitchRetreatFix.ChangeGrenadeOwner(Bot, Survivor);
		
		if (params.player in IdleWitchRetreatFix.BotOfIdlePlayer)
			delete IdleWitchRetreatFix.BotOfIdlePlayer[params.player];
		
		if (Survivor.IsIncapacitated() || Survivor.IsHangingFromLedge())
		{
			foreach(witchid, harasser in IdleWitchRetreatFix.WitchAttackTarget)
			{
				if (harasser == Bot)
				{
					local Witch = EntIndexToHScript(witchid);
					
					if(!Witch)
						continue;
					
					HelperLib.ForceWitchAttackSurvivor(Witch, Survivor);
					IdleWitchRetreatFix.WitchAttackTarget[witchid] <- Survivor;
					
					local Health = Survivor.GetHealth();
					if (Health > 50)
						Survivor.SetHealth(Health - 50);
					else if (Health > 1)
						Survivor.SetHealth(1);
				}
			}
		}
	}
	
	OnGameEvent_player_incapacitated = function (params) //Used for updating WitchAttackTarget table
	{
		if (!IdleWitchRetreatFix.WitchAttackTarget.len())
			return;
		
		if (!("attackerentid" in params)) 
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		
		if (!Player)
			return;
		if (!Player.IsSurvivor())
			return;
		
		local Witchid = params.attackerentid;
		local Witch = EntIndexToHScript(Witchid);
		
		if(!Witch)
			return;
		if (Witch.GetClassname() != "witch")
			return;
		
		IdleWitchRetreatFix.WitchAttackTarget[Witchid] <- Player;
	}
	OnGameEvent_player_death = function (params) //Used for updating WitchAttackTarget table
	{
		if (!IdleWitchRetreatFix.WitchAttackTarget.len())
			return;
		
		if(!("userid" in params))
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		
		if(!Player)
			return;
		if (!Player.IsSurvivor())
			return;
			
		foreach(witchid, harasser in IdleWitchRetreatFix.WitchAttackTarget)
		{
			if (harasser == Player)
			{
				IdleWitchRetreatFix.WitchAttackTarget[witchid] <- 0;
				break;
			}
		}
	}
	
	OnGameEvent_hegrenade_detonate = function (params) //Used for pipe bomb, oxygen tank and propane tank
	{
		if(!("userid" in params) || !IdleWitchRetreatFix.WitchCount)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		
		if (!Player)
			return;
		
		local Bot = params.userid in IdleWitchRetreatFix.BotOfIdlePlayer ? IdleWitchRetreatFix.BotOfIdlePlayer[params.userid] : null;
		
		if (!Bot)
			return;
		if (!Bot.IsValid())
			return;
		if (Bot.IsDead() || Bot.IsDying())
			return;
			
		foreach(ent in HelperLib.GetEntities("pipe_bomb_projectile"))
		{
			if(NetProps.GetPropEntity(ent, "m_hThrower") != Player)
				continue;
				
			local Gvec = ent.GetOrigin();
			
			foreach(witch in HelperLib.GetEntities("witch"))
			{
				local Witchid = witch.GetEntityIndex();
				if (Witchid in IdleWitchRetreatFix.WitchAttackTarget || NetProps.GetPropFloat(witch, "m_rage") >= 1.0)
					continue;
				
				local Wvec = witch.GetOrigin();
				
				if ((Gvec - Wvec).LengthSqr() <= 62500.0) //Means distance of 2 vectors <= 250
				{
					IdleWitchRetreatFix.WitchAttackTarget[Witchid] <- Bot;
					
					HelperLib.ForceWitchAttackSurvivor(witch, Bot);
				}
			}
		}
	}
	OnGameEvent_grenade_bounce = function (params) //Used for grenade launcher
	{
		if(!("userid" in params) || !IdleWitchRetreatFix.WitchCount)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		
		if (!Player)
			return;
		
		local Bot = params.userid in IdleWitchRetreatFix.BotOfIdlePlayer ? IdleWitchRetreatFix.BotOfIdlePlayer[params.userid] : null;
		
		if (!Bot)
			return;
		if (!Bot.IsValid())
			return;
		if (Bot.IsDead() || Bot.IsDying())
			return;
		
		foreach(ent in HelperLib.GetEntities("grenade_launcher_projectile"))
		{
			if(NetProps.GetPropEntity(ent, "m_hThrower") != Player)
				continue;
				
			local Gvec = ent.GetOrigin();
			
			foreach(witch in HelperLib.GetEntities("witch"))
			{
				local Witchid = witch.GetEntityIndex();
				if (Witchid in IdleWitchRetreatFix.WitchAttackTarget || NetProps.GetPropFloat(witch, "m_rage") >= 1.0)
					continue;
				
				local Wvec = witch.GetOrigin();
				
				if ((Gvec - Wvec).LengthSqr() <= 62500.0) //Means distance of 2 vectors <= 250
				{
					IdleWitchRetreatFix.WitchAttackTarget[Witchid] <- Bot;
					
					HelperLib.ForceWitchAttackSurvivor(witch, Bot);
				}
			}
		}
	}
}

__CollectEventCallbacks(::IdleWitchRetreatFixEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);