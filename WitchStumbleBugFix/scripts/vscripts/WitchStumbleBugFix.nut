/*
	Witch Stumble Bug Fix by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D & L4D2] Witch Stumble Bug Fix
*	Author	:	SilverShot
*	Descrp	:	Prevents the Witch from sometimes infinite stumbling when hit by an explosion.
*	Link	:	https://forums.alliedmods.net/showthread.php?p=2843202
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=Silvers
*/

::WitchStumbleBugFix <-
{
	Timing = {}
	
	ForceStop = function(Witch, ID, Timing)
	{
		if(WitchStumbleBugFix.Timing[ID] - Timing >= 0.01)
			return;
		
		if(NetProps.GetPropInt(Witch, "m_lifeState") != 0)
			return;
		
		local Anim = Witch.GetSequence();
		if(Anim >= 44 && Anim <= 51)
		{
			NetProps.SetPropFloat(Witch, "m_flCycle", 1.0);
			//Witch.SetSequence(6);
		}
	}
}

::WitchStumbleBugFixEvents <-
{
	OnGameEvent_witch_spawn = function (params)
    {
		WitchStumbleBugFix.Timing[params.witchid] <- 0.0;
    }
	
	OnGameEvent_infected_hurt = function (params)
	{
		local type = "type" in params ? params.type : 0;
		
		if(type & 64)//DMG_BLAST
		{
			local entityid = params.entityid;
			local Witch = EntIndexToHScript(params.entityid);
			if(!Witch)
				return;
			if(Witch.GetClassname() != "witch")
				return;
			
			local Timing = entityid in WitchStumbleBugFix.Timing ? WitchStumbleBugFix.Timing[entityid] : 0.0;
			local GameTime = Time();
			
			if(Timing < GameTime)
			{
				Timing = GameTime + 1.0;
				WitchStumbleBugFix.Timing[entityid] <- Timing;
				DoEntFire("!self", "RunScriptCode", format("::WitchStumbleBugFix.ForceStop(self, %d, %f);", entityid, Timing), 2.5, null, Witch);
			}
		}
	}
	OnGameEvent_entity_shoved = function (params)
	{
		local entityid = params.entityid;
		local Witch = EntIndexToHScript(params.entityid);
		if(!Witch)
			return;
		if(Witch.GetClassname() != "witch")
			return;
		
		local Timing = entityid in WitchStumbleBugFix.Timing ? WitchStumbleBugFix.Timing[entityid] : 0.0;
		local GameTime = Time();
		
		if(Timing < GameTime)
		{
			Timing = GameTime + 1.0;
			WitchStumbleBugFix.Timing[entityid] <- Timing;
			DoEntFire("!self", "RunScriptCode", format("::WitchStumbleBugFix.ForceStop(self, %d, %f);", entityid, Timing), 2.5, null, Witch);
		}
	}
}

__CollectEventCallbacks(::WitchStumbleBugFixEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);