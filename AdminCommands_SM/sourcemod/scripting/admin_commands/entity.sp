/*
 * SourceMod Admin Commands Plugin
 * Provides Spawn Entity functionality
*/

bool PerformSpawnEntity(int client, char[] classname, char[] kvs = "")
{
	if(!client)
		return false;
	
	LogAction(client, -1, "\"%L\" spawned \"%s\"", client, classname);
	
	int ent = CreateEntityByName(classname);
	
	if(ent == -1)
		return false;
	
	float pos[3];
	float ang[3];
	GetLookingPosition(client, pos);
	GetClientAbsAngles(client, ang);
	ang[0] = 0.0;
	ang[2] = 0.0;
	
	if(strlen(kvs) > 0)
	{
		char buffer[20][256];
		int count = ExplodeString(kvs, " ", buffer, 20, 256);
		
		if(count > 1)
		{
			for(int i = 0; (i + 1) < count; i++)
			{
				DispatchKeyValue(ent, buffer[i], buffer[i+1]);
			}
		}
	}
	
	TeleportEntity(ent, pos, ang, NULL_VECTOR);
	DispatchSpawn(ent);
	
	return true;
}

bool PerformSpawnAmmo(int client, char[] modelname)
{
	if(!client)
		return false;
		
	LogAction(client, -1, "\"%L\" spawned \"weapon_ammo_spawn\"", client);
	
	int ent = CreateEntityByName("weapon_ammo_spawn");
	
	if(ent == -1)
		return false;
	
	if(!IsModelPrecached(modelname))
		PrecacheModel(modelname);
	
	float pos[3];
	float ang[3];
	GetLookingPosition(client, pos);
	GetClientAbsAngles(client, ang);
	ang[0] = 0.0;
	ang[2] = 0.0;
	
	DispatchKeyValue(ent, "model", modelname);
	DispatchKeyValue(ent, "count", "5");
	DispatchKeyValue(ent, "solid", "6");
	DispatchKeyValue(ent, "spawnflags", "2");
	TeleportEntity(ent, pos, ang, NULL_VECTOR);
	DispatchSpawn(ent);
	
	return true;
}

bool PerformSpawnHeavyMachineGun(int client)
{
	if(!client)
		return false;
		
	LogAction(client, -1, "\"%L\" spawned \"prop_minigun\"", client);
	
	int ent = CreateEntityByName("prop_minigun");
	
	if(ent == -1)
		return false;
	
	if(!IsModelPrecached("models/w_models/weapons/50cal.mdl"))
		PrecacheModel("models/w_models/weapons/50cal.mdl");
	
	float pos[3];
	float ang[3];
	GetLookingPosition(client, pos);
	GetClientAbsAngles(client, ang);
	ang[0] = 0.0;
	ang[2] = 0.0;
	
	DispatchKeyValue(ent, "model", "models/w_models/weapons/50cal.mdl");
	DispatchKeyValue(ent, "body", "0");
	DispatchKeyValue(ent, "fademindist", "-1");
	DispatchKeyValue(ent, "fadescale", "-1");
	DispatchKeyValue(ent, "MaxAnimTime", "10");
	DispatchKeyValue(ent, "MaxPitch", "50");
	DispatchKeyValue(ent, "MaxYaw", "65");
	DispatchKeyValue(ent, "MinAnimTime", "5");
	DispatchKeyValue(ent, "MinPitch", "-25");
	DispatchKeyValue(ent, "spawnflags", "0");
	DispatchKeyValue(ent, "StartDisabled", "false");
	TeleportEntity(ent, pos, ang, NULL_VECTOR);
	DispatchSpawn(ent);
	
	return true;
}

bool PerformSpawnMinigun(int client)
{
	if(!client)
		return false;
		
	LogAction(client, -1, "\"%L\" spawned \"prop_minigun\"", client);
	
	int ent = CreateEntityByName("prop_minigun_l4d1");
	
	if(ent == -1)
		return false;
	
	if(!IsModelPrecached("models/w_models/weapons/w_minigun.mdl"))
		PrecacheModel("models/w_models/weapons/w_minigun.mdl");
	
	float pos[3];
	float ang[3];
	GetLookingPosition(client, pos);
	GetClientAbsAngles(client, ang);
	ang[0] = 0.0;
	ang[2] = 0.0;
	
	DispatchKeyValue(ent, "model", "models/w_models/weapons/w_minigun.mdl");
	DispatchKeyValue(ent, "body", "0");
	DispatchKeyValue(ent, "fademindist", "-1");
	DispatchKeyValue(ent, "fadescale", "-1");
	DispatchKeyValue(ent, "MaxAnimTime", "10");
	DispatchKeyValue(ent, "MaxPitch", "50");
	DispatchKeyValue(ent, "MaxYaw", "65");
	DispatchKeyValue(ent, "MinAnimTime", "5");
	DispatchKeyValue(ent, "MinPitch", "-25");
	DispatchKeyValue(ent, "spawnflags", "0");
	DispatchKeyValue(ent, "StartDisabled", "false");
	TeleportEntity(ent, pos, ang, NULL_VECTOR);
	DispatchSpawn(ent);
	
	return true;
}

bool PerformSpawnWeapon(int client, char[] classname, int count = 4, int spawnflags = 4)
{
	if(!client)
		return false;
	
	LogAction(client, -1, "\"%L\" spawned \"%s\"", client, classname);
	
	int ent = CreateEntityByName(classname);
	
	if(ent == -1)
		return false;
	
	float pos[3];
	float ang[3];
	GetLookingPosition(client, pos);
	pos[2] += 2.0;
	GetClientAbsAngles(client, ang);
	ang[0] = 0.0;
	ang[2] = 90.0;
	ang[1] += 90.0;
	
	DispatchKeyValueInt(ent, "count", count);
	DispatchKeyValueInt(ent, "spawnflags", spawnflags);
	TeleportEntity(ent, pos, ang, NULL_VECTOR);
	DispatchSpawn(ent);
	
	return true;
}

bool PerformSpawnMelee(int client, char[] name, int count = 4, int spawnflags = 4)
{
	if(!client)
		return false;
	
	LogAction(client, -1, "\"%L\" spawned \"%s\"", client, "weapon_melee_spawn");
	
	if(L4D2_GetMeleeWeaponIndex(name) < 0)
	{
		if(client)
			PrintToChat(client, "[SM] %t", "Invalid weapon name", name);
		else
			PrintToServer("[SM] %t", "Invalid weapon name", name);
		return false;
	}
	
	int ent = CreateEntityByName("weapon_melee_spawn");
	
	if(ent == -1)
		return false;
	
	float pos[3];
	float ang[3];
	GetLookingPosition(client, pos);
	pos[2] += 2.0;
	GetClientAbsAngles(client, ang);
	ang[0] = 0.0;
	ang[2] = 90.0;
	ang[1] += 90.0;
	
	DispatchKeyValue(ent, "melee_weapon", name);
	DispatchKeyValueInt(ent, "count", count);
	DispatchKeyValueInt(ent, "spawnflags", spawnflags);
	TeleportEntity(ent, pos, ang, NULL_VECTOR);
	DispatchSpawn(ent);
	
	return true;
}

bool PerformSpawnProp(int client, char[] classname, char[] model)
{
	if(!client)
		return false;
	
	LogAction(client, -1, "\"%L\" spawned \"%s\"", client, classname);
	
	int ent = CreateEntityByName(classname);
	
	if(ent == -1)
		return false;
	
	if(!IsModelPrecached(model))
		PrecacheModel(model);
	
	float pos[3];
	float ang[3];
	GetLookingPosition(client, pos);
	pos[2] += 10.0;
	GetClientAbsAngles(client, ang);
	ang[0] = 0.0;
	ang[2] = 0.0;
	
	DispatchKeyValue(ent, "model", model);
	TeleportEntity(ent, pos, ang, NULL_VECTOR);
	DispatchSpawn(ent);
	
	return true;
}

bool PerformSpawnBarrel(int client)
{
	if(!client)
		return false;
	
	LogAction(client, -1, "\"%L\" spawned \"%s\"", client, "prop_fuel_barrel");
	
	int ent = CreateEntityByName("prop_fuel_barrel");
	
	if(ent == -1)
		return false;
	
	if(!IsModelPrecached("models/props_industrial/barrel_fuel.mdl"))
		PrecacheModel("models/props_industrial/barrel_fuel.mdl");
	if(!IsModelPrecached("models/props_industrial/barrel_fuel_parta.mdl"))
		PrecacheModel("models/props_industrial/barrel_fuel_parta.mdl");
	if(!IsModelPrecached("models/props_industrial/barrel_fuel_partb.mdl"))
		PrecacheModel("models/props_industrial/barrel_fuel_partb.mdl");
	
	float pos[3];
	float ang[3];
	GetLookingPosition(client, pos);
	pos[2] += 10.0;
	GetClientAbsAngles(client, ang);
	ang[0] = 0.0;
	ang[2] = 0.0;
	
	DispatchKeyValue(ent, "model", "models/props_industrial/barrel_fuel.mdl");
	DispatchKeyValue(ent, "BasePiece", "models/props_industrial/barrel_fuel_partb.mdl");
	DispatchKeyValue(ent, "DetonateParticles", "weapon_pipebomb");
	DispatchKeyValue(ent, "DetonateSound", "BaseGrenade.Explode");
	DispatchKeyValue(ent, "fademindist", "-1");
	DispatchKeyValue(ent, "fadescale", "1");
	DispatchKeyValue(ent, "FlyingParticles", "barrel_fly");
	DispatchKeyValue(ent, "FlyingPiece01", "models/props_industrial/barrel_fuel_parta.mdl");
	TeleportEntity(ent, pos, ang, NULL_VECTOR);
	DispatchSpawn(ent);
	
	return true;
}

bool PerformSpawnResource(int client)
{
	if(!client)
		return false;
	
	LogAction(client, -1, "\"%L\" spawned \"%s\"", client, "resource");
	
	float pos[3];
	float ang[3];
	GetLookingPosition(client, pos);
	pos[2] += 10.0;
	GetClientAbsAngles(client, ang);
	ang[0] = 0.0;
	ang[2] = 0.0;
	
	char buffer[1024];
	char ret[8];
	
	FormatEx(buffer, 1024, "\
	local EntityGroup = g_MapScript.GetEntityGroup(\"PlaceableResource\");\
	if(EntityGroup)\
	{\
		g_MapScript.SpawnSingleAt(EntityGroup, Vector(%f,%f,%f), QAngle(%f, %f, %f));\
		r <- \"1\";<RETURN>r</RETURN>;\
	}\
	else\
	{\
		r <- \"0\";<RETURN>r</RETURN>;\
	}\
	", pos[0], pos[1], pos[2], ang[0], ang[1], ang[2]);
	
	L4D2_GetVScriptOutput(buffer, ret, sizeof(ret));
	
	if(StringToInt(ret) == 0)
		return false;
	
	return true;
}

