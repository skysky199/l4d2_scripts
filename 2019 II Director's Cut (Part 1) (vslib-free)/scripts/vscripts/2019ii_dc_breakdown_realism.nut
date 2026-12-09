//-----------------------------------------------------

if(Director.GetGameModeBase() != "realism")
{
	IncludeScript("2019ii_dc_breakdown_coop");
	return;
}

Msg("Initiating 2019II_DC_Breakdown realism\n");

Convars.SetValue( "director_afk_timeout", "999999" );

if ( Convars.GetFloat( "director_panic_forever" ) != 0 )
	Convars.SetValue( "director_panic_forever", "0" );
	
if(this == g_MapScript)
{
	DirectorOptions <-
	{
		// This turns off tanks and witches.
		ProhibitBosses = true
		CommonLimit = 0
		LockTempo = true
		MobSpawnMinTime = 7
		MobSpawnMaxTime = 15
		MobMinSize = 10
		MobMaxSize = 30
		MobMaxPending = 30
		SustainPeakMinTime = 5
		SustainPeakMaxTime = 10
		RelaxMinInterval = 1
		RelaxMaxInterval = 5
		RelaxMaxFlowTravel = 50
		SpecialInitialSpawnDelayMin = 60
		SpecialInitialSpawnDelayMax = 70
		SpecialRespawnInterval = 15.0
		PreferredMobDirection = 0 //SPAWN_ANYWHERE
		ZombieSpawnRange = 2500
	}
	
	//Msg("MapOptions Check\n");
	Msg("DirectorOptions Check\n");
	
	MapState <-
	{
		PauseTimer = false
		CooldownTimer = 80 //45
		CooldownActive = false
		AssaultTimer = 200 //120
		AssaultActive = false
	}
	
	Msg("MapState Check\n");
	
	//This tells the scavenger HUD how many cans it needs to show.
	function GetScavengeDifficulty()
	{
		Msg("Checking Scavenge Difficulty\n");
		local difficulty = DirectorScript.GetDifficulty();
		if ( difficulty == 0 )
		{
			EntFire( "scav_display", "SetTotalItems", "4" )
		}
		else if ( difficulty == 1 )
		{
			EntFire( "scav_display", "SetTotalItems", "4" )
			Msg("Normal difficulty scavenge checked\n");
		}
		else if ( difficulty == 2 )
		{
			EntFire( "scav_display", "SetTotalItems", "4" )
		}
		else if ( difficulty == 3 )
		{
			EntFire( "scav_display", "SetTotalItems", "4" )
		}
	}
	
	//Fires every time the players pour a can in
	function GasCanPoured()
	{
		CheckCansNeeded();
		NumCansNeeded;
		GasCansPoured++
		Msg(" Poured: " + GasCansPoured + "\n") 
		CheckTotalGasCans();
	}
	
	function CheckCansNeeded()
	{
		Msg("NumCans Check\n");
		local difficulty = DirectorScript.GetDifficulty();
		if ( difficulty == 0 )
		{
			NumCansNeeded <- 4
			Msg("You need four cans\n");
		}
		else if ( difficulty == 1)
		{
			NumCansNeeded <- 4
			Msg("You need six cans\n");
		}
		else if ( difficulty == 2 )
		{
			NumCansNeeded <- 4
			Msg("You need eight cans\n");
		}
		else if ( difficulty == 3 )
		{
			NumCansNeeded <- 4
			Msg("You need ten cans\n");
		}
	}
	
	GasCansPoured <- 0
	Msg("GasCansPoured Check\n");

	function StartCooldown()
	{
		g_MapScript.DirectorOptions.CommonLimit <- 0;
		Msg("Starting cooldown\n");
		EntFire("midwave_mus2", "PlaySound");
		EntFire("mus_assault2", "StopSound");
		Convars.SetValue( "director_panic_forever", "0" );
		if ( SessionState.PauseTimer == false )
		{
			EntFire("music_buildtension2", "PlaySound", "", 40.0);
			EntFire("music_buildtension2", "Volume", "10");
			EntFire("midwave_mus2", "StopSound", "", 40.0);
		}

		g_MapScript.MapState.CooldownTimer = 60;
		g_MapScript.MapState.AssaultActive = false;
		g_MapScript.MapState.CooldownActive = true;
		local random_tank = RandomInt( 0, 3 );
		if ( random_tank == 0 )
		{
			EntFire( "random_tank_event", "SpawnZombie" );
			Msg("Tank has spawned, pausing timer\n");
			g_MapScript.MapState.PauseTimer = true;
		}
	}

	function StartAssault()
	{
		CheckDifficulty();
		GetScavengeDifficulty();
		Director.ResetMobTimer();
		Msg("Starting assault\n");
		EntFire("mus_assault2", "PlaySound");
		EntFire("music_buildtension2", "StopSound");
		EntFire("music_buildtension2", "Volume", "0");
		Convars.SetValue( "director_music_dynamic_mob_size", "70" );
		Convars.SetValue( "director_music_dynamic_mobstop_size", "70" );
		Convars.SetValue( "director_panic_forever", "1" );
		EntFire( "director", "ForcePanicEvent" );
		g_MapScript.MapState.AssaultTimer = 200;
		g_MapScript.MapState.CooldownActive = false;
		g_MapScript.MapState.AssaultActive = true;
	}

	function CheckDifficulty()
	{
		CheckCansNeeded();
		Msg("Checking game difficulty\n");
		local difficulty = DirectorScript.GetDifficulty();
		if ( difficulty == 0 )
		{
			g_MapScript.DirectorOptions.CommonLimit <- 10;
			EntFire("difficultycheck_easynormal", "Trigger");
			g_MapScript.DirectorOptions.SpecialRespawnInterval = 30.0
			Msg("Easy difficulty checked\n");
			g_MapScript.MapState.AssaultTimer = 100;
			g_MapScript.MapState.CooldownTimer = 60;
		}
		else if ( difficulty == 1)
		{
			g_MapScript.DirectorOptions.CommonLimit <- 15;
			EntFire("difficultycheck_easynormal", "Trigger");
			g_MapScript.DirectorOptions.SpecialRespawnInterval = 20.0
			Msg("Normal difficulty checked\n");
			g_MapScript.MapState.AssaultTimer = 150;
			g_MapScript.MapState.CooldownTimer = 50;
		}
		else if ( difficulty == 2 )
		{
			g_MapScript.DirectorOptions.CommonLimit <- 20;
			g_MapScript.DirectorOptions.SpecialRespawnInterval = 15.0
			Msg("Advanced difficulty checked\n");
			g_MapScript.MapState.AssaultTimer = 175;
			g_MapScript.MapState.CooldownTimer = 40;
		}
		else if ( difficulty == 3 )
		{
			g_MapScript.DirectorOptions.CommonLimit <- 30;
			g_MapScript.DirectorOptions.SpecialRespawnInterval = 10.0
			Msg("Expert difficulty checked\n");
			g_MapScript.MapState.AssaultTimer = 200;
			g_MapScript.MapState.CooldownTimer = 35;
		}
	}

	//Cross checks with how many cans you have poured in vs how many you need
	function CheckTotalGasCans()
	{
		NumCansNeeded;
		if ( GasCansPoured == NumCansNeeded )
		{
			EntFire( "AdvanceStageRelay", "Trigger" )
			Msg("Advancing to final stage \n");
		}
		
		else if (GasCansPoured <= NumCansNeeded )
		{
			Msg("You need " + NumCansNeeded + " cans \n");
		}
		
		else if (GasCansPoured >= NumCansNeeded )
		{
			Msg("Well you somehow hacked the map. Congrats. 2019 III will come in 2016. \n");
		}
	}
	
	//Updates timers for assault and cooldown
	function Update()
	{
		if ( g_MapScript.MapState.AssaultActive )
		{
			if ( g_MapScript.MapState.AssaultTimer > 0 )
				g_MapScript.MapState.AssaultTimer--;
			
			if ( g_MapScript.MapState.AssaultTimer == 0 )
			{
				//begin cooldown
				StartCooldown();
			}
		}
		else if ( g_MapScript.MapState.CooldownActive )
		{
			if ( !g_MapScript.MapState.PauseTimer && g_MapScript.MapState.CooldownTimer > 0 )
				g_MapScript.MapState.CooldownTimer--;
			
			if ( g_MapScript.MapState.CooldownTimer == 0 )
			{
				//begin assault wave
				StartAssault();
			}
		}
	}
}
else
{
	function StartCooldownOutro()
	{
		g_MapScript.DirectorOptions.CommonLimit <- 0;
		Msg("Starting cooldown outro\n");
		EntFire("midwave_mus2", "StopSound")
		EntFire("mus_assault2", "StopSound")
		EntFire("music_buildtension2", "Kill");
		Convars.SetValue( "director_panic_forever", "0" );
		g_MapScript.MapState.AssaultActive = false;
		g_MapScript.MapState.CooldownActive = false;
	}
	
	function TeleportPlayers1()
	{
		local ent = null;
		while(ent = Entities.FindByName( ent, "!coach" ))
		{
			ent.SetOrigin( Vector( 216.436539, 5345.213867, 374.031250 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!rochelle" ))
		{
			ent.SetOrigin( Vector( 216.436539, 5345.213867, 374.031250 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!nick" ))
		{
			ent.SetOrigin( Vector( 216.436539, 5345.213867, 374.031250 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!ellis" ))
		{
			ent.SetOrigin( Vector( 216.436539, 5345.213867, 374.031250 ) );
		}
	}

	function TeleportPlayers2()
	{
		local ent = null;
		while(ent = Entities.FindByName( ent, "!coach" ))
		{
			ent.SetOrigin( Vector( 2234.964600, 14798.926758, 101.580650 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!rochelle" ))
		{
			ent.SetOrigin( Vector( 2234.964600, 14798.926758, 101.580650 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!nick" ))
		{
			ent.SetOrigin( Vector( 2234.964600, 14798.926758, 101.580650 ) );
		}
		ent = null;
		while(ent = Entities.FindByName( ent, "!ellis" ))
		{
			ent.SetOrigin( Vector( 2234.964600, 14798.926758, 101.580650 ) );
		}
	}
	
	//This tells the scavenger HUD how many cans it needs to show.
	function GetScavengeDifficulty()
	{
		Msg("Checking Scavenge Difficulty\n");
		local difficulty = DirectorScript.GetDifficulty();
		if ( difficulty == 0 )
		{
			EntFire( "scav_display", "SetTotalItems", "4" )
		}
		else if ( difficulty == 1 )
		{
			EntFire( "scav_display", "SetTotalItems", "4" )
			Msg("Normal difficulty scavenge checked\n");
		}
		else if ( difficulty == 2 )
		{
			EntFire( "scav_display", "SetTotalItems", "4" )
		}
		else if ( difficulty == 3 )
		{
			EntFire( "scav_display", "SetTotalItems", "4" )
		}
	}
	
	function CheckDifficulty()
	{
		g_MapScript.CheckDifficulty();
	}
	function CheckCansNeeded()
	{
		g_MapScript.CheckCansNeeded();
	}
	
	function GetScavengeDifficulty()
	{
		g_MapScript.GetScavengeDifficulty();
	}
	
	function StartAssault()
	{
		g_MapScript.StartAssault();
	}
}

::GameEvents_2019II <- 
{
	OnGameEvent_player_say = function (params)
	{
		local text = params.text;
		if(text == "!skipmap" || text == "/skipmap")
		{
			EntFire("skipmap_relay", "Trigger");
			Msg("Skipping map\n")
		}
	}
	
	OnGameEvent_tank_killed = function (params)
	{
		g_MapScript.MapState.PauseTimer = false;
		Msg("Tank was killed, resuming timer\n");
		EntFire("music_buildtension2", "PlaySound", "", 40.0);
		EntFire("music_buildtension2", "Volume", "10");
	}
}

__CollectEventCallbacks(::GameEvents_2019II, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

Msg("Tank Game Event Check\n");