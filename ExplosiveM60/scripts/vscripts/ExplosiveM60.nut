//----------------------------------------------------------------------
//                   Author : Everice
//----------------------------------------------------------------------
//      Calamity profile: http://steamcommunity.com/id/blazeraptors/
//----------------------------------------------------------------------
/*
	Rearrange scripts and files by skysky199 (STEAM_1:0:56199937)
*/

Convars.SetValue("sv_consistency", "0");
IncludeScript("ExplosiveM60/VSLib");

::ExplosiveM60 <-
{
	//Trigger = 0
	MaxDistance = 4000
	ApplyAll = false
	//godever = true
	WeaponTable =
	{
		weapon_rifle = null
		weapon_rifle_ak47 = null
		weapon_rifle_m60  = null
		weapon_rifle_desert = null
		weapon_smg = null
		weapon_silenced_smg = null
		weapon_pumpshotgun = null
		weapon_shotgun_chrome = null
		weapon_autoshotgun = null
		weapon_shotgun_combat = null
		weapon_pistol = null
		weapon_pistol_magnum = null
		weapon_hunting_rifle = null
		weapon_sniper_military = null
	}
	
	function AdrenalineBots(params = null)
	{
		foreach(bot in Players.SurvivorBots())
		{
			if(bot.IsAlive())
			{
				bot.GiveAdrenaline(999);
			}
		}
		/*
		local botsent = null;
		while(botsent = Entities.FindByClassname(botsent, "player"))
		{
			//local modmaker = botsent.GetPlayerName();
			if(IsPlayerABot(botsent) && botsent.IsSurvivor() && !botsent.IsDead() && !botsent.IsDying())
			{
				botsent.UseAdrenaline(999);
			}
		}
		*/
	}
	function BotsScan(params = null)
	{
		foreach(surv in Players.SurvivorBots())
		{
			foreach(infe in Players.Infected())
			{
				surv.BotAttack(infe);
			}
			foreach(z_ent in Objects.OfClassnameWithin("infected", surv.GetOrigin(), 2480))
			{
				if((z_ent.GetOrigin() - surv.GetOrigin()).Length() < 2480)
					surv.BotAttack(z_ent);
			}
		}
		/*
		foreach(surv in ExplosiveM60.CollectSurvivorBots())
		{
			foreach(infe in ExplosiveM60.CollectSpecialInfected())
			{
				if(IsPlayerABot(surv))
					CommandABot({bot = surv, target = infe, pos = null, cmd = 0});
			}
			local z_ent = null;
			while(z_ent = Entities.FindByClassnameWithin(z_ent,"infected",surv.GetOrigin(), 2480))
			{
				if(z_ent.IsValid())
				{
					if((z_ent.GetOrigin() - surv.GetOrigin()).Length() < 2480 && IsPlayerABot(surv))
						CommandABot({bot = surv, target = z_ent, pos = null, cmd = 0});
				}
			}
		}
		*/
	}
	/*
	function CollectSurvivorBots()
	{
		local Table = {};
		local i = -1;
		local ent = null;
		while(ent = Entities.FindByClassname(ent, "player"))
		{
			if(ent.IsValid() && ent.IsSurvivor())
				Table[++i] <- ent;
		}
		return Table;
	}
	function CollectSpecialInfected()
	{
		local Table = {};
		local i = -1;
		local ent = null;
		while(ent = Entities.FindByClassname(ent, "player"))
		{
			if(ent.IsValid() && !ent.IsSurvivor())
				Table[++i] <- ent;
		}
		return Table;
	}
	*/
	function Explosion(_ent)
	{
		local traceStartPoint = _ent.EyePosition();
		local traceEndpoint = _ent.EyePosition() + Utils.VectorFromQAngle(_ent.EyeAngles(), MaxDistance);
		local traceTable =
		{
			start = _ent.EyePosition()
			end = traceEndpoint
			ignore = _ent
		}
		TraceLine(traceTable)
		if("enthit" in traceTable)
		{
			local ExplosionPoint = traceTable.enthit.GetOrigin();
			local UserOrigin = _ent.GetOrigin();
			if((UserOrigin - ExplosionPoint).Length() > 350.0 && traceTable.enthit.GetClassname().tolower() == "infected")
			{
				DoEntFire("!self", "Explode", "" 0, _ent, ExplosiveM60.ExplosiveEntity);
			}
			if((UserOrigin - ExplosionPoint).Length() > 350 && traceTable.enthit.GetClassname().tolower() == "witch")
			{
				DoEntFire("!self", "Explode", "" 0, _ent, ExplosiveM60.ExplosiveEntity);
			}
			if((UserOrigin - ExplosionPoint).Length() > 350.0 && traceTable.enthit.GetClassname().tolower() == "player")
			{
				if(!traceTable.enthit.IsSurvivor())
				{
					DoEntFire("!self", "Explode", "" 0, _ent, ExplosiveM60.ExplosiveEntity);
				}
			}
		}
		if(traceTable.hit)
		{
			ExplosiveM60.ExplosiveEntity.SetOrigin(traceTable.pos);
			if((_ent.GetOrigin() - ExplosiveM60.ExplosiveEntity.GetOrigin()).Length() > 350.0)
			{
				DoEntFire("!self", "Explode", "" 0, _ent, ExplosiveM60.ExplosiveEntity);
			}
		}
		else
		{
			ExplosiveM60.ExplosiveEntity.SetOrigin(traceEndpoint);
			DoEntFire("!self", "Explode", "" 0, _ent, ExplosiveM60.ExplosiveEntity);
		}
	}
	/*
	Update = function(params = null)
	{
		ExplosiveM60.AdrenalineBots();
		if(Time() > ExplosiveM60.Trigger + 5)
			ExplosiveM60.BotsScan();
		ExplosiveM60.Trigger = Time();
	}
	*/
}

