//-----------------------------------------------------

if(Director.GetGameModeBase() != "realism")
{
	IncludeScript("2032_escape_coop");
	return;
}

print("Initiating 2032 Finale Script realism\n");

Convars.SetValue( "precache_all_survivors", "1" )
Convars.SetValue( "director_afk_timeout", "999999" ); //to ensure people don't go AFK during ending
Convars.SetValue("z_forwardspeed", "175") //rebalanced for finale
Convars.SetValue("z_sidespeed", "145") //rebalanced for finale
Convars.SetValue("z_backspeed", "175") //rebalanced for finale
Convars.SetValue("survivor_crouch_speed", "75") //rebalanced for finale
Convars.SetValue("ai_talk_idle_enabled ", "0")
Convars.SetValue("z_hunter_health", "300") //rebalanced for finale
Convars.SetValue("z_health", "65") //rebalanced for finale

local sourcemodCvar = Convars.GetFloat( "sourcemod_version" ); //Stop using SourceMod in my campaigns
if ( sourcemodCvar != null )
{
	Say( null, "2032 DOES NOT SUPPORT SOURCEMOD. USING IT WILL BREAK THE CAMPAIGN.", false );
}

g_MapScript.SPAWN_IN_FRONT_OF_SURVIVORS

if(this == g_MapScript)
{
	DirectorOptions <-
	{
		cm_NoSurvivorBots = 1
		cm_AutoReviveFromSpecialIncap = 1
		SurvivorMaxIncapacitatedCount = 2
		AlwaysAllowWanderers = false
		PreferredMobDirection = 7
		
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
	function CheckForGameMode() //DETERMINES WHICH FINALE TO START
	{	
		if ( Director.IsSinglePlayerGame() )
		{
			EntFire ( "finale_trig_ent" "Enable")
			EntFire ( "finale_trig_ent" "ForceFinaleStart")
			print("Singleplayer Finale Launched \n");
		}
		else
		{
			EntFire ( "finale_trig_ent_coop" "Enable")
			EntFire ( "finale_trig_ent_coop" "ForceFinaleStart")
			print("Coop Finale Launched \n");
		}
	}
	
	function CheckForRestart() //DETERMINES TO PLAY INTRO OR NOT
	{
		local table = {};
		RestoreTable( "_HasMapRestarted", table );
		
		if ( table.len() )
		{
			EntFire ( "finale_enable_relay" "Trigger")
			print("Map has been restarted, skipping intro \n");
		}
		else
		{
			EntFire ( "finale_intro_relay" "Trigger")
			print("Map has NOT been restarted, playing intro \n");
		}
		
		SaveTable( "_HasMapRestarted", {_HasMapRestarted = true} );
	}
	
	function DisableDirectorMusic() //used to stop dynamic l4d2 finale music
	{
		Convars.SetValue( "director_music_dynamic_mob_size", "70" );
		Convars.SetValue( "director_music_dynamic_mobstop_size", "70" );
	}
	
	function BonusEndingCheck() //determines if the bonus ending plays
	{
		Msg("Bonus Ending Check\n");
		local difficulty = DirectorScript.GetDifficulty();
		if (difficulty == 2 || difficulty == 3) //"Advanced" and "Expert" difficulties
		{
			Msg("Bonus Ending triggered\n");
			EntFire("finale_ending_transitiontosan_relay", "Trigger");
		}
		else
		{
			EntFire("finale_skipsan_relay", "Trigger");
		}
	}
	
	function BonusEndingCheck2() //determines if Nick ending plays
	{
		Msg("Bonus Ending 2 Check\n");
		local difficulty = DirectorScript.GetDifficulty();
		
		if ( difficulty == 3 )
		{
			Msg("Nick ending triggered\n");
			EntFire("nick_ending_begin_relay", "Trigger");
			EntFire("finale_credits_alt_mus", "FadeOut", "2");
		}
		else
		{
			EntFire("finale_trig_ent", "FinaleEscapeFinished");
			EntFire("outtrostats", "RollStatsCrawl");
		}
	}
	
	function BonusLogCheck() //determins if bonus tape plays during credits OR credits music 
	{
		Msg("Bonus Log Check\n");
		local difficulty = DirectorScript.GetDifficulty();
		if ( difficulty == 2 )
		{
			Msg("Daniel tape triggered\n");
			EntFire("dan_log", "PlaySound");
		}
		else if ( difficulty == 3 )
		{
			EntFire("finale_credits_alt_mus", "PlaySound");
		}
		else
		{
			EntFire("finale_credits_music", "PlaySound");
		}
	}
	
	function DisableInfected()
	{
		g_MapScript.DirectorOptions.cm_DominatorLimit <- 0;
		g_MapScript.DirectorOptions.cm_MaxSpecials <- 0;
		g_MapScript.DirectorOptions.MaxSpecials <- 0;
		g_MapScript.DirectorOptions.cm_CommonLimit <- 0;
		g_MapScript.DirectorOptions.CommonLimit <- 0;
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
	 
	function SaveDirectorSettings() //Should be fired before enabling/disabling infected
	{
		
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
	OnGameEvent_jockey_ride = function (params)//NotifyEveryoneBro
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
}

__CollectEventCallbacks(::GameEvents_2032, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);