//-----------------------------------------------------

if(Director.GetGameModeBase() != "realism")
{
	IncludeScript("2032_control_coop");
	return;
}

print("Initiating 2032 Control Script realism\n");

Convars.SetValue( "precache_all_survivors", "1" ) //fixes rare precache bug
Convars.SetValue( "director_afk_timeout", "999999" ); //to ensure people don't go AFK during intro
Convars.SetValue("z_forwardspeed", "145")
Convars.SetValue("z_sidespeed", "105")
Convars.SetValue("z_backspeed", "145")
Convars.SetValue("survivor_crouch_speed", "65")
Convars.SetValue("ai_talk_idle_enabled ", "0")
Convars.SetValue("z_hunter_health", "300") //rebalanced 10-23-15
Convars.SetValue("z_health", "100") //rebalanced 10-23-15

local sourcemodCvar = Convars.GetFloat( "sourcemod_version" ); //Stop using SourceMod in my campaigns
if ( sourcemodCvar != null )
{
	Say( null, "2032 DOES NOT SUPPORT SOURCEMOD. USING IT WILL BREAK THE CAMPAIGN.", false );
}

if(this == g_MapScript)
{
	DirectorOptions <-
	{
		cm_NoSurvivorBots = 1
		cm_MaxSpecials = 0
		cm_AutoReviveFromSpecialIncap = 1
		SurvivorMaxIncapacitatedCount = 2

		MobMaxPending = 0
		MobMaxSize = 0
		MobMinSize = 0
		
		FarAcquireTime = 2.5
		NearAcquireTime = 1.5
		NearAcquireRange = 4.5
		NoMobSpawns = true
		
		AlwaysAllowWanderers = true //enabled since our nav mesh isn't proper
		
		// This turns off tanks and witches.
		ProhibitBosses = true
	}
	
	AllowTakeDamage <- function(damageTable)//MeleeDamage
	{
		try
		{
			local victim = damageTable.Victim;
			local weapon = damageTable.Weapon;
			if(!victim || !weapon)
				return;
			
			if ( weapon.GetClassname() == "weapon_melee" && victim.GetClassname() == "infected" )
			{
				ScriptedDamageInfo.DamageDone = 12; //re-balanced Feb 7 2016
			}
		}
		catch( error )
		{
			
		}
		return true;
	}
}
else
{
	function CheckForGameMode() 
	{	
		if ( Director.IsSinglePlayerGame() )
		{
			EntFire ( "singleplayer_spawn_items" "ForceSpawn")
			EntFire ( "singleplayer_end_items" "ForceSpawn")
			print("Singleplayer mode Detected \n");
		}
		else
		{
			EntFire ( "coop_spawn_items" "ForceSpawn")
			EntFire ( "coop_end_items" "ForceSpawn")
			print("Coop mode Detected \n");
		}
	}
	
	function CheckDifficulty()
	{
		Msg("Checking game difficulty\n");
		local difficulty = DirectorScript.GetDifficulty();
		if ( difficulty == 0 )
		{
			//g_MapScript.DirectorOptions.CommonLimit <- 10;
			Msg("Easy difficulty checked\n");
		}
		else if ( difficulty == 1)
		{
			//g_MapScript.DirectorOptions.CommonLimit <- 15;
			Msg("Normal difficulty checked\n");
		}
		else if ( difficulty == 2 )
		{
			//g_MapScript.DirectorOptions.CommonLimit <- 20;
			Msg("Advanced difficulty checked\n");
		}
		else if ( difficulty == 3 )
		{
			//g_MapScript.DirectorOptions.CommonLimit <- 30;
			Msg("Expert difficulty checked\n");
		}
	}
	
	function DisableInfected()
	{
		//g_MapScript.DirectorOptions.cm_DominatorLimit <- 0;
		g_MapScript.DirectorOptions.cm_MaxSpecials <- 0;
		g_MapScript.DirectorOptions.MaxSpecials <- 0;
		g_MapScript.DirectorOptions.cm_CommonLimit <- 0;
		g_MapScript.DirectorOptions.CommonLimit <- 0;
		//g_MapScript.DirectorOptions.SmokerLimit <- 0;
		//g_MapScript.DirectorOptions.BoomerLimit <- 0;
		//g_MapScript.DirectorOptions.HunterLimit <- 0;
		//g_MapScript.DirectorOptions.SpitterLimit <- 0;
		//g_MapScript.DirectorOptions.JockeyLimit <- 0;
		//g_MapScript.DirectorOptions.ChargerLimit <- 0;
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
	 
	function SaveDirectorSettings() //Should be fired before enabling/disabling infected
	{
		
	}

	function EnableInfected()
	{
		if ( Director.GetGameMode() == "survival" )
		{
			g_MapScript.DirectorOptions.cm_CommonLimit <- 30;
			g_MapScript.DirectorOptions.CommonLimit <- 30;
			/*g_MapScript.DirectorOptions.cm_MaxSpecials <- 8;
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
			g_MapScript.DirectorOptions.TankLimit <- 0;*/
		}
		else
		{
			g_MapScript.DirectorOptions.cm_CommonLimit <- 30;
			g_MapScript.DirectorOptions.CommonLimit <- 30;
			/*g_MapScript.DirectorOptions.cm_MaxSpecials <- 2;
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
			g_MapScript.DirectorOptions.TankLimit <- 0;*/
		}
		print("Enabling Infected \n");
	}
	
	g_responsestuff <- //Disables lost call vocalizations in case the Convar doesn't catch
	[
			{
					name = "PlayerLostCall",
					criteria =
					[
							[ "Concept", "TLK_IDLE" ],
					],
					responses =
					[
							{
									scenename = "",
							}
					],
					group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false })
			},
	]
	 
	g_rr.rr_ProcessRules( g_responsestuff );
}