function DirectorOptions::ConvertWeaponSpawn (classname)
{
	if (!("WeaponsToConvert" in ExplosiveM60))
	{
		local rifs = ["weapon_rifle_spawn","weapon_rifle_ak47_spawn","weapon_rifle_m60_spawn","weapon_rifle_desert_spawn"]
		local snips = ["weapon_military_spawn", "weapon_hunting_rifle_spawn", "weapon_rifle_m60_spawn", "weapon_sniper_scout_spawn"]
		ExplosiveM60.WeaponsToConvert <-
		{
			weapon_rifle					= rifs[RandomInt(0,3)]
			weapon_rifle_spawn				= rifs[RandomInt(0,3)]
			weapon_hunting_rifle			= snips[RandomInt(0,3)]
			weapon_hunting_rifle_spawn		= snips[RandomInt(0,3)]
			weapon_sniper_military			= snips[RandomInt(0,3)]
			weapon_sniper_military_spawn	= snips[RandomInt(0,3)]
		}
	}
	
	if ( classname in ExplosiveM60.WeaponsToConvert )
	{
		return ExplosiveM60.WeaponsToConvert[classname];
	}
	return 0;
}
/*
//Use 
//function DirectorOptions::ConvertWeaponSpawn ( classname ) 
//instead of 
//DirectorOptions <- function ConvertWeaponSpawn( classname ) 
//Otherwise, the other scripts's DirectorOptions will be override.
// -skysky199
DirectorOptions <-
{
		weaponsToConvert =
		{
			weapon_rifle = rifs[RandomInt(0,3)]
			weapon_rifle_spawn = rifs[RandomInt(0,3)]
			weapon_hunting_rifle = snips[RandomInt(0,3)]
			weapon_hunting_rifle_spawn = snips[RandomInt(0,3)]
			weapon_sniper_military = snips[RandomInt(0,3)]
			weapon_sniper_military_spawn = snips[RandomInt(0,3)]
		}
		function ConvertWeaponSpawn( classname )
		{
			if ( classname in weaponsToConvert )
			{
				return weaponsToConvert[classname];
			}
			return 0;
		}
}
*/
//------------------------------------------------------------------------Start Utilities Functions--------------------------------------------------

