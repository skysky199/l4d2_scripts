/*
	Admin Commands - Entity by skysky199 (STEAM_1:0:56199937)
*/

if ("Entity" in AdminCommands.Phrases)
	return;

::AdminCommands.Phrases.Entity <-
{
	Spawn = 
	{
		english = "{orange}Admin Commands{default}: Spawned %s."
		tchinese = "{orange}Admin Commands{default}: 已生成 %s"
		schinese = "{orange}Admin Commands{default}: 已生成 %s"
	}
}

::AdminCommands.LoadPhrases_Entity <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_Entity");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_Entity", AdminCommands.Phrases.Entity);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.Entity)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.Entity[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.Entity[name][lang];
					}
					else
						AdminCommands.Phrases.Entity[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.Entity)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.Entity[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_Entity;
}

::AdminCommands.LoadPhrases_Entity();

::AdminCommands.Functions.SpawnEnt <- function(client, kvs = {})
{
	if(!("origin" in kvs))
		kvs.origin <- HelperLib.GetLookingPosition(client);
	
	if ("model" in kvs)
	{
		if(!IsModelPrecached(kvs.model))
			PrecacheModel(kvs.model);
	}
	
	local ent = g_ModeScript.CreateSingleSimpleEntityFromTable(kvs);
	if(!ent)
		return;
	
	if(AdminCommands.Settings.PrintMessage & 65536)
	{
		PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Entity.Spawn, kvs.classname);
	}
}

