/*
	Train Tank Transformation by skysky199 (STEAM_1:0:56199937)
*/

if (Director.GetMapName() != "c7m1_docks")
	return;

if(!("TrainTankTransformation" in getroottable()))
	::TrainTankTransformation <- false;

::TrainTankTransformation = !::TrainTankTransformation;
if(::TrainTankTransformation == true)
	return;

IncludeScript("HelperLib/HelperLib");

local Settings = 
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

local Selection = "";

local Table = HelperLib.LoadTable("TrainTankTransformation/Settings");
if(Table == null)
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
		if(name in Settings)
			Settings[name] = value.tointeger();
	}
}

local total = 0;
local weighted = [];

foreach(name, value in Settings)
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
			Selection = entry.name.tolower();
			break;
		}
	}
	
	switch(Selection)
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
			
			Selection = "male_jimmy";
			break;
		}
		case "ceda":
		{
			if(!IsModelPrecached("models/infected/common_male_ceda_l4d1.mdl"))
				PrecacheModel("models/infected/common_male_ceda_l4d1.mdl");
			
			Selection = "male_ceda_l4d1";
			break;
		}
		case "clown":
		{
			if(!IsModelPrecached("models/infected/common_male_clown.mdl"))
				PrecacheModel("models/infected/common_male_clown.mdl");
			
			Selection = "male_clown";
			break;
		}
		case "mudman":
		{
			if(!IsModelPrecached("models/infected/common_male_mud_l4d1.mdl"))
				PrecacheModel("models/infected/common_male_mud_l4d1.mdl");
			
			Selection = "male_mud_l4d1";
			break;
		}
		case "roadcrew":
		{
			if(!IsModelPrecached("models/infected/common_male_roadcrew_l4d1.mdl"))
				PrecacheModel("models/infected/common_male_roadcrew_l4d1.mdl");
				
			Selection = "male_roadcrew_l4d1";
			break;
		}
		case "riot":
		{
			if(!IsModelPrecached("models/infected/common_male_riot_l4d1.mdl"))
				PrecacheModel("models/infected/common_male_riot_l4d1.mdl");
			
			Selection = "male_riot_l4d1";
			break;
		}
		case "fallensurvivor":
		{
			if(!IsModelPrecached("models/infected/common_male_fallen_survivor_l4d1.mdl"))
				PrecacheModel("models/infected/common_male_fallen_survivor_l4d1.mdl");
			
			Selection = "male_fallen_survivor_l4d1";
			break;
		}
		case "common":
		{
			Selection = "river";
			break;
		}
	}
}