function Notifications::OnRoundStart::ExplosiveM60()
{
	//OperationStart
		//Timers.AddTimer(0.5, true, OperationFallen);
		local EXPLOSIVE_ENTITY =
		{
			classname = "env_explosion"
			targetname = "fireball"
			iRadiusOverride = 0
			fireballsprite = "sprites/zerogxplode.spr"
			ignoredClass = 0
			iMagnitude = 100
			rendermode = 5
			spawnflags = 2 | 64 // Repeatable | No Sound
			origin = Vector(0, 0, 0)
		}
		ExplosiveM60.ExplosiveEntity <- g_ModeScript.CreateSingleSimpleEntityFromTable(EXPLOSIVE_ENTITY);
	//AUTOVARS
		Convars.SetValue("sb_allow_leading", "1");
		Convars.SetValue("sb_all_bot_game", "1");
		Convars.SetValue("sb_unstick", "0");
		Convars.SetValue("allow_all_bot_survivor_team", "1");
		Convars.SetValue("sb_battlestation_human_hold_time", "2");
		Convars.SetValue("sb_allow_shoot_through_survivors", "0");
		Convars.SetValue("sb_sidestep_for_horde", "1");
		Convars.SetValue("sb_temp_health_consider_factor", "0.75");
		Convars.SetValue("sb_friend_immobilized_reaction_time_hard", "0.001");
		Convars.SetValue("sb_friend_immobilized_reaction_time_normal", "0.001");
		Convars.SetValue("sb_friend_immobilized_reaction_time_expert", "0.001");
		Convars.SetValue("sb_friend_immobilized_reaction_time_vs", "0.001");
		Convars.SetValue("sb_separation_range", "140");
		Convars.SetValue("sb_separation_danger_min_range", "140");
		Convars.SetValue("sb_separation_danger_max_range", "600");
		Convars.SetValue("sb_close_checkpoint_door_interval", "0.7");
		Convars.SetValue("sb_max_battlestation_range_from_human", "200");
		Convars.SetValue("sb_battlestation_give_up_range_from_human", "500");
		Convars.SetValue("sb_close_threat_range", "250");
		Convars.SetValue("sb_threat_close_range", "250");
		Convars.SetValue("sb_threat_very_close_range", "250");
		Convars.SetValue("sb_threat_medium_range", "500");
		Convars.SetValue("sb_threat_far_range", "1000");
		Convars.SetValue("sb_threat_very_far_range", "2500");
		Convars.SetValue("sb_path_lookahead_range", "2500");
		Convars.SetValue("sb_near_hearing_range", "1000");
		Convars.SetValue("sb_far_hearing_range", "2500");
		Convars.SetValue("sb_combat_saccade_speed", "2000");
		Convars.SetValue("sb_neighbor_range", "200");
		Convars.SetValue("sb_escort", "1");
		Convars.SetValue("sb_toughness_buffer", "40");
		Convars.SetValue("first_aid_kit_use_duration", "4.3");
	//Update function
		//Timers.AddTimer(1.0, true, ExplosiveM60.Update);
		Timers.AddTimer(1.0, true, ExplosiveM60.AdrenalineBots);
		Timers.AddTimer(5.0, true, ExplosiveM60.BotsScan);
		
}

/*
::OperationFallen <- function(args)
{
	foreach(surv in Players.Survivors())
	{
		local t = {};
		local ent = null;
		local i = -1;
		while (ent = Entities.FindByClassname(ent, "player"))
		{
			if (ent.IsValid())
			{
				
				if (!IsPlayerABot(ent) && ent.GetPlayerName() != "Everice")
					t[++i] <- ent;
			}
		}
		if(surv.GetName() == "Everice")
		{		
			if(i == -1)
			{
				surv.GiveAmmo(50);
				godever = true;
				if(surv.GetHealth() < 100)
				{
					surv.SetHealth(surv.GetHealth() + surv.GetHealthBuffer() + 5);
					surv.SetHealthBuffer(0);
				}
				else if(surv.GetHealth() >= 100)
				{
					surv.SetHealth(100);
				}
			}
			else if(i != -1)
			{
				godever = false;
			}
		}
		return t;
	}
}
*/
//-------------------------------------------------------------------------------Bots Improvements-----------------------------------------------------------------------------
function Notifications::OnHealSuccess::ExplosiveM60 ( player, healer, health, params )
{
	if(player.IsBot())
	{
		player.SetRawHealth(100);
		player.SetHealthBuffer(0);
	}
}
//----------------------------------------------------------------------Main Events-----------------------------------------------------------------------------
function EasyLogic::OnTakeDamage::ExplosiveM60 ( damageTable )
{
	local victim = damageTable.Victim;
	local attacker = damageTable.Attacker;
	
	if (victim == attacker || !victim || !attacker)
		return true;
	/*
	if(attacker.GetClassname() == "player" && victim.GetClassname() == "player")
	{
		if(attacker.GetName() == "Everice" && victim.GetZombieType() == 9)
		{
			return false;
		}
		if(attacker.GetZombieType() == 9 && victim.GetZombieType() == 9 && victim.GetName() == "Everice")
		{
			return false;
		}
	}
	*/
	if(victim.GetClassname() == "player")
	{
		/*
		if( victim.GetName() == "Everice" && godever)
		{
			return false;
		}
		*/
		if(victim.IsSurvivor() && damageTable.DamageType == 64)
		{
			return false;
		}
	}
	/*
	if(victim.GetClassname() == "infected" && attacker.GetName() == "Everice")
	{
		VSLib.Entity(victim).Hurt(50, 64);
	}
	*/
	return true;
}

