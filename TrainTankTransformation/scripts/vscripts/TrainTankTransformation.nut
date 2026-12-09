/*
	Train Tank Transformation by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::TrainTankTransformation <-
{
	Settings = 
	{
		Smoker = 0
		Boomer = 0
		Hunter = 0
		Spitter = 0
		Jockey = 0
		Charger = 0
		Tank = 100
		Witch = 0
		Witch_Bride = 0
		Common = 0
		Jimmy = 0
		Ceda = 0
		Clown = 0
		Mudman = 0
		Roadcrew = 0
		Riot = 0
		FallenSurvivor = 0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("TrainTankTransformation/Settings", TrainTankTransformation.Settings.len());
		if (Table == null)
		{
			local Array = 
			[
				"Smoker = 0"
				"Boomer = 0"
				"Hunter = 0"
				"Spitter = 0"
				"Jockey = 0"
				"Charger = 0"
				"Tank = 100"
				"Witch = 0"
				"Witch_Bride = 0"
				"Common = 0"
				"Jimmy = 0"
				"Ceda = 0"
				"Clown = 0"
				"Mudman = 0"
				"Roadcrew = 0"
				"Riot = 0"
				"FallenSurvivor = 0"
			]
			
			HelperLib.SaveTable("TrainTankTransformation/Settings", {}, Array);
		}
		else
		{
			foreach(name, value in Table)
			{
				if(name in TrainTankTransformation.Settings)
					TrainTankTransformation.Settings[name] = value.tointeger();
			}
		}
		
		local total = 0;
		local weighted = [];

		foreach(name, value in TrainTankTransformation.Settings)
		{
			if(value > 0)
			{
				total += value;
				weighted.append({name = name, threshold = total});
			}
		}
		
		if(total > 0)
		{
			local ran = RandomInt(1, total);
			
			foreach(idx, entry in weighted)
			{
				if(ran <= entry.threshold)
				{
					TrainTankTransformation.Selection = entry.name.tolower();
					break;
				}
			}
			
			switch(TrainTankTransformation.Selection)
			{
				case "witch_bride":
				{
					if(!IsModelPrecached("models/infected/witch_bride.mdl"))
						PrecacheModel("models/infected/witch_bride.mdl");
					break;
				}
				case "jimmy":
				{
					if(!IsModelPrecached("models/infected/common_male_jimmy.mdl"))
						PrecacheModel("models/infected/common_male_jimmy.mdl");
					
					TrainTankTransformation.Selection = "male_jimmy";
					break;
				}
				case "ceda":
				{
					if(!IsModelPrecached("models/infected/common_male_ceda_l4d1.mdl"))
						PrecacheModel("models/infected/common_male_ceda_l4d1.mdl");
					
					TrainTankTransformation.Selection = "male_ceda_l4d1";
					break;
				}
				case "clown":
				{
					if(!IsModelPrecached("models/infected/common_male_clown.mdl"))
						PrecacheModel("models/infected/common_male_clown.mdl");
					
					TrainTankTransformation.Selection = "male_clown";
					break;
				}
				case "mudman":
				{
					if(!IsModelPrecached("models/infected/common_male_mud_l4d1.mdl"))
						PrecacheModel("models/infected/common_male_mud_l4d1.mdl");
					
					TrainTankTransformation.Selection = "male_mud_l4d1";
					break;
				}
				case "roadcrew":
				{
					if(!IsModelPrecached("models/infected/common_male_roadcrew_l4d1.mdl"))
						PrecacheModel("models/infected/common_male_roadcrew_l4d1.mdl");
						
					TrainTankTransformation.Selection = "male_roadcrew_l4d1";
					break;
				}
				case "riot":
				{
					if(!IsModelPrecached("models/infected/common_male_riot_l4d1.mdl"))
						PrecacheModel("models/infected/common_male_riot_l4d1.mdl");
					
					TrainTankTransformation.Selection = "male_riot_l4d1";
					break;
				}
				case "fallensurvivor":
				{
					if(!IsModelPrecached("models/infected/common_male_fallen_survivor_l4d1.mdl"))
						PrecacheModel("models/infected/common_male_fallen_survivor_l4d1.mdl");
					
					TrainTankTransformation.Selection = "male_fallen_survivor_l4d1";
					break;
				}
				case "common":
				{
					TrainTankTransformation.Selection = "river";
					break;
				}
			}
		}
		
		delete LoadSettings;
	}
	
	Selection = ""
}


::TrainTankTransformationEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		TrainTankTransformation.LoadSettings();
		
		local zspawn = Entities.FindByName(null, "spawn_train_tank_coop");
		if(!zspawn)
			return;
		if(!zspawn.ValidateScriptScope())
			return;
		
		local scope = zspawn.GetScriptScope();
		scope.InputSpawnZombie <- function()
		{
			local population = NetProps.GetPropString(self, "m_szPopulation");
			if(population == "")
			{
				EntFire("tankdoorout_button", "Unlock");
				return false;
			}
			else 
			{
				if(population != "tank")
				{
					DoEntFire("!self", "RunScriptCode", format(@"
					local type = this.TTT_IsInfectedInGame();
					if(type == 1)
					{
						this.TTT_GameEvents <-
						{
							OnGameEvent_player_death = function (params)
							{
								local player = ""userid"" in params ? GetPlayerFromUserID(params.userid) : null;
								if(player)
								{
									if(player.GetZombieType() == %d)
									{
										EntFire(""tankdoorout_button"", ""Unlock"");
										EntFire(""spawn_train_tank_coop"", ""RunScriptCode"", ""if(\""TTT_GameEvents\"" in this){delete this.TTT_GameEvents}"");
									}
								}
							}
						}
					}
					else if(type == 2)
					{
						this.TTT_GameEvents <-
						{
							OnGameEvent_witch_killed = function (params)
							{
								local witch = EntIndexToHScript(params.witchid);
								if(witch)
								{
									if((params.bride && %d == 19) || (!params.bride && %d == 7))
									{
										EntFire(""tankdoorout_button"", ""Unlock"");
										EntFire(""spawn_train_tank_coop"", ""RunScriptCode"", ""if(\""TTT_GameEvents\"" in this){delete this.TTT_GameEvents}"");
									}
								}
							}
						}
					}
					else if(type == 3)
					{
						this.TTT_GameEvents <-
						{
							OnGameEvent_infected_death = function (params)
							{
								if(params.gender == %d)
								{
									EntFire(""tankdoorout_button"", ""Unlock"");
									EntFire(""spawn_train_tank_coop"", ""RunScriptCode"", ""if(\""TTT_GameEvents\"" in this){delete this.TTT_GameEvents}"");
								}
							}
						}
					}
					else
					{
						EntFire(""tankdoorout_button"", ""Unlock"");
						return;
					}
					
					__CollectEventCallbacks(this.TTT_GameEvents, ""OnGameEvent_"", ""GameEventCallbacks"", ::RegisterScriptGameEventListener);
					", this.TTT_SpawnedZombieType, this.TTT_SpawnedZombieType, this.TTT_SpawnedZombieType, this.TTT_SpawnedZombieType), 0.01, null, self);
				}
				
				if(population == "spitter")
				{
					local DOTable = DirectorScript.GetDirectorOptions();
					local max = "MaxSpecials" in DOTable ? DOTable.MaxSpecials : null;
					local cm_max = "cm_MaxSpecials" in DOTable ? DOTable.cm_MaxSpecials : null;
					
					DOTable.MaxSpecials <- 999;
					DOTable.cm_MaxSpecials <- 999;
					
					ZSpawn({type = 4, pos = self.GetOrigin()});
					
					if(max == null)
						delete DOTable.MaxSpecials;
					else
						DOTable.MaxSpecials <- max;
					
					if(cm_max == null)
						delete DOTable.cm_MaxSpecials;
					else
						DOTable.cm_MaxSpecials <- cm_max;
					
					return false;
				}
				else if (population == "jockey")
				{
					local DOTable = DirectorScript.GetDirectorOptions();
					local max = "MaxSpecials" in DOTable ? DOTable.MaxSpecials : null;
					local cm_max = "cm_MaxSpecials" in DOTable ? DOTable.cm_MaxSpecials : null;
					
					DOTable.MaxSpecials <- 999;
					DOTable.cm_MaxSpecials <- 999;
					
					ZSpawn({type = 5, pos = self.GetOrigin()});
					
					if(max == null)
						delete DOTable.MaxSpecials;
					else
						DOTable.MaxSpecials <- max;
					
					if(cm_max == null)
						delete DOTable.cm_MaxSpecials;
					else
						DOTable.cm_MaxSpecials <- cm_max;
					
					return false;
				}
			}
			
			return true;
		}
		
		if(TrainTankTransformation.Selection != "" && TrainTankTransformation.Selection != "tank")
		{
			scope.TTT_IsInfectedInGame <- function()
			{
				if((this.TTT_SpawnedZombieType > 0 && this.TTT_SpawnedZombieType < 7))
				{
					local player = Entities.FindByClassnameNearest("player", self.GetOrigin(), 250.0);
					if(player.GetZombieType() == scope.TTT_SpawnedZombieType)
						return 1;
					return 0;
				}
				else if (this.TTT_SpawnedZombieType == 7 || this.TTT_SpawnedZombieType == 19)
				{
					local witch = Entities.FindByClassnameNearest("witch", self.GetOrigin(), 250.0);
					local isbride = NetProps.GetPropInt(witch, "m_Gender") == 19;
					if((this.TTT_SpawnedZombieType == 7 && !isbride) || (this.TTT_SpawnedZombieType == 19 && isbride))
						return 2;
					return 0;
				}
				else if (this.TTT_SpawnedZombieType >= 11 && this.TTT_SpawnedZombieType <= 17)
				{
					local infected = Entities.FindByClassnameNearest("infected", self.GetOrigin(), 250.0);
					if(this.TTT_SpawnedZombieType == NetProps.GetPropInt(infected, "m_Gender"))
						return 3;
					return 0;
				}
				
				return 0;
			}
			
			switch(TrainTankTransformation.Selection)
			{
				case "smoker":						scope.TTT_SpawnedZombieType <- 1 ; break;
				case "boomer":						scope.TTT_SpawnedZombieType <- 2 ; break;
				case "hunter":						scope.TTT_SpawnedZombieType <- 3 ; break;
				case "spitter":						scope.TTT_SpawnedZombieType <- 4 ; break;
				case "jockey":						scope.TTT_SpawnedZombieType <- 5 ; break;
				case "charger":						scope.TTT_SpawnedZombieType <- 6 ; break;
				//case "tank":						scope.TTT_SpawnedZombieType <- 8 ; break;
				case "witch":						scope.TTT_SpawnedZombieType <- 7 ; break;
				case "witch_bride":					scope.TTT_SpawnedZombieType <- 19; break;
				case "river":						scope.TTT_SpawnedZombieType <- 0 ; break;
				case "male_jimmy":					scope.TTT_SpawnedZombieType <- 17; break;
				case "male_ceda_l4d1":				scope.TTT_SpawnedZombieType <- 11; break;
				case "male_clown":					scope.TTT_SpawnedZombieType <- 16; break;
				case "male_mud_l4d1":				scope.TTT_SpawnedZombieType <- 12; break;
				case "male_roadcrew_l4d1":			scope.TTT_SpawnedZombieType <- 13; break;
				case "male_riot_l4d1":				scope.TTT_SpawnedZombieType <- 15; break;
				case "male_fallen_survivor_l4d1":	scope.TTT_SpawnedZombieType <- 14; break;
			}
		}
		
		NetProps.SetPropString(zspawn, "m_szPopulation", TrainTankTransformation.Selection);
		
		delete ::TrainTankTransformation;
		delete ::TrainTankTransformationEvents;
	}
}

__CollectEventCallbacks(::TrainTankTransformationEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);