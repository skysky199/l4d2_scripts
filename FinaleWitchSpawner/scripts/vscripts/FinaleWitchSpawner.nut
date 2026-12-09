/*
	Finale Witch Spawner by skysky199 (STEAM_1:0:56199937)
*/

if(!(IsMissionFinalMap() || Entities.FindByClassname(null, "env_outtro_stats") || Entities.FindByClassname(null, "trigger_finale")))
	return;

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnChangeFinaleStage");
IncludeScript("EventLib/OnBeginCustomFinaleStage");

::FinaleWitchSpawner <-
{
	Settings = 
	{
		Amount = 
		{
			General = [1, 1, 1]
			Gauntlet = 1
			Escape = 1
		}
		
		SpawnChance = 100
		BrideChance = 1
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("FinaleWitchSpawner/maps/" + Director.GetMapName());
		if (Table == null)
			Table = HelperLib.LoadTable("FinaleWitchSpawner/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Amount ="
				"{"
				"	General = [1, 1, 1]"
				"	Gauntlet = 1"
				"	Escape = 1"
				"}"
				""
				"SpawnChance = 100"
				"BrideChance = 1"
			]
			HelperLib.SaveTable("FinaleWitchSpawner/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in FinaleWitchSpawner.Settings)
				{
					FinaleWitchSpawner.Settings[name] = val;
				}
			}
		}
		
		if("General" in FinaleWitchSpawner.Settings.Amount)
		{
			if(typeof(FinaleWitchSpawner.Settings.Amount.General) == "array")
			{
				foreach(idx, amount in FinaleWitchSpawner.Settings.Amount.General)
				{
					amount = amount.tointeger();
					if(amount < 0)
						amount = 0;
					
					FinaleWitchSpawner.Settings.Amount.General[idx] = amount;
				}
			}
			else
			{
				FinaleWitchSpawner.Settings.Amount.General = array(3, 1);
			}
		}
		if("Gauntlet" in FinaleWitchSpawner.Settings.Amount)
		{
			FinaleWitchSpawner.Settings.Amount.Gauntlet = FinaleWitchSpawner.Settings.Amount.Gauntlet.tointeger();
			if(FinaleWitchSpawner.Settings.Amount.Gauntlet < 0)
				FinaleWitchSpawner.Settings.Amount.Gauntlet = 0;
		}
		if("Escape" in FinaleWitchSpawner.Settings.Amount)
		{
			FinaleWitchSpawner.Settings.Amount.Escape = FinaleWitchSpawner.Settings.Amount.Escape.tointeger();
			if(FinaleWitchSpawner.Settings.Amount.Escape < 0)
				FinaleWitchSpawner.Settings.Amount.Escape = 0;
		}
		
		FinaleWitchSpawner.Settings.SpawnChance = FinaleWitchSpawner.Settings.SpawnChance.tointeger();
		if(FinaleWitchSpawner.Settings.SpawnChance < 0)
			FinaleWitchSpawner.Settings.SpawnChance = 0;
		else if(FinaleWitchSpawner.Settings.SpawnChance > 100)
			FinaleWitchSpawner.Settings.SpawnChance = 100;
		
		FinaleWitchSpawner.Settings.BrideChance = FinaleWitchSpawner.Settings.BrideChance.tointeger();
		if(FinaleWitchSpawner.Settings.BrideChance < 0)
			FinaleWitchSpawner.Settings.BrideChance = 0;
		else if(FinaleWitchSpawner.Settings.BrideChance > 100)
			FinaleWitchSpawner.Settings.BrideChance = 100;
		
		delete LoadSettings;
	}
	
	TankWaveTime = 0.0
	Wave = -1
	SpawnAmount = 0
}

::FinaleWitchSpawnerEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		FinaleWitchSpawner.LoadSettings();
		
		if(FinaleWitchSpawner.Settings.BrideChance > 0)
		{
			if(!IsModelPrecached( "models/infected/witch_bride.mdl"))
				PrecacheModel("models/infected/witch_bride.mdl");
		}
		
		if(!IsModelPrecached("models/infected/witch.mdl"))
			PrecacheModel("models/infected/witch.mdl");
		
		FinaleWitchSpawnerEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_tank_spawn = function (params)
    {
		if(this.SpawnAmount <= 0)
			return;
		
		::TimerLib.AddTimerByName("FinaleWitchSpawner_SpawnWitch", 5.0, function(scope)
		{
			if(RandomInt(0, 99) < scope.Settings.SpawnChance)
			{
				local Witch = (RandomInt(0, 99) > scope.Settings.BrideChance) ? ::HelperLib.SpawnWitch() : ::HelperLib.SpawnWitchBride();
				if(!Witch)
					return true;
				
				DoEntFire("!self", "RunScriptCode", @"
				local Target = Director.GetRandomSurvivor();
				if(Target && NetProps.GetPropFloat(self, ""m_rage"") < 1.0)
				{
					::HelperLib.ForceWitchAttack(self, Target);
				}
				", 1.0, null, Witch);
			}
			
			scope.SpawnAmount--;
			
			return (scope.SpawnAmount > 0);
		}, this, TIMER_REPEAT|TIMER_NO_REPLACE);
    }.bindenv(::FinaleWitchSpawner)
}

__CollectEventCallbacks(::FinaleWitchSpawnerEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnChangeFinaleStage.Finale.FinaleWitchSpawner <- function(finale_type, stage_type)
{
	switch(stage_type)
	{
		case FINALE_HALFTIME_BOSS: case FINALE_FINAL_BOSS: case FINALE_CUSTOM_TANK:
		{
			local time = Time();
			if((time - this.TankWaveTime) > 0.01)
			{
				this.TankWaveTime = time;
				this.Wave++;
				if("General" in this.Settings.Amount)
				{
					if(this.Wave in this.Settings.Amount.General)
					{
						this.SpawnAmount += this.Settings.Amount.General[this.Wave];
					}
				}
			}
			break;
		}
		case FINALE_HORDE_ESCAPE: case FINALE_GAUNTLET_ESCAPE:
		{
			if("Escape" in this.Settings.Amount)
			{
				this.SpawnAmount += this.Settings.Amount.Escape;
			}
			break;
		}
		case FINALE_GAUNTLET_BOSS:
		{
			if("Gauntlet" in this.Settings.Amount)
			{
				this.SpawnAmount += this.Settings.Amount.Gauntlet;
			}
			break;
		}
	}
}.bindenv(::FinaleWitchSpawner)

::EventLib.OnBeginCustomFinaleStage.Scanner.FinaleWitchSpawner <- function(stage_num, stage_type)
{
	if(stage_type != 1) //TANK
		return;
	if(!Director.IsFinale())
		return;
	
	local time = Time();
	if((time - this.TankWaveTime) > 0.01)
	{
		this.TankWaveTime = time;
		this.Wave++;
		if("General" in this.Settings.Amount)
		{
			if(this.Wave in this.Settings.Amount.General)
			{
				this.SpawnAmount += this.Settings.Amount.General[this.Wave];
			}
		}
	}
}.bindenv(::FinaleWitchSpawner)