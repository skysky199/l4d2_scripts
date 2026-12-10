//-----------------------------------------------------
Msg("Activating Witch Run\n");

if(!IsModelPrecached( "models/infected/witch_bride.mdl"))
	PrecacheModel("models/infected/witch_bride.mdl");
if(!IsModelPrecached("models/infected/witch.mdl"))
	PrecacheModel("models/infected/witch.mdl");

MutationOptions <-
{
	AllowWitchesInCheckpoints = 1
	cm_TankRun = 1
	cm_ShouldHurry = 1
	cm_InfiniteFuel = 1
	cm_AllowPillConversion = 0
	cm_CommonLimit = 0
	cm_DominatorLimit = 0
	cm_MaxSpecials = 0
	cm_ProhibitBosses = 1
	cm_AggressiveSpecials = 1
	BoomerLimit = 0
	SmokerLimit = 0
	HunterLimit = 0
	ChargerLimit = 0
	SpitterLimit = 0
	JockeyLimit = 0
	cm_TankLimit = 0
	cm_WitchLimit = 16
	
	PreferredSpecialDirection = SPAWN_IN_FRONT_OF_SURVIVORS 

	MobMinSize = 0
	MobMaxSize = 0
	NoMobSpawns = 1
	EscapeSpawnTanks = 0
	
	//convert items that aren't useful
	weaponsToConvert =
	{
		ammo = "upgrade_laser_sight"
	}

	function ConvertWeaponSpawn( classname )
	{
		if(classname in weaponsToConvert)
		{
			return weaponsToConvert[classname];
		}
		return 0;
	}

	DefaultItems =
	[
		"weapon_pistol_magnum",
	]

	function GetDefaultItem(idx)
	{
		if(idx < DefaultItems.len())
		{
			return DefaultItems[idx];
		}
		return 0;
	}
}

MutationState <-
{
	FinaleStarted = false
	TriggerRescue = false
	RescueDelay = 600.0
	LastAlarmWitchTime = 0.0
	LastSpawnTime = 0.0
	SpawnInterval = 20.0
	DoubleWitches = false
	WitchBiled = {}
	WitchesDisabled = false
	WitchHealth = 1000
	BileHurtWitchThink = false
	SpawnWitchThink = false
	TriggerRescueThink = false
	LeftSafeAreaThink = false
	CheckPrimaryWeaponThink = false
	FinaleType = -1
	WitchAttackTarget = {}
	WitchStumbling = {}
}

IsMikeInGame <- false //Cold Front

function GetNumWitches()
{
	local infStats = {};
	GetInfectedStats(infStats);
	return infStats.Witches;
}

if(IsMissionFinalMap())
{
	local trigger_finale = Entities.FindByClassname(null, "trigger_finale");
	if(trigger_finale)
	{
		MutationState.FinaleType = NetProps.GetPropInt(trigger_finale, "m_type");
		if(NetProps.GetPropInt(trigger_finale, "m_bIsSacrificeFinale"))
		{
			function OnGameEvent_generator_started(params)
			{
				if(!SessionState.FinaleStarted)
					return;
				
				HUDManageTimers(0, TIMER_COUNTDOWN, HUDReadTimer(0) - 30);
				if(GetNumWitches() < SessionOptions.cm_WitchLimit)
					ZSpawn({type = RandomInt(0, 1) ? 7 : 11});
			}
		}
		else
		{
			function OnGameEvent_generator_started(params)
			{
				
			}
		}
	}

	WitchRunHUD <- {};
	function SetupModeHUD()
	{
		WitchRunHUD =
		{
			Fields =
			{
				rescue_time = {slot = HUD_MID_TOP, name = "rescue", special = HUD_SPECIAL_TIMER0, flags = HUD_FLAG_COUNTDOWN_WARN | HUD_FLAG_BEEP | HUD_FLAG_ALIGN_CENTER | HUD_FLAG_NOTVISIBLE},
			}
		}
		HUDSetLayout(WitchRunHUD);
	}

	if(MutationState.FinaleType != 4)
	{
		function GetNextStage()
		{
			if(SessionState.TriggerRescue)
			{
				SessionOptions.ScriptedStageType = STAGE_ESCAPE;
				return;
			}
			if(SessionState.FinaleStarted)
			{
				SessionOptions.ScriptedStageType = STAGE_DELAY;
				SessionOptions.ScriptedStageValue = -1;
			}
		}
	}

	function OnGameEvent_finale_start(params)
	{
		if(SessionState.FinaleType != 1 && SessionState.FinaleType != 4)
		{
			HUDManageTimers(0, TIMER_COUNTDOWN, SessionState.RescueDelay);
			WitchRunHUD.Fields.rescue_time.flags = WitchRunHUD.Fields.rescue_time.flags & ~HUD_FLAG_NOTVISIBLE;
			
			SessionState.DoubleWitches = true;
			SessionState.SpawnInterval = 20.0;
			SessionState.FinaleStarted = true;
			SessionState.TriggerRescueThink = true;
			SessionState.SpawnWitchThink = true;
			
			SessionOptions.cm_WitchLimit <- 16;
		}
		else
		{
			SessionState.DoubleWitches = true;
			SessionState.SpawnInterval = 20.0;
			SessionState.FinaleStarted = true;
			SessionState.TriggerRescueThink = false;
			SessionState.SpawnWitchThink = true;
			
			SessionOptions.cm_WitchLimit <- 16;
		}
	}

	function OnGameEvent_gauntlet_finale_start(params)
	{
		SessionState.DoubleWitches = true;
		SessionState.SpawnInterval = 20.0;
		SessionState.FinaleStarted = true;
		SessionState.TriggerRescueThink = false;
		SessionState.SpawnWitchThink = true;
		
		SessionOptions.cm_WitchLimit <- 16;
	}

	function OnGameEvent_finale_vehicle_leaving(params)
	{
		SessionState.SpawnWitchThink = false;
	}
}

