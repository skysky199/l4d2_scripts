/*
	Prop Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

if(!("PropModifier" in getroottable()))
	::PropModifier <- false;

if(!::PropModifier)
{
	::PropModifier = true;
	return;
}

::PropModifier = false;

//Load settings.
local Table = ::HelperLib.LoadTable("PropModifier/Settings");
if (Table == null)
{
	StringToFile("PropModifier/Settings.tbl", ""
	+ "{\n"
	+ "FilesToLoad =\n"
	+ "{\n"
	+ "	Spawn =\n"
	+ "	{\n"
	+ "		//[\"c1m1_hotel\"] = [\"c1m1_hotel\"],\n"
	+ "		//[\"c1m2_streets\"] = [\"c1m2_streets\", \"c1m2_streets_1\"],\n"
	+ "	}\n"
	+ "	Delete =\n"
	+ "	{\n"
	+ "		//[\"c1m1_hotel\"] = [\"c1m1_hotel\"],\n"
	+ "		//[\"c1m2_streets\"] = [\"c1m2_streets\", \"c1m2_streets_1\"],\n"
	+ "	}\n"
	+ "}\n"
	+ "}\n");

	Table = {FilesToLoad = {Spawn = {}, Delete = {}}}
}

if(!("FilesToLoad" in Table))
	Table.FilesToLoad <- {Spawn = {}, Delete = {}};

local map = Director.GetMapName();
local paths = {Spawn = [map], Delete = [map]};

if(map in Table.FilesToLoad.Spawn && typeof(Table.FilesToLoad.Spawn[map]) == "array")
{
	paths.Spawn = Table.FilesToLoad.Spawn[map];
}

if(map in Table.FilesToLoad.Delete && typeof(Table.FilesToLoad.Delete[map]) == "array")
{
	paths.Delete = Table.FilesToLoad.Delete[map];
}

//Delete entites.
foreach(i, path in paths.Delete)
{
	Table = ::HelperLib.LoadTable("PropModifier/Delete/" + path);
	if (Table == null)
	{
		if(FileToString("PropModifier/Delete/c2m3_coaster") == null)
		{
			StringToFile("PropModifier/Delete/c2m3_coaster.tbl", "{\n}\n");
		}
	}
	else
	{
		local GetHammerIDs = false;
		foreach(name, keyvalues in Table)
		{
			if(("hammerid" in keyvalues))
			{
				GetHammerIDs = true;
				break;
			}
		}
		
		local hammerids = {};
		local hammerid;
		if(GetHammerIDs)
		{
			local ent = null;
			while(ent = Entities.FindByClassname(ent, "*"))
			{
				hammerid = NetProps.GetPropInt(ent, "m_iHammerID");
				if(hammerid > 0)
				{
					hammerids[hammerid] <- ent;
				}
			}
		}
		
		local ent;
		local vec;
		local mdl;
		
		foreach(name, keyvalues in Table)
		{
			if(("hammerid" in keyvalues))
			{
				if(keyvalues.hammerid <= 0)
				{
					printl("**");
					printl("PROP DELETE ERROR: invalid hammerid...skip deleting...");
					printl("**");
				}
				else if(keyvalues.hammerid in hammerids)
				{
					if(hammerids[keyvalues.hammerid].IsValid())
					{
						hammerids[keyvalues.hammerid].Kill();
					}
				}
				else
				{
					printl("**");
					printl("PROP DELETE ERROR: hammerid-matched entity not found...skip deleting...");
					printl("**");
				}
			}
			else 
			{
				if("targetname" in keyvalues)
				{
					ent = null;
					while(ent = Entities.FindByName(ent, keyvalues.targetname))
					{
						if(ent.IsValid())
						{
							ent.Kill();
						}
					}
				}
				else if("classname" in keyvalues)
				{
					if("origin" in keyvalues)
					{
						switch(typeof(keyvalues.origin))
						{
							case "Vector":
							{
								break;
							}
							case "string":
							{
								vec = split(keyvalues.origin, " ");
								if(!vec || vec.len() != 3)
								{
									printl("**");
									printl("PROP DELETE WARNING: invalid origin, assume null...");
									printl("**");
									keyvalues.origin = null;
									continue;
								}
								
								keyvalues.origin = Vector(vec[0].tofloat(), vec[1].tofloat(), vec[2].tofloat());
								
								break;
							}
							default:
							{
								keyvalues.origin = null;
								break;
							}
						}
					}
					else
					{
						keyvalues.origin <- null;
					}
					
					mdl = "model" in keyvalues ? keyvalues.model : null;
					
					if(keyvalues.origin != null)
					{
						ent = Entities.FindByClassnameNearest(keyvalues.classname, keyvalues.origin, 10.0);
						if(ent)
						{
							if(!mdl)
							{
								ent.Kill();
							}
							else if(ent.GetModelName() == mdl)
							{
								ent.Kill();
							}
						}
					}
					else
					{
						while(ent = Entities.FindByClassname(ent, keyvalues.classname))
						{
							if(ent.IsValid())
							{
								if(!mdl)
								{
									ent.Kill();
								}
								else if(ent.GetModelName() == mdl)
								{
									ent.Kill();
								}
							}
						}
					}
				}
				else if("model" in keyvalues)
				{
					ent = null;
					while(ent = Entities.FindByModel(ent, keyvalues.model))
					{
						if(ent.IsValid())
						{
							ent.Kill();
						}
					}
				}
				else
				{
					printl("**");
					printl("PROP DELETE ERROR: \"classname\" or \"targetname\" or \"model\" keyvalue not found at \"" + name + "\"...skip deleting...");
					printl("**");
				}
			}
		}
	}
}

//Spawn entities.
foreach(i, path in paths.Spawn)
{
	Table = HelperLib.LoadTable("PropModifier/Spawn/" + path);
	if (Table == null)
	{
		if(FileToString("PropModifier/Spawn/c2m3_coaster.tbl") == null)
		{
			local Array = 
			[
				"prop_spawn_0 ="
				"{"
				"	classname = \"prop_dynamic_override\""
				"	origin = \"-2889.52 2607.39 212.00\""
				"	angles = \"720.00 1500.53 1440.00\""
				"	solid = 6"
				"	model = \"models/props_fairgrounds/snake.mdl\""
				"}"
			]
			
			HelperLib.SaveTable("PropModifier/Spawn/c2m3_coaster.tbl", {}, Array);
		}
	}
	else
	{
		local ent, vec, classname;
		local ladders = null;
		local models = null;
		
		foreach(targetname, keyvalues in Table)
		{
			if("origin" in keyvalues)
			{
				switch(typeof(keyvalues.origin))
				{
					case "Vector":
					{
						break;
					}
					case "string":
					{
						vec = split(keyvalues.origin, " ");
						if(!vec || vec.len() != 3)
						{
							printl("**");
							printl("PROP SPAWN WARNING: invalid origin, assume (0,0,0)...");
							printl("**");
							keyvalues.origin = Vector(0,0,0);
						}
						else
						{
							keyvalues.origin = Vector(vec[0].tofloat(), vec[1].tofloat(), vec[2].tofloat());
						}
						
						break;
					}
					default:
					{
						printl("**");
						printl("PROP SPAWN WARNING: invalid origin, assume (0,0,0)...");
						printl("**");
						keyvalues.origin = Vector(0,0,0);
						
						break;
					}
				}
			}
			
			if("angles" in keyvalues)
			{
				switch(typeof(keyvalues.angles))
				{
					case "QAngle":
					{
						break;
					}
					case "Vector":
					{
						keyvalues.angles <- QAngle(keyvalues.angles.x, keyvalues.angles.y, keyvalues.angles.z);
						
						break;
					}
					case "string":
					{
						vec = split(keyvalues.angles, " ");
						if(!vec || vec.len() != 3)
						{
							printl("**");
							printl("PROP SPAWN WARNING: invalid angles, assume (0,0,0)...");
							printl("**");
							keyvalues.angles = QAngle(0,0,0);
						}
						else
						{
							keyvalues.angles = QAngle(vec[0].tofloat(), vec[1].tofloat(), vec[2].tofloat());
						}
						
						break;
					}
					default:
					{
						printl("**");
						printl("PROP SPAWN WARNING: invalid angles, assume (0,0,0)...");
						printl("**");
						keyvalues.angles <- QAngle(0,0,0);
						
						break;
					}
				}
			}
			
			if("name" in keyvalues)//Entity Group
			{
				if("includepath" in keyvalues)
				{
					if(!IncludeScript(keyvalues.includepath, g_MapScript))
					{
						printl("**");
						printl("PROP SPAWN ERROR: entity group script not found at \"" + targetname + "\"...skip spawning...");
						printl("**");
						continue;
					}
				}
				else
				{
					printl("**");
					printl("PROP SPAWN ERROR: \"includepath\" not found at \"" + targetname + "\"...skip spawning...");
					printl("**");
					continue;
				}
				
				if(!("origin" in keyvalues))
					keyvalues.origin <- Vector(0,0,0);
				
				if(!("angles" in keyvalues))
					keyvalues.angles <- QAngle(0,0,0);
				
				ent = g_MapScript.GetEntityGroup(keyvalues.name);
				
				g_MapScript.SpawnSingleAt(ent, keyvalues.origin, keyvalues.angles);
			}
			else if("classname" in keyvalues)//Normal entity
			{
				classname = keyvalues.classname;
				delete keyvalues.classname;
				
				keyvalues.targetname <- targetname;
				
				if(classname == "func_simpleladder")
				{
					if(!("model" in keyvalues))
					{
						printl("**");
						printl("PROP SPAWN ERROR: keyvalue \"model\" is necessary for \"func_simpleladder\"...skip spawning...");
						printl("**");
					}
					else
					{
						if(ladders == null)
						{
							ladders = {};
							models = {};
							
							NavMesh.GetAllLadders(ladders);
							
							foreach(name, nav in ladders)
							{
								ent = nav.GetLadderEntity();
								if(ent)
									models[ent.GetModelName()] <- nav;
							}
						}
						
						if(!(keyvalues.model in models))
						{
							printl("**");
							printl("PROP SPAWN ERROR: invalid model name \"" + keyvalues.model + "\" for \"func_simpleladder\"...skip spawning...");
							printl("**");
							continue;
						}
						
						if(!("normal" in keyvalues))
							keyvalues.normal <- NetProps.GetPropVector(models[keyvalues.model].GetLadderEntity(), "m_climbableNormal");
						
						switch(typeof(keyvalues.normal))
						{
							case "Vector":
							{
								break;
							}
							case "table":
							{
								if("x" in keyvalues.normal && "y" in keyvalues.normal && "z" in keyvalues.normal)
								{
									keyvalues.normal = Vector(keyvalues.normal.x.tofloat(), keyvalues.normal.y.tofloat(), keyvalues.normal.z.tofloat());
								}
								else
								{
									printl("**");
									printl("PROP SPAWN WARNING: invalid normal, use (1,0,0) instead...");
									printl("**");
									keyvalues.normal = Vector(1,0,0);
								}
								
								break;
							}
							case "string":
							{
								vec = split(keyvalues.normal, " ");
								if(!vec || vec.len() != 3)
								{
									printl("**");
									printl("PROP SPAWN WARNING: invalid normal, use (1,0,0) instead...");
									printl("**");
									keyvalues.normal = Vector(1,0,0);
								}
								else
								{
									keyvalues.normal = Vector(vec[0].tofloat(), vec[1].tofloat(), vec[2].tofloat());
								}
								
								break;
							}
							case "array":
							{
								if(0 in keyvalues.normal && 1 in keyvalues.normal && 2 in keyvalues.normal)
								{
									keyvalues.normal = Vector(keyvalues.normal[0].tofloat(), keyvalues.normal[1].tofloat(), keyvalues.normal[2].tofloat());
								}
								else
								{
									printl("**");
									printl("PROP SPAWN WARNING: invalid normal, use (1,0,0) instead...");
									printl("**");
									keyvalues.normal = Vector(1,0,0);
								}
								
								break;
							}
							default:
							{
								printl("**");
								printl("PROP SPAWN WARNING: invalid normal, use (1,0,0) instead...");
								printl("**");
								keyvalues.normal = Vector(1,0,0);
								
								break;
							}
						}
						
						if("angles" in keyvalues)
							keyvalues.angles = keyvalues.angles.ToKVString();
						
						ent = SpawnEntityFromTable(classname, keyvalues);
						if(ent)
						{
							NetProps.SetPropVector(ent, "m_climbableNormal", keyvalues.normal);
						}
					}
				}
				else
				{
					if("model" in keyvalues)
					{
						if (!IsModelPrecached(keyvalues.model))
							PrecacheModel(keyvalues.model);
					}
					
					if("angles" in keyvalues)
						keyvalues.angles = keyvalues.angles.ToKVString();
					
					ent = SpawnEntityFromTable(classname, keyvalues);
				}
			}
			else
			{
				printl("**");
				printl("PROP SPAWN ERROR: \"classname\" not found at \"" + targetname + "\"...skip spawning...");
				printl("**");
			}
		}
	}
}