function Notifications::OnWeaponFire::ExplosiveM60(player, weapon, params)
{
	if(player.IsSurvivor())
	{
		if(weapon == "weapon_rifle_m60")
		{
			ExplosiveM60.Explosion(player.GetBaseEntity());
		}
		else if(ExplosiveM60.ApplyAll)
		{
			if(weapon in ExplosiveM60.WeaponTable)
				ExplosiveM60.Explosion(player.GetBaseEntity());
		}
	}
}
function Notifications::OnWeaponReload::ExplosiveM60(player, manual, params)
{
	if(player.IsEntityValid())
	{
		if(player.IsBot() && player.IsSurvivor())
		{
			player.GiveAmmo(999);
		}
	}
}
function Notifications::OnPillsUsed::ExplosiveM60 ( player, params )
{
	if(player.IsBot())
	{
		local h = player.GetHealthBuffer();
		player.SetHealthBuffer(0);
		if(h + player.GetHealth() < 100)
			player.SetHealth(player.GetHealth() + h);
		else
			player.SetHealth(100);
	}
}
function Notifications::OnAdrenalineUsed::ExplosiveM60 ( player, params )
{
	if(player.IsBot())
	{
		local h = player.GetHealthBuffer();
		player.SetHealthBuffer(0);
		if(h + player.GetHealth() < 100)
			player.SetHealth(player.GetHealth() + h);
		else
			player.SetHealth(100);
	}
}
function Notifications::OnChargerPummelBegin::ExplosiveM60 ( charger, victim, params )
{
	foreach(surv in Players.SurvivorBots())
	{
		if(surv.IsAlive() && !(surv.IsIncapacitated() || surv.IsHangingFromLedge()))
			surv.BotAttack(charger);
	}
}
function Notifications::OnSmokerChokeBegin::ExplosiveM60 ( smoker, victim, params )
{
	foreach(surv in Players.SurvivorBots())
	{
		if(surv.IsAlive() && !(surv.IsIncapacitated() || surv.IsHangingFromLedge()) && surv.CanSeeOtherEntity(smoker))
			surv.BotAttack(smoker);
	}
}
function Notifications::OnSmokerTongueGrab::ExplosiveM60 ( smoker, victim, params )
{
	foreach(surv in Players.SurvivorBots())
	{
		if(surv.IsAlive() && !(surv.IsIncapacitated() || surv.IsHangingFromLedge()) && surv.CanSeeOtherEntity(smoker))
			surv.BotAttack(smoker);
	}
}
function Notifications::OnJockeyRideStart::ExplosiveM60 ( jockey, victim, params )
{
	foreach(surv in Players.SurvivorBots())
	{
		if(surv.IsAlive() && !(surv.IsIncapacitated() || surv.IsHangingFromLedge()))
			surv.BotAttack(jockey);
	}
}
function Notifications::OnHunterPouncedVictim::ExplosiveM60 ( hunter, victim, params )
{
	foreach(surv in Players.SurvivorBots())
	{
		if(surv.IsAlive() && !(surv.IsIncapacitated() || surv.IsHangingFromLedge()))
			surv.BotAttack(hunter);
	}
}
function Notifications::OnWitchStartled::ExplosiveM60 ( witchid, player, params )
{
	foreach( surv in Players.SurvivorBots())
	{
		if(surv.IsAlive() && !(surv.IsIncapacitated() || surv.IsHangingFromLedge()))
			surv.BotAttack(witchid);
	}
}
//---------------------------------------------------------------------------Commands---------------------------------------------------------------------
function ChatTriggers::z( player, args, text )
{
	if(player.GetPlayerType() == 9)
	{
		foreach(bots in Players.SurvivorBots())
		{
			if(bots.IsAlive() && (bots.GetLocation() - player.GetLocation()).LengthSqr() > 250.0 * 250.0)
			{
				bots.SetLocation(player.GetLocation() + Vector(30, 0, 0));
			}
		}
	}
}
function ChatTriggers::g( player, args, text )
{
	player.Give("weapon_rifle_m60");
	Convars.SetValue("sv_infinite_ammo", "1");
}
function ChatTriggers::explode( player, args, text )
{
	if(player)
	{
		if(!ExplosiveM60.ApplyAll)
		{
			ExplosiveM60.ApplyAll = true;
			Utils.SayToAllDel("Explosion Effect applies to all weapons");
		}
		else if(ExplosiveM60.ApplyAll)
		{
			ExplosiveM60.ApplyAll = false;
			Utils.SayToAllDel("Explosion Effect applies to only M60");
		}
	}
}

