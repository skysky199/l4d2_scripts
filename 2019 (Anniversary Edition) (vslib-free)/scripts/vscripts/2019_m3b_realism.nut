//-----------------------------------------------------

if(Director.GetGameModeBase() != "realism")
{
	IncludeScript("2019_m3b_coop");
	return;
}

print("Initializing 2019_m3b realism vscript\n");

// April 2020: adjusting script difficulty for realism.
// bumped MaxSpecials from 2 to 3,
// decreased spawn delay by 10 seconds,
// allowed bosses in all maps.

if(this == g_MapScript)
{
	DirectorOptions <-
	{
		cm_MaxSpecials = 3
		MaxSpecials = 3
		//TankLimit = 0 // see below BUG note regarding this
	}
}
else
{
	function PlaySafeExitMusic() // Dynamic music stringing after exiting saferoom
	{
		// REMOVED, music post-fix string takes precedence
		//printf("2019: playing music\n");
		//EntFire("intromusic_exit01", "PlaySound");
		//EntFire("intromusic_exit02", "PlaySound");
	}

	function PlayHelicopterConvo() // Survivors spot helicopter
	{
		//EntFire("coach_spotchopper01", "Start", "", 4);
		EntFire("gambler_spotchopper01", "Start", "", 5);
		EntFire("mechanic_spotchopper01", "Start", "", 8);
		EntFire("producer_spotchopper01", "Start", "", 10);
		EntFire("gambler_spotchopper02", "Start", "", 13);
		EntFire("coach_spotchopper02", "Start", "", 16);
		EntFire("gambler_spotchopper03", "Start", "", 22);
	}

	function PlayFinaleRadioConvoGambler() // Finale radio conversations
	{
		EntFire("gambler_diaradio01", "Start");
		EntFire("gambler_diaradio02", "Start", "", 2);
		EntFire("vo1", "PlaySound", "", 5);
		EntFire("gambler_diaradio03", "Start", "", 10);
		EntFire("coach_diaradio04", "Start", "", 14);
		EntFire("elvebutton", "Enable", "", 14);
	}

	function PlayFinaleRadioConvoCoach()
	{
		EntFire("coach_diaradio01", "Start");
		EntFire("coach_diaradio02", "Start", "", 2.5);
		EntFire("vo1", "PlaySound", "", 6);
		EntFire("coach_diaradio03", "Start", "", 11.5);
		EntFire("coach_diaradio04", "Start", "", 16);
		EntFire("elvebutton", "Enable", "", 16);
	}

	function PlayFinaleRadioConvoMechanic()
	{
		EntFire("mechanic_diaradio01", "Start");
		EntFire("mechanic_diaradio02", "Start", "", 2);
		EntFire("mechanic_diaradio03", "Start", "", 4);
		EntFire("vo1", "PlaySound", "", 6.5);
		EntFire("mechanic_diaradio04", "Start", "", 12);
		EntFire("coach_diaradio04", "Start", "", 16);
		EntFire("elvebutton", "Enable", "", 16);
	}

	function PlayFinaleRadioConvoProducer()
	{
		EntFire("producer_diaradio01", "Start");
		EntFire("producer_diaradio02", "Start", "", 1);
		EntFire("producer_diaradio03", "Start", "", 3.5);
		EntFire("vo1", "PlaySound", "", 7.4);
		EntFire("producer_diaradio04", "Start", "", 13.5);
		EntFire("coach_diaradio04", "Start", "", 16.5);
		EntFire("elvebutton", "Enable", "", 16.5);
	}

	function InitFinale()
	{
		EntFire("elevator_arrow", "Skin", "1");
		EntFire("elvebutton", "addoutput", "skin 1");
		EntFire("elevator_attract_horde_snd", "PlaySound");
		EntFire("elevator_loop_snd", "PlaySound");
		EntFire("gamescript", "RunScriptCode", "EnableTanks()");
	}
	function PlayOutro() // Outro cinematic
	{
		EntFire("elevator_vo_timer", "Disable");
		EntFire("Credits_Fade", "Fade");
		EntFire("elvebutton", "FinaleEscapeForceSurvivorPositions", "", 2.5);
		EntFire("camera1", "Enable", "", 2.5);
		EntFire("fade_1", "Fade", "", 2.5);
		EntFire("helicopter_sound", "PlaySound"); // TODO - this sound is kinda bad...
		EntFire("vo4_cine", "PlaySound", "", 2.5);
		EntFire("copter", "SetAnimation", "4lift", 1.5);
		
		EntFire("heli_crash", "SetAnimation", "crash02", 4); // previously 27 second delay
		EntFire("Credits_Fade", "Fade", "", 6);
		EntFire("fade_1", "Fade", "", 8);
		EntFire("camera2", "Enable", "", 8);
		EntFire("explosion", "Start", "", 8); // just a smoke effect
		EntFire("vo5_crash", "PlaySound", "", 8);
		EntFire("vo5_crash", "Volume", "0", 11);

		EntFire("2", "Start", "", 15); // second particle effect
		EntFire("vo5_crash2", "PlaySound", "", 14);
		EntFire("Credits_Fade2", "Fade", "", 18.00);
		EntFire("helicopter_sound", "StopSound", "", 18);
		EntFire("elvebutton", "FinaleEscapeFinished", "", 18.15);
		EntFire("stats", "RollStatsCrawl", "", 18.15);
	}
	
	function SaveDirectorSettings() // Should be set before enabling/disabling infected
	{
		
	}

	function DisableInfected()
	{	
		//SessionOptions.cm_DominatorLimit <- 0;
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
		
		print("2019: disabling Infected\n");
	}

	function EnableInfected()
	{
		g_MapScript.DirectorOptions.cm_DominatorLimit <- 0; delete g_MapScript.DirectorOptions.cm_DominatorLimit;
		g_MapScript.DirectorOptions.cm_MaxSpecials <- 2;
		g_MapScript.DirectorOptions.MaxSpecials <- 2;
		g_MapScript.DirectorOptions.SmokerLimit <- 1;
		g_MapScript.DirectorOptions.BoomerLimit <- 1;
		g_MapScript.DirectorOptions.HunterLimit <- 1;
		g_MapScript.DirectorOptions.SpitterLimit <- 1;
		g_MapScript.DirectorOptions.JockeyLimit <- 1;
		g_MapScript.DirectorOptions.ChargerLimit <- 1;
		
		print("2019: enabling Infected\n");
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
		
		print("2019: enabling Special Infected\n");
	}

	function DisableTanks()
	{
		// BUG: we have to manually disable tanks to prevent spawning before the finale.
		// ADDED: we never allow Witch spawns after this function call, since this is the finale.
		g_MapScript.DirectorOptions.TankLimit <- 0;
		g_MapScript.DirectorOptions.cm_TankLimit <- 0;
		g_MapScript.DirectorOptions.WitchLimit <- 0;
		g_MapScript.DirectorOptions.cm_WitchLimit <- 0;
		
		print("2019: disabling Tanks\n");
	}

	function EnableTanks()
	{
		// BUG: we have to manually re-enable tanks for the finale.
		g_MapScript.DirectorOptions.TankLimit <- 0; delete g_MapScript.DirectorOptions.TankLimit;
		g_MapScript.DirectorOptions.cm_TankLimit <- 0; delete g_MapScript.DirectorOptions.cm_TankLimit;
		
		print("2019: enabling Tanks\n");
	}
}