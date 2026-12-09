//-----------------------------------------------------

if(Director.GetGameModeBase() != "realism")
{
	IncludeScript("2019ii_dc_bunker3_coop");
	return;
}

print("Initiating 2019 II: End Script realism\n");

Convars.SetValue( "director_afk_timeout", "999999" );

if(this == g_MapScript)
{
	
}
else
{
	function DisableBotMovement()
	{
		Convars.SetValue( "sb_move", "0" );
	}

	function EnableBotMovement() //Patched in 10-12-15
	{
		Convars.SetValue( "sb_move", "1" );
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
	
	function SaveDirectorSettings()
	{
		//Should be fired before enabling/disabling infected
		
	}

	function EnableInfected()
	{
		if ( Director.GetGameMode() == "survival" )
		{
			g_MapScript.DirectorOptions.cm_CommonLimit <- 30;
			g_MapScript.DirectorOptions.CommonLimit <- 30;
			g_MapScript.DirectorOptions.cm_MaxSpecials <- 8;
			g_MapScript.DirectorOptions.MaxSpecials <- 8;
			g_MapScript.DirectorOptions.SmokerLimit <- 4;
			g_MapScript.DirectorOptions.BoomerLimit <- 2;
			g_MapScript.DirectorOptions.HunterLimit <- 3;
			g_MapScript.DirectorOptions.SpitterLimit <- 3;
			g_MapScript.DirectorOptions.JockeyLimit <- 2;
			g_MapScript.DirectorOptions.ChargerLimit <- 2;
			g_MapScript.DirectorOptions.cm_WitchLimit <- 0;
			g_MapScript.DirectorOptions.WitchLimit <- 0;
			g_MapScript.DirectorOptions.cm_TankLimit <- 0;
			g_MapScript.DirectorOptions.TankLimit <- 0;
		}
		else
		{
			g_MapScript.DirectorOptions.cm_CommonLimit <- 30;
			g_MapScript.DirectorOptions.CommonLimit <- 30;
			g_MapScript.DirectorOptions.cm_MaxSpecials <- 2;
			g_MapScript.DirectorOptions.MaxSpecials <- 2;
			g_MapScript.DirectorOptions.SmokerLimit <- 1;
			g_MapScript.DirectorOptions.BoomerLimit <- 1;
			g_MapScript.DirectorOptions.HunterLimit <- 1;
			g_MapScript.DirectorOptions.SpitterLimit <- 1;
			g_MapScript.DirectorOptions.JockeyLimit <- 1;
			g_MapScript.DirectorOptions.ChargerLimit <- 1;
			g_MapScript.DirectorOptions.cm_WitchLimit <- 0;
			g_MapScript.DirectorOptions.WitchLimit <- 0;
			g_MapScript.DirectorOptions.cm_TankLimit <- 0;
			g_MapScript.DirectorOptions.TankLimit <- 0;
		}
		
		print("Enabling Infected \n");
	}

	function TeleportNick()
	{
		local ent = null;
		while(ent = Entities.FindByName( ent, "!nick" ))
		{
			ent.SetOrigin( Vector( -2220, -2570, 831 ) );
			//ent.SetAngles( QAngle(0.241891, 88.562187, -0.000109) );
		}
	}

	function TeleportSurvs()
	{
		local ent = null;
		while(ent = Entities.FindByName( ent, "!coach" ))
		{
			ent.SetOrigin( Vector( -2220, -2570, 831 ) );
			//ent.SetAngles( QAngle(0.241891, 88.562187, -0.000109) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!rochelle" ))
		{
			ent.SetOrigin( Vector( -2220, -2570, 831 ) );
			//ent.SetAngles( QAngle(0.241891, 88.562187, -0.000109) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!nick" ))
		{
			ent.SetOrigin( Vector( -2220, -2570, 831 ) );
			//ent.SetAngles( QAngle(0.241891, 88.562187, -0.000109) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!ellis" ))
		{
			ent.SetOrigin( Vector( -2220, -2570, 831 ) );
			//ent.SetAngles( QAngle(0.241891, 88.562187, -0.000109) );
		}
	}
}