/*
	SI Head-Step Kill by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::SIHeadStepKill <-
{
	Settings = 
	{
		Targets = 63
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("SIHeadStepKill/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Targets = 63"
			]
			HelperLib.SaveTable("SIHeadStepKill/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in SIHeadStepKill.Settings)
				{
					SIHeadStepKill.Settings[name] = val;
				}
			}
		}
		
		SIHeadStepKill.Settings.Targets = SIHeadStepKill.Settings.Targets.tointeger();
		
		SIHeadStepKill.ValidZC = SIHeadStepKill.Settings.Targets << 1;
		
		delete LoadSettings;
	}
	
	Survivors = []
	UpdateSurvivors = function()
	{
		this.Survivors.clear();
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsSurvivor())
				this.Survivors.append(player);
		}
	}
	
	ValidZC = 126
	
	CheckGroundEntity = function(world)
	{
		local ground;
		foreach(idx, player in this.Survivors)
		{
			if(!player.IsValid())
				continue;
			if(!player.IsSurvivor())
				continue;
			
			ground = NetProps.GetPropEntity(player, "m_hGroundEntity");
			if(!ground)
				continue;
			if(ground == world)
				continue;
			switch(ground.GetClassname())
			{
				case "player":
				{
					if(ground.IsSurvivor())
						continue;
					if((1 << ground.GetZombieType()) & this.ValidZC)
						break;
					
					continue;
				}
				case "witch":
				{
					if((1 << 7) & this.ValidZC)
						break;
					
					continue;
				}
				default:
					continue;
			}
			
			ground.TakeDamage(ground.GetHealth(), 0, player);
		}
		
		DoEntFire("!self", "RunScriptCode", "::SIHeadStepKill.CheckGroundEntity(self)", 0.01, null, world);
	}
}

::SIHeadStepKillEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		SIHeadStepKill.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", "::SIHeadStepKill.UpdateSurvivors()", 1.0, null, Entities.First());
		DoEntFire("!self", "RunScriptCode", "::SIHeadStepKill.CheckGroundEntity(self)", 1.0, null, Entities.First());
		
		SIHeadStepKillEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_team = function (params)
    {
		if(params.team == 2 || params.team == 4)
			DoEntFire("!self", "RunScriptCode", "::SIHeadStepKill.UpdateSurvivors()", 0.01, null, Entities.First());
    }
}

__CollectEventCallbacks(::SIHeadStepKillEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);