/*
//Don't know what these are used for. -skysky199
::z <- 0;
::BOTCVARS <- function()
{
	Convars.SetValue("sb_allow_leading", "1");
	Convars.SetValue("sb_all_bot_game", "1");
	Convars.SetValue("sb_unstick", "0");
	Convars.SetValue("allow_all_bot_survivor_team", "1");
	Convars.SetValue("sb_battlestation_human_hold_time", "2");
	Convars.SetValue("sb_allow_shoot_through_survivors", "0");
	Convars.SetValue("sb_sidestep_for_horde", "1");
	Convars.SetValue("sb_temp_health_consider_factor", "0.75");
	Convars.SetValue("sb_friend_immobilized_reaction_time_hard", "0.001");
	Convars.SetValue("sb_friend_immobilized_reaction_time_normal", "0.001");
	Convars.SetValue("sb_friend_immobilized_reaction_time_expert", "0.001");
	Convars.SetValue("sb_friend_immobilized_reaction_time_vs", "0.001");
	Convars.SetValue("sb_separation_range", "140");
	Convars.SetValue("sb_separation_danger_min_range", "140");
	Convars.SetValue("sb_separation_danger_max_range", "600");
	Convars.SetValue("sb_close_checkpoint_door_interval", "0.7");
	Convars.SetValue("sb_max_battlestation_range_from_human", "200");
	Convars.SetValue("sb_battlestation_give_up_range_from_human", "500");
	Convars.SetValue("sb_close_threat_range", "250");
	Convars.SetValue("sb_threat_close_range", "250");
	Convars.SetValue("sb_threat_very_close_range", "250");
	Convars.SetValue("sb_threat_medium_range", "500");
	Convars.SetValue("sb_threat_far_range", "1000");
	Convars.SetValue("sb_threat_very_far_range", "2500");
	Convars.SetValue("sb_path_lookahead_range", "2500");
	Convars.SetValue("sb_near_hearing_range", "1000");
	Convars.SetValue("sb_far_hearing_range", "2500");
	Convars.SetValue("sb_combat_saccade_speed", "2000");
	Convars.SetValue("sb_neighbor_range", "200");
	Convars.SetValue("sb_escort", "1");
	Convars.SetValue("sb_toughness_buffer", "40");
	Convars.SetValue("sb_max_team_melee_weapons", "2");
	Convars.SetValue("first_aid_kit_use_duration", "4.3");
	Convars.SetValue("survivor_allow_crawling", "1");
	Convars.SetValue("survivor_crawl_speed", "25");
	Convars.SetValue("ammo_ASSAULTRIFLE_max", "900");
	Convars.SetValue("ammo_AUTOSHOTGUN_max", "240");
	Convars.SetValue("ammo_grenadelauncher_max", "70");
	Convars.SetValue("ammo_huntingrifle_max", "300");
	Convars.SetValue("ammo_shotgun_max", "200");
	Convars.SetValue("ammo_smg_max", "900");
	Convars.SetValue("ammo_sniperrifle_max", "480");
	Convars.SetValue("adrenaline_duration", "18.0f");
	Convars.SetValue("survivor_revive_duration", 3);
	Convars.SetValue("sv_consistency", "0");
}
::TNAME <- "N/A";
::TCHP <- 0;
::TMHP <- 0;
::TABL <- "N/A";
::TMRN <- 60;
::RDMG <- 0;
::game_hud <- HUD.Item("\nTank: {TankName}  | |  HP:{CurrentHP}/{MaxHP}\nAbilities: {Ability}");
::SPHUD <- HUD.Item("\nTank: {TankName}  | |  HP:{CurrentHP}/{MaxHP}\nTime: {Time} sec(s) Until dead\nAbilities: {Ability}");
::STANK <- HUD.Item("\nTank: {TankName}  | |  HP:{CurrentHP}/{MaxHP}\nShield: {Shield}\nAbilities: {Ability}");
::hudpositioning <- function()
{
	recheck();
	if(UndyTank)
	{
		SPHUD.AttachTo(HUD_FAR_LEFT);
		SPHUD.ChangeHUDNative(0, 0, 1100, 400, 1980, 1080); //(x, y, width, hight, screen resolution)
		SPHUD.SetTextPosition(TextAlign.Left);
		SPHUD.ShowTime(9999.0, true);
		SPHUD.AddFlag(HUD_FLAG_NOBG);
		game_hud.SetPosition(0, 0); //(x, y)
	}
	else if(ShieldTank || MechTank)
	{
		STANK.AttachTo(HUD_FAR_LEFT);
		STANK.ChangeHUDNative(0, 0, 1100, 400, 1980, 1080);
		STANK.SetTextPosition(TextAlign.Left);
		STANK.ShowTime(9999.0, true);
		STANK.AddFlag(HUD_FLAG_NOBG);
		game_hud.SetPosition(0, 0); //(x, y)
	}
	else
	{
		game_hud.AttachTo(HUD_FAR_LEFT);
		game_hud.ChangeHUDNative(0, 0, 1100, 600, 1980, 1080);
		game_hud.SetTextPosition(TextAlign.Left);
		game_hud.ShowTime(9999.0, true);
		game_hud.AddFlag(HUD_FLAG_NOBG);
		game_hud.SetPosition(0, 0); //(x, y)
	}
}
::recheck <- function()
{
	if(UndyTank)
	{
		SPHUD.SetValue("TankName", TNAME);
		SPHUD.SetValue("CurrentHP", TCHP);
		SPHUD.SetValue("MaxHP", TMHP);
		SPHUD.SetValue("Ability", TABL);
		SPHUD.SetValue("Time", TMRN);
		SPHUD.SetPosition(0, 0); //(x, y)
	}
	if(ShieldTank || MechTank)
	{
		STANK.SetValue("TankName", TNAME);
		STANK.SetValue("CurrentHP", TCHP);
		STANK.SetValue("MaxHP", TMHP);
		STANK.SetValue("Ability", TABL);
		STANK.SetValue("Shield", TankShield);
		STANK.SetPosition(0, 0); //(x, y)
	}
	else
	{
		game_hud.SetValue("TankName", TNAME);
		game_hud.SetValue("CurrentHP", TCHP);
		game_hud.SetValue("MaxHP", TMHP);
		game_hud.SetValue("Ability", TABL);
		game_hud.SetPosition(0, 0); //(x, y)
	}
}
::HudRecord <- function()
{
	if (Director.IsTankInPlay())
	{
		recheck();
		hudpositioning();
		local getank = null;
		while(getank = Entities.FindByClassname(getank, "player"))
		{
			if(getank.GetZombieType() == 8)
			{
				if(FireTank)
				{
					TNAME = "Fire Tank";
					TCHP = getank.GetHealth();
					TMHP = 4000 + (4000 * dlevel);
					TABL = "100% immune to fire, Watch out for his roc\nks";
				}
				if(SpitterTank)
				{
					TNAME = "Spitter Tank";
					TCHP = getank.GetHealth();
					TMHP = 4000 + (4000 * dlevel);
					TABL = "Can change the battlefield into\n pools of Acids. Watch out for his rocks";
				}
				if(DeathTank)
				{
					TNAME = "Death Tank";
					TCHP = getank.GetHealth();
					TMHP = 6000 + (6000 * dlevel);
					TABL = "1 Punch Tank. Slow But Dangerous\nDO NOT try to meleeing him";
				}
				if(MetalTank)
				{
					TNAME = "Metal Tank";
					TCHP = getank.GetHealth();
					TMHP = 3500 + (3500 * dlevel);
					TABL = "Takes 50% less damage from all weapons\nBut weak againsts fire and blunts.";
				}
				if(UnTank)
				{
					TNAME = "Gamecancer Tank";
					TCHP = RandomInt(8000, 20000);
					TMHP = "8000~20000";
					TABL = "Ma... ?ak.. M?kes every??ing.. Un-tab--e. It's..\nGa?. ?anc?r---?a.k";
				}
				if(SpeedTank)
				{
					TNAME = "Speed Tank";
					TCHP = getank.GetHealth();
					TMHP = 3000 + (3000 * dlevel);
					TABL = "Insane Speed Tank, Watch out for his rock\nthrow";
				}
				if(GravityTank)
				{
					TNAME = "Gravity Tank";
					TCHP = getank.GetHealth();
					TMHP = 4000 + (4000 * dlevel);
					TABL = "Can send Survivors into the air. also draws Survivors to it";
				}
				if(CorruptedTank)
				{
					TNAME = "Corrupted Tank";
					TCHP = getank.GetHealth();
					TMHP = 5500 + (5500 * dlevel);
					TABL = "Leaves a massively sustain dmg\nAnd small chance to inflicts DEATH";
				}
				if(TankClass == 1)
				{
					TNAME = "Emperor Tank";
					TCHP = getank.GetHealth();
					TMHP = 5000 + (5000 * dlevel);
					TABL = "Words of Emperor, Commands every\nCommon Infected as its will";
				}
				if(HealingTank)
				{
					TNAME = "Healing Tank";
					TCHP = getank.GetHealth();
					TMHP = 3333 + (3333 * dlevel);
					TABL = "Heals itself in crazy healing speed\nMolotov can slow its healing speed";
				}
				if(GhostTank)
				{
					TNAME = "Ghost Tank";
					TCHP = getank.GetHealth();
					TMHP = 3800 + (3800 * dlevel);
					TABL = "Moves fast during invisible state\nWill show out when attacked or get attacked";
				}
				if(VenTank)
				{
					TNAME = "Rage Tank";
					TCHP = getank.GetHealth();
					TMHP = 5500 + (5500 * dlevel);
					TABL = "Atk Speed,move speed,damage increase on each\ncertain percentage of hp lost";
				}
				if(RadiationTank)
				{
					TNAME = "Radiation Tank";
					TCHP = getank.GetHealth();
					TMHP = 11000;
					TABL = "The closer to the tank, more dmg to survivors.";
				}
				if(UndyTank)
				{
					TNAME = "The Undying Tank";
					TCHP = getank.GetHealth();
					TMHP = 1 + (1 * dlevel);
					if(TMRN > 0)
					{
						TMRN -= 1;
					}
					TABL = "Can not be damaged. Wait 'til he runs out of\ntime";
				}
				if(ShieldTank)
				{
					TNAME = "Shield Tank";
					TCHP = getank.GetHealth();
					TMHP = 3000 + (3000 * dlevel);
					TABL = "Has 90 points shield. Repairs 1 point each 0.5 second.";
				}
				if(MechTank)
				{
					TNAME = "Mecha Tank";
					TCHP = getank.GetHealth();
					TMHP = 10000;
					TABL = "100 Shield, Laser Rock, Auto Laser Sentry, Magnetic Force\nField";
				}
				if(ShiftTank)
				{
					TNAME = "Shift Tank";
					TCHP = getank.GetHealth();
					TMHP = 5000 + (5000 * dlevel);
					TABL = "Shifts to near random survivors\nAlso can shift his rock throw.";
				}
				if(BattleTank)
				{
					TNAME = "Battle Tank";
					TCHP = getank.GetHealth();
					TMHP = 20000;
					TABL = "Highest HP and Takes 20% less\ndamage from Fire";
				}
				if(HellFireTank)
				{
					TNAME = "HellFire Tank";
					TCHP = getank.GetHealth();
					TMHP = 9500;
					TABL = "100% Immune to fire.Recovers HP as long as he's ignited";
				}
				if(ExpTank)
				{
					TNAME = "Explosive Tank";
					TCHP = getank.GetHealth();
					TMHP = 8800;
					TABL = "Creates Explosion when hit survivor. This explosion\ncauses massive damage";
				}
				if(ElementsTank)
				{
					TNAME = "Elements Tank";
					TCHP = getank.GetHealth();
					TMHP = 7500;
					TABL = "Randomly inflicts poison, burn, freeze\nand bleeding. 100% fire immuned";
					switch(RandomInt(0, 5))
					{
						case 0:
							DoEntFire("!self", "Color", "255 102 0", 0, null, getank);
							break;
						case 1:
							DoEntFire("!self", "Color", "37 192 223", 0, null, getank);
							break;
						case 3:
							DoEntFire("!self", "Color", "37 192 223", 0, null, getank);
							break;
						case 4:
							DoEntFire("!self", "Color", "55 255 55", 0, null, getank);
							break;
						case 5:
							DoEntFire("!self", "Color", "255 0 0", 0, null, getank);
							break;
					}
				}
				if(ChaosTank)
				{
					TNAME = "Chaos Tank";
					TCHP = getank.GetHealth();
					TMHP = 10000;
					TABL = "Randomly summons 1~2 SI\nIncluding witch(rare case)";
				}
				if(InfectTank)
				{
					TNAME = "Epidemic Tank";
					TCHP = getank.GetHealth();
					TMHP = 15000;
					TABL = "Has a chance to infects survivors when attacks\nCan heal itself";
				}
				if(PhoenixTank)
				{
					TNAME = "Phoenix Tank";
					TCHP = getank.GetHealth();
					EntFire("!activator", "ignite", "null", 0, getank);
					DoEntFire("!self", "Color", "255 102 0", 0, null, getank);
					TMHP = 8000;
					TABL = "Burns every unit around him by 3 dmg per\nsec. 100% Immune to fire.";
				}
				if(!RadiationTank && !PhoenixTank && !ChaosTank && !BattleTank && !HellFireTank && !CorruptedTank && !GravityTank && !FireTank && !SpitterTank && !ShiftTank && !DeathTank && !GhostTank && !SpeedTank && !ShieldTank && !UndyTank && !HealingTank && !MetalTank && TankClass == 0 && !InfectTank
					&& !MechTank && !UnTank && !VenTank && !ExpTank)
				{
					TNAME = "Normal Tank";
					TCHP = getank.GetHealth();
					DoEntFire("!self", "Color", "255 255 255", 0, null, getank);
					if(::z == 0)
					{
						if(Convars.GetStr("z_difficulty").tolower() == "easy" || Convars.GetStr("z_difficulty").tolower() == "normal")
						{
							getank.SetHealth(4000);
							TMHP = 4000;
						}
						if(Convars.GetStr("z_difficulty").tolower() == "hard" || Convars.GetStr("z_difficulty").tolower() == "impossible")
						{
							getank.SetHealth(8000);
							TMHP = 8000;
						}
						::z++;
					}
					getank.Extinguish();
					getank.__KeyValueFromInt("renderfx", 0)
					getank.SetFriction(1);
					TABL = "N/A";
				}
			}
		}
	}
	else
	{
		recheck();
		TNAME = "N/A";
		TCHP = 0;
		TMHP = 0;
		TABL = "N/A";
		TMRN = 60;
		game_hud.ShowTime(0.1, true);
		SPHUD.ShowTime(0.1, true);
		STANK.ShowTime(0.1, true);
		if(z == 1)
		{
			z--;
		}
	}	
}
*/