int _AlarmCarIndex = 0;

bool PerformSpawnAlarmCar(int client)
{
	if(!client)
		return false;
		
	LogAction(client, -1, "\"%L\" spawned \"Alarm Car\"", client);
	
	float pos[3];
	float ang[3];
	GetLookingPosition(client, pos);
	pos[2] += 10.0;
	GetClientAbsAngles(client, ang);
	ang[0] = 0.0;
	ang[2] = 0.0;
	
	PrecacheSound("Car.Alarm");
	PrecacheSound("Car.Alarm.Chirp2");
	
	if (!IsModelPrecached("models/props_vehicles/cara_95sedan.mdl")) 
		PrecacheModel("models/props_vehicles/cara_95sedan.mdl");
	if (!IsModelPrecached("models/props_vehicles/cara_95sedan_glass_alarm.mdl")) 
		PrecacheModel("models/props_vehicles/cara_95sedan_glass_alarm.mdl");
	if (!IsModelPrecached("models/props_vehicles/cara_95sedan_glass.mdl")) 
		PrecacheModel("models/props_vehicles/cara_95sedan_glass.mdl");
	if (!IsModelPrecached("sprites/glow.vmt")) 
		PrecacheModel("sprites/glow.vmt");
	if (!IsModelPrecached("sprites/light_glow03.vmt"))
		PrecacheModel("sprites/light_glow03.vmt");
	if (!IsModelPrecached("sprites/glow_test02.vmt"))
		PrecacheModel("sprites/glow_test02.vmt");
	
	char name[32];
	FormatEx(name, 32, "_%d_AlarmCar_", _AlarmCarIndex);
	_AlarmCarIndex++;
	char prop_car_alarm_name[64];
	char prop_car_glass_name[64];
	char prop_car_glass_alarm_name[64];
	char logic_relay_off_name[64];
	char logic_relay_on_name[64];
	char alarm_sound_name[64];
	char chirp_sound_name[64];
	char logic_timer_name[64];
	char headlight_name[64];
	char light_name[64];
	char info_remarkable_name[64];
	
	FormatEx(prop_car_alarm_name, 64, "%sprop_car_alarm", name);
	FormatEx(prop_car_glass_name, 64, "%sprop_car_glass", name);
	FormatEx(prop_car_glass_alarm_name, 64, "%sprop_car_glass_alarm", name);
	FormatEx(logic_relay_off_name, 64, "%slogic_relay_off", name);
	FormatEx(logic_relay_on_name, 64, "%slogic_relay_on", name);
	FormatEx(alarm_sound_name, 64, "%salarm_sound", name);
	FormatEx(chirp_sound_name, 64, "%schirp_sound", name);
	FormatEx(logic_timer_name, 64, "%slogic_timer", name);
	FormatEx(headlight_name, 64, "%sheadlight", name);
	FormatEx(light_name, 64, "%slight", name);
	FormatEx(info_remarkable_name, 64, "%sinfo_remarkable", name);
	
	int prop_car_alarm = CreateEntityByName("prop_car_alarm");
	if(prop_car_alarm == -1)
	{
		return false;
	}
	
	DispatchKeyValue(prop_car_alarm, "targetname", prop_car_alarm_name);
	DispatchKeyValueVector(prop_car_alarm, "origin", pos);
	DispatchKeyValueVector(prop_car_alarm, "angles", ang);
	DispatchKeyValue(prop_car_alarm, "rendercolor", "138 37 9");
	DispatchKeyValue(prop_car_alarm, "model", "models/props_vehicles/cara_95sedan.mdl");
	DispatchKeyValue(prop_car_alarm, "renderamt", "255");	
	DispatchKeyValue(prop_car_alarm, "spawnflags", "256");
	DispatchKeyValue(prop_car_alarm, "fadescale", "1");
	DispatchKeyValue(prop_car_alarm, "fademindist", "-1"); 
	DispatchKeyValue(prop_car_alarm, "inertiaScale", "1.0"); 
	DispatchKeyValue(prop_car_alarm, "physdamagescale", "0.1"); 
	DispatchKeyValue(prop_car_alarm, "BreakableType", "0");
	DispatchKeyValue(prop_car_alarm, "forcetoenablemotion", "0");
	DispatchKeyValue(prop_car_alarm, "massScale", "0");
	DispatchKeyValue(prop_car_alarm, "PerformanceMode", "0");
	DispatchKeyValue(prop_car_alarm, "nodamageforces", "0");
	DispatchKeyValue(prop_car_alarm, "skin", "0");
	DispatchKeyValue(prop_car_alarm, "shadowcastdist", "0");
	DispatchKeyValue(prop_car_alarm, "rendermode", "0");
	DispatchKeyValue(prop_car_alarm, "renderfx", "0");
	DispatchKeyValue(prop_car_alarm, "pressuredelay", "0");
	DispatchKeyValue(prop_car_alarm, "minhealthdmg", "0");
	DispatchKeyValue(prop_car_alarm, "mindxlevel", "0");
	DispatchKeyValue(prop_car_alarm, "maxdxlevel", "0");
	DispatchKeyValue(prop_car_alarm, "fademaxdist", "0");
	DispatchKeyValue(prop_car_alarm, "ExplodeRadius", "0");
	DispatchKeyValue(prop_car_alarm, "ExplodeDamage", "0");
	DispatchKeyValue(prop_car_alarm, "disableshadows", "0");
	DispatchKeyValue(prop_car_alarm, "disablereceiveshadows", "0");
	DispatchKeyValue(prop_car_alarm, "Damagetype", "0");
	DispatchKeyValue(prop_car_alarm, "damagetoenablemotion", "0");
	DispatchKeyValue(prop_car_alarm, "body", "0");
	
	int prop_car_glass = CreateEntityByName("prop_car_glass");
	if(prop_car_glass == -1)
	{
		RemoveEntity(prop_car_alarm);
		return false;
	}
	
	DispatchKeyValue(prop_car_glass, "targetname", prop_car_glass_name);
	DispatchKeyValueVector(prop_car_glass, "origin", pos);
	DispatchKeyValueVector(prop_car_glass, "angles", ang);
	DispatchKeyValue(prop_car_glass, "model", "models/props_vehicles/cara_95sedan_glass.mdl");
	DispatchKeyValue(prop_car_glass, "spawnflags", "0");
	DispatchKeyValue(prop_car_glass, "solid", "6");
	DispatchKeyValue(prop_car_glass, "MinAnimTime", "5");
	DispatchKeyValue(prop_car_glass, "MaxAnimTime", "10");
	DispatchKeyValue(prop_car_glass, "fadescale", "1");
	DispatchKeyValue(prop_car_glass, "fademindist", "-1");
	
	int prop_car_glass_alarm = CreateEntityByName("prop_car_glass");
	if(prop_car_glass_alarm == -1)
	{
		RemoveEntity(prop_car_alarm);
		RemoveEntity(prop_car_glass);
		return false;
	}
	
	DispatchKeyValue(prop_car_glass_alarm, "targetname", prop_car_glass_alarm_name);
	DispatchKeyValueVector(prop_car_glass_alarm, "origin", pos);
	DispatchKeyValueVector(prop_car_glass_alarm, "angles", ang);
	DispatchKeyValue(prop_car_glass_alarm, "model", "models/props_vehicles/cara_95sedan_glass_alarm.mdl");
	DispatchKeyValue(prop_car_glass_alarm, "spawnflags", "0");
	DispatchKeyValue(prop_car_glass_alarm, "solid", "6");
	DispatchKeyValue(prop_car_glass_alarm, "MinAnimTime", "5");
	DispatchKeyValue(prop_car_glass_alarm, "MaxAnimTime", "10");
	DispatchKeyValue(prop_car_glass_alarm, "fadescale", "1");
	DispatchKeyValue(prop_car_glass_alarm, "fademindist", "-1");
	
	int logic_relay_off = CreateEntityByName("logic_relay");
	if(logic_relay_off == -1)
	{
		RemoveEntity(prop_car_alarm);
		RemoveEntity(prop_car_glass);
		RemoveEntity(prop_car_glass_alarm);
		return false;
	}
	
	DispatchKeyValue(logic_relay_off, "targetname", logic_relay_off_name);
	DispatchKeyValue(logic_relay_off, "spawnflags", "0");
	DispatchKeyValue(logic_relay_off, "StartDisabled", "0");
	
	int logic_relay_on = CreateEntityByName("logic_relay");
	if(logic_relay_on == -1)
	{
		RemoveEntity(prop_car_alarm);
		RemoveEntity(prop_car_glass);
		RemoveEntity(prop_car_glass_alarm);
		RemoveEntity(logic_relay_off);
		return false;
	}
	
	DispatchKeyValue(logic_relay_on, "targetname", logic_relay_on_name);
	DispatchKeyValue(logic_relay_on, "spawnflags", "0");
	DispatchKeyValue(logic_relay_on, "StartDisabled", "0");
	
	int alarm_sound = CreateEntityByName("ambient_generic");
	if(alarm_sound == -1)
	{
		RemoveEntity(prop_car_alarm);
		RemoveEntity(prop_car_glass);
		RemoveEntity(prop_car_glass_alarm);
		RemoveEntity(logic_relay_off);
		RemoveEntity(logic_relay_on);
		return false;
	}
	
	DispatchKeyValue(alarm_sound, "targetname", alarm_sound_name);
	DispatchKeyValue(alarm_sound, "SourceEntityName", prop_car_alarm_name);
	DispatchKeyValue(alarm_sound, "message", "Car.Alarm");
	DispatchKeyValue(alarm_sound, "radius", "4000");
	DispatchKeyValue(alarm_sound, "pitchstart", "100");
	DispatchKeyValue(alarm_sound, "pitch", "100");
	DispatchKeyValue(alarm_sound, "health", "10");
	DispatchKeyValue(alarm_sound, "spawnflags", "16");
	DispatchKeyValue(alarm_sound, "volstart", "0");
	DispatchKeyValue(alarm_sound, "spinup", "0");
	DispatchKeyValue(alarm_sound, "spindown", "0");
	DispatchKeyValue(alarm_sound, "preset", "0");
	DispatchKeyValue(alarm_sound, "lfotype", "0");
	DispatchKeyValue(alarm_sound, "lforate", "0");
	DispatchKeyValue(alarm_sound, "lfomodvol", "0");
	DispatchKeyValue(alarm_sound, "lfomodpitch", "0");
	DispatchKeyValue(alarm_sound, "fadeoutsecs", "0");
	DispatchKeyValue(alarm_sound, "fadeinsecs", "0");
	DispatchKeyValue(alarm_sound, "cspinup", "0");
	
	int chirp_sound = CreateEntityByName("ambient_generic");
	if(chirp_sound == -1)
	{
		RemoveEntity(prop_car_alarm);
		RemoveEntity(prop_car_glass);
		RemoveEntity(prop_car_glass_alarm);
		RemoveEntity(logic_relay_off);
		RemoveEntity(logic_relay_on);
		RemoveEntity(alarm_sound);
		return false;
	}
	
	DispatchKeyValue(chirp_sound, "targetname", chirp_sound_name);
	DispatchKeyValue(chirp_sound, "SourceEntityName", prop_car_alarm_name);
	DispatchKeyValue(chirp_sound, "message", "Car.Alarm.Chirp2");
	DispatchKeyValue(chirp_sound, "radius", "4000");
	DispatchKeyValue(chirp_sound, "pitchstart", "100");
	DispatchKeyValue(chirp_sound, "pitch", "100");
	DispatchKeyValue(chirp_sound, "health", "10");
	DispatchKeyValue(chirp_sound, "spawnflags", "48");
	DispatchKeyValue(chirp_sound, "volstart", "0");
	DispatchKeyValue(chirp_sound, "spinup", "0");
	DispatchKeyValue(chirp_sound, "spindown", "0");
	DispatchKeyValue(chirp_sound, "preset", "0");
	DispatchKeyValue(chirp_sound, "lfotype", "0");
	DispatchKeyValue(chirp_sound, "lforate", "0");
	DispatchKeyValue(chirp_sound, "lfomodvol", "0");
	DispatchKeyValue(chirp_sound, "lfomodpitch", "0");
	DispatchKeyValue(chirp_sound, "fadeoutsecs", "0");
	DispatchKeyValue(chirp_sound, "fadeinsecs", "0");
	DispatchKeyValue(chirp_sound, "cspinup", "0");
	
	int logic_timer = CreateEntityByName("logic_timer");
	if(logic_timer == -1)
	{
		RemoveEntity(prop_car_alarm);
		RemoveEntity(prop_car_glass);
		RemoveEntity(prop_car_glass_alarm);
		RemoveEntity(logic_relay_off);
		RemoveEntity(logic_relay_on);
		RemoveEntity(alarm_sound);
		RemoveEntity(chirp_sound);
		return false;
	}
	
	DispatchKeyValue(logic_timer, "targetname", logic_timer_name);
	DispatchKeyValue(logic_timer, "UseRandomTime", "0");
	DispatchKeyValue(logic_timer, "StartDisabled", "1");
	DispatchKeyValue(logic_timer, "spawnflags", "0");
	DispatchKeyValue(logic_timer, "RefireTime", "0.75");
	
	int headlight1 = CreateEntityByName("beam_spotlight");
	if(headlight1 == -1)
	{
		RemoveEntity(prop_car_alarm);
		RemoveEntity(prop_car_glass);
		RemoveEntity(prop_car_glass_alarm);
		RemoveEntity(logic_relay_off);
		RemoveEntity(logic_relay_on);
		RemoveEntity(alarm_sound);
		RemoveEntity(chirp_sound);
		RemoveEntity(logic_timer);
		return false;
	}
	
	DispatchKeyValue(headlight1, "targetname", headlight_name);
	DispatchKeyValueVector(headlight1, "origin", pos);
	DispatchKeyValueVector(headlight1, "angles", ang);
	DispatchKeyValue(headlight1, "fademindist", "-1");
	DispatchKeyValue(headlight1, "fadescale", "1");
	DispatchKeyValue(headlight1, "HDRColorScale", "0.5");
	DispatchKeyValue(headlight1, "maxspeed", "100");
	DispatchKeyValue(headlight1, "parentname", prop_car_alarm_name);
	DispatchKeyValue(headlight1, "renderamt", "150");
	DispatchKeyValue(headlight1, "rendercolor", "252 243 226");
	DispatchKeyValue(headlight1, "rendermode", "5");
	DispatchKeyValue(headlight1, "spawnflags", "2");
	DispatchKeyValue(headlight1, "spotlightlength", "256");
	DispatchKeyValue(headlight1, "spotlightwidth", "32");
	
	int headlight2 = CreateEntityByName("beam_spotlight");
	if(headlight2 == -1)
	{
		RemoveEntity(prop_car_alarm);
		RemoveEntity(prop_car_glass);
		RemoveEntity(prop_car_glass_alarm);
		RemoveEntity(logic_relay_off);
		RemoveEntity(logic_relay_on);
		RemoveEntity(alarm_sound);
		RemoveEntity(chirp_sound);
		RemoveEntity(logic_timer);
		RemoveEntity(headlight1);
		return false;
	}
	
	DispatchKeyValue(headlight2, "targetname", headlight_name);
	DispatchKeyValueVector(headlight2, "origin", pos);
	DispatchKeyValueVector(headlight2, "angles", ang);
	DispatchKeyValue(headlight2, "fademindist", "-1");
	DispatchKeyValue(headlight2, "fadescale", "1");
	DispatchKeyValue(headlight2, "HDRColorScale", "0.5");
	DispatchKeyValue(headlight2, "maxspeed", "100");
	DispatchKeyValue(headlight2, "parentname", prop_car_alarm_name);
	DispatchKeyValue(headlight2, "renderamt", "150");
	DispatchKeyValue(headlight2, "rendercolor", "252 243 226");
	DispatchKeyValue(headlight2, "rendermode", "5");
	DispatchKeyValue(headlight2, "spawnflags", "2");
	DispatchKeyValue(headlight2, "spotlightlength", "256");
	DispatchKeyValue(headlight2, "spotlightwidth", "32");
	
	int light1 = CreateEntityByName("env_sprite");
	if(light1 == -1)
	{
		RemoveEntity(prop_car_alarm);
		RemoveEntity(prop_car_glass);
		RemoveEntity(prop_car_glass_alarm);
		RemoveEntity(logic_relay_off);
		RemoveEntity(logic_relay_on);
		RemoveEntity(alarm_sound);
		RemoveEntity(chirp_sound);
		RemoveEntity(logic_timer);
		RemoveEntity(headlight1);
		RemoveEntity(headlight2);
		return false;
	}
	
	DispatchKeyValue(light1, "targetname", light_name);
	DispatchKeyValueVector(light1, "origin", pos);
	DispatchKeyValueVector(light1, "angles", ang);
	DispatchKeyValue(light1, "parentname", prop_car_alarm_name);
	DispatchKeyValue(light1, "spawnflags", "0");
	DispatchKeyValue(light1, "scale", "0.5");
	DispatchKeyValue(light1, "rendermode", "9");
	DispatchKeyValue(light1, "renderfx", "0");
	DispatchKeyValue(light1, "rendercolor", "224 162 44");
	DispatchKeyValue(light1, "renderamt", "255");
	DispatchKeyValue(light1, "model", "sprites/glow.vmt");
	DispatchKeyValue(light1, "HDRColorScale", "0.7");
	DispatchKeyValue(light1, "GlowProxySize", "5");
	DispatchKeyValue(light1, "framerate", "10.0");
	DispatchKeyValue(light1, "fadescale", "1");
	DispatchKeyValue(light1, "fademindist", "-1");
	DispatchKeyValue(light1, "disablereceiveshadows", "0");
	
	int light2 = CreateEntityByName("env_sprite");
	if(light2 == -1)
	{
		RemoveEntity(prop_car_alarm);
		RemoveEntity(prop_car_glass);
		RemoveEntity(prop_car_glass_alarm);
		RemoveEntity(logic_relay_off);
		RemoveEntity(logic_relay_on);
		RemoveEntity(alarm_sound);
		RemoveEntity(chirp_sound);
		RemoveEntity(logic_timer);
		RemoveEntity(headlight1);
		RemoveEntity(headlight2);
		RemoveEntity(light1);
		return false;
	}
	
	DispatchKeyValue(light2, "targetname", light_name);
	DispatchKeyValueVector(light2, "origin", pos);
	DispatchKeyValueVector(light2, "angles", ang);
	DispatchKeyValue(light2, "parentname", prop_car_alarm_name);
	DispatchKeyValue(light2, "spawnflags", "0");
	DispatchKeyValue(light2, "scale", "0.5");
	DispatchKeyValue(light2, "rendermode", "9");
	DispatchKeyValue(light2, "renderfx", "0");
	DispatchKeyValue(light2, "rendercolor", "224 162 44");
	DispatchKeyValue(light2, "renderamt", "255");
	DispatchKeyValue(light2, "model", "sprites/glow.vmt");
	DispatchKeyValue(light2, "HDRColorScale", "0.7");
	DispatchKeyValue(light2, "GlowProxySize", "5");
	DispatchKeyValue(light2, "framerate", "10.0");
	DispatchKeyValue(light2, "fadescale", "1");
	DispatchKeyValue(light2, "fademindist", "-1");
	DispatchKeyValue(light2, "disablereceiveshadows", "0");
	
	int light3 = CreateEntityByName("env_sprite");
	if(light3 == -1)
	{
		RemoveEntity(prop_car_alarm);
		RemoveEntity(prop_car_glass);
		RemoveEntity(prop_car_glass_alarm);
		RemoveEntity(logic_relay_off);
		RemoveEntity(logic_relay_on);
		RemoveEntity(alarm_sound);
		RemoveEntity(chirp_sound);
		RemoveEntity(logic_timer);
		RemoveEntity(headlight1);
		RemoveEntity(headlight2);
		RemoveEntity(light1);
		RemoveEntity(light2);
		return false;
	}
	
	DispatchKeyValue(light3, "targetname", light_name);
	DispatchKeyValueVector(light3, "origin", pos);
	DispatchKeyValueVector(light3, "angles", ang);
	DispatchKeyValue(light3, "parentname", prop_car_alarm_name);
	DispatchKeyValue(light3, "spawnflags", "0");
	DispatchKeyValue(light3, "scale", "0.5");
	DispatchKeyValue(light3, "rendermode", "9");
	DispatchKeyValue(light3, "renderfx", "0");
	DispatchKeyValue(light3, "rendercolor", "255 13 19");
	DispatchKeyValue(light3, "renderamt", "255");
	DispatchKeyValue(light3, "model", "sprites/glow.vmt");
	DispatchKeyValue(light3, "HDRColorScale", "0.7");
	DispatchKeyValue(light3, "GlowProxySize", "5");
	DispatchKeyValue(light3, "framerate", "10.0");
	DispatchKeyValue(light3, "fadescale", "1");
	DispatchKeyValue(light3, "fademindist", "-1");
	DispatchKeyValue(light3, "disablereceiveshadows", "0");
	
	int light4 = CreateEntityByName("env_sprite");
	if(light4 == -1)
	{
		RemoveEntity(prop_car_alarm);
		RemoveEntity(prop_car_glass);
		RemoveEntity(prop_car_glass_alarm);
		RemoveEntity(logic_relay_off);
		RemoveEntity(logic_relay_on);
		RemoveEntity(alarm_sound);
		RemoveEntity(chirp_sound);
		RemoveEntity(logic_timer);
		RemoveEntity(headlight1);
		RemoveEntity(headlight2);
		RemoveEntity(light1);
		RemoveEntity(light2);
		RemoveEntity(light3);
		return false;
	}
	
	DispatchKeyValue(light4, "targetname", light_name);
	DispatchKeyValueVector(light4, "origin", pos);
	DispatchKeyValueVector(light4, "angles", ang);
	DispatchKeyValue(light4, "parentname", prop_car_alarm_name);
	DispatchKeyValue(light4, "spawnflags", "0");
	DispatchKeyValue(light4, "scale", "0.5");
	DispatchKeyValue(light4, "rendermode", "9");
	DispatchKeyValue(light4, "renderfx", "0");
	DispatchKeyValue(light4, "rendercolor", "255 13 19");
	DispatchKeyValue(light4, "renderamt", "255");
	DispatchKeyValue(light4, "model", "sprites/glow.vmt");
	DispatchKeyValue(light4, "HDRColorScale", "0.7");
	DispatchKeyValue(light4, "GlowProxySize", "5");
	DispatchKeyValue(light4, "framerate", "10.0");
	DispatchKeyValue(light4, "fadescale", "1");
	DispatchKeyValue(light4, "fademindist", "-1");
	DispatchKeyValue(light4, "disablereceiveshadows", "0");
	
	int info_remarkable = CreateEntityByName("info_remarkable");
	if(info_remarkable == -1)
	{
		RemoveEntity(prop_car_alarm);
		RemoveEntity(prop_car_glass);
		RemoveEntity(prop_car_glass_alarm);
		RemoveEntity(logic_relay_off);
		RemoveEntity(logic_relay_on);
		RemoveEntity(alarm_sound);
		RemoveEntity(chirp_sound);
		RemoveEntity(logic_timer);
		RemoveEntity(headlight1);
		RemoveEntity(headlight2);
		RemoveEntity(light1);
		RemoveEntity(light2);
		RemoveEntity(light3);
		RemoveEntity(light4);
		return false;
	}
	
	DispatchKeyValue(info_remarkable, "targetname", info_remarkable_name);
	DispatchKeyValueVector(info_remarkable, "origin", pos);
	DispatchKeyValueVector(info_remarkable, "angles", ang);
	DispatchKeyValue(info_remarkable, "contextsubject", "remark_caralarm");
	
	DispatchSpawn(prop_car_alarm);
	ActivateEntity(prop_car_alarm);
	
	DispatchSpawn(prop_car_glass);
	ActivateEntity(prop_car_glass);
	
	DispatchSpawn(prop_car_glass_alarm);
	ActivateEntity(prop_car_glass_alarm);
	
	DispatchSpawn(logic_relay_off);
	ActivateEntity(logic_relay_off);
	
	DispatchSpawn(logic_relay_on);
	ActivateEntity(logic_relay_on);
	
	DispatchSpawn(alarm_sound);
	ActivateEntity(alarm_sound);
	
	DispatchSpawn(chirp_sound);
	ActivateEntity(chirp_sound);
	
	DispatchSpawn(logic_timer);
	ActivateEntity(logic_timer);
	
	DispatchSpawn(headlight1);
	ActivateEntity(headlight1);
	
	DispatchSpawn(headlight2);
	ActivateEntity(headlight2);
	
	DispatchSpawn(light1);
	ActivateEntity(light1);
	
	DispatchSpawn(light2);
	ActivateEntity(light2);
	
	DispatchSpawn(light3);
	ActivateEntity(light3);
	
	DispatchSpawn(light4);
	ActivateEntity(light4);
	
	DispatchSpawn(info_remarkable);
	ActivateEntity(info_remarkable);
	
	SetVariantString("!activator");
	AcceptEntityInput(prop_car_glass, "SetParent", prop_car_alarm, prop_car_glass, 0);
	
	SetVariantString("!activator");
	AcceptEntityInput(prop_car_glass_alarm, "SetParent", prop_car_alarm, prop_car_glass_alarm, 0);
	
	SetVariantString("!activator");
	AcceptEntityInput(alarm_sound, "SetParent", prop_car_alarm, alarm_sound, 0);
	
	SetVariantString("!activator");
	AcceptEntityInput(chirp_sound, "SetParent", prop_car_alarm, chirp_sound, 0);
	
	SetVariantString("!activator");
	AcceptEntityInput(headlight1, "SetParent", prop_car_alarm, headlight1, 0);
	
	SetVariantString("!activator");
	AcceptEntityInput(headlight2, "SetParent", prop_car_alarm, headlight2, 0);
	
	SetVariantString("!activator");
	AcceptEntityInput(light1, "SetParent", prop_car_alarm, light1, 0);
	
	SetVariantString("!activator");
	AcceptEntityInput(light2, "SetParent", prop_car_alarm, light2, 0);
	
	SetVariantString("!activator");
	AcceptEntityInput(light3, "SetParent", prop_car_alarm, light3, 0);
	
	SetVariantString("!activator");
	AcceptEntityInput(light4, "SetParent", prop_car_alarm, light4, 0);
	
	SetVariantString("!activator");
	AcceptEntityInput(info_remarkable, "SetParent", prop_car_alarm, info_remarkable, 0);
	
	SetVariantString("self.SetLocalOrigin(Vector(101.0, 34.0, 29.0))");
	AcceptEntityInput(headlight1, "RunScriptCode", -1, headlight1, 0);

	SetVariantString("self.SetLocalOrigin(Vector(101.0, -34.0, 29.0))");
	AcceptEntityInput(headlight2, "RunScriptCode", -1, headlight2, 0);

	SetVariantString("self.SetLocalOrigin(Vector(101.0, 34.0, 29.0))");
	AcceptEntityInput(light1, "RunScriptCode", -1, light1, 0);

	SetVariantString("self.SetLocalOrigin(Vector(101.0, -34.0, 29.0))");
	AcceptEntityInput(light2, "RunScriptCode", -1, light2, 0);

	SetVariantString("self.SetLocalOrigin(Vector(-103.0, 27.0, 31.0))");
	AcceptEntityInput(light3, "RunScriptCode", -1, light3, 0);

	SetVariantString("self.SetLocalOrigin(Vector(-103.0, -27.0, 31.0))");
	AcceptEntityInput(light4, "RunScriptCode", -1, light4, 0);
	
	char buffer[128];
	
	FormatEx(buffer, 128, "OnTrigger %s:Disable::0.0:-1", prop_car_alarm_name);
	SetVariantString(buffer);
	AcceptEntityInput(logic_relay_off, "AddOutput", -1, logic_relay_off, 0);

	FormatEx(buffer, 128, "OnTrigger %s:Enable::0.0:-1", logic_relay_on_name);
	SetVariantString(buffer);
	AcceptEntityInput(logic_relay_off, "AddOutput", -1, logic_relay_off, 0);

	FormatEx(buffer, 128, "OnTrigger %s:Disable::0.0:-1", logic_relay_off_name);
	SetVariantString(buffer);
	AcceptEntityInput(logic_relay_off, "AddOutput", -1, logic_relay_off, 0);

	FormatEx(buffer, 128, "OnTrigger %s:Kill::0.0:-1", info_remarkable_name);
	SetVariantString(buffer);
	AcceptEntityInput(logic_relay_off, "AddOutput", -1, logic_relay_off, 0);

	FormatEx(buffer, 128, "OnTrigger %s:Enable::0.0:-1", prop_car_glass_name);
	SetVariantString(buffer);
	AcceptEntityInput(logic_relay_off, "AddOutput", -1, logic_relay_off, 0);

	FormatEx(buffer, 128, "OnTrigger %s:Disable::0.0:-1", prop_car_glass_alarm_name);
	SetVariantString(buffer);
	AcceptEntityInput(logic_relay_off, "AddOutput", -1, logic_relay_off, 0);

	FormatEx(buffer, 128, "OnTrigger %s:HideSprite::0.0:-1", light_name);
	SetVariantString(buffer);
	AcceptEntityInput(logic_relay_off, "AddOutput", -1, logic_relay_off, 0);

	FormatEx(buffer, 128, "OnTrigger %s:LightOff::0.0:-1", headlight_name);
	SetVariantString(buffer);
	AcceptEntityInput(logic_relay_off, "AddOutput", -1, logic_relay_off, 0);
	
	FormatEx(buffer, 128, "OnTrigger %s:Enable::0.0:-1", prop_car_alarm_name);
	SetVariantString(buffer);
	AcceptEntityInput(logic_relay_on, "AddOutput", -1, logic_relay_on, 0);

	FormatEx(buffer, 128, "OnTrigger %s:Disable::0.02:-1", logic_relay_on_name);
	SetVariantString(buffer);
	AcceptEntityInput(logic_relay_on, "AddOutput", -1, logic_relay_on, 0);

	FormatEx(buffer, 128, "OnTrigger %s:Enable::0.02:-1", logic_relay_off_name);
	SetVariantString(buffer);
	AcceptEntityInput(logic_relay_on, "AddOutput", -1, logic_relay_on, 0);

	FormatEx(buffer, 128, "OnTrigger %s:Disable::0.0:-1", prop_car_glass_name);
	SetVariantString(buffer);
	AcceptEntityInput(logic_relay_on, "AddOutput", -1, logic_relay_on, 0);

	FormatEx(buffer, 128, "OnTrigger %s:Enable::0.0:-1", prop_car_glass_alarm_name);
	SetVariantString(buffer);
	AcceptEntityInput(logic_relay_on, "AddOutput", -1, logic_relay_on, 0);
	
	FormatEx(buffer, 128, "OnTimer %s:ShowSprite::0.0:-1", light_name);
	SetVariantString(buffer);
	AcceptEntityInput(logic_timer, "AddOutput", -1, logic_timer, 0);

	FormatEx(buffer, 128, "OnTimer %s:HideSprite::0.5:-1", light_name);
	SetVariantString(buffer);
	AcceptEntityInput(logic_timer, "AddOutput", -1, logic_timer, 0);

	FormatEx(buffer, 128, "OnTimer %s:LightOn::0.0:-1", headlight_name);
	SetVariantString(buffer);
	AcceptEntityInput(logic_timer, "AddOutput", -1, logic_timer, 0);

	FormatEx(buffer, 128, "OnTimer %s:LightOff::0.5:-1", headlight_name);
	SetVariantString(buffer);
	AcceptEntityInput(logic_timer, "AddOutput", -1, logic_timer, 0);

	FormatEx(buffer, 128, "OnCarAlarmStart %s:Enable::0.0:-1", logic_timer_name);
	SetVariantString(buffer);
	AcceptEntityInput(prop_car_alarm, "AddOutput", -1, prop_car_alarm, 0);

	FormatEx(buffer, 128, "OnCarAlarmStart %s:PlaySound::0.0:-1", alarm_sound_name);
	SetVariantString(buffer);
	AcceptEntityInput(prop_car_alarm, "AddOutput", -1, prop_car_alarm, 0);

	FormatEx(buffer, 128, "OnCarAlarmStart %s:Enable::0.0:-1", prop_car_glass_name);
	SetVariantString(buffer);
	AcceptEntityInput(prop_car_alarm, "AddOutput", -1, prop_car_alarm, 0);

	FormatEx(buffer, 128, "OnCarAlarmStart %s:Disable::0.0:-1", prop_car_glass_alarm_name);
	SetVariantString(buffer);
	AcceptEntityInput(prop_car_alarm, "AddOutput", -1, prop_car_alarm, 0);

	FormatEx(buffer, 128, "OnCarAlarmEnd %s:Disable::0.2:-1", logic_timer_name);
	SetVariantString(buffer);
	AcceptEntityInput(prop_car_alarm, "AddOutput", -1, prop_car_alarm, 0);

	FormatEx(buffer, 128, "OnCarAlarmEnd %s:StopSound::0.0:-1", alarm_sound_name);
	SetVariantString(buffer);
	AcceptEntityInput(prop_car_alarm, "AddOutput", -1, prop_car_alarm, 0);

	FormatEx(buffer, 128, "OnCarAlarmEnd %s:Trigger::0.0:-1", logic_relay_off_name);
	SetVariantString(buffer);
	AcceptEntityInput(prop_car_alarm, "AddOutput", -1, prop_car_alarm, 0);

	FormatEx(buffer, 128, "OnCarAlarmEnd %s:HideSprite::0.0:-1", light_name);
	SetVariantString(buffer);
	AcceptEntityInput(prop_car_alarm, "AddOutput", -1, prop_car_alarm, 0);

	FormatEx(buffer, 128, "OnCarAlarmEnd %s:LightOff::0.0:-1", headlight_name);
	SetVariantString(buffer);
	AcceptEntityInput(prop_car_alarm, "AddOutput", -1, prop_car_alarm, 0);

	FormatEx(buffer, 128, "OnCarAlarmEnd %s:Kill::0.0:-1", info_remarkable);
	SetVariantString(buffer);
	AcceptEntityInput(prop_car_alarm, "AddOutput", -1, prop_car_alarm, 0);

	FormatEx(buffer, 128, "OnCarAlarmChirpStart %s:PlaySound::0.2:-1", chirp_sound_name);
	SetVariantString(buffer);
	AcceptEntityInput(prop_car_alarm, "AddOutput", -1, prop_car_alarm, 0);

	FormatEx(buffer, 128, "OnCarAlarmChirpStart %s:ShowSprite::0.2:-1", light_name);
	SetVariantString(buffer);
	AcceptEntityInput(prop_car_alarm, "AddOutput", -1, prop_car_alarm, 0);

	FormatEx(buffer, 128, "OnCarAlarmChirpEnd %s:HideSprite::0.7:-1", light_name);
	SetVariantString(buffer);
	AcceptEntityInput(prop_car_alarm, "AddOutput", -1, prop_car_alarm, 0);
	
	return true;
}

