/*
	Ladder Spawner by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

if(!("LadderSpawner" in getroottable()))
	::LadderSpawner <- false;

if(!::LadderSpawner)
{
	::LadderSpawner = true;
	return;
}

::LadderSpawner = false;

local map = Director.GetMapName();

local Table = ::HelperLib.LoadTable("LadderSpawner/maps/" + map);
if(Table == null)
	return;

local ent;
local ladder_nav;

local ladders = {};
NavMesh.GetAllLadders(ladders);

local models = {};
foreach(name, nav in ladders)
{
	ent = nav.GetLadderEntity();
	if(ent)
		models[ent.GetModelName()] <- nav;
}

foreach(targetname, kvs in Table)
{
	if(!("model" in kvs))
	{
		printl("**");
		printl("LADDER SPAWN ERROR: keyvalue \"model\" is necessary for \"func_simpleladder\"...skip spawning...");
		printl("**");
		continue;
	}
	
	if(!(kvs.model in models))
	{
		printl("**");
		printl("LADDER SPAWN ERROR: invalid model name \"" + kvs.model + "\" for \"func_simpleladder\"...skip spawning...");
		printl("**");
		continue;
	}
	
	ladder_nav = models[kvs.model];
	
	if(!("origin" in kvs))
		kvs.origin <- Vector(0,0,0);
	
	if(!("normal" in kvs))
		kvs.normal <- NetProps.GetPropVector(ladder_nav.GetLadderEntity(), "m_climbableNormal");
	
	switch(typeof(kvs.normal))
	{
		case "Vector":
		{
			break;
		}
		case "table":
		{
			if("x" in kvs.normal && "y" in kvs.normal && "z" in kvs.normal)
			{
				kvs.normal = Vector(kvs.normal.x.tofloat(), kvs.normal.y.tofloat(), kvs.normal.z.tofloat());
			}
			else
			{
				printl("**");
				printl("LADDER SPAWN WARNING: invalid normal, use (1,0,0) instead...");
				printl("**");
				kvs.normal = Vector(1,0,0);
			}
			
			break;
		}
		case "string":
		{
			local vec = split(kvs.normal, " ");
			if(!vec || vec.len() != 3)
			{
				printl("**");
				printl("LADDER SPAWN WARNING: invalid normal, use (1,0,0) instead...");
				printl("**");
				kvs.normal = Vector(1,0,0);
			}
			else
			{
				kvs.normal = Vector(vec[0].tofloat(), vec[1].tofloat(), vec[2].tofloat());
			}
			
			break;
		}
		case "array":
		{
			if(0 in kvs.normal && 1 in kvs.normal && 2 in kvs.normal)
			{
				kvs.normal = Vector(kvs.normal[0].tofloat(), kvs.normal[1].tofloat(), kvs.normal[2].tofloat());
			}
			else
			{
				printl("**");
				printl("LADDER SPAWN WARNING: invalid normal, use (1,0,0) instead...");
				printl("**");
				kvs.normal = Vector(1,0,0);
			}
			
			break;
		}
		default:
		{
			printl("**");
			printl("LADDER SPAWN WARNING: invalid normal, use (1,0,0) instead...");
			printl("**");
			kvs.normal = Vector(1,0,0);
			
			break;
		}
	}
	
	kvs.targetname <- targetname;
	
	ent = SpawnEntityFromTable("func_simpleladder", kvs);
	
	if(ent)
	{
		NetProps.SetPropVector(ent, "m_climbableNormal", kvs.normal);
	}
}