if(Director.GetGameModeBase() == "versus")
{
	switch(Selection)
	{
		case "witch": case "witch_bride": case "river": case "male_jimmy": case "male_ceda_l4d1": case "male_clown":
		case "male_mud_l4d1": case "male_roadcrew_l4d1": case "male_riot_l4d1": case "male_fallen_survivor_l4d1":
		{
			EntFire("spawn_train_tank_versus", "Kill");
			
			local zspawn = Entities.FindByName(null, "spawn_train_tank_coop");
			if(!zspawn)
				return;
			
			local button = Entities.FindByName(null, "tankdoorin_button");
			if(!button)
				return;
			if(!button.ValidateScriptScope())
				return;
				
			button.GetScriptScope().TTT_OnTimeUp <- function()
			{
				EntFire("spawn_train_tank_coop", "SpawnZombie");
				self.DisconnectOutput("OnTimeUp", "TTT_OnTimeUp");
			}
			button.ConnectOutput("OnTimeUp", "TTT_OnTimeUp");
			
			NetProps.SetPropString(zspawn, "m_szPopulation", Selection);
			break;
		}
		default:
		{
			local zspawn = Entities.FindByName(null, "spawn_train_tank_versus");
			if(!zspawn)
				return;
			if(!zspawn.ValidateScriptScope())
				return;
			
			zspawn.GetScriptScope().InputSpawnZombie <- function()
			{
				local population = NetProps.GetPropString(self, "m_szPopulation");
				if(population == "")
				{
					self.Kill();
					return false;
				}
				else if(population == "spitter")
				{
					ZSpawn({type = 4, pos = self.GetOrigin()});
					self.Kill();
					return false;
				}
				else if (population == "jockey")
				{
					ZSpawn({type = 5, pos = self.GetOrigin()});
					self.Kill();
					return false;
				}
				
				self.Kill();
				return true;
			}
			
			NetProps.SetPropString(zspawn, "m_szPopulation", Selection);
			break;
		}
	}
}
else
{
	local zspawn = Entities.FindByName(null, "spawn_train_tank_coop");
	if(!zspawn)
		return;
	if(!zspawn.ValidateScriptScope())
		return;

	NetProps.SetPropString(zspawn, "m_szPopulation", Selection);

	local scope = zspawn.GetScriptScope();

	scope.TrainTankTransformation <- 
	{
		self = zspawn
		infected = null
		type = 8
		GetSpawnedInfected = function()
		{
			if(type >= 11 && type <= 17)
			{
				local infected = Entities.FindByClassnameNearest("infected", self.GetOrigin(), 250.0);
				if(type == NetProps.GetPropInt(infected, "m_Gender"))
					return infected;
				return null;
			}
			
			return null;
		}
		RegGameEvent = function()
		{
			this.GameEvents <-
			{
				OnGameEvent_player_death = function (params)
				{
					if(this.infected == null || !this.infected.IsValid())
					{
						EntFire("tankdoorout_button", "Unlock");
						
						if("GameEvents" in this)
							delete this.GameEvents;
					}
					else
					{
						local entity = "userid" in params ? GetPlayerFromUserID(params.userid) : EntIndexToHScript(params.entityid);
						if(this.infected == entity)
						{
							EntFire("tankdoorout_button", "Unlock");
							
							if("GameEvents" in this)
								delete this.GameEvents;
						}
					}
				}.bindenv(this)
			}
			
			__CollectEventCallbacks(this.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
		}
	}

	switch(Selection)
	{
		case "smoker":						scope.TrainTankTransformation.type <- 1 ; break;
		case "boomer":						scope.TrainTankTransformation.type <- 2 ; break;
		case "hunter":						scope.TrainTankTransformation.type <- 3 ; break;
		case "spitter":						scope.TrainTankTransformation.type <- 4 ; break;
		case "jockey":						scope.TrainTankTransformation.type <- 5 ; break;
		case "charger":						scope.TrainTankTransformation.type <- 6 ; break;
		case "tank":						scope.TrainTankTransformation.type <- 8 ; break;
		case "witch":						scope.TrainTankTransformation.type <- 7 ; break;
		case "witch_bride":					scope.TrainTankTransformation.type <- 19; break;
		case "river":						scope.TrainTankTransformation.type <- 0 ; break;
		case "male_jimmy":					scope.TrainTankTransformation.type <- 17; break;
		case "male_ceda_l4d1":				scope.TrainTankTransformation.type <- 11; break;
		case "male_clown":					scope.TrainTankTransformation.type <- 16; break;
		case "male_mud_l4d1":				scope.TrainTankTransformation.type <- 12; break;
		case "male_roadcrew_l4d1":			scope.TrainTankTransformation.type <- 13; break;
		case "male_riot_l4d1":				scope.TrainTankTransformation.type <- 15; break;
		case "male_fallen_survivor_l4d1":	scope.TrainTankTransformation.type <- 14; break;
		default:							scope.TrainTankTransformation.type <- -1; break;
	}

	scope.InputSpawnZombie <- function()
	{
		local type = this.TrainTankTransformation.type;
		local pos = self.GetOrigin();
		local ang = self.GetAngles();
		if(type > 0 && type < 7)
		{
			this.TrainTankTransformation.infected = ::HelperLib.SpawnSpecial(type, pos, ang);
			if(!this.TrainTankTransformation.infected)
			{
				EntFire("tankdoorout_button", "Unlock");
			}
			else
			{
				this.TrainTankTransformation.infected.SetOrigin(pos);
				this.TrainTankTransformation.RegGameEvent();
			}
		}
		else if(type == 8)
		{
			this.TrainTankTransformation.infected = ::HelperLib.SpawnTank(pos, ang);
			if(!this.TrainTankTransformation.infected)
			{
				EntFire("tankdoorout_button", "Unlock");
			}
			else
			{
				this.TrainTankTransformation.infected.SetOrigin(pos);
				this.TrainTankTransformation.RegGameEvent();
			}
		}
		else if(type == 7)
		{
			this.TrainTankTransformation.infected = ::HelperLib.SpawnWitch(pos, ang);
			if(!this.TrainTankTransformation.infected)
			{
				EntFire("tankdoorout_button", "Unlock");
			}
			else
			{
				this.TrainTankTransformation.infected.SetOrigin(pos);
				this.TrainTankTransformation.RegGameEvent();
			}
		}
		else if(type == 19)
		{
			this.TrainTankTransformation.infected = ::HelperLib.SpawnWitchBride(pos, ang);
			if(!this.TrainTankTransformation.infected)
			{
				EntFire("tankdoorout_button", "Unlock");
			}
			else
			{
				this.TrainTankTransformation.infected.SetOrigin(pos);
				this.TrainTankTransformation.RegGameEvent();
			}
		}
		else if(type >= 11 && type <= 17)
		{
			DoEntFire("!self", "RunScriptCode", @"
			this.TrainTankTransformation.infected = this.TrainTankTransformation.GetSpawnedInfected();
			if(!this.TrainTankTransformation.infected)
			{
				EntFire(""tankdoorout_button"", ""Unlock"");
			}
			else
			{
				this.TrainTankTransformation.RegGameEvent();
			}
			", 0.01, null, self);
			
			return true;
		}
		else
		{
			EntFire("tankdoorout_button", "Unlock");
		}
		
		return (type == 0);
	}
}