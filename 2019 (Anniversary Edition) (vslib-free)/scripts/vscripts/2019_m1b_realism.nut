//-----------------------------------------------------

if(Director.GetGameModeBase() != "realism")
{
	IncludeScript("2019_m1b_coop");
	return;
}

printl("Initializing 2019_m1b realism vscript\n");

// April 2020: adjusting script difficulty for realism.
// bumped MaxSpecials from 2 to 3,
// decreased spawn delay by 10 seconds,
// allowed bosses in all maps.

if(this == g_MapScript)
{
	DirectorOptions <-
	{
		ProhibitBosses = false
		cm_MaxSpecials = 3
		MaxSpecials = 3
		SmokerLimit = 1
		BoomerLimit = 1
		HunterLimit = 1
		SpitterLimit = 1
		JockeyLimit = 1
		ChargerLimit = 1
	}
}
else
{
	function PlaySafeExitMusic() // Dynamic music stringing after exiting initial saferoom
	{
		printl("2019: playing music\n");
		EntFire("intromusic_exit01", "PlaySound");
		EntFire("intromusic_exit02", "PlaySound");
	}
	
	function SaveDirectorSettings() // Should be set before enabling/disabling infected
	{
		
	}
	
	function DisableInfected()
	{	
		g_MapScript.DirectorOptions.cm_DominatorLimit <- 0;
		g_MapScript.DirectorOptions.cm_MaxSpecials <- 0;
		g_MapScript.DirectorOptions.MaxSpecials <- 0;
		g_MapScript.DirectorOptions.SmokerLimit <- 0;
		g_MapScript.DirectorOptions.BoomerLimit <- 0;
		g_MapScript.DirectorOptions.HunterLimit <- 0;
		g_MapScript.DirectorOptions.SpitterLimit <- 0;
		g_MapScript.DirectorOptions.JockeyLimit <- 0;
		g_MapScript.DirectorOptions.ChargerLimit <- 0;
		g_MapScript.DirectorOptions.SpecialRespawnInterval <- 999999; // BUG: if we EnableInfected without this line, all SI will immediately spawn.
		g_MapScript.DirectorOptions.cm_SpecialRespawnInterval <- 999999;
		
		local entity = null;
		while(entity = Entities.FindByClassname(entity, "player"))
		{
			if(!entity.IsSurvivor() && IsPlayerABot(entity))
			{
				DoEntFire("!self", "Kill", "", 0.0, null, entity);
			}
		}
		
		entity = null;
		while(entity = Entities.FindByClassname(entity, "infected"))
		{
			DoEntFire("!self", "Kill", "", 0.0, null, entity);
		}
		
		entity = null;
		while(entity = Entities.FindByClassname(entity, "witch"))
		{
			DoEntFire("!self", "Kill", "", 0.0, null, entity);
		}
		
		printl("2019: disabling Infected\n");
	}

	function EnableInfected()
	{
		g_MapScript.DirectorOptions.cm_DominatorLimit <- 0; delete g_MapScript.DirectorOptions.cm_DominatorLimit;//skysky199: you forgot about this.
		g_MapScript.DirectorOptions.cm_MaxSpecials <- 3;
		g_MapScript.DirectorOptions.MaxSpecials <- 3;
		g_MapScript.DirectorOptions.SmokerLimit <- 1;
		g_MapScript.DirectorOptions.BoomerLimit <- 1;
		g_MapScript.DirectorOptions.HunterLimit <- 1;
		g_MapScript.DirectorOptions.SpitterLimit <- 1;
		g_MapScript.DirectorOptions.JockeyLimit <- 1;
		g_MapScript.DirectorOptions.ChargerLimit <- 1;
		
		/*
		skysky199: didn’t you say bosses would be allowed in all maps? 
		// ADDED: never allow Boss spawns after this function call, extra protection.
		g_MapScript.DirectorOptions.TankLimit <- 0;
		g_MapScript.DirectorOptions.cm_TankLimit <- 0;
		g_MapScript.DirectorOptions.WitchLimit <- 0;
		g_MapScript.DirectorOptions.cm_WitchLimit <- 0;
		*/
		
		printl("2019: enabling Infected\n");
	}

	function EnableSpecialInfected()
	{
		// BUG: we have to manually re-enable special infected at a defined trigger in the map for pacing. See above comment
		
		// "Advanced" and "Expert" difficulties have lower respawn intervals
		local difficulty = DirectorScript.GetDifficulty();
		if ( difficulty == 2 || difficulty == 3)
		{
			g_MapScript.DirectorOptions.cm_SpecialRespawnInterval <- 20;
			g_MapScript.DirectorOptions.SpecialRespawnInterval <- 20;
		}
		else
		{
			g_MapScript.DirectorOptions.cm_SpecialRespawnInterval <- 30;
			g_MapScript.DirectorOptions.SpecialRespawnInterval <- 30;
		}
		
		printl("2019: enabling Special Infected\n");
	}
}