::GameEvents_2032 <-
{
	//Enables knockoff of special infected
	OnGameEvent_player_hurt = function (params)// LeapOfFaith
	{
		local victim = GetPlayerFromUserID(params.userid);
		local attacker = "attacker" in params ? GetPlayerFromUserID(params.attacker) : null;
		
		if (victim && attacker && victim.IsSurvivor() && victim.IsDominatedBySpecialInfected() && (victim.GetButtonMask() & (1 << 11)) && RandomInt(0, 1))
			attacker.Stagger(Vector(0,0,0));
	}
	
	OnGameEvent_lunge_pounce = function (params)//NotifyEveryoneBro
	{
		Say( null, "Mash your shove key to knock off the infected!", false );
	}
	
	OnGameEvent_item_pickup = function (params)//PlayCustomPickupSound PlayCustomPickupSoundAmmo
	{
		local player = GetPlayerFromUserID(params.userid);
		if(!player)
			return;
		
		local classname = "weapon_" + params.item;
		
		if ( classname != "weapon_ammo" && classname != "weapon_melee" && classname != "weapon_pain_pills" && classname != "weapon_adrenaline" && classname != "weapon_first_aid_kit" && classname != "weapon_molotov" && classname != "weapon_pipe_bomb" && classname != "weapon_vomitjar" && classname != "weapon_upgradepack_explosive" && classname != "weapon_upgradepack_incendiary" )
		{
			player.PrecacheScriptSound("2032_WeaponPickup");
			EmitSoundOnClient("2032_WeaponPickup", player);
		}
		
		if ( classname == "weapon_pain_pills" && classname == "weapon_adrenaline" && classname == "weapon_first_aid_kit" && classname == "weapon_molotov" && classname == "weapon_pipe_bomb" && classname == "weapon_vomitjar" && classname == "weapon_upgradepack_explosive" && classname == "weapon_upgradepack_incendiary"  )
		{
			player.PrecacheScriptSound("2032_AmmoPickup");
			EmitSoundOnClient("2032_AmmoPickup", player);
		}
	}
	
	OnGameEvent_weapon_fire = function (params) //Alert all infected when gunfire occurs
	{
		local player = GetPlayerFromUserID(params.userid);
		if(!player)
			return;
		
		if (!player.IsSurvivor())
			return;
		
		local wep = player.GetActiveWeapon();
		local wepclass = wep.GetClassname();
		
		if (wepclass == "weapon_pipe_bomb")
		{
			local AttachParticle = function(entity, particleName, duration)
			{
				particleName = particleName.tostring();
				duration = duration.tofloat();
				
				local particle = SpawnEntityFromTable("info_particle_system", 
				{
					origin = player.GetOrigin()
					angles = Vector(0,0,0)
					start_active = true
					effect_name = particleName
				});
				
				if (!particle)
				{
					Msg("Warning: Could not create info_particle_system entity.");
					return;
				}
				
				DoEntFire("!self", "Start", "", 0.0, null, particle);
				DoEntFire("!self", "Kill", "", duration, null, particle);
				DoEntFire("!self", "SetParent", "!activator", 0.0, entity, particle);
				
				return particle;
			}
			
			AttachParticle(player, "gas_fireball", 2.0);
			
			local p = null;
			while (p = Entities.FindByClassname(p, "player"))
			{
				p.PrecacheScriptSound("BaseGrenade.Explode");
				EmitSoundOnClient("BaseGrenade.Explode", p);
			}
			
			local infected = null;
			local pos = player.GetOrigin();
			local range = RandomInt(1200, 2000);
			while (infected = Entities.FindByClassnameWithin(infected, "infected", pos, range))
			{
				CommandABot( { cmd = 3, bot = infected } );
			}
			
			::CanTrackPlayers <- false;
			
			DoEntFire("!self", "RunScriptCode", "::CanTrackPlayers <- true", 6.0, null, Entities.First());
			
			return;
		}
		
		if(!(wepclass.find("pistol") != null || wepclass.find("shotgun") != null || wepclass.find("rifle") != null || wepclass.find("launcher") != null || wepclass.find("sniper") != null || wepclass.find("smg") != null || wepclass.find("silenced") != null))
			return;

		local infected = null;
		local pos = player.GetOrigin();
		local range = RandomInt(584, 2500);
		while (infected = Entities.FindByClassnameWithin(infected, "infected", pos, range))
		{
			CommandABot( { cmd = 0, target = player, bot = infected } );
		}
	}
}

__CollectEventCallbacks(::GameEvents_2032, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);