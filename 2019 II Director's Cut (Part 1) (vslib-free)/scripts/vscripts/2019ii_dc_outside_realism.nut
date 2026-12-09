//-----------------------------------------------------

if(Director.GetGameModeBase() != "realism")
{
	IncludeScript("2019ii_dc_outside_coop");
	return;
}

printl("Initiating 2019 II: Outside Script realism\n");

Convars.SetValue( "director_afk_timeout", "999999" );

if(this == g_MapScript)
{
	DirectorOptions <-
	{
		// This turns off tanks and witches.
		ProhibitBosses = true
	}
}
else
{
	function StaggerSurvivors()
	{
		local ent = null;
		while(ent = Entities.FindByName( ent, "!nick" ))
		{
			ent.Stagger(Vector(0,0,0));
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!coach" ))
		{
			ent.Stagger(Vector(0,0,0));
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!rochelle" ))
		{
			ent.Stagger(Vector(0,0,0));
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!ellis" ))
		{
			ent.Stagger(Vector(0,0,0));
		}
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
	 
	::Restore_cm_MaxSpecials <- null;
	::Restore_MaxSpecials <- null;
	::Restore_cm_CommonLimit <- null;
	::Restore_CommonLimit <- null;
	::Restore_SmokerLimit <- null;
	::Restore_BoomerLimit <- null;
	::Restore_HunterLimit <- null;
	::Restore_SpitterLimit <- null;
	::Restore_JockeyLimit <- null;
	::Restore_ChargerLimit <- null;
	::Restore_WitchLimit <- null;
	::Restore_cm_WitchLimit <- null;
	::Restore_TankLimit <- null;
	::Restore_cm_TankLimit <- null;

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

	function TeleportDean()
	{
		local ent = Entities.FindByName( ent, "dean_cinemodel" );
		ent.SetOrigin( Vector( 653.193420, 5873.770996, 65.031250 ) );
	}

	function ReturnDean()
	{
		local ent = Entities.FindByName( ent, "dean_cinemodel" );
		ent.SetOrigin( Vector( -264.791931, 2410.122070, 78.031250 ) );
	}


	function TeleportCoach1()
	{
		local ent = null;
		while(ent = Entities.FindByName( ent, "!coach" ))
		{
			ent.SetOrigin( Vector( -124.373230, 2393.091797, 65.031250 ) );
			//ent.SetAngles( QAngle(0.241891, 88.562187, -0.000109) );
		}
	}

	function TeleportPlayersAlt()
	{
		local ent = null;
		while(ent = Entities.FindByName( ent, "!coach" ))
		{
			ent.SetOrigin( Vector( -115.997421, 4170.175293, 65.031250 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!rochelle" ))
		{
			ent.SetOrigin( Vector( -115.997421, 4170.175293, 65.031250 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!nick" ))
		{
			ent.SetOrigin( Vector( -115.997421, 4170.175293, 65.031250 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!ellis" ))
		{
			ent.SetOrigin( Vector( -115.997421, 4170.175293, 65.031250 ) );
		}
	}

	function TeleportPlayersAltBunk()
	{
		local ent = null;
		while(ent = Entities.FindByName( ent, "!coach" ))
		{
			ent.SetOrigin( Vector( 653.193420, 5873.770996, 65.031250 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!rochelle" ))
		{
			ent.SetOrigin( Vector( 653.193420, 5873.770996, 65.031250 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!nick" ))
		{
			ent.SetOrigin( Vector( 653.193420, 5873.770996, 65.031250 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!ellis" ))
		{
			ent.SetOrigin( Vector( 653.193420, 5873.770996, 65.031250 ) );
		}
	}

	function TeleportPlayersReg()
	{
		local ent = null;
		while(ent = Entities.FindByName( ent, "!coach" ))
		{
			ent.SetOrigin( Vector( 1572, 3538, -197 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!rochelle" ))
		{
			ent.SetOrigin( Vector( 1572, 3538, -197 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!nick" ))
		{
			ent.SetOrigin( Vector( 1572, 3538, -197 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!ellis" ))
		{
			ent.SetOrigin( Vector( 1572, 3538, -197 ) );
		}
	}
}