//Command witches to attack the nearest living survivor every 8 to 12 seconds.
function CommandWitchAttack(witch, repeat = true)
{
	if(NetProps.GetPropInt(witch, "m_lifeState") != 0)
		return;
	
	if(repeat)
		DoEntFire("!self", "RunScriptCode", "g_ModeScript.CommandWitchAttack(self);", RandomFloat(8.0, 12.0), null, witch);
	
	local witchid = witch.GetEntityIndex();
	if(witchid in SessionState.WitchStumbling)
	{
		if(Time() - SessionState.WitchStumbling[witchid] < 0.0)
			return;
		else
			delete SessionState.WitchStumbling[witchid];
	}
	
	local survivors = [];
	local survivor = null;
	local count = 0;
	while(survivor = Entities.FindByClassname(survivor, "player"))
	{
		if(survivor.IsDead() || survivor.IsDying() || NetProps.GetPropInt(survivor, "m_iTeamNum") != 2)
			continue;
		
		if(IsMikeInGame && IsPlayerABot(survivor) && survivor.GetPlayerName() == "Mike")
			continue;
		
		survivors.append(survivor);
		count++;
	}
	
	if(count == 0)
		return;
	
	local pos = witch.GetOrigin();
	local dist;
	local best_survivor = null;
	local best_dist;
	foreach(idx, surv in survivors)
	{
		dist = (pos - surv.GetOrigin()).LengthSqr();
		if(best_survivor == null || best_dist > dist)
		{
			best_survivor = surv;
			best_dist = dist;
		}
	}
	
	if(witchid in SessionState.WitchAttackTarget)
	{
		if(SessionState.WitchAttackTarget[witchid] == best_survivor && NetProps.GetPropFloat(witch, "m_rage") >= 1.0)
			return;
	}
	
	SessionState.WitchAttackTarget[witchid] <- best_survivor;
	
	local world = Entities.First();
	local time = NetProps.GetPropInt(world, "m_iTimeOfDay");
	
	NetProps.SetPropInt(world, "m_iTimeOfDay", 0);
	
	NetProps.SetPropFloat(witch, "m_rage", 0.0);
	NetProps.SetPropFloat(witch, "m_wanderrage", 0.0);
	CommandABot({bot = witch, cmd = 3}); //BOT_CMD_RESET
	
	NetProps.SetPropInt(world, "m_iTimeOfDay", time);
	
	DoEntFire("!self", "RunScriptCode", @"
	if(activator && NetProps.GetPropInt(self, ""m_lifeState"") == 0)
	{
		NetProps.SetPropFloat(self, ""m_rage"", 1.0);
		NetProps.SetPropFloat(self, ""m_wanderrage"", 1.0);
		CommandABot({bot = self, cmd = 0, target = activator}); //BOT_CMD_ATTACK
	}
	", 0.01, best_survivor, witch);
}

//Check if witches stumble from explosions, block witches from igniting gas cans in the scavenge finale, and instantly incapacitate survivors before they take damage from witches.
function AllowTakeDamage(damageTable)
{
	if(!damageTable.Attacker || !damageTable.Victim)
		return true;
	
	if(damageTable.Victim.GetClassname() == "witch")
	{
		if(damageTable.Inflictor && damageTable.Inflictor.GetClassname() == "pipe_bomb_projectile")
			damageTable.DamageDone = 100.0;
		
		local witchid = damageTable.Victim.GetEntityIndex();
		
		if(damageTable.DamageType & 64)//DMG_BLAST
		{
			//damageTable.DamageType = damageTable.DamageType | 1073741824;
			SessionState.WitchStumbling[witchid] <- Time() + 5.0;
		}
	}
	else if(damageTable.Victim.IsPlayer() && damageTable.Attacker.GetClassname() == "witch")
	{
		if(damageTable.Victim.IsSurvivor())
		{
			if(IsMikeInGame && IsPlayerABot(damageTable.Victim) && damageTable.Victim.GetPlayerName() == "Mike")
				return false;
			
			local health = damageTable.Victim.GetHealth().tofloat() + damageTable.Victim.GetHealthBuffer();
			if(damageTable.DamageDone >= health)
			{
				damageTable.Victim.TakeDamage(health + 1.0, 0, Entities.First());
				return false;
			}
		}
	}
	
	if(SessionState.FinaleType == 4)
	{
		if(damageTable.Victim.GetClassname() == "weapon_gascan" && damageTable.Attacker.GetClassname() == "witch")
		{
			return false;
		}
	}

	return true;
}

function TriggerRescueThink()
{
	if(HUDReadTimer(0) <= 0)
	{
		SessionState.TriggerRescue = true;
		SessionState.TriggerRescueThink = false;
		Director.ForceNextStage();

		WitchRunHUD.Fields.rescue_time.flags = WitchRunHUD.Fields.rescue_time.flags | HUD_FLAG_NOTVISIBLE;
		HUDManageTimers(0, TIMER_DISABLE, 0);
	}
}

function SpawnWitchThink()
{
	if(SessionOptions.cm_WitchLimit == 0)
		return;

	if((GetNumWitches() < SessionOptions.cm_WitchLimit) && ((Time() - SessionState.LastSpawnTime) >= SessionState.SpawnInterval || SessionState.LastSpawnTime == 0))
	{
		local type = RandomInt(0, 1) ? 7 : 11;
		if(ZSpawn({type = type}))
		{
			if(SessionState.DoubleWitches)
				ZSpawn({type = type});
			SessionState.LastSpawnTime = Time();
		}
	}
}

function LeftSafeAreaThink()
{
	for(local player; player = Entities.FindByClassname(player, "player"); )
	{
		if(NetProps.GetPropInt(player, "m_iTeamNum") != 2)
			continue;

		if(ResponseCriteria.GetValue(player, "instartarea") == "0")
		{
			SessionState.LeftSafeAreaThink = false;
			SessionState.SpawnWitchThink = true;
			break;
		}
	}
}

function BileHurtWitchThink()
{
	local witch;
	local attacker;
	foreach(witchid, tbl in SessionState.WitchBiled)
	{
		witch = tbl.witch;
		attacker = tbl.attacker;
		if(witch && witch.IsValid())
		{
			if(attacker && attacker.IsValid() && attacker.IsSurvivor())
				witch.TakeDamage(100.0, 0, attacker);
			else
				witch.TakeDamage(100.0, 0, Entities.First());
		}
	}
}

function CheckDifficultyForWitchHealth(difficulty)
{
	local health = [1000, 1250, 1500, 2000];
	SessionState.WitchHealth = health[difficulty];
}

if(Director.IsFirstMapInScenario())
{
	function CheckPrimaryWeaponThink()
	{
		local startArea = null;
		local startPos = null;
		for(local survivorSpawn; survivorSpawn = Entities.FindByClassname(survivorSpawn, "info_survivor_position"); )
		{
			local area = NavMesh.GetNearestNavArea(survivorSpawn.GetOrigin(), 100, false, false);
			if(area && (area.HasSpawnAttributes(128) || area.HasSpawnAttributes(2048)))
			{
				startArea = area;
				startPos = survivorSpawn.GetOrigin();
				break;
			}
		}

		if(!startPos)
			return;

		for (local weapon; weapon = Entities.FindByClassnameWithin(weapon, "weapon_*", startPos, 1200.0); )
		{
			if(weapon.GetOwnerEntity())
				continue;

			local weaponName = weapon.GetClassname();
			local primaryNames = ["smg", "rifle", "shotgun", "sniper", "grenade"];
			if(weaponName == "weapon_spawn")
			{
				weaponName = NetProps.GetPropString( weapon, "m_iszWeaponToSpawn");
				if(weaponName.find( "pistol" ) != null)
					continue;
				primaryNames.append( "any" );
			}

			foreach(name in primaryNames)
			{
				if(weaponName.find(name) != null)
					return;
			}
		}

		local itemNames = ["weapon_pistol_spawn", "weapon_pistol_magnum_spawn", "weapon_spawn", "weapon_melee_spawn"];
		foreach(name in itemNames)
		{
			local item = Entities.FindByClassnameNearest(name, startPos, 600.0);
			if(item)
			{
				local nearestArea = NavMesh.GetNearestNavArea(item.GetOrigin(), 100, false, false);
				if(nearestArea)
					startArea = nearestArea;
				break;
			}
		}

		local w = ["any_smg", "tier1_shotgun"];
		for (local i = 0; i < 2; i++)
			SpawnEntityFromTable("weapon_spawn", {spawn_without_director = 1, weapon_selection = w[i], count = 5, spawnflags = 3, origin = (startArea.FindRandomSpot() + Vector(0,0,50)), angles = Vector(RandomInt(0,90), RandomInt(0,90), 90)});
	}

	function OnGameplayStart()
	{
		SessionState.CheckPrimaryWeaponThink = true;
	}
}

function OnGameEvent_round_start_post_nav(params)
{
	for(local spawner; spawner = Entities.FindByClassname(spawner, "info_zombie_spawn"); )
	{
		local population = NetProps.GetPropString(spawner, "m_szPopulation");
		switch(population)
		{
			case "witch":
			{
				break;
			}
			case "river_docks_trap": case "tank":
			{
				NetProps.SetPropString(spawner, "m_szPopulation", "witch");
				break;
			}
			default:
			{
				spawner.Kill();
				break;
			}
		}
	}
	
	for(local ammo; ammo = Entities.FindByModel(ammo, "models/props/terror/ammo_stack.mdl"); )
		ammo.Kill();
	
	if("MapName" in SessionState && SessionState.MapName)
	{
		switch(SessionState.MapName.tolower())
		{
			case "c5m5_bridge": case "c6m3_port": case "c13m4_cutthroatcreek":
			{
				SessionOptions.cm_WitchLimit = 0;
				SessionState.WitchesDisabled = true;
				break;
			}
			case "cf_m2_mall"://Cold Front
			{
				EntFire("tanktrap_checkpointdoor_physics", "Kill");
				break;
			}
			case "cf_m3_evac"://Cold Front
			{
				IsMikeInGame = true;
				break;
			}
			case "gasrun"://Overkill
			{
				local tp1 =  Entities.FindByName(null, "Teleport1");
				if(tp1)
				{
					EntityOutputs.AddOutput(tp1, "OnStartTouch", "witch", "RunScriptCode", @"
					g_ModeScript.FreezeWitch(self, self.GetOrigin(), Time() + 25.0);
					SessionState.WitchStumbling[self.GetEntityIndex()] <- Time() + 30.0;
					", 0.0, 1);
					EntityOutputs.AddOutput(tp1, "OnStartTouch", "worldspawn", "RunScriptCode", "SessionState.SpawnWitchThink = false;", 0.0, 1);
					EntityOutputs.AddOutput(tp1, "OnStartTouch", "worldspawn", "RunScriptCode", "SessionState.SpawnWitchThink = true;", 30.0, 1);
				}
				break;
			}
		}
	}

	CheckDifficultyForWitchHealth(GetDifficulty());
	EntFire("worldspawn", "RunScriptCode", "g_ModeScript.WitchRunThink()", 1.0);
}

function OnGameEvent_difficulty_changed(params)
{
	CheckDifficultyForWitchHealth(GetDifficulty());
}

function OnGameEvent_player_left_safe_area(params)
{
	//double check
	local trigger_finale = Entities.FindByClassname(null, "trigger_finale");
	if(trigger_finale)
	{
		SessionState.FinaleType = NetProps.GetPropInt(trigger_finale, "m_type");
		if(NetProps.GetPropInt(trigger_finale, "m_bIsSacrificeFinale"))
		{
			function OnGameEvent_generator_started(params)
			{
				if(!SessionState.FinaleStarted)
					return;
				
				HUDManageTimers(0, TIMER_COUNTDOWN, HUDReadTimer(0) - 30);
				if(GetNumWitches() < SessionOptions.cm_WitchLimit)
					ZSpawn({type = RandomInt(0, 1) ? 7 : 11});
			}
		}
		else
		{
			function OnGameEvent_generator_started(params)
			{
				
			}
		}
	}
	
	if(SessionState.WitchesDisabled)
		return;

	local player = GetPlayerFromUserID(params["userid"]);
	if(!player)
	{
		SessionState.SpawnWitchThink = true;
		return;
	}

	if(ResponseCriteria.GetValue(player, "instartarea") == "1")
		SessionState.LeftSafeAreaThink = true;
	else
		SessionState.SpawnWitchThink = true;
}

function OnGameEvent_mission_lost(params)
{
	SessionState.SpawnWitchThink = false;
}

function OnGameEvent_triggered_car_alarm(params)
{
	if((GetNumWitches() < SessionOptions.cm_WitchLimit) && ((Time() - SessionState.LastAlarmWitchTime) >= SessionState.SpawnInterval || SessionState.LastAlarmWitchTime == 0.0))
	{
		if(ZSpawn({type = RandomInt(0, 1) ? 7 : 11}))
			SessionState.LastAlarmWitchTime = Time();
	}
}

function OnGameEvent_witch_spawn(params)
{
	if(!SessionState.SpawnWitchThink)
		return;
	
	local Witch = EntIndexToHScript(params["witchid"]);
	if(!Witch)
		return;

	Witch.SetMaxHealth(1000);
	Witch.SetHealth(SessionState.WitchHealth);
	
	Witch.ValidateScriptScope();//Required! Do not remove.
	
	DoEntFire("!self", "RunScriptCode", "g_ModeScript.CommandWitchAttack(self);", 0.5, null, Witch);
	
	DoEntFire("!self", "RunScriptCode", @"
	EntityOutputs.AddOutput(self, ""OnIgnite"", ""!self"", ""RunScriptCode"", ""SessionState.WitchStumbling[self.GetEntityIndex()] <- Time() + 5.0;"", 0.0, 1);
	", 1.0, null, Witch);
	
	EntityOutputs.AddOutput(Witch, "OnIgnite", "!self", "RunScriptCode", "self.TakeDamage(self.GetHealth() >> 1, 0, self);", 0.0, 1);
}

function OnGameEvent_witch_killed(params)
{
	local witchid = params["witchid"];
	local Witch = EntIndexToHScript(witchid);

	if(witchid in SessionState.WitchBiled)
	{
		SessionState.WitchBiled.rawdelete(witchid);
		if(SessionState.WitchBiled.len() == 0)
			SessionState.BileHurtWitchThink = false;
	}
	
	if(witchid in SessionState.WitchAttackTarget)
	{
		SessionState.WitchAttackTarget.rawdelete(witchid);
	}
	
	if(witchid in SessionState.WitchStumbling)
	{
		SessionState.WitchStumbling.rawdelete(witchid);
	}

	if(SessionState.FinaleStarted)
		HUDManageTimers(0, TIMER_COUNTDOWN, HUDReadTimer(0) - 10);
}

function OnGameEvent_player_death(params)
{
	local Player = "userid" in params ? GetPlayerFromUserID(params.userid) : null;
	if(Player && Player.IsSurvivor())
	{
		EntFire("witch", "RunScriptCode", "g_ModeScript.CommandWitchAttack(self, false);", 0.5);
	}
}

function FreezeWitch(witch, pos, release_time)
{
	if(NetProps.GetPropInt(witch, "m_lifeState") != 0)
		return;
	
	if(Time() > release_time)
	{
		return;
	}
	
	if(NetProps.GetPropInt(witch, "m_fFlags") & 1)//FL_ONGROUND
		witch.SetOrigin(pos);
	else
		pos = witch.GetOrigin();
	
	DoEntFire("!self", "RunScriptCode", format("g_ModeScript.FreezeWitch(self, Vector(%f,%f,%f), %f)", pos.x, pos.y, pos.z, release_time), 0.01, null, witch);
}

function CheckBile(attacker, projectile, last_pos)
{
	if(projectile && projectile.IsValid())
	{
		local pos = projectile.GetOrigin();
		DoEntFire("worldspawn", "RunScriptCode", format("g_ModeScript.CheckBile(caller, activator, Vector(%f,%f,%f))", pos.x, pos.y, pos.z), 0.01, projectile, attacker);
	}
	else
	{
		local attacker = (attacker.IsValid() && attacker.IsSurvivor()) ? attacker : Entities.First();
		local range = 110.0 + Convars.GetFloat("vomitjar_radius");
		local glow = Convars.GetFloat("sv_disable_glow_survivors") == 0.0;
		local witchid;
		local witch = null;
		local time = Time();
		while(witch = Entities.FindByClassnameWithin(witch, "witch", last_pos, range))
		{
			if(NetProps.GetPropInt(witch, "m_lifeState") != 0)
				continue;
			
			if(glow)
			{
				NetProps.SetPropInt(witch, "m_Glow.m_iGlowType", 3);
				NetProps.SetPropInt(witch, "m_Glow.m_nGlowRange", 0);
				NetProps.SetPropInt(witch, "m_Glow.m_nGlowRangeMin", 0);
				NetProps.SetPropInt(witch, "m_Glow.m_glowColorOverride", -4713783);
				NetProps.SetPropInt(witch, "m_Glow.m_bFlashing", 0);
			}
			
			witchid = witch.GetEntityIndex();
			SessionState.BileHurtWitchThink = true;
			
			SessionState.WitchBiled[witchid] <-
			{
				witch = witch.weakref()
				attacker = attacker.weakref()
			}
			
			SessionState.WitchStumbling[witchid] <- time + 5.0;
			
			FreezeWitch(witch, witch.GetOrigin(), time + 5.0);
		}
	}
}

function CheckThrow(vomitjar, owner)
{
	if(!owner)
		return;
	if(owner.GetActiveWeapon() != vomitjar)
		return;
	
	if(NetProps.GetPropInt(vomitjar, "m_bRedraw"))
	{
		local projectile = Entities.FindByClassnameNearest("vomitjar_projectile", owner.EyePosition(), 100.0);
		if(projectile)
		{
			Entities.First().ValidateScriptScope();
			CheckBile(owner, projectile, projectile.GetOrigin());
			return;
		}
	}
	
	DoEntFire("!self", "RunScriptCode", "g_ModeScript.CheckThrow(self, activator)", 0.01, owner, vomitjar);
}

function OnGameEvent_weapon_fire(params)
{
	if(params.weaponid != 25)
		return;
	
	local Player = GetPlayerFromUserID(params.userid);
	if(!Player)
		return;
	
	local Weapon = Player.GetActiveWeapon();
	if(Weapon && Weapon.GetClassname() == "weapon_vomitjar" && Weapon.ValidateScriptScope())
		DoEntFire("!self", "RunScriptCode", "g_ModeScript.CheckThrow(self, activator)", 0.01, Player, Weapon);
}

function WitchRunThink()
{
	if(SessionState.LeftSafeAreaThink)
		LeftSafeAreaThink();
	if(SessionState.SpawnWitchThink)
		SpawnWitchThink();
	if(SessionState.TriggerRescueThink)
		TriggerRescueThink();
	if(SessionState.BileHurtWitchThink)
		BileHurtWitchThink();
	if(SessionState.CheckPrimaryWeaponThink)
	{
		CheckPrimaryWeaponThink();
		SessionState.CheckPrimaryWeaponThink = false;
	}
	if(Director.GetCommonInfectedCount() > 0)
	{
		for(local infected; infected = Entities.FindByClassname(infected, "infected"); )
			infected.Kill();
	}
	EntFire("worldspawn", "RunScriptCode", "g_ModeScript.WitchRunThink()", 1.0);
}

if("WitchRun_RR" in getroottable())
	return;

::WitchRun_RR <- true;

g_rr.rr_ProcessRules(
[
{
	name = "Fault",
	criteria =
	[
		[ "concept", "Fault" ],
	],
	responses =
	[
		{   scenename = "",   }
	],
	group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
},
]);