::EventLib.OnChatTriggers.Player.AdminCommands_Entity <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "entity")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bxz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		local ang = Player.EyeAngles();
		ang.x = 0.0;
		ang.z = 0.0;
		
		switch (length)
		{
			case 1: 
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: entity <classname> [kv_name1] [kv_value1] ...");
				break;
			}
			case 2: case 3:
			{
				AdminCommands.Functions.SpawnEnt(Player, {classname = args[1].tolower(), angles = ang});
				break;
			}
			default:
			{
				local kvs = {classname = args[1].tolower(), angles = ang};
				for(local i = 2; (i + 1) < length; i += 2)
				{
					kvs[args[i]] <- args[i+1];
				}
				
				AdminCommands.Functions.SpawnEnt(Player, kvs);
				break;
			}
		}
	}
	else if (cmd == "spawn_ammo")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bxz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		local ang = Player.EyeAngles();
		ang.x = 0.0;
		ang.z = 0.0;
		
		switch (length)
		{
			case 1:
			{
				AdminCommands.Functions.SpawnEnt(Player, {classname = "weapon_ammo_spawn", angles = ang, model = "models/props/terror/ammo_stack.mdl", count = "5", solid = "6", spawnflags = "2"});
				break;
			}
			default:
			{
				AdminCommands.Functions.SpawnEnt(Player, {classname = "weapon_ammo_spawn", angles = ang, model = args[1], count = "5", solid = "6", spawnflags = "2"});
				break;
			}
		}
	}
	else if (cmd == "minigun")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bxz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		local ang = Player.EyeAngles();
		ang.x = 0.0;
		ang.z = 0.0;
		
		switch (length)
		{
			case 1:
			{
				AdminCommands.Functions.SpawnEnt(Player, {classname = "prop_minigun", angles = ang, model = "models/w_models/weapons/50cal.mdl", body = "0", fademindist = "-1", fadescale = "1", MaxAnimTime = "10", MaxPitch = "50", MaxYaw = "65", MinAnimTime = "5", MinPitch = "-25", spawnflags = "0", StartDisabled = "false"});
				break;
			}
			default:
			{
				if(args[1].tolower() == "l4d1")
					AdminCommands.Functions.SpawnEnt(Player, {classname = "prop_minigun_l4d1", angles = ang, model = "models/w_models/weapons/w_minigun.mdl", body = "0", fademindist = "-1", fadescale = "1", MaxAnimTime = "10", MaxPitch = "50", MaxYaw = "65", MinAnimTime = "5", MinPitch = "-25", spawnflags = "0", StartDisabled = "false"});
				else
					AdminCommands.Functions.SpawnEnt(Player, {classname = "prop_minigun", angles = ang, model = "models/w_models/weapons/50cal.mdl", body = "0", fademindist = "-1", fadescale = "1", MaxAnimTime = "10", MaxPitch = "50", MaxYaw = "65", MinAnimTime = "5", MinPitch = "-25", spawnflags = "0", StartDisabled = "false"});
				break;
			}
		}
	}
	else if (cmd == "weapon")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bxz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		local ang = Player.EyeAngles();
		ang.x = 0.0;
		ang.z = 90.0;
		ang.y += 90.0;
		
		local pos = HelperLib.GetLookingPosition(Player);
		pos.z += 2.0;
		
		switch (length)
		{
			case 1: 
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: weapon <name> [count]");
				break;
			}
			case 2:
			{
				local classname = args[1].tolower();
				if(classname.find("weapon_") == null)
					classname = "weapon_" + classname;
				if(classname.find("_spawn") == null)
					classname += "_spawn";
				
				AdminCommands.Functions.SpawnEnt(Player, {classname = classname, origin = pos, angles = ang, count = 99999, spawnflags = 12});
				break;
			}
			default:
			{
				local classname = args[1].tolower();
				if(classname.find("weapon_") == null)
					classname = "weapon_" + classname;
				if(classname.find("_spawn") == null)
					classname += "_spawn";
				
				local flags = 4;
				local count = args[2].tointeger();
				if(count <= 0)
				{
					count = 99999;
					flags = flags | 8;
				}
				
				AdminCommands.Functions.SpawnEnt(Player, {classname = classname, origin = pos, angles = ang, count = count, spawnflags = flags});
				break;
			}
		}
	}
	else if (cmd == "melee")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bxz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		local ang = Player.EyeAngles();
		ang.x = 0.0;
		ang.z = 90.0;
		ang.y += 90.0;
		
		local pos = HelperLib.GetLookingPosition(Player);
		pos.z += 2.0;
		
		switch (length)
		{
			case 1: 
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: melee <name> [count]");
				break;
			}
			case 2:
			{
				local name = args[1].tolower();
				
				AdminCommands.Functions.SpawnEnt(Player, {classname = "weapon_melee_spawn", origin = pos, angles = ang, melee_weapon = name, count = 99999, spawnflags = 12});
				break;
			}
			default:
			{
				local name = args[1].tolower();
				
				local flags = 4;
				local count = args[2].tointeger();
				if(count <= 0)
				{
					count = 99999;
					flags = flags | 8;
				}
				
				AdminCommands.Functions.SpawnEnt(Player, {classname = "weapon_melee_spawn", origin = pos, angles = ang, melee_weapon = name, count = count, spawnflags = flags});
				break;
			}
		}
	}
	else if (cmd == "gascan")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bxz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		local ang = Player.EyeAngles();
		ang.x = 0.0;
		ang.z = 0.0;
		
		local pos = HelperLib.GetLookingPosition(Player);
		pos.z += 10.0;
		
		switch (length)
		{
			case 1: 
			{
				AdminCommands.Functions.SpawnEnt(Player, {classname = "prop_physics", origin = pos, angles = ang, model = "models/props_junk/gascan001a.mdl"});
				break;
			}
			default:
			{
				local count = args[1].tointeger();
				if(count <= 0)
					break;
				
				for( ;count > 0; count--)
				{
					AdminCommands.Functions.SpawnEnt(Player, {classname = "prop_physics", origin = pos, angles = ang, model = "models/props_junk/gascan001a.mdl"});
				}
				break;
			}
		}
	}
	else if (cmd == "propanetank")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bxz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		local ang = Player.EyeAngles();
		ang.x = 0.0;
		ang.z = 0.0;
		
		local pos = HelperLib.GetLookingPosition(Player);
		pos.z += 10.0;
		
		switch (length)
		{
			case 1: 
			{
				AdminCommands.Functions.SpawnEnt(Player, {classname = "prop_physics", origin = pos, angles = ang, model = "models/props_junk/propanecanister001a.mdl"});
				break;
			}
			default:
			{
				local count = args[1].tointeger();
				if(count <= 0)
					break;
				
				for( ;count > 0; count--)
				{
					AdminCommands.Functions.SpawnEnt(Player, {classname = "prop_physics", origin = pos, angles = ang, model = "models/props_junk/propanecanister001a.mdl"});
				}
				break;
			}
		}
	}
	else if (cmd == "oxygentank")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bxz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		local ang = Player.EyeAngles();
		ang.x = 0.0;
		ang.z = 0.0;
		
		local pos = HelperLib.GetLookingPosition(Player);
		pos.z += 10.0;
		
		switch (length)
		{
			case 1: 
			{
				AdminCommands.Functions.SpawnEnt(Player, {classname = "prop_physics", origin = pos, angles = ang, model = "models/props_equipment/oxygentank01.mdl"});
				break;
			}
			default:
			{
				local count = args[1].tointeger();
				if(count <= 0)
					break;
				
				for( ;count > 0; count--)
				{
					AdminCommands.Functions.SpawnEnt(Player, {classname = "prop_physics", origin = pos, angles = ang, model = "models/props_equipment/oxygentank01.mdl"});
				}
				break;
			}
		}
	}
	else if (cmd == "fireworkcrate" || cmd == "fireworks" || cmd == "firework")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bxz", "fireworkcrate"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		local ang = Player.EyeAngles();
		ang.x = 0.0;
		ang.z = 0.0;
		
		local pos = HelperLib.GetLookingPosition(Player);
		pos.z += 10.0;
		
		switch (length)
		{
			case 1: 
			{
				AdminCommands.Functions.SpawnEnt(Player, {classname = "prop_physics", origin = pos, angles = ang, model = "models/props_junk/explosive_box001.mdl"});
				break;
			}
			default:
			{
				local count = args[1].tointeger();
				if(count <= 0)
					break;
				
				for( ;count > 0; count--)
				{
					AdminCommands.Functions.SpawnEnt(Player, {classname = "prop_physics", origin = pos, angles = ang, model = "models/props_junk/explosive_box001.mdl"});
				}
				break;
			}
		}
	}
	else if (cmd == "gnome")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bxz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		local ang = Player.EyeAngles();
		ang.x = 0.0;
		ang.z = 0.0;
		
		local pos = HelperLib.GetLookingPosition(Player);
		pos.z += 10.0;
		
		switch (length)
		{
			case 1: 
			{
				AdminCommands.Functions.SpawnEnt(Player, {classname = "prop_physics", origin = pos, angles = ang, model = "models/props_junk/gnome.mdl"});
				break;
			}
			default:
			{
				local count = args[1].tointeger();
				if(count <= 0)
					break;
				
				for( ;count > 0; count--)
				{
					AdminCommands.Functions.SpawnEnt(Player, {classname = "prop_physics", origin = pos, angles = ang, model = "models/props_junk/gnome.mdl"});
				}
				break;
			}
		}
	}
	else if (cmd == "cola_bottles" || cmd == "colabottles" || cmd == "cola")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bxz", "cola_bottles"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		local ang = Player.EyeAngles();
		ang.x = 0.0;
		ang.z = 0.0;
		
		local pos = HelperLib.GetLookingPosition(Player);
		pos.z += 10.0;
		
		switch (length)
		{
			case 1: 
			{
				AdminCommands.Functions.SpawnEnt(Player, {classname = "prop_physics", origin = pos, angles = ang, model = "models/w_models/weapons/w_cola.mdl"});
				break;
			}
			default:
			{
				local count = args[1].tointeger();
				if(count <= 0)
					break;
				
				for( ;count > 0; count--)
				{
					AdminCommands.Functions.SpawnEnt(Player, {classname = "prop_physics", origin = pos, angles = ang, model = "models/w_models/weapons/w_cola.mdl"});
				}
				break;
			}
		}
	}
	else if (cmd == "barrel")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bxz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		if(!IsModelPrecached("models/props_industrial/barrel_fuel_parta.mdl"))
			PrecacheModel("models/props_industrial/barrel_fuel_parta.mdl");
		if(!IsModelPrecached("models/props_industrial/barrel_fuel_partb.mdl"))
			PrecacheModel("models/props_industrial/barrel_fuel_partb.mdl");
		
		local ang = Player.EyeAngles();
		ang.x = 0.0;
		ang.z = 0.0;
		
		local pos = HelperLib.GetLookingPosition(Player);
		pos.z += 10.0;
		
		switch (length)
		{
			case 1: 
			{
				AdminCommands.Functions.SpawnEnt(Player, {classname = "prop_fuel_barrel", origin = pos, angles = ang, model = "models/props_industrial/barrel_fuel.mdl", BasePiece = "models/props_industrial/barrel_fuel_partb.mdl", DetonateParticles = "weapon_pipebomb", DetonateSound = "BaseGrenade.Explode", fademindist = "-1", fadescale = "1", FlyingParticles = "barrel_fly", FlyingPiece01 = "models/props_industrial/barrel_fuel_parta.mdl"});
				break;
			}
			default:
			{
				local count = args[1].tointeger();
				if(count <= 0)
					break;
				
				for( ;count > 0; count--)
				{
					AdminCommands.Functions.SpawnEnt(Player, {classname = "prop_fuel_barrel", origin = pos, angles = ang, model = "models/props_industrial/barrel_fuel.mdl", BasePiece = "models/props_industrial/barrel_fuel_partb.mdl", DetonateParticles = "weapon_pipebomb", DetonateSound = "BaseGrenade.Explode", fademindist = "-1", fadescale = "1", FlyingParticles = "barrel_fly", FlyingPiece01 = "models/props_industrial/barrel_fuel_parta.mdl"});
				}
				break;
			}
		}
	}
	else if (cmd == "resource")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bxz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		local ang = Player.EyeAngles();
		ang.x = 0.0;
		ang.z = 0.0;
		
		local pos = HelperLib.GetLookingPosition(Player);
		pos.z += 16.0;
		
		switch (length)
		{
			case 1: 
			{
				local EntityGroup = g_MapScript.GetEntityGroup("PlaceableResource");
				if(!EntityGroup)
					break;
				
				g_MapScript.SpawnSingleAt(EntityGroup, pos, ang);
				
				if(AdminCommands.Settings.PrintMessage & 65536)
				{
					PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Entity.Spawn, "resource");
				}
				
				break;
			}
			default:
			{
				local count = args[1].tointeger();
				if(count <= 0)
					break;
					
				local EntityGroup = g_MapScript.GetEntityGroup("PlaceableResource");
				if(!EntityGroup)
					break;
				
				for( ;count > 0; count--)
				{
					g_MapScript.SpawnSingleAt(EntityGroup, pos, ang);
					
					if(AdminCommands.Settings.PrintMessage & 65536)
					{
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Entity.Spawn, "resource");
					}
				}
				break;
			}
		}
	}
	else if (cmd == "alarmcar")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bxz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		local pos = HelperLib.GetLookingPosition(Player);
		pos.z += 10.0;
		
		local ang = Player.EyeAngles();
		ang.x = 0.0;
		ang.z = 0.0;
		ang = ang.ToKVString();
		
		if (!IsSoundPrecached("Car.Alarm")) 
			PrecacheSound("Car.Alarm");
		if (!IsSoundPrecached("Car.Alarm.Chirp2")) 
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
			
		local name = UniqueString() + "_AlarmCar_";
		local prop_car_alarm_name = name + "prop_car_alarm";
		local prop_car_glass_name = name + "prop_car_glass";
		local prop_car_glass_alarm_name = name + "prop_car_glass_alarm";
		local logic_relay_off_name = name + "logic_relay_off";
		local logic_relay_on_name = name + "logic_relay_on";
		local alarm_sound_name = name + "alarm_sound";
		local chirp_sound_name = name + "chirp_sound";
		local logic_timer_name = name + "logic_timer";
		local headlight_name = name + "headlight";
		local light_name = name + "light";
		local info_remarkable_name = name + "info_remarkable";
		
		local prop_car_alarm = SpawnEntityFromTable("prop_car_alarm", 
		{
			targetname = prop_car_alarm_name
			origin = pos
			angles = ang
			rendercolor = "138 37 9"
			model = "models/props_vehicles/cara_95sedan.mdl"
			renderamt = 255
			spawnflags = 256
			fadescale = 1
			fademindist = -1
			inertiaScale = 1.0
			physdamagescale = 0.1
			BreakableType = 0
			forcetoenablemotion = 0
			massScale = 0
			PerformanceMode = 0
			nodamageforces = 0
			skin = 0
			shadowcastdist = 0
			rendermode = 0
			renderfx = 0
			pressuredelay = 0
			minhealthdmg = 0
			mindxlevel = 0
			maxdxlevel = 0
			fademaxdist = 0
			ExplodeRadius = 0
			ExplodeDamage = 0
			disableshadows = 0
			disablereceiveshadows = 0
			Damagetype = 0
			damagetoenablemotion = 0
			body = 0
		});
		
		if(!prop_car_alarm)
		{
			DoEntFire(prop_car_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_off_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_on_name, "Kill", "", 0.0, null, null);
			DoEntFire(alarm_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(chirp_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_timer_name, "Kill", "", 0.0, null, null);
			DoEntFire(headlight_name, "Kill", "", 0.0, null, null);
			DoEntFire(light_name, "Kill", "", 0.0, null, null);
			DoEntFire(info_remarkable_name, "Kill", "", 0.0, null, null);
			return;
		}
		
		local prop_car_glass = SpawnEntityFromTable("prop_car_glass", 
		{
			targetname = prop_car_glass_name
			origin = pos
			angles = ang
			model = "models/props_vehicles/cara_95sedan_glass.mdl"
			spawnflags = 0
			solid = 6
			MinAnimTime = 5
			MaxAnimTime = 10
			fadescale = 1
			fademindist = -1
		});
		
		if(!prop_car_glass)
		{
			return;
		}
		
		local prop_car_glass_alarm = SpawnEntityFromTable("prop_car_glass", 
		{
			targetname = prop_car_glass_alarm_name
			origin = pos
			angles = ang
			model = "models/props_vehicles/cara_95sedan_glass_alarm.mdl"
			spawnflags = 0
			solid = 6
			MinAnimTime = 5
			MaxAnimTime = 10
			fadescale = 1
			fademindist = -1
		});
		
		if(!prop_car_glass_alarm)
		{
			DoEntFire(prop_car_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_off_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_on_name, "Kill", "", 0.0, null, null);
			DoEntFire(alarm_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(chirp_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_timer_name, "Kill", "", 0.0, null, null);
			DoEntFire(headlight_name, "Kill", "", 0.0, null, null);
			DoEntFire(light_name, "Kill", "", 0.0, null, null);
			DoEntFire(info_remarkable_name, "Kill", "", 0.0, null, null);
			return;
		}
		
		local logic_relay_off = SpawnEntityFromTable("logic_relay", 
		{
			targetname = logic_relay_off_name
			spawnflags = 0
			StartDisabled = 0
		});
		
		if(!logic_relay_off)
		{
			DoEntFire(prop_car_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_off_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_on_name, "Kill", "", 0.0, null, null);
			DoEntFire(alarm_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(chirp_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_timer_name, "Kill", "", 0.0, null, null);
			DoEntFire(headlight_name, "Kill", "", 0.0, null, null);
			DoEntFire(light_name, "Kill", "", 0.0, null, null);
			DoEntFire(info_remarkable_name, "Kill", "", 0.0, null, null);
			return;
		}
		
		local logic_relay_on = SpawnEntityFromTable("logic_relay", 
		{
			targetname = logic_relay_on_name
			spawnflags = 0
			StartDisabled = 0
		});
		
		if(!logic_relay_on)
		{
			DoEntFire(prop_car_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_off_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_on_name, "Kill", "", 0.0, null, null);
			DoEntFire(alarm_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(chirp_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_timer_name, "Kill", "", 0.0, null, null);
			DoEntFire(headlight_name, "Kill", "", 0.0, null, null);
			DoEntFire(light_name, "Kill", "", 0.0, null, null);
			DoEntFire(info_remarkable_name, "Kill", "", 0.0, null, null);
			return;
		}
		
		local alarm_sound = SpawnEntityFromTable("ambient_generic", 
		{
			targetname = alarm_sound_name
			SourceEntityName = prop_car_alarm_name
			message = "Car.Alarm"
			radius = 4000
			pitchstart = 100
			pitch = 100
			health = 10
			spawnflags = 16
			volstart = 0
			spinup = 0
			spindown = 0
			preset = 0
			lfotype = 0
			lforate = 0
			lfomodvol = 0
			lfomodpitch = 0
			fadeoutsecs = 0
			fadeinsecs = 0
			cspinup = 0
		});
		
		if(!alarm_sound)
		{
			DoEntFire(prop_car_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_off_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_on_name, "Kill", "", 0.0, null, null);
			DoEntFire(alarm_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(chirp_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_timer_name, "Kill", "", 0.0, null, null);
			DoEntFire(headlight_name, "Kill", "", 0.0, null, null);
			DoEntFire(light_name, "Kill", "", 0.0, null, null);
			DoEntFire(info_remarkable_name, "Kill", "", 0.0, null, null);
			return;
		}
		
		local chirp_sound = SpawnEntityFromTable("ambient_generic", 
		{
			targetname = chirp_sound_name
			SourceEntityName = prop_car_alarm_name
			message = "Car.Alarm.Chirp2"
			radius = 4000
			pitchstart = 100
			pitch = 100
			health = 10
			spawnflags = 48
			volstart = 0
			spinup = 0
			spindown = 0
			preset = 0
			lfotype = 0
			lforate = 0
			lfomodvol = 0
			lfomodpitch = 0
			fadeoutsecs = 0
			fadeinsecs = 0
			cspinup = 0
		});
		
		if(!chirp_sound)
		{
			DoEntFire(prop_car_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_off_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_on_name, "Kill", "", 0.0, null, null);
			DoEntFire(alarm_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(chirp_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_timer_name, "Kill", "", 0.0, null, null);
			DoEntFire(headlight_name, "Kill", "", 0.0, null, null);
			DoEntFire(light_name, "Kill", "", 0.0, null, null);
			DoEntFire(info_remarkable_name, "Kill", "", 0.0, null, null);
			return;
		}
		
		local logic_timer = SpawnEntityFromTable("logic_timer", 
		{
			targetname = logic_timer_name
			UseRandomTime = 0
			StartDisabled = 1
			spawnflags = 0
			RefireTime = 0.75
		});
		
		if(!logic_timer)
		{
			DoEntFire(prop_car_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_off_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_on_name, "Kill", "", 0.0, null, null);
			DoEntFire(alarm_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(chirp_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_timer_name, "Kill", "", 0.0, null, null);
			DoEntFire(headlight_name, "Kill", "", 0.0, null, null);
			DoEntFire(light_name, "Kill", "", 0.0, null, null);
			DoEntFire(info_remarkable_name, "Kill", "", 0.0, null, null);
			return;
		}
		
		local headlight1 = SpawnEntityFromTable("beam_spotlight", 
		{
			targetname = headlight_name
			origin = pos
			angles = ang
			fademindist = -1
			fadescale = 1
			HDRColorScale = 0.5
			maxspeed = 100
			parentname = prop_car_alarm_name
			renderamt = 150
			rendercolor = "252 243 226"
			rendermode = 5
			spawnflags = 2
			spotlightlength = 256
			spotlightwidth = 32
		});
		
		if(!headlight1)
		{
			DoEntFire(prop_car_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_off_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_on_name, "Kill", "", 0.0, null, null);
			DoEntFire(alarm_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(chirp_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_timer_name, "Kill", "", 0.0, null, null);
			DoEntFire(headlight_name, "Kill", "", 0.0, null, null);
			DoEntFire(light_name, "Kill", "", 0.0, null, null);
			DoEntFire(info_remarkable_name, "Kill", "", 0.0, null, null);
			return;
		}
		
		local headlight2 = SpawnEntityFromTable("beam_spotlight", 
		{
			targetname = headlight_name
			origin = pos
			angles = ang
			fademindist = -1
			fadescale = 1
			HDRColorScale = 0.5
			maxspeed = 100
			parentname = prop_car_alarm_name
			renderamt = 150
			rendercolor = "252 243 226"
			rendermode = 5
			spawnflags = 2
			spotlightlength = 256
			spotlightwidth = 32
		});
		
		if(!headlight2)
		{
			DoEntFire(prop_car_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_off_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_on_name, "Kill", "", 0.0, null, null);
			DoEntFire(alarm_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(chirp_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_timer_name, "Kill", "", 0.0, null, null);
			DoEntFire(headlight_name, "Kill", "", 0.0, null, null);
			DoEntFire(light_name, "Kill", "", 0.0, null, null);
			DoEntFire(info_remarkable_name, "Kill", "", 0.0, null, null);
			return;
		}
		
		local light1 = SpawnEntityFromTable("env_sprite", 
		{
			targetname = light_name
			origin = pos
			angles = ang
			disablereceiveshadows = 0
			fademindist = -1
			fadescale = 1
			framerate = 10.0
			GlowProxySize = 5
			HDRColorScale = 0.7
			model = "sprites/glow.vmt"
			parentname = prop_car_alarm_name
			renderamt = 255
			rendercolor = "224 162 44"
			renderfx = 0
			rendermode = 9
			scale = 0.5
			spawnflags = 0
		});
		
		if(!light1)
		{
			DoEntFire(prop_car_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_off_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_on_name, "Kill", "", 0.0, null, null);
			DoEntFire(alarm_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(chirp_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_timer_name, "Kill", "", 0.0, null, null);
			DoEntFire(headlight_name, "Kill", "", 0.0, null, null);
			DoEntFire(light_name, "Kill", "", 0.0, null, null);
			DoEntFire(info_remarkable_name, "Kill", "", 0.0, null, null);
			return;
		}
		
		local light2 = SpawnEntityFromTable("env_sprite", 
		{
			targetname = light_name
			origin = pos
			angles = ang
			disablereceiveshadows = 0
			fademindist = -1
			fadescale = 1
			framerate = 10.0
			GlowProxySize = 5
			HDRColorScale = 0.7
			model = "sprites/glow.vmt"
			parentname = prop_car_alarm_name
			renderamt = 255
			rendercolor = "224 162 44"
			renderfx = 0
			rendermode = 9
			scale = 0.5
			spawnflags = 0
		});
		
		if(!light2)
		{
			DoEntFire(prop_car_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_off_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_on_name, "Kill", "", 0.0, null, null);
			DoEntFire(alarm_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(chirp_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_timer_name, "Kill", "", 0.0, null, null);
			DoEntFire(headlight_name, "Kill", "", 0.0, null, null);
			DoEntFire(light_name, "Kill", "", 0.0, null, null);
			DoEntFire(info_remarkable_name, "Kill", "", 0.0, null, null);
			return;
		}
		
		local light3 = SpawnEntityFromTable("env_sprite", 
		{
			targetname = light_name
			origin = pos
			angles = ang
			disablereceiveshadows = 0
			fademindist = -1
			fadescale = 1
			framerate = 10.0
			GlowProxySize = 5
			HDRColorScale = 0.7
			model = "sprites/glow.vmt"
			parentname = prop_car_alarm_name
			renderamt = 255
			rendercolor = "255 13 19"
			renderfx = 0
			rendermode = 9
			scale = 0.5
			spawnflags = 0
		});
		
		if(!light3)
		{
			DoEntFire(prop_car_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_off_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_on_name, "Kill", "", 0.0, null, null);
			DoEntFire(alarm_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(chirp_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_timer_name, "Kill", "", 0.0, null, null);
			DoEntFire(headlight_name, "Kill", "", 0.0, null, null);
			DoEntFire(light_name, "Kill", "", 0.0, null, null);
			DoEntFire(info_remarkable_name, "Kill", "", 0.0, null, null);
			return;
		}
		
		local light4 = SpawnEntityFromTable("env_sprite", 
		{
			targetname = light_name
			origin = pos
			angles = ang
			disablereceiveshadows = 0
			fademindist = -1
			fadescale = 1
			framerate = 10.0
			GlowProxySize = 5
			HDRColorScale = 0.7
			model = "sprites/glow.vmt"
			parentname = prop_car_alarm_name
			renderamt = 255
			rendercolor = "255 13 19"
			renderfx = 0
			rendermode = 9
			scale = 0.5
			spawnflags = 0
		});
		
		if(!light4)
		{
			DoEntFire(prop_car_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_off_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_on_name, "Kill", "", 0.0, null, null);
			DoEntFire(alarm_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(chirp_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_timer_name, "Kill", "", 0.0, null, null);
			DoEntFire(headlight_name, "Kill", "", 0.0, null, null);
			DoEntFire(light_name, "Kill", "", 0.0, null, null);
			DoEntFire(info_remarkable_name, "Kill", "", 0.0, null, null);
			return;
		}
		
		local info_remarkable = SpawnEntityFromTable("info_remarkable", 
		{
			targetname = info_remarkable_name
			origin = pos
			angles = ang
			contextsubject = "remark_caralarm"
		});
		
		if(!info_remarkable)
		{
			DoEntFire(prop_car_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_name, "Kill", "", 0.0, null, null);
			DoEntFire(prop_car_glass_alarm_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_off_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_relay_on_name, "Kill", "", 0.0, null, null);
			DoEntFire(alarm_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(chirp_sound_name, "Kill", "", 0.0, null, null);
			DoEntFire(logic_timer_name, "Kill", "", 0.0, null, null);
			DoEntFire(headlight_name, "Kill", "", 0.0, null, null);
			DoEntFire(light_name, "Kill", "", 0.0, null, null);
			DoEntFire(info_remarkable_name, "Kill", "", 0.0, null, null);
			return;
		}
		
		DoEntFire("!self", "SetParent", "!activator", 0.0, prop_car_alarm, prop_car_glass);
		DoEntFire("!self", "SetParent", "!activator", 0.0, prop_car_alarm, prop_car_glass_alarm);
		DoEntFire("!self", "SetParent", "!activator", 0.0, prop_car_alarm, alarm_sound);
		DoEntFire("!self", "SetParent", "!activator", 0.0, prop_car_alarm, chirp_sound);
		DoEntFire("!self", "SetParent", "!activator", 0.0, prop_car_alarm, headlight1);
		DoEntFire("!self", "SetParent", "!activator", 0.0, prop_car_alarm, headlight2);
		DoEntFire("!self", "SetParent", "!activator", 0.0, prop_car_alarm, light1);
		DoEntFire("!self", "SetParent", "!activator", 0.0, prop_car_alarm, light2);
		DoEntFire("!self", "SetParent", "!activator", 0.0, prop_car_alarm, light3);
		DoEntFire("!self", "SetParent", "!activator", 0.0, prop_car_alarm, light4);
		DoEntFire("!self", "SetParent", "!activator", 0.0, prop_car_alarm, info_remarkable);
		
		DoEntFire("!self", "RunScriptCode", "self.SetLocalOrigin(Vector(101.0, 34.0, 29.0))", 0.0, null, headlight1);
		DoEntFire("!self", "RunScriptCode", "self.SetLocalOrigin(Vector(101.0, -34.0, 29.0))", 0.0, null, headlight2);
		DoEntFire("!self", "RunScriptCode", "self.SetLocalOrigin(Vector(101.0, 34.0, 29.0))", 0.0, null, light1);
		DoEntFire("!self", "RunScriptCode", "self.SetLocalOrigin(Vector(101.0, -34.0, 29.0))", 0.0, null, light2);
		DoEntFire("!self", "RunScriptCode", "self.SetLocalOrigin(Vector(-103.0, 27.0, 31.0))", 0.0, null, light3);
		DoEntFire("!self", "RunScriptCode", "self.SetLocalOrigin(Vector(-103.0, -27.0, 31.0))", 0.0, null, light4);
		
		EntityOutputs.AddOutput(logic_relay_off, "OnTrigger", prop_car_alarm_name, "Disable", "", 0.0, -1);
		EntityOutputs.AddOutput(logic_relay_off, "OnTrigger", logic_relay_on_name, "Enable", "", 0.0, -1);
		EntityOutputs.AddOutput(logic_relay_off, "OnTrigger", logic_relay_off_name, "Disable", "", 0.0, -1);
		EntityOutputs.AddOutput(logic_relay_off, "OnTrigger", info_remarkable_name, "Kill", "", 0.0, -1);
		EntityOutputs.AddOutput(logic_relay_off, "OnTrigger", prop_car_glass_name, "Enable", "", 0.0, -1);
		EntityOutputs.AddOutput(logic_relay_off, "OnTrigger", prop_car_glass_alarm_name, "Disable", "", 0.0, -1);
		EntityOutputs.AddOutput(logic_relay_off, "OnTrigger", light_name, "HideSprite", "", 0.0, -1);
		EntityOutputs.AddOutput(logic_relay_off, "OnTrigger", headlight_name, "LightOff", "", 0.0, -1);
		
		EntityOutputs.AddOutput(logic_relay_on, "OnTrigger", prop_car_alarm_name, "Enable", "", 0.0, -1);
		EntityOutputs.AddOutput(logic_relay_on, "OnTrigger", logic_relay_on_name, "Disable", "", 0.02, -1);
		EntityOutputs.AddOutput(logic_relay_on, "OnTrigger", logic_relay_off_name, "Enable", "", 0.02, -1);
		EntityOutputs.AddOutput(logic_relay_on, "OnTrigger", prop_car_glass_name, "Disable", "", 0.0, -1);
		EntityOutputs.AddOutput(logic_relay_on, "OnTrigger", prop_car_glass_alarm_name, "Enable", "", 0.0, -1);
		
		EntityOutputs.AddOutput(logic_timer, "OnTimer", light_name, "ShowSprite", "", 0.0, -1);
		EntityOutputs.AddOutput(logic_timer, "OnTimer", light_name, "HideSprite", "", 0.5, -1);
		EntityOutputs.AddOutput(logic_timer, "OnTimer", headlight_name, "LightOn", "", 0.0, -1);
		EntityOutputs.AddOutput(logic_timer, "OnTimer", headlight_name, "LightOff", "", 0.5, -1);
					
		EntityOutputs.AddOutput(prop_car_alarm, "OnCarAlarmStart", logic_timer_name, "Enable", "", 0.0, -1);
		EntityOutputs.AddOutput(prop_car_alarm, "OnCarAlarmStart", alarm_sound_name, "PlaySound", "", 0.0, -1);
		EntityOutputs.AddOutput(prop_car_alarm, "OnCarAlarmStart", prop_car_glass_name, "Enable", "", 0.0, -1);
		EntityOutputs.AddOutput(prop_car_alarm, "OnCarAlarmStart", prop_car_glass_alarm_name, "Disable", "", 0.0, -1);
		EntityOutputs.AddOutput(prop_car_alarm, "OnCarAlarmEnd", logic_timer_name, "Disable", "", 0.2, -1);
		EntityOutputs.AddOutput(prop_car_alarm, "OnCarAlarmEnd", alarm_sound_name, "StopSound", "", 0.0, -1);
		EntityOutputs.AddOutput(prop_car_alarm, "OnCarAlarmEnd", logic_relay_off_name, "Trigger", "", 0.0, -1);
		EntityOutputs.AddOutput(prop_car_alarm, "OnCarAlarmEnd", light_name, "HideSprite", "", 0.0, -1);
		EntityOutputs.AddOutput(prop_car_alarm, "OnCarAlarmEnd", headlight_name, "LightOff", "", 0.0, -1);
		EntityOutputs.AddOutput(prop_car_alarm, "OnCarAlarmEnd", info_remarkable_name, "Kill", "", 0.0, -1);
		EntityOutputs.AddOutput(prop_car_alarm, "OnCarAlarmChirpStart", chirp_sound_name, "PlaySound", "", 0.2, -1);
		EntityOutputs.AddOutput(prop_car_alarm, "OnCarAlarmChirpStart", light_name, "ShowSprite", "", 0.2, -1);
		EntityOutputs.AddOutput(prop_car_alarm, "OnCarAlarmChirpEnd", light_name, "HideSprite", "", 0.7, -1);
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Entity <- function(Player, PlayerID, args, length, text)
{
	EventLib.OnChatTriggers.Player.AdminCommands_Entity(Player, PlayerID, args, length, text);
}