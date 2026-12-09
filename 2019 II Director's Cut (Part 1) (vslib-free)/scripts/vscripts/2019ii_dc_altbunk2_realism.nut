//-----------------------------------------------------

if(Director.GetGameModeBase() != "realism")
{
	IncludeScript("2019ii_dc_altbunk2_coop");
	return;
}

print("Initiating 2019 II: Alt Bunker End Script realism\n");

Convars.SetValue( "director_afk_timeout", "999999" );

if(this == g_MapScript)
{
	DirectorOptions <-
	{
		SmokerLimit = 0
		JockeyLimit = 0
		BoomerLimit = 0
		HunterLimit = 0
		ChargerLimit = 0
		SpitterLimit = 0
		ZombieTankHealth = 5000
	}
}
else
{
	function TeleportSurvsRoom()
	{
		local ent = null;
		while(ent = Entities.FindByName( ent, "!coach" ))
		{
			ent.SetOrigin( Vector( 327, 6045, -127 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!rochelle" ))
		{
			ent.SetOrigin( Vector( 327, 6045, -127 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!nick" ))
		{
			ent.SetOrigin( Vector( 327, 6045, -127 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!ellis" ))
		{
			ent.SetOrigin( Vector( 327, 6045, -127 ) );
		}
	}

	function TeleportSurvsBoss1()
	{
		local ent = null;
		while(ent = Entities.FindByName( ent, "!coach" ))
		{
			ent.SetOrigin( Vector( 5992, -2330, -3302 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!rochelle" ))
		{
			ent.SetOrigin( Vector( 5992, -2330, -3302 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!nick" ))
		{
			ent.SetOrigin( Vector( 5992, -2330, -3302 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!ellis" ))
		{
			ent.SetOrigin( Vector( 5992, -2330, -3302 ) );
		}
	}

	function TeleportSurvsBoss2()
	{
		local ent = null;
		while(ent = Entities.FindByName( ent, "!coach" ))
		{
			ent.SetOrigin( Vector( -1056, 6974, -415 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!rochelle" ))
		{
			ent.SetOrigin( Vector( -1056, 6974, -415 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!nick" ))
		{
			ent.SetOrigin( Vector( -1056, 6974, -415 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!ellis" ))
		{
			ent.SetOrigin( Vector( -1056, 6974, -415 ) );
		}
		printl("teleported: Skipping to end");
	}

	function TeleportSurvsSafe()
	{
		local ent = null;
		while(ent = Entities.FindByName( ent, "!coach" ))
		{
			ent.SetOrigin( Vector( -1029, 1985, -387 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!rochelle" ))
		{
			ent.SetOrigin( Vector( -1029, 1985, -387 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!nick" ))
		{
			ent.SetOrigin( Vector( -1029, 1985, -387 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!ellis" ))
		{
			ent.SetOrigin( Vector( -1029, 1985, -387 ) );
		}
		
		printl("teleported: Skipping to beginning");
	}

	function DisableInfected()
	{
		g_MapScript.DirectorOptions.cm_CommonLimit <- 0;
        g_MapScript.DirectorOptions.CommonLimit <- 0;
		//g_MapScript.DirectorOptions.cm_DominatorLimit <- 0;
		g_MapScript.DirectorOptions.cm_MaxSpecials <- 0;
		g_MapScript.DirectorOptions.MaxSpecials <- 0;
		g_MapScript.DirectorOptions.SmokerLimit <- 0;
		g_MapScript.DirectorOptions.BoomerLimit <- 0;
		g_MapScript.DirectorOptions.HunterLimit <- 0;
		g_MapScript.DirectorOptions.SpitterLimit <- 0;
		g_MapScript.DirectorOptions.JockeyLimit <- 0;
		g_MapScript.DirectorOptions.ChargerLimit <- 0;
		g_MapScript.DirectorOptions.WitchLimit <- 0;
        g_MapScript.DirectorOptions.cm_WitchLimit <- 0;
        g_MapScript.DirectorOptions.TankLimit <- 0;
        g_MapScript.DirectorOptions.cm_TankLimit <- 0;
		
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
		
		print("Disabling Infected \n");
	}
	
	function EnableInfected()
	{
		if ( Director.GetGameMode() == "survival" )
		{
			g_MapScript.DirectorOptions.cm_CommonLimit <- 30; delete g_MapScript.DirectorOptions.cm_CommonLimit;
			g_MapScript.DirectorOptions.CommonLimit <- 30; delete g_MapScript.DirectorOptions.CommonLimit;
			g_MapScript.DirectorOptions.cm_TankLimit <- 0; delete g_MapScript.DirectorOptions.cm_TankLimit;
			g_MapScript.DirectorOptions.TankLimit <- 0; delete g_MapScript.DirectorOptions.TankLimit;
		}
		else
		{
			g_MapScript.DirectorOptions.cm_CommonLimit <- 30; delete g_MapScript.DirectorOptions.cm_CommonLimit;
			g_MapScript.DirectorOptions.CommonLimit <- 30; delete g_MapScript.DirectorOptions.CommonLimit;
			g_MapScript.DirectorOptions.cm_TankLimit <- 0; delete g_MapScript.DirectorOptions.cm_TankLimit;
			g_MapScript.DirectorOptions.TankLimit <- 0; delete g_MapScript.DirectorOptions.TankLimit;
		}
		
		print("Enabling Infected \n");
	}

	function BeginFinale()
	{
		Director.ResetMobTimer();
		Msg("Starting finale\n");
		Convars.SetValue( "director_panic_forever", "1" );
		EntFire( "director", "ForcePanicEvent" );
	}

	function EndFinale()
	{
		Director.ResetMobTimer();
		Convars.SetValue( "director_panic_forever", "0" );
		Msg("Ending finale\n");
	}
}

::GameEvents_2019II <- 
{
	OnGameEvent_player_say = function (params)
	{
		local text = params.text;
		if(text == "!yee" || text == "/yee")
		{
			EntFire("intro_joke_relay", "Trigger", "");
			printl("Triggering Alternate Joke Ending");
		}
	}
}

__CollectEventCallbacks(::GameEvents_2019II, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);