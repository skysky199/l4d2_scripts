/*
	Max Health Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnSpawn");

::MaxHealthModifier <-
{
	Settings = 
	{
		Mode = 0
		
		Smoker = 
		{
			Easy = 0
			Normal = 0
			Hard = 0
			Impossible = 0
		}
		Boomer = 
		{
			Easy = 0
			Normal = 0
			Hard = 0
			Impossible = 0
		}
		Hunter = 
		{
			Easy = 0
			Normal = 0
			Hard = 0
			Impossible = 0
		}
		Spitter = 
		{
			Easy = 0
			Normal = 0
			Hard = 0
			Impossible = 0
		}
		Jockey = 
		{
			Easy = 0
			Normal = 0
			Hard = 0
			Impossible = 0
		}
		Charger = 
		{
			Easy = 0
			Normal = 0
			Hard = 0
			Impossible = 0
		}
		Witch = 
		{
			Easy = 0
			Normal = 0
			Hard = 0
			Impossible = 0
		}
		Bride = 
		{
			Easy = 0
			Normal = 0
			Hard = 0
			Impossible = 0
		}
		Tank = 
		{
			Easy = 0
			Normal = 0
			Hard = 0
			Impossible = 0
		}
		Common = 
		{
			Easy = 0
			Normal = 0
			Hard = 0
			Impossible = 0
		}
		Ceda = 
		{
			Easy = 0
			Normal = 0
			Hard = 0
			Impossible = 0
		}
		Mudman = 
		{
			Easy = 0
			Normal = 0
			Hard = 0
			Impossible = 0
		}
		Roadcrew = 
		{
			Easy = 0
			Normal = 0
			Hard = 0
			Impossible = 0
		}
		Fallen = 
		{
			Easy = 0
			Normal = 0
			Hard = 0
			Impossible = 0
		}
		Riot = 
		{
			Easy = 0
			Normal = 0
			Hard = 0
			Impossible = 0
		}
		Clown = 
		{
			Easy = 0
			Normal = 0
			Hard = 0
			Impossible = 0
		}
		Jimmy = 
		{
			Easy = 0
			Normal = 0
			Hard = 0
			Impossible = 0
		}
	}
	
	Health = 
	{
		Smoker = 0
		Boomer = 0
		Hunter = 0
		Spitter = 0
		Jockey = 0
		Charger = 0
		Witch = 0
		Bride = 0
		Tank = 0
		Common = 0
		Ceda = 0
		Mudman = 0
		Roadcrew = 0
		Fallen = 0
		Riot = 0
		Clown = 0
		Jimmy = 0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("MaxHealthModifier/Settings");
		
		if (Table == null)
		{
			HelperLib.SaveTable("MaxHealthModifier/Settings", {Mode = 0});
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in MaxHealthModifier.Settings)
				{
					MaxHealthModifier.Settings[setting] = val.tointeger();
				}
			}
		}
		
		delete LoadSettings;
	}
	
	function LoadHealthTable()
	{
		local Table = HelperLib.LoadTable("MaxHealthModifier/Health");
		
		if (Table == null)
		{
			local Array = 
			[
				"Smoker ="
				"{"
				"	Easy = 0"
				"	Normal = 0"
				"	Hard = 0"
				"	Impossible = 0"
				"}"
				"Boomer ="
				"{"
				"	Easy = 0"
				"	Normal = 0"
				"	Hard = 0"
				"	Impossible = 0"
				"}"
				"Hunter ="
				"{"
				"	Easy = 0"
				"	Normal = 0"
				"	Hard = 0"
				"	Impossible = 0"
				"}"
				"Spitter ="
				"{"
				"	Easy = 0"
				"	Normal = 0"
				"	Hard = 0"
				"	Impossible = 0"
				"}"
				"Jockey ="
				"{"
				"	Easy = 0"
				"	Normal = 0"
				"	Hard = 0"
				"	Impossible = 0"
				"}"
				"Charger ="
				"{"
				"	Easy = 0"
				"	Normal = 0"
				"	Hard = 0"
				"	Impossible = 0"
				"}"
				"Witch ="
				"{"
				"	Easy = 0"
				"	Normal = 0"
				"	Hard = 0"
				"	Impossible = 0"
				"}"
				"Bride ="
				"{"
				"	Easy = 0"
				"	Normal = 0"
				"	Hard = 0"
				"	Impossible = 0"
				"}"
				"Tank ="
				"{"
				"	Easy = 0"
				"	Normal = 0"
				"	Hard = 0"
				"	Impossible = 0"
				"}"
				"Common ="
				"{"
				"	Easy = 0"
				"	Normal = 0"
				"	Hard = 0"
				"	Impossible = 0"
				"}"
				"Ceda ="
				"{"
				"	Easy = 0"
				"	Normal = 0"
				"	Hard = 0"
				"	Impossible = 0"
				"}"
				"Mudman ="
				"{"
				"	Easy = 0"
				"	Normal = 0"
				"	Hard = 0"
				"	Impossible = 0"
				"}"
				"Roadcrew ="
				"{"
				"	Easy = 0"
				"	Normal = 0"
				"	Hard = 0"
				"	Impossible = 0"
				"}"
				"Fallen ="
				"{"
				"	Easy = 0"
				"	Normal = 0"
				"	Hard = 0"
				"	Impossible = 0"
				"}"
				"Riot ="
				"{"
				"	Easy = 0"
				"	Normal = 0"
				"	Hard = 0"
				"	Impossible = 0"
				"}"
				"Clown ="
				"{"
				"	Easy = 0"
				"	Normal = 0"
				"	Hard = 0"
				"	Impossible = 0"
				"}"
				"Jimmy ="
				"{"
				"	Easy = 0"
				"	Normal = 0"
				"	Hard = 0"
				"	Impossible = 0"
				"}"
			]
			HelperLib.SaveTable("MaxHealthModifier/Health", {}, Array);
		}
		else 
		{
			foreach(setting, diffs in Table)
			{
				if (setting in MaxHealthModifier.Settings)
				{
					if(typeof(diffs) == "table")
					{
						foreach(diff, val in diffs)
						{
							if (diff in MaxHealthModifier.Settings[setting])
							{
								MaxHealthModifier.Settings[setting][diff] = val.tointeger();
							}
						}
					}
					else
					{
						foreach(diff, val in MaxHealthModifier.Settings[setting])
						{
							MaxHealthModifier.Settings[setting][diff] = diffs.tointeger();
						}
					}
				}
			}
		}
		
		Table = clone(MaxHealthModifier.Settings);
		delete Table.Mode;
		foreach(setting, diffs in Table)
		{
			local d = clone(diffs);
			foreach(diff, val in d)
			{
				if(val <= 0)
					delete MaxHealthModifier.Settings[setting][diff];
			}
		}
		
		if(MaxHealthModifier.Settings.Common.len() || MaxHealthModifier.Settings.Ceda.len() || MaxHealthModifier.Settings.Mudman.len() 
		|| MaxHealthModifier.Settings.Roadcrew.len() || MaxHealthModifier.Settings.Fallen.len() || MaxHealthModifier.Settings.Riot.len() 
		|| MaxHealthModifier.Settings.Clown.len() || MaxHealthModifier.Settings.Jimmy.len())
		{
			IncludeScript("EventLib/OnInfectedSpawned");
		}
		
		MaxHealthModifier.UpdateEvents();
		
		delete LoadHealthTable;
	}
	
	UpdateEvents = function()
	{
		local Difficulty = GetDifficultyString();
		
		if(MaxHealthModifier.Settings.Smoker.len() && Difficulty in MaxHealthModifier.Settings.Smoker)
		{
			MaxHealthModifier.Health.Smoker = MaxHealthModifier.Settings.Smoker[Difficulty];
				
			if(MaxHealthModifier.Settings.Mode == 1)
			{
				EventLib.OnSpawn.Smoker.MaxHealthModifier <- function (Player, PlayerID)
				{
					Player.SetHealth(this.Smoker);
				}.bindenv(::MaxHealthModifier.Health)
			}
			else
			{
				EventLib.OnSpawn.Smoker.MaxHealthModifier <- function (Player, PlayerID)
				{
					Player.SetMaxHealth(this.Smoker);
					Player.SetHealth(this.Smoker);
				}.bindenv(::MaxHealthModifier.Health)
			}
		}
		else if ("MaxHealthModifier" in EventLib.OnSpawn.Smoker)
			delete EventLib.OnSpawn.Smoker.MaxHealthModifier;
		
		if(MaxHealthModifier.Settings.Boomer.len() && Difficulty in MaxHealthModifier.Settings.Boomer)
		{
			MaxHealthModifier.Health.Boomer = MaxHealthModifier.Settings.Boomer[Difficulty];
				
			if(MaxHealthModifier.Settings.Mode == 1)
			{
				EventLib.OnSpawn.Boomer.MaxHealthModifier <- function (Player, PlayerID)
				{
					Player.SetHealth(this.Boomer);
				}.bindenv(::MaxHealthModifier.Health)
			}
			else
			{
				EventLib.OnSpawn.Boomer.MaxHealthModifier <- function (Player, PlayerID)
				{
					Player.SetMaxHealth(this.Boomer);
					Player.SetHealth(this.Boomer);
				}.bindenv(::MaxHealthModifier.Health)
			}
		}
		else if ("MaxHealthModifier" in EventLib.OnSpawn.Boomer)
			delete EventLib.OnSpawn.Boomer.MaxHealthModifier;
		
		
		if(MaxHealthModifier.Settings.Hunter.len() && Difficulty in MaxHealthModifier.Settings.Hunter)
		{
			MaxHealthModifier.Health.Hunter = MaxHealthModifier.Settings.Hunter[Difficulty];
				
			if(MaxHealthModifier.Settings.Mode == 1)
			{
				EventLib.OnSpawn.Hunter.MaxHealthModifier <- function (Player, PlayerID)
				{
					Player.SetHealth(this.Hunter);
				}.bindenv(::MaxHealthModifier.Health)
			}
			else
			{
				EventLib.OnSpawn.Hunter.MaxHealthModifier <- function (Player, PlayerID)
				{
					Player.SetMaxHealth(this.Hunter);
					Player.SetHealth(this.Hunter);
				}.bindenv(::MaxHealthModifier.Health)
			}
		}
		else if ("MaxHealthModifier" in EventLib.OnSpawn.Hunter)
			delete EventLib.OnSpawn.Hunter.MaxHealthModifier;
			
		if(MaxHealthModifier.Settings.Spitter.len() && Difficulty in MaxHealthModifier.Settings.Spitter)
		{
			MaxHealthModifier.Health.Spitter = MaxHealthModifier.Settings.Spitter[Difficulty];
				
			if(MaxHealthModifier.Settings.Mode == 1)
			{
				EventLib.OnSpawn.Spitter.MaxHealthModifier <- function (Player, PlayerID)
				{
					Player.SetHealth(this.Spitter);
				}.bindenv(::MaxHealthModifier.Health)
			}
			else
			{
				EventLib.OnSpawn.Spitter.MaxHealthModifier <- function (Player, PlayerID)
				{
					Player.SetMaxHealth(this.Spitter);
					Player.SetHealth(this.Spitter);
				}.bindenv(::MaxHealthModifier.Health)
			}
		}
		else if ("MaxHealthModifier" in EventLib.OnSpawn.Spitter)
			delete EventLib.OnSpawn.Spitter.MaxHealthModifier;
		
		if(MaxHealthModifier.Settings.Jockey.len() && Difficulty in MaxHealthModifier.Settings.Jockey)
		{
			MaxHealthModifier.Health.Jockey = MaxHealthModifier.Settings.Jockey[Difficulty];
				
			if(MaxHealthModifier.Settings.Mode == 1)
			{
				EventLib.OnSpawn.Jockey.MaxHealthModifier <- function (Player, PlayerID)
				{
					Player.SetHealth(this.Jockey);
				}.bindenv(::MaxHealthModifier.Health)
			}
			else
			{
				EventLib.OnSpawn.Jockey.MaxHealthModifier <- function (Player, PlayerID)
				{
					Player.SetMaxHealth(this.Jockey);
					Player.SetHealth(this.Jockey);
				}.bindenv(::MaxHealthModifier.Health)
			}
		}
		else if ("MaxHealthModifier" in EventLib.OnSpawn.Jockey)
			delete EventLib.OnSpawn.Jockey.MaxHealthModifier;
		
		if(MaxHealthModifier.Settings.Charger.len() && Difficulty in MaxHealthModifier.Settings.Charger)
		{
			MaxHealthModifier.Health.Charger = MaxHealthModifier.Settings.Charger[Difficulty];
				
			if(MaxHealthModifier.Settings.Mode == 1)
			{
				EventLib.OnSpawn.Charger.MaxHealthModifier <- function (Player, PlayerID)
				{
					Player.SetHealth(this.Charger);
				}.bindenv(::MaxHealthModifier.Health)
			}
			else
			{
				EventLib.OnSpawn.Charger.MaxHealthModifier <- function (Player, PlayerID)
				{
					Player.SetMaxHealth(this.Charger);
					Player.SetHealth(this.Charger);
				}.bindenv(::MaxHealthModifier.Health)
			}
		}
		else if ("MaxHealthModifier" in EventLib.OnSpawn.Charger)
			delete EventLib.OnSpawn.Charger.MaxHealthModifier;
			
		if(MaxHealthModifier.Settings.Witch.len() && Difficulty in MaxHealthModifier.Settings.Witch)
		{
			MaxHealthModifier.Health.Witch = MaxHealthModifier.Settings.Witch[Difficulty];
				
			if(MaxHealthModifier.Settings.Mode == 1)
			{
				EventLib.OnSpawn.Witch.MaxHealthModifier <- function (Player, PlayerID)
				{
					Player.SetHealth(this.Witch);
				}.bindenv(::MaxHealthModifier.Health)
			}
			else
			{
				EventLib.OnSpawn.Witch.MaxHealthModifier <- function (Player, PlayerID)
				{
					Player.SetMaxHealth(this.Witch);
					Player.SetHealth(this.Witch);
				}.bindenv(::MaxHealthModifier.Health)
			}
		}
		else if ("MaxHealthModifier" in EventLib.OnSpawn.Witch)
			delete EventLib.OnSpawn.Witch.MaxHealthModifier;
		
		if(MaxHealthModifier.Settings.Tank.len() && Difficulty in MaxHealthModifier.Settings.Tank)
		{
			MaxHealthModifier.Health.Tank = MaxHealthModifier.Settings.Tank[Difficulty];
				
			if(MaxHealthModifier.Settings.Mode == 1)
			{
				EventLib.OnSpawn.Tank.MaxHealthModifier <- function (Player, PlayerID)
				{
					Player.SetHealth(this.Tank);
				}.bindenv(::MaxHealthModifier.Health)
			}
			else
			{
				EventLib.OnSpawn.Tank.MaxHealthModifier <- function (Player, PlayerID)
				{
					Player.SetMaxHealth(this.Tank);
					Player.SetHealth(this.Tank);
				}.bindenv(::MaxHealthModifier.Health)
			}
		}
		else if ("MaxHealthModifier" in EventLib.OnSpawn.Tank)
			delete EventLib.OnSpawn.Tank.MaxHealthModifier;
		
		if(MaxHealthModifier.Settings.Common.len() && Difficulty in MaxHealthModifier.Settings.Common)
		{
			MaxHealthModifier.Health.Common = MaxHealthModifier.Settings.Common[Difficulty];
			if(MaxHealthModifier.Settings.Mode == 1)
			{
				EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Common <- function (Entity, EntityIndex, Gender)
				{
					if(Gender >= 11 && Gender <= 17)
						return;
					
					Entity.SetHealth(this.Common);
				}.bindenv(::MaxHealthModifier.Health)
			}
			else
			{
				EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Common <- function (Entity, EntityIndex, Gender)
				{
					if(Gender >= 11 && Gender <= 17)
						return;
					
					Entity.SetMaxHealth(this.Common);
					Entity.SetHealth(this.Common);
				}.bindenv(::MaxHealthModifier.Health)
			}
		}
		else if ("OnInfectedSpawned" in EventLib && "MaxHealthModifier_Common" in EventLib.OnInfectedSpawned.Scanner)
			delete EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Common;
		
		if(MaxHealthModifier.Settings.Ceda.len() && Difficulty in MaxHealthModifier.Settings.Ceda)
		{
			MaxHealthModifier.Health.Ceda = MaxHealthModifier.Settings.Ceda[Difficulty];
			if(MaxHealthModifier.Settings.Mode == 1)
			{
				EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Ceda <- function (Entity, EntityIndex, Gender)
				{
					if(Gender != 11)
						return;
					
					Entity.SetHealth(this.Ceda);
				}.bindenv(::MaxHealthModifier.Health)
			}
			else
			{
				EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Ceda <- function (Entity, EntityIndex, Gender)
				{
					if(Gender != 11)
						return;
					
					Entity.SetMaxHealth(this.Ceda);
					Entity.SetHealth(this.Ceda);
				}.bindenv(::MaxHealthModifier.Health)
			}
		}
		else if ("OnInfectedSpawned" in EventLib && "MaxHealthModifier_Ceda" in EventLib.OnInfectedSpawned.Scanner)
			delete EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Ceda;
		
		if(MaxHealthModifier.Settings.Mudman.len() && Difficulty in MaxHealthModifier.Settings.Mudman)
		{
			MaxHealthModifier.Health.Mudman = MaxHealthModifier.Settings.Mudman[Difficulty];
			if(MaxHealthModifier.Settings.Mode == 1)
			{
				EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Mudman <- function (Entity, EntityIndex, Gender)
				{
					if(Gender != 12)
						return;
					
					Entity.SetHealth(this.Mudman);
				}.bindenv(::MaxHealthModifier.Health)
			}
			else
			{
				EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Mudman <- function (Entity, EntityIndex, Gender)
				{
					if(Gender != 12)
						return;
					
					Entity.SetMaxHealth(this.Mudman);
					Entity.SetHealth(this.Mudman);
				}.bindenv(::MaxHealthModifier.Health)
			}
		}
		else if ("OnInfectedSpawned" in EventLib && "MaxHealthModifier_Mudman" in EventLib.OnInfectedSpawned.Scanner)
			delete EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Mudman;
		
		if(MaxHealthModifier.Settings.Roadcrew.len() && Difficulty in MaxHealthModifier.Settings.Roadcrew)
		{
			MaxHealthModifier.Health.Roadcrew = MaxHealthModifier.Settings.Roadcrew[Difficulty];
			if(MaxHealthModifier.Settings.Mode == 1)
			{
				EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Roadcrew <- function (Entity, EntityIndex, Gender)
				{
					if(Gender != 13)
						return;
					
					Entity.SetHealth(this.Roadcrew);
				}.bindenv(::MaxHealthModifier.Health)
			}
			else
			{
				EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Roadcrew <- function (Entity, EntityIndex, Gender)
				{
					if(Gender != 13)
						return;
					
					Entity.SetMaxHealth(this.Roadcrew);
					Entity.SetHealth(this.Roadcrew);
				}.bindenv(::MaxHealthModifier.Health)
			}
		}
		else if ("OnInfectedSpawned" in EventLib && "MaxHealthModifier_Roadcrew" in EventLib.OnInfectedSpawned.Scanner)
			delete EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Roadcrew;
		
		if(MaxHealthModifier.Settings.Fallen.len() && Difficulty in MaxHealthModifier.Settings.Fallen)
		{
			MaxHealthModifier.Health.Fallen = MaxHealthModifier.Settings.Fallen[Difficulty];
			if(MaxHealthModifier.Settings.Mode == 1)
			{
				EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Fallen <- function (Entity, EntityIndex, Gender)
				{
					if(Gender != 14)
						return;
					
					Entity.SetHealth(this.Fallen);
				}.bindenv(::MaxHealthModifier.Health)
			}
			else
			{
				EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Fallen <- function (Entity, EntityIndex, Gender)
				{
					if(Gender != 14)
						return;
					
					Entity.SetMaxHealth(this.Fallen);
					Entity.SetHealth(this.Fallen);
				}.bindenv(::MaxHealthModifier.Health)
			}
		}
		else if ("OnInfectedSpawned" in EventLib && "MaxHealthModifier_Fallen" in EventLib.OnInfectedSpawned.Scanner)
			delete EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Fallen;
		
		if(MaxHealthModifier.Settings.Riot.len() && Difficulty in MaxHealthModifier.Settings.Riot)
		{
			MaxHealthModifier.Health.Riot = MaxHealthModifier.Settings.Riot[Difficulty];
			if(MaxHealthModifier.Settings.Mode == 1)
			{
				EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Riot <- function (Entity, EntityIndex, Gender)
				{
					if(Gender != 15)
						return;
					
					Entity.SetHealth(this.Riot);
				}.bindenv(::MaxHealthModifier.Health)
			}
			else
			{
				EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Riot <- function (Entity, EntityIndex, Gender)
				{
					if(Gender != 15)
						return;
					
					Entity.SetMaxHealth(this.Riot);
					Entity.SetHealth(this.Riot);
				}.bindenv(::MaxHealthModifier.Health)
			}
		}
		else if ("OnInfectedSpawned" in EventLib && "MaxHealthModifier_Riot" in EventLib.OnInfectedSpawned.Scanner)
			delete EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Riot;
		
		if(MaxHealthModifier.Settings.Clown.len() && Difficulty in MaxHealthModifier.Settings.Clown)
		{
			MaxHealthModifier.Health.Clown = MaxHealthModifier.Settings.Clown[Difficulty];
			if(MaxHealthModifier.Settings.Mode == 1)
			{
				EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Clown <- function (Entity, EntityIndex, Gender)
				{
					if(Gender != 16)
						return;
					
					Entity.SetHealth(this.Clown);
				}.bindenv(::MaxHealthModifier.Health)
			}
			else
			{
				EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Clown <- function (Entity, EntityIndex, Gender)
				{
					if(Gender != 16)
						return;
					
					Entity.SetMaxHealth(this.Clown);
					Entity.SetHealth(this.Clown);
				}.bindenv(::MaxHealthModifier.Health)
			}
		}
		else if ("OnInfectedSpawned" in EventLib && "MaxHealthModifier_Clown" in EventLib.OnInfectedSpawned.Scanner)
			delete EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Clown;
		
		if(MaxHealthModifier.Settings.Jimmy.len() && Difficulty in MaxHealthModifier.Settings.Jimmy)
		{
			MaxHealthModifier.Health.Jimmy = MaxHealthModifier.Settings.Jimmy[Difficulty];
			if(MaxHealthModifier.Settings.Mode == 1)
			{
				EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Jimmy <- function (Entity, EntityIndex, Gender)
				{
					if(Gender != 17)
						return;
					
					Entity.SetHealth(this.Jimmy);
				}.bindenv(::MaxHealthModifier.Health)
			}
			else
			{
				EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Jimmy <- function (Entity, EntityIndex, Gender)
				{
					if(Gender != 17)
						return;
					
					Entity.SetMaxHealth(this.Jimmy);
					Entity.SetHealth(this.Jimmy);
				}.bindenv(::MaxHealthModifier.Health)
			}
		}
		else if ("OnInfectedSpawned" in EventLib && "MaxHealthModifier_Jimmy" in EventLib.OnInfectedSpawned.Scanner)
			delete EventLib.OnInfectedSpawned.Scanner.MaxHealthModifier_Jimmy;
	}
}

::MaxHealthModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		MaxHealthModifier.LoadSettings();
		MaxHealthModifier.LoadHealthTable();
		
		MaxHealthModifierEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_difficulty_changed = function (params)
	{
		MaxHealthModifier.UpdateEvents();
	}
}

__CollectEventCallbacks(::MaxHealthModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);