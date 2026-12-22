/*
	Church Guy Transformation by skysky199 (STEAM_1:0:56199937)
*/

if(Director.GetMapName() != "c10m3_ranchhouse")
	return;

if(!("ChurchGuyTransformation" in getroottable()))
	::ChurchGuyTransformation <- false;

::ChurchGuyTransformation = !::ChurchGuyTransformation;
if(::ChurchGuyTransformation == true)
	return;

IncludeScript("HelperLib/HelperLib");

local Settings = 
{
	Smoker = 100
	Boomer = 0
	Hunter = 0
	Spitter = 0
	Jockey = 0
	Charger = 0
	Tank = 0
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

local Table = HelperLib.LoadTable("ChurchGuyTransformation/Settings");
if (Table == null)
{
	local Array = 
	[
		"Smoker = 100"
		"Boomer = 0"
		"Hunter = 0"
		"Spitter = 0"
		"Jockey = 0"
		"Charger = 0"
		"Tank = 0"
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
	
	HelperLib.SaveTable("ChurchGuyTransformation/Settings", {}, Array);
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
			Selection = "defaultrural_l4d1";
			break;
		}
	}
}

local zspawn = Entities.FindByName(null, "spawn_church_zombie");
if(!zspawn)
	return;
if(!zspawn.ValidateScriptScope())
	return;

NetProps.SetPropString(zspawn, "m_szPopulation", Selection);

local scope = zspawn.GetScriptScope();

switch(Selection)
{
	case "smoker":						scope.CGT_type <- 1 ; break;
	case "boomer":						scope.CGT_type <- 2 ; break;
	case "hunter":						scope.CGT_type <- 3 ; break;
	case "spitter":						scope.CGT_type <- 4 ; break;
	case "jockey":						scope.CGT_type <- 5 ; break;
	case "charger":						scope.CGT_type <- 6 ; break;
	case "tank":						scope.CGT_type <- 8 ; break;
	case "witch":						scope.CGT_type <- 7 ; break;
	case "witch_bride":					scope.CGT_type <- 19; break;
	case "defaultrural_l4d1":			scope.CGT_type <- 0 ; break;
	case "male_jimmy":					scope.CGT_type <- 17; break;
	case "male_ceda_l4d1":				scope.CGT_type <- 11; break;
	case "male_clown":					scope.CGT_type <- 16; break;
	case "male_mud_l4d1":				scope.CGT_type <- 12; break;
	case "male_roadcrew_l4d1":			scope.CGT_type <- 13; break;
	case "male_riot_l4d1":				scope.CGT_type <- 15; break;
	case "male_fallen_survivor_l4d1":	scope.CGT_type <- 14; break;
	default:							scope.CGT_type <- -1; break;
}

scope.InputSpawnZombie <- function()
{
	local type = this.CGT_type;
	local pos = self.GetOrigin();
	local ang = self.GetAngles();
	if(type > 0 && type < 7)
	{
		local infected = ::HelperLib.SpawnSpecial(type, pos, ang);
		if(infected)
		{
			infected.SetOrigin(pos);
		}
		return false;
	}
	else if(type == 8)
	{
		local infected = ::HelperLib.SpawnTank(pos, ang);
		if(infected)
		{
			infected.SetOrigin(pos);
		}
		return false;
	}
	else if(type == 7)
	{
		local infected = ::HelperLib.SpawnWitch(pos, ang);
		if(infected)
		{
			infected.SetOrigin(pos);
		}
		return false;
	}
	else if(type == 19)
	{
		local infected = ::HelperLib.SpawnWitchBride(pos, ang);
		if(infected)
		{
			infected.SetOrigin(pos);
		}
		return false;
	}
	
	return (type >= 0);
}