void DisplayEntityMenu(int client)
{
	Menu menu = new Menu(MenuHandler_Entity, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Spawn Entity", client);
	menu.SetTitle(title);
	menu.ExitBackButton = CheckCommandAccess(client, "sm_admin", ADMFLAG_GENERIC, false);
	
	menu.AddItem(CHOICE1, "Choice laser box");
	menu.AddItem(CHOICE2, "Choice incendiary ammo box");
	menu.AddItem(CHOICE3, "Choice explosive ammo box");
	menu.AddItem(CHOICE4, "Choice ammo pile");
	menu.AddItem(CHOICE5, "Choice heavy machine gun");
	menu.AddItem(CHOICE6, "Choice minigun");
	menu.AddItem(CHOICE7, "Choice weapon primary");
	menu.AddItem(CHOICE8, "Choice weapon secondary");
	menu.AddItem(CHOICE9, "Choice weapon grenade");
	menu.AddItem(CHOICE10, "Choice weapon backpack item");
	menu.AddItem(CHOICE11, "Choice weapon temp health item");
	menu.AddItem(CHOICE12, "Choice weapon carried item");
	menu.AddItem(CHOICE13, "Choice barrel");
	menu.AddItem(CHOICE14, "Choice resource");
	menu.AddItem(CHOICE15, "Choice alarm car");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayEntityMenu_1(int client)
{
	Menu menu = new Menu(MenuHandler_Entity_1, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Spawn Entity", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "weapon_smg");
	menu.AddItem(CHOICE2, "weapon_smg_silenced");
	menu.AddItem(CHOICE3, "weapon_smg_mp5");
	menu.AddItem(CHOICE4, "weapon_shotgun_chrome");
	menu.AddItem(CHOICE5, "weapon_pumpshotgun");
	menu.AddItem(CHOICE6, "weapon_shotgun_spas");
	menu.AddItem(CHOICE7, "weapon_autoshotgun");
	menu.AddItem(CHOICE8, "weapon_rifle");
	menu.AddItem(CHOICE9, "weapon_rifle_ak47");
	menu.AddItem(CHOICE10, "weapon_rifle_desert");
	menu.AddItem(CHOICE11, "weapon_rifle_sg552");
	menu.AddItem(CHOICE12, "weapon_hunting_rifle");
	menu.AddItem(CHOICE13, "weapon_sniper_military");
	menu.AddItem(CHOICE14, "weapon_sniper_scout");
	menu.AddItem(CHOICE15, "weapon_sniper_awp");
	menu.AddItem(CHOICE16, "weapon_grenade_launcher");
	menu.AddItem(CHOICE17, "weapon_rifle_m60");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayEntityMenu_2(int client)
{
	Menu menu = new Menu(MenuHandler_Entity_2, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Spawn Entity", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "weapon_pistol");
	menu.AddItem(CHOICE2, "weapon_pistol_magnum");
	menu.AddItem(CHOICE3, "weapon_chainsaw");
	menu.AddItem(CHOICE4, "baseball_bat");
	menu.AddItem(CHOICE5, "cricket_bat");
	menu.AddItem(CHOICE6, "crowbar");
	menu.AddItem(CHOICE7, "electric_guitar");
	menu.AddItem(CHOICE8, "fireaxe");
	menu.AddItem(CHOICE9, "frying_pan");
	menu.AddItem(CHOICE10, "golfclub");
	menu.AddItem(CHOICE11, "katana");
	menu.AddItem(CHOICE12, "knife");
	menu.AddItem(CHOICE13, "machete");
	menu.AddItem(CHOICE14, "pitchfork");
	menu.AddItem(CHOICE15, "shovel");
	menu.AddItem(CHOICE16, "tonfa");
	menu.AddItem(CHOICE17, "riotshield");
	menu.AddItem(CHOICE18, "didgeridoo");
	menu.AddItem(CHOICE19, "weapon_morgenstern");
	menu.AddItem(CHOICE20, "weapon_shadowhand");
	menu.AddItem(CHOICE21, "weapon_sof");
	menu.AddItem(CHOICE22, "weapon_chalice");
	menu.AddItem(CHOICE23, "custom_adidasskor");
	menu.AddItem(CHOICE24, "custom_pickaxe");
	menu.AddItem(CHOICE25, "custom_goodiebag");
	menu.AddItem(CHOICE26, "custom_banger");
	menu.AddItem(CHOICE27, "custom_flaregun");
	menu.AddItem(CHOICE28, "guitarra");
	menu.AddItem(CHOICE29, "basto");
	menu.AddItem(CHOICE30, "skateboard");
	menu.AddItem(CHOICE31, "tramontina");
	menu.AddItem(CHOICE32, "llave_de_paso");
	menu.AddItem(CHOICE33, "bajo");
	menu.AddItem(CHOICE34, "bordeadora");
	menu.AddItem(CHOICE35, "copa_hunter");
	menu.AddItem(CHOICE36, "platillo");
	menu.AddItem(CHOICE37, "sable_sanma");
	menu.AddItem(CHOICE38, "bow");
	menu.AddItem(CHOICE39, "flamethrower");
	menu.AddItem(CHOICE40, "m72law");
	menu.AddItem(CHOICE41, "sentry");
	menu.AddItem(CHOICE42, "syringe_gun");
	menu.AddItem(CHOICE43, "khopesh");
	menu.AddItem(CHOICE44, "spear");
	menu.AddItem(CHOICE45, "keycard");
	menu.AddItem(CHOICE46, "kopis");
	menu.AddItem(CHOICE47, "torch");
	menu.AddItem(CHOICE48, "snow_shovel");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayEntityMenu_3(int client)
{
	Menu menu = new Menu(MenuHandler_Entity_3, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Spawn Entity", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "weapon_molotov");
	menu.AddItem(CHOICE2, "weapon_pipe_bomb");
	menu.AddItem(CHOICE3, "weapon_vomitjar");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayEntityMenu_4(int client)
{
	Menu menu = new Menu(MenuHandler_Entity_4, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Spawn Entity", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "weapon_first_aid_kit");
	menu.AddItem(CHOICE2, "weapon_defibrillator");
	menu.AddItem(CHOICE3, "weapon_upgradepack_explosive");
	menu.AddItem(CHOICE4, "weapon_upgradepack_incendiary");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayEntityMenu_5(int client)
{
	Menu menu = new Menu(MenuHandler_Entity_5, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Spawn Entity", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "weapon_pain_pills");
	menu.AddItem(CHOICE2, "weapon_adrenaline");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayEntityMenu_6(int client)
{
	Menu menu = new Menu(MenuHandler_Entity_6, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Spawn Entity", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "weapon_gascan");
	menu.AddItem(CHOICE2, "weapon_fireworkcrate");
	menu.AddItem(CHOICE3, "weapon_propanetank");
	menu.AddItem(CHOICE4, "weapon_oxygentank");
	menu.AddItem(CHOICE5, "weapon_gnome");
	menu.AddItem(CHOICE6, "weapon_cola_bottles");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_Entity(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Spawn Entity", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplayEntityMenu(param);
	}
}

public int MenuHandler_Entity(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack && hTopMenu != null)
		{
			hTopMenu.Display(param1, TopMenuPosition_LastCategory);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			SpawnEntity(param1, "upgrade_laser_sight");
		else if (StrEqual(info, CHOICE2))
			SpawnEntity(param1, "upgrade_ammo_incendiary");
		else if (StrEqual(info, CHOICE3))
			SpawnEntity(param1, "upgrade_ammo_explosive");
		else if (StrEqual(info, CHOICE4))
			SpawnAmmo(param1);
		else if (StrEqual(info, CHOICE5))
			SpawnMinigun(param1, true);
		else if (StrEqual(info, CHOICE6))
			SpawnMinigun(param1, false);
		else if (StrEqual(info, CHOICE7))
		{
			DisplayEntityMenu_1(param1);
			delete menu;
			return 0;
		}
		else if (StrEqual(info, CHOICE8))
		{
			DisplayEntityMenu_2(param1);
			delete menu;
			return 0;
		}
		else if (StrEqual(info, CHOICE9))
		{
			DisplayEntityMenu_3(param1);
			delete menu;
			return 0;
		}
		else if (StrEqual(info, CHOICE10))
		{
			DisplayEntityMenu_4(param1);
			delete menu;
			return 0;
		}
		else if (StrEqual(info, CHOICE11))
		{
			DisplayEntityMenu_5(param1);
			delete menu;
			return 0;
		}
		else if (StrEqual(info, CHOICE12))
		{
			DisplayEntityMenu_6(param1);
			delete menu;
			return 0;
		}
		else if (StrEqual(info, CHOICE13))
			SpawnBarrel(param1);
		else if (StrEqual(info, CHOICE14))
			SpawnResource(param1);
		else if (StrEqual(info, CHOICE15))
			SpawnAlarmCar(param1);
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice laser box", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice incendiary ammo box", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "Choice explosive ammo box", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "Choice ammo pile", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "Choice heavy machine gun", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "Choice minigun", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE7))
		{
			Format(display, sizeof(display), "%T", "Choice weapon primary", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE8))
		{
			Format(display, sizeof(display), "%T", "Choice weapon secondary", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE9))
		{
			Format(display, sizeof(display), "%T", "Choice weapon grenade", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE10))
		{
			Format(display, sizeof(display), "%T", "Choice weapon backpack item", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE11))
		{
			Format(display, sizeof(display), "%T", "Choice weapon temp health item", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE12))
		{
			Format(display, sizeof(display), "%T", "Choice weapon carried item", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE13))
		{
			Format(display, sizeof(display), "%T", "Choice barrel", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE14))
		{
			Format(display, sizeof(display), "%T", "Choice resource", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE15))
		{
			Format(display, sizeof(display), "%T", "Choice alarm car", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Entity_1(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayEntityMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			SpawnWeapon(param1, "weapon_smg_spawn");
		else if (StrEqual(info, CHOICE2))
			SpawnWeapon(param1, "weapon_smg_silenced_spawn");
		else if (StrEqual(info, CHOICE3))
			SpawnWeapon(param1, "weapon_smg_mp5_spawn");
		else if (StrEqual(info, CHOICE4))
			SpawnWeapon(param1, "weapon_shotgun_chrome_spawn");
		else if (StrEqual(info, CHOICE5))
			SpawnWeapon(param1, "weapon_pumpshotgun_spawn");
		else if (StrEqual(info, CHOICE6))
			SpawnWeapon(param1, "weapon_shotgun_spas_spawn");
		else if (StrEqual(info, CHOICE7))
			SpawnWeapon(param1, "weapon_autoshotgun_spawn");
		else if (StrEqual(info, CHOICE8))
			SpawnWeapon(param1, "weapon_rifle_spawn");
		else if (StrEqual(info, CHOICE9))
			SpawnWeapon(param1, "weapon_rifle_ak47_spawn");
		else if (StrEqual(info, CHOICE10))
			SpawnWeapon(param1, "weapon_rifle_desert_spawn");
		else if (StrEqual(info, CHOICE11))
			SpawnWeapon(param1, "weapon_rifle_sg552_spawn");
		else if (StrEqual(info, CHOICE12))
			SpawnWeapon(param1, "weapon_hunting_rifle_spawn");
		else if (StrEqual(info, CHOICE13))
			SpawnWeapon(param1, "weapon_sniper_military_spawn");
		else if (StrEqual(info, CHOICE14))
			SpawnWeapon(param1, "weapon_sniper_scout_spawn");
		else if (StrEqual(info, CHOICE15))
			SpawnWeapon(param1, "weapon_sniper_awp_spawn");
		else if (StrEqual(info, CHOICE16))
			SpawnWeapon(param1, "weapon_grenade_launcher_spawn");
		else if (StrEqual(info, CHOICE17))
			SpawnWeapon(param1, "weapon_rifle_m60_spawn");
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "weapon_smg", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "weapon_smg_silenced", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "weapon_smg_mp5", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "weapon_shotgun_chrome", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "weapon_pumpshotgun", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "weapon_shotgun_spas", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE7))
		{
			Format(display, sizeof(display), "%T", "weapon_autoshotgun", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE8))
		{
			Format(display, sizeof(display), "%T", "weapon_rifle", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE9))
		{
			Format(display, sizeof(display), "%T", "weapon_rifle_ak47", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE10))
		{
			Format(display, sizeof(display), "%T", "weapon_rifle_desert", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE11))
		{
			Format(display, sizeof(display), "%T", "weapon_rifle_sg552", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE12))
		{
			Format(display, sizeof(display), "%T", "weapon_hunting_rifle", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE13))
		{
			Format(display, sizeof(display), "%T", "weapon_sniper_military", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE14))
		{
			Format(display, sizeof(display), "%T", "weapon_sniper_scout", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE15))
		{
			Format(display, sizeof(display), "%T", "weapon_sniper_awp", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE16))
		{
			Format(display, sizeof(display), "%T", "weapon_grenade_launcher", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE17))
		{
			Format(display, sizeof(display), "%T", "weapon_rifle_m60", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Entity_2(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayEntityMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		
		char weapon[32] = "";
		char melee[32] = "";
		
		if (StrEqual(info, CHOICE1))
			strcopy(weapon, 32, "weapon_pistol_spawn");
		else if (StrEqual(info, CHOICE2))
			strcopy(weapon, 32, "weapon_pistol_magnum_spawn");
		else if (StrEqual(info, CHOICE3))
			strcopy(weapon, 32, "weapon_chainsaw_spawn");
		else if (StrEqual(info, CHOICE4))
			strcopy(melee, 32, "baseball_bat");
		else if (StrEqual(info, CHOICE5))
			strcopy(melee, 32, "cricket_bat");
		else if (StrEqual(info, CHOICE6))
			strcopy(melee, 32, "crowbar");
		else if (StrEqual(info, CHOICE7))
			strcopy(melee, 32, "electric_guitar");
		else if (StrEqual(info, CHOICE8))
			strcopy(melee, 32, "fireaxe");
		else if (StrEqual(info, CHOICE9))
			strcopy(melee, 32, "frying_pan");
		else if (StrEqual(info, CHOICE10))
			strcopy(melee, 32, "golfclub");
		else if (StrEqual(info, CHOICE11))
			strcopy(melee, 32, "katana");
		else if (StrEqual(info, CHOICE12))
			strcopy(melee, 32, "knife");
		else if (StrEqual(info, CHOICE13))
			strcopy(melee, 32, "machete");
		else if (StrEqual(info, CHOICE14))
			strcopy(melee, 32, "pitchfork");
		else if (StrEqual(info, CHOICE15))
			strcopy(melee, 32, "shovel");
		else if (StrEqual(info, CHOICE16))
			strcopy(melee, 32, "tonfa");
		else if (StrEqual(info, CHOICE17))
			strcopy(melee, 32, "riotshield");
		else if (StrEqual(info, CHOICE18))
			strcopy(melee, 32, "didgeridoo");
		else if (StrEqual(info, CHOICE19))
			strcopy(melee, 32, "weapon_morgenstern");
		else if (StrEqual(info, CHOICE20))
			strcopy(melee, 32, "weapon_shadowhand");
		else if (StrEqual(info, CHOICE21))
			strcopy(melee, 32, "weapon_sof");
		else if (StrEqual(info, CHOICE22))
			strcopy(melee, 32, "weapon_chalice");
		else if (StrEqual(info, CHOICE23))
			strcopy(melee, 32, "custom_adidasskor");
		else if (StrEqual(info, CHOICE24))
			strcopy(melee, 32, "custom_pickaxe");
		else if (StrEqual(info, CHOICE25))
			strcopy(melee, 32, "custom_goodiebag");
		else if (StrEqual(info, CHOICE26))
			strcopy(melee, 32, "custom_banger");
		else if (StrEqual(info, CHOICE27))
			strcopy(melee, 32, "custom_flaregun");
		else if (StrEqual(info, CHOICE28))
			strcopy(melee, 32, "guitarra");
		else if (StrEqual(info, CHOICE29))
			strcopy(melee, 32, "basto");
		else if (StrEqual(info, CHOICE30))
			strcopy(melee, 32, "skateboard");
		else if (StrEqual(info, CHOICE31))
			strcopy(melee, 32, "tramontina");
		else if (StrEqual(info, CHOICE32))
			strcopy(melee, 32, "llave_de_paso");
		else if (StrEqual(info, CHOICE33))
			strcopy(melee, 32, "bajo");
		else if (StrEqual(info, CHOICE34))
			strcopy(melee, 32, "bordeadora");
		else if (StrEqual(info, CHOICE35))
			strcopy(melee, 32, "copa_hunter");
		else if (StrEqual(info, CHOICE36))
			strcopy(melee, 32, "platillo");
		else if (StrEqual(info, CHOICE37))
			strcopy(melee, 32, "sable_sanma");
		else if (StrEqual(info, CHOICE38))
			strcopy(melee, 32, "bow");
		else if (StrEqual(info, CHOICE39))
			strcopy(melee, 32, "flamethrower");
		else if (StrEqual(info, CHOICE40))
			strcopy(melee, 32, "m72law");
		else if (StrEqual(info, CHOICE41))
			strcopy(melee, 32, "sentry");
		else if (StrEqual(info, CHOICE42))
			strcopy(melee, 32, "syringe_gun");
		else if (StrEqual(info, CHOICE43))
			strcopy(melee, 32, "khopesh");
		else if (StrEqual(info, CHOICE44))
			strcopy(melee, 32, "spear");
		else if (StrEqual(info, CHOICE45))
			strcopy(melee, 32, "keycard");
		else if (StrEqual(info, CHOICE46))
			strcopy(melee, 32, "kopis");
		else if (StrEqual(info, CHOICE47))
			strcopy(melee, 32, "torch");
		else if (StrEqual(info, CHOICE48))
			strcopy(melee, 32, "snow_shovel");
		
		if(strlen(weapon) > 0)
			SpawnWeapon(param1, weapon);
		else if(strlen(melee) > 0)
			SpawnMelee(param1, melee);
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "weapon_pistol", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "weapon_pistol_magnum", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "weapon_chainsaw", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "baseball_bat", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "cricket_bat", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "crowbar", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE7))
		{
			Format(display, sizeof(display), "%T", "electric_guitar", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE8))
		{
			Format(display, sizeof(display), "%T", "fireaxe", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE9))
		{
			Format(display, sizeof(display), "%T", "frying_pan", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE10))
		{
			Format(display, sizeof(display), "%T", "golfclub", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE11))
		{
			Format(display, sizeof(display), "%T", "katana", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE12))
		{
			Format(display, sizeof(display), "%T", "knife", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE13))
		{
			Format(display, sizeof(display), "%T", "machete", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE14))
		{
			Format(display, sizeof(display), "%T", "pitchfork", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE15))
		{
			Format(display, sizeof(display), "%T", "shovel", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE16))
		{
			Format(display, sizeof(display), "%T", "tonfa", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE17))
		{
			Format(display, sizeof(display), "%T", "riotshield", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE18))
		{
			Format(display, sizeof(display), "%T", "didgeridoo", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE19))
		{
			Format(display, sizeof(display), "%T", "weapon_morgenstern", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE20))
		{
			Format(display, sizeof(display), "%T", "weapon_shadowhand", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE21))
		{
			Format(display, sizeof(display), "%T", "weapon_sof", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE22))
		{
			Format(display, sizeof(display), "%T", "weapon_chalice", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE23))
		{
			Format(display, sizeof(display), "%T", "custom_adidasskor", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE24))
		{
			Format(display, sizeof(display), "%T", "custom_pickaxe", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE25))
		{
			Format(display, sizeof(display), "%T", "custom_goodiebag", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE26))
		{
			Format(display, sizeof(display), "%T", "custom_banger", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE27))
		{
			Format(display, sizeof(display), "%T", "custom_flaregun", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE28))
		{
			Format(display, sizeof(display), "%T", "guitarra", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE29))
		{
			Format(display, sizeof(display), "%T", "basto", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE30))
		{
			Format(display, sizeof(display), "%T", "skateboard", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE31))
		{
			Format(display, sizeof(display), "%T", "tramontina", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE32))
		{
			Format(display, sizeof(display), "%T", "llave_de_paso", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE33))
		{
			Format(display, sizeof(display), "%T", "bajo", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE34))
		{
			Format(display, sizeof(display), "%T", "bordeadora", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE35))
		{
			Format(display, sizeof(display), "%T", "copa_hunter", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE36))
		{
			Format(display, sizeof(display), "%T", "platillo", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE37))
		{
			Format(display, sizeof(display), "%T", "sable_sanma", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE38))
		{
			Format(display, sizeof(display), "%T", "bow", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE39))
		{
			Format(display, sizeof(display), "%T", "flamethrower", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE40))
		{
			Format(display, sizeof(display), "%T", "m72law", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE41))
		{
			Format(display, sizeof(display), "%T", "sentry", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE42))
		{
			Format(display, sizeof(display), "%T", "syringe_gun", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE43))
		{
			Format(display, sizeof(display), "%T", "khopesh", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE44))
		{
			Format(display, sizeof(display), "%T", "spear", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE45))
		{
			Format(display, sizeof(display), "%T", "keycard", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE46))
		{
			Format(display, sizeof(display), "%T", "kopis", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE47))
		{
			Format(display, sizeof(display), "%T", "torch", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE48))
		{
			Format(display, sizeof(display), "%T", "snow_shovel", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Entity_3(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayEntityMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			SpawnWeapon(param1, "weapon_molotov_spawn");
		else if (StrEqual(info, CHOICE2))
			SpawnWeapon(param1, "weapon_pipe_bomb_spawn");
		else if (StrEqual(info, CHOICE3))
			SpawnWeapon(param1, "weapon_vomitjar_spawn");
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "weapon_molotov", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "weapon_pipe_bomb", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "weapon_vomitjar", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Entity_4(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayEntityMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			SpawnWeapon(param1, "weapon_first_aid_kit_spawn");
		else if (StrEqual(info, CHOICE2))
			SpawnWeapon(param1, "weapon_defibrillator_spawn");
		else if (StrEqual(info, CHOICE3))
			SpawnWeapon(param1, "weapon_upgradepack_explosive_spawn");
		else if (StrEqual(info, CHOICE4))
			SpawnWeapon(param1, "weapon_upgradepack_incendiary_spawn");
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "weapon_first_aid_kit", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "weapon_defibrillator", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "weapon_upgradepack_explosive", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "weapon_upgradepack_incendiary", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Entity_5(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayEntityMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			SpawnWeapon(param1, "weapon_pain_pills_spawn");
		else if (StrEqual(info, CHOICE2))
			SpawnWeapon(param1, "weapon_adrenaline_spawn");
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "weapon_pain_pills", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "weapon_adrenaline", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Entity_6(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayEntityMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			SpawnProp(param1, "prop_physics", "models/props_junk/gascan001a.mdl");
		else if (StrEqual(info, CHOICE2))
			SpawnProp(param1, "prop_physics", "models/props_junk/explosive_box001.mdl");
		else if (StrEqual(info, CHOICE3))
			SpawnProp(param1, "prop_physics", "models/props_junk/propanecanister001a.mdl");
		else if (StrEqual(info, CHOICE4))
			SpawnProp(param1, "prop_physics", "models/props_equipment/oxygentank01.mdl");
		else if (StrEqual(info, CHOICE5))
			SpawnProp(param1, "prop_physics", "models/props_junk/gnome.mdl");
		else if (StrEqual(info, CHOICE6))
			SpawnProp(param1, "prop_physics", "models/w_models/weapons/w_cola.mdl");
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "weapon_gascan", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "weapon_fireworkcrate", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "weapon_propanetank", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "weapon_oxygentank", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "weapon_gnome", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "weapon_cola_bottles", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public Action Command_Entity(int client, int args)
{
	if(client == 0)
	{
		PrintToServer("[SM] This command can only be used in-game.");
		return Plugin_Handled;
	}
	
	if (args < 1)
	{
		DisplayEntityMenu(client);
	}
	else
	{
		char arg[64];
		GetCmdArg(1, arg, sizeof(arg));
		
		for (int i = 0; i < 64; i++)
			arg[i] = CharToLower(arg[i]);
			
		if(args > 2)
		{
			char kvs[256] = "";
			char arg1[128];
			
			for (int i = 2; i <= args; i ++)
			{
				GetCmdArg(i, arg1, sizeof(arg1));
				Format(kvs, sizeof(kvs), "%s%s ", kvs, arg1);
			}
			
			kvs[strlen(kvs)-1] = '\0';
			
			SpawnEntity(client, arg, kvs);
		}
		else
			SpawnEntity(client, arg);
	}
	
	return Plugin_Handled;
}

public Action Command_SpawnAmmo(int client, int args)
{
	if(client == 0)
	{
		PrintToServer("[SM] This command can only be used in-game.");
		return Plugin_Handled;
	}
	
	if (args < 1)
	{
		SpawnAmmo(client);
	}
	else
	{
		char arg[512];
		GetCmdArgString(arg, sizeof(arg));
		
		SpawnAmmo(client, arg);
	}
	
	return Plugin_Handled;
}

public Action Command_Minigun(int client, int args)
{
	if(client == 0)
	{
		PrintToServer("[SM] This command can only be used in-game.");
		return Plugin_Handled;
	}
	
	if (args < 1)
	{
		SpawnMinigun(client);
	}
	else
	{
		char arg[16];
		GetCmdArg(1, arg, sizeof(arg));
		
		SpawnMinigun(client, !!strcmp(arg, "l4d1", false));
	}
	
	return Plugin_Handled;
}

public Action Command_Weapon(int client, int args)
{
	if(client == 0)
	{
		PrintToServer("[SM] This command can only be used in-game.");
		return Plugin_Handled;
	}
	
	if (args < 1)
	{
		ReplyToCommand(client, "[SM] Usage: sm_weapon <classname> [count]");
	}
	else if(args == 1)
	{
		char arg[64];
		GetCmdArg(1, arg, sizeof(arg));
		
		for (int i = 0; i < 64; i++)
			arg[i] = CharToLower(arg[i]);
		
		if(StrContains(arg, "weapon_", false) == -1)
			Format(arg, 64, "weapon_%s", arg);
		if(StrContains(arg, "_spawn", false) == -1)
			Format(arg, 64, "%s_spawn", arg);
		
		SpawnWeapon(client, arg);
	}
	else
	{
		char arg[64];
		char arg1[64];
		GetCmdArg(1, arg, sizeof(arg));
		GetCmdArg(2, arg1, sizeof(arg1));
		
		for (int i = 0; i < 64; i++)
			arg[i] = CharToLower(arg[i]);
		
		if(StrContains(arg, "weapon_", false) == -1)
			Format(arg, 64, "weapon_%s", arg);
		if(StrContains(arg, "_spawn", false) == -1)
			Format(arg, 64, "%s_spawn", arg);
		
		SpawnWeapon(client, arg, arg1);
	}
	
	return Plugin_Handled;
}

public Action Command_Melee(int client, int args)
{
	if(client == 0)
	{
		PrintToServer("[SM] This command can only be used in-game.");
		return Plugin_Handled;
	}
	
	if (args < 1)
	{
		ReplyToCommand(client, "[SM] Usage: sm_melee <name> [count]");
		
		return Plugin_Handled;
	}
	else if(args == 1)
	{
		char arg[64];
		GetCmdArg(1, arg, sizeof(arg));
		
		for (int i = 0; i < 64; i++)
			arg[i] = CharToLower(arg[i]);
		
		SpawnMelee(client, arg);
	}
	else
	{
		char arg[64];
		char arg1[64];
		GetCmdArg(1, arg, sizeof(arg));
		GetCmdArg(2, arg1, sizeof(arg1));
		
		for (int i = 0; i < 64; i++)
			arg[i] = CharToLower(arg[i]);
		
		SpawnMelee(client, arg, arg1);
	}
	
	return Plugin_Handled;
}

public Action Command_Gascan(int client, int args)
{
	if(client == 0)
	{
		PrintToServer("[SM] This command can only be used in-game.");
		return Plugin_Handled;
	}
	
	if (args < 1)
	{
		SpawnProp(client, "prop_physics", "models/props_junk/gascan001a.mdl", "1");
	}
	else
	{
		char arg[64];
		GetCmdArg(1, arg, sizeof(arg));
		
		SpawnProp(client, "prop_physics", "models/props_junk/gascan001a.mdl", arg);
	}
	
	return Plugin_Handled;
}

public Action Command_PropaneTank(int client, int args)
{
	if(client == 0)
	{
		PrintToServer("[SM] This command can only be used in-game.");
		return Plugin_Handled;
	}
	
	if (args < 1)
	{
		SpawnProp(client, "prop_physics", "models/props_junk/propanecanister001a.mdl", "1");
	}
	else
	{
		char arg[64];
		GetCmdArg(1, arg, sizeof(arg));
		
		SpawnProp(client, "prop_physics", "models/props_junk/propanecanister001a.mdl", arg);
	}
	
	return Plugin_Handled;
}

public Action Command_OxygenTank(int client, int args)
{
	if(client == 0)
	{
		PrintToServer("[SM] This command can only be used in-game.");
		return Plugin_Handled;
	}
	
	if (args < 1)
	{
		SpawnProp(client, "prop_physics", "models/props_equipment/oxygentank01.mdl", "1");
		
		return Plugin_Handled;
	}
	else
	{
		char arg[64];
		GetCmdArg(1, arg, sizeof(arg));
		
		SpawnProp(client, "prop_physics", "models/props_equipment/oxygentank01.mdl", arg);
	}
	
	return Plugin_Handled;
}

public Action Command_FireworkCrate(int client, int args)
{
	if(client == 0)
	{
		PrintToServer("[SM] This command can only be used in-game.");
		return Plugin_Handled;
	}
	
	if (args < 1)
	{
		SpawnProp(client, "prop_physics", "models/props_junk/explosive_box001.mdl", "1");
	}
	else
	{
		char arg[64];
		GetCmdArg(1, arg, sizeof(arg));
		
		SpawnProp(client, "prop_physics", "models/props_junk/explosive_box001.mdl", arg);
	}
	
	return Plugin_Handled;
}

public Action Command_Gnome(int client, int args)
{
	if(client == 0)
	{
		PrintToServer("[SM] This command can only be used in-game.");
		return Plugin_Handled;
	}
	
	if (args < 1)
	{
		SpawnProp(client, "prop_physics", "models/props_junk/gnome.mdl", "1");
	}
	else
	{
		char arg[64];
		GetCmdArg(1, arg, sizeof(arg));
		
		SpawnProp(client, "prop_physics", "models/props_junk/gnome.mdl", arg);
	}
	
	return Plugin_Handled;
}

public Action Command_ColaBottles(int client, int args)
{
	if(client == 0)
	{
		PrintToServer("[SM] This command can only be used in-game.");
		return Plugin_Handled;
	}
	
	if (args < 1)
	{
		SpawnProp(client, "prop_physics", "models/w_models/weapons/w_cola.mdl", "1");
	}
	else
	{
		char arg[64];
		GetCmdArg(1, arg, sizeof(arg));
		
		SpawnProp(client, "prop_physics", "models/w_models/weapons/w_cola.mdl", arg);
	}
	
	return Plugin_Handled;
}

public Action Command_Barrel(int client, int args)
{
	if(client == 0)
	{
		PrintToServer("[SM] This command can only be used in-game.");
		return Plugin_Handled;
	}
	
	if (args < 1)
	{
		SpawnBarrel(client, "1");
	}
	else
	{
		char arg[64];
		GetCmdArg(1, arg, sizeof(arg));
		
		SpawnBarrel(client, arg);
	}
	
	return Plugin_Handled;
}

public Action Command_Resource(int client, int args)
{
	if(client == 0)
	{
		PrintToServer("[SM] This command can only be used in-game.");
		return Plugin_Handled;
	}
	
	if (args < 1)
	{
		SpawnResource(client, "1");
	}
	else
	{
		char arg[64];
		GetCmdArg(1, arg, sizeof(arg));
		
		SpawnResource(client, arg);
	}
	
	return Plugin_Handled;
}

public Action Command_AlarmCar(int client, int args)
{
	if(client == 0)
	{
		PrintToServer("[SM] This command can only be used in-game.");
		return Plugin_Handled;
	}
	
	SpawnAlarmCar(client);
	
	return Plugin_Handled;
}

void SpawnEntity(int client, char[] arg, char[] kvs = "")
{
	if(PerformSpawnEntity(client, arg, kvs))
	{
		if(TranslationPhraseExists(arg))
			ShowActivity2(client, "[SM] ", "%t", "Spawned entity", arg);
		else
			ShowActivity2(client, "[SM] ", "%t", "Spawned entity", "_s", arg);
	}
}

void SpawnAmmo(int client, char[] arg = "models/props/terror/ammo_stack.mdl")
{
	if(PerformSpawnAmmo(client, arg))
	{
		if(TranslationPhraseExists("weapon_ammo_spawn"))
			ShowActivity2(client, "[SM] ", "%t", "Spawned entity", "weapon_ammo_spawn");
		else
			ShowActivity2(client, "[SM] ", "%t", "Spawned entity", "_s", "weapon_ammo_spawn");
	}
}

void SpawnMinigun(int client, bool l4d2 = true)
{
	if(l4d2)
	{
		if(PerformSpawnHeavyMachineGun(client))
		{
			if(TranslationPhraseExists("prop_minigun"))
				ShowActivity2(client, "[SM] ", "%t", "Spawned entity", "prop_minigun");
			else
				ShowActivity2(client, "[SM] ", "%t", "Spawned entity", "_s", "prop_minigun");
		}
	}
	else
	{
		if(PerformSpawnMinigun(client))
		{
			if(TranslationPhraseExists("prop_minigun_l4d1"))
				ShowActivity2(client, "[SM] ", "%t", "Spawned entity", "prop_minigun_l4d1");
			else
				ShowActivity2(client, "[SM] ", "%t", "Spawned entity", "_s", "prop_minigun_l4d1");
		}
	}
}

void SpawnWeapon(int client, char[] arg , char[] arg2 = "0")
{
	int flags = 4;
	int count = StringToInt(arg2);
	if(count <= 0)
	{
		count = 9999;
		flags = flags | 8;
	}
	
	if(PerformSpawnWeapon(client, arg, count, flags))
	{
		if(TranslationPhraseExists(arg))
			ShowActivity2(client, "[SM] ", "%t", "Spawned entity", arg);
		else
			ShowActivity2(client, "[SM] ", "%t", "Spawned entity", "_s", arg);
	}
}

void SpawnMelee(int client, char[] arg , char[] arg2 = "0")
{
	int flags = 4;
	int count = StringToInt(arg2);
	if(count <= 0)
	{
		count = 9999;
		flags = flags | 8;
	}
	
	if(PerformSpawnMelee(client, arg, count, flags))
	{
		if(TranslationPhraseExists("weapon_melee_spawn"))
			ShowActivity2(client, "[SM] ", "%t", "Spawned entity", "weapon_melee_spawn");
		else
			ShowActivity2(client, "[SM] ", "%t", "Spawned entity", "_s", "weapon_melee_spawn");
	}
}

void SpawnProp(int client, char[] classname, char[] model, char[] arg = "1")
{
	int count = StringToInt(arg);
	
	for(int i = count; i > 0; i--)
	{
		if(PerformSpawnProp(client, classname, model))
		{
			if(TranslationPhraseExists(classname))
				ShowActivity2(client, "[SM] ", "%t", "Spawned entity", classname);
			else
				ShowActivity2(client, "[SM] ", "%t", "Spawned entity", "_s", classname);
		}
	}
}

void SpawnBarrel(int client, char[] arg = "1")
{
	int count = StringToInt(arg);
	
	for(int i = count; i > 0; i--)
	{
		if(PerformSpawnBarrel(client))
		{
			if(TranslationPhraseExists("prop_fuel_barrel"))
				ShowActivity2(client, "[SM] ", "%t", "Spawned entity", "prop_fuel_barrel");
			else
				ShowActivity2(client, "[SM] ", "%t", "Spawned entity", "_s", "prop_fuel_barrel");
		}
	}
}

void SpawnResource(int client, char[] arg = "1")
{
	int count = StringToInt(arg);
	
	for(int i = count; i > 0; i--)
	{
		if(PerformSpawnResource(client))
		{
			if(TranslationPhraseExists("resource"))
				ShowActivity2(client, "[SM] ", "%t", "Spawned entity", "resource");
			else
				ShowActivity2(client, "[SM] ", "%t", "Spawned entity", "_s", "resource");
		}
	}
}

void SpawnAlarmCar(int client)
{
	if(PerformSpawnAlarmCar(client))
	{
		if(TranslationPhraseExists("Alarm Car"))
			ShowActivity2(client, "[SM] ", "%t", "Spawned entity", "AlarmCar");
		else
			ShowActivity2(client, "[SM] ", "%t", "Spawned entity", "_s", "alarm car");
	}
}