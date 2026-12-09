/*
	Revive Tank By Defib by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnSpawn");
IncludeScript("EventLib/OnDeath");
IncludeScript("EventLib/OnPlayerRunCmd");

::ReviveTankByDefib <-
{
	Settings = 
	{
		CorpseLifeTime = 20.0
		HealthDecay = 0.5
		AllowTimes = 2
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("ReviveTankByDefib/Settings", ReviveTankByDefib.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"CorpseLifeTime = 20.0"
				"HealthDecay = 0.5"
				"AllowTimes = 2"
			]
			
			HelperLib.SaveTable("ReviveTankByDefib/Settings", {}, Array);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in ReviveTankByDefib.Settings)
				{
					ReviveTankByDefib.Settings[setting] = val;
				}
			}
		}
		
		ReviveTankByDefib.Settings.CorpseLifeTime = ReviveTankByDefib.Settings.CorpseLifeTime.tofloat();
		ReviveTankByDefib.Settings.HealthDecay = ReviveTankByDefib.Settings.HealthDecay.tofloat();
		ReviveTankByDefib.Settings.AllowTimes = ReviveTankByDefib.Settings.AllowTimes.tointeger();
		
		delete LoadSettings;
	}
	
	DefibbedTimes = {}
	RagdollOwner = {}
	DefibBodyTarget = {}
}


::ReviveTankByDefibEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ReviveTankByDefib.LoadSettings();
		
		if(ReviveTankByDefib.Settings.AllowTimes <= 0)
		{
			delete ::ReviveTankByDefib;
			delete ::ReviveTankByDefibEvents;
			delete EventLib.OnDeath.Tank.ReviveTankByDefib;
			delete EventLib.OnPlayerRunCmd.Scanner.ReviveTankByDefib;
			
			return;
		}
		
		ReviveTankByDefibEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	OnGameEvent_defibrillator_begin = function (params)
	{
		if(params.userid == params.subject && params.userid in ReviveTankByDefib.DefibBodyTarget)
		{
			local DeathModel = ReviveTankByDefib.DefibBodyTarget[params.userid];
			if(DeathModel.IsValid())
				NetProps.SetPropInt(DeathModel, "m_nCharacterType", -1);
			
			delete ReviveTankByDefib.DefibBodyTarget[params.userid];
		}
	}
}

__CollectEventCallbacks(::ReviveTankByDefibEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnDeath::Tank::ReviveTankByDefib (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(VictimID in ReviveTankByDefib.DefibbedTimes)
	{
		if(ReviveTankByDefib.DefibbedTimes[VictimID] >= ReviveTankByDefib.Settings.AllowTimes)
			return;
	}
	else
		ReviveTankByDefib.DefibbedTimes[VictimID] <- 0;
	
	local ragdoll = NetProps.GetPropEntity(Victim, "m_hRagdoll");
	if(ragdoll)
		ragdoll.Kill();
	local pos = Victim.GetOrigin();
	
	local fake = SpawnEntityFromTable("prop_ragdoll", 
	{origin = pos, angles = Victim.GetAngles().ToKVString(), model = Victim.GetModelName(), spawnflags = 4, solid = 0});
	
	if(!fake)
		return;
	
	local index = fake.GetEntityIndex();
	
	DoEntFire("!self", "RunScriptCode", format(@"
	if(%d in DirectorScript.ReviveTankByDefib.RagdollOwner){delete DirectorScript.ReviveTankByDefib.RagdollOwner[%d]}
	if(%d in DirectorScript.ReviveTankByDefib.DefibbedTimes){delete DirectorScript.ReviveTankByDefib.DefibbedTimes[%d]}", 
	index, index, VictimID, VictimID), ReviveTankByDefib.Settings.CorpseLifeTime, null, Entities.First());
	
	DoEntFire("!self", "FadeAndRemove", "1.0", ReviveTankByDefib.Settings.CorpseLifeTime, null, fake);
	
	ReviveTankByDefib.RagdollOwner[index] <- VictimID;
	
	ReviveTankByDefib.DefibbedTimes[VictimID]++;
}

function EventLib::OnPlayerRunCmd::Scanner::ReviveTankByDefib (Player, PlayerID, Button)
{
	if(Button & IN_ATTACK && ReviveTankByDefib.RagdollOwner.len() && Player.IsSurvivor())
	{
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		if(Weapon.GetClassname() != "weapon_defibrillator")
			return;
		
		local Corpse = HelperLib.GetLookingEntity(Player, -1);
		if(!Corpse)
			return;
		
		local CorpseIndex = Corpse.GetEntityIndex();
		
		if(!(CorpseIndex in ReviveTankByDefib.RagdollOwner))
			return;
		
		local pos = Corpse.GetOrigin();
		local who = ReviveTankByDefib.RagdollOwner[CorpseIndex];
		local Duration = Convars.GetFloat("defibrillator_use_duration");
		
		if(Duration < 0.1)
		{
			if("FastActions" in getroottable())
			{
				FastActionsEvents.OnGameEvent_defibrillator_begin({userid = PlayerID, subject = 0});
				Duration = Convars.GetFloat("defibrillator_use_duration");
			}
		}
		
		local EndTime = Time() + Duration;
		
		local DeathModel = SpawnEntityFromTable("survivor_death_model", {origin = pos});
		if(!DeathModel)
			return;
		
		//Used for firing "defibrillator_begin" game event.
		ReviveTankByDefib.DefibBodyTarget[PlayerID] <- DeathModel; 
		NetProps.SetPropInt(DeathModel, "m_nCharacterType", NetProps.GetPropInt(Player, "m_survivorCharacter"));
		//
		
		DoEntFire("!self", "Kill", "", Duration, null, DeathModel);
		
		local DefibCheck = function()
		{
			if(!Player.IsValid())
				return false;
			
			if(!(CorpseIndex in ReviveTankByDefib.RagdollOwner))
			{
				if(DeathModel.IsValid())
					DeathModel.Kill();
				return false;
			}
			
			if(Time() >= EndTime)
			{
				EventLib.OnSpawn.Tank.ReviveTankByDefib <- function (Player, PlayerID)
				{
					if(who in ReviveTankByDefib.DefibbedTimes)
						ReviveTankByDefib.DefibbedTimes[PlayerID] <- ReviveTankByDefib.DefibbedTimes[who];
					else
						ReviveTankByDefib.DefibbedTimes[PlayerID] <- 1;
					
					if(ReviveTankByDefib.DefibbedTimes[PlayerID] <= 1)
						Player.SetHealth(Player.GetHealth()*ReviveTankByDefib.Settings.HealthDecay);
					else
						Player.SetHealth((Player.GetHealth()*pow(ReviveTankByDefib.Settings.HealthDecay, ReviveTankByDefib.DefibbedTimes[PlayerID])).tointeger());
				}
				
				HelperLib.SpawnZombie(8, pos);
				
				delete EventLib.OnSpawn.Tank.ReviveTankByDefib;
				
				HelperLib.DropItemNoFireEvents(Player, "weapon_defibrillator");
				
				if(Corpse.IsValid())
					Corpse.Kill();
				if(DeathModel.IsValid())
					DeathModel.Kill();
				if(Weapon.IsValid())
					Weapon.Kill();
				
				if(CorpseIndex in ReviveTankByDefib.RagdollOwner)
					delete ReviveTankByDefib.RagdollOwner[CorpseIndex];
				
				FireGameEvent("defibrillator_used", {userid = PlayerID, subject = 0});
				return false;
			}
			
			if(NetProps.GetPropInt(Player, "m_iCurrentUseAction") != UseAction_Defibing)
			{
				if(DeathModel.IsValid())
					DeathModel.Kill();
				return false;
			}
			
			return true;
		}
		
		TimerLib.AddTimer(0.01, DefibCheck, null, TIMER_REPEAT);
	}
}