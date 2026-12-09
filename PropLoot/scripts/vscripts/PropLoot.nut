/*
	Prop Loot by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::PropLoot <-
{
	Settings = 
	{
		PropsToCheck =
		{
			["models/props_junk/wood_crate001a.mdl"] = "slot0",
			["models/props_junk/wood_crate002a.mdl"] = "slot0",
		}
		FilesToLoad =
		{
			slot0 = ["groups", "groups1"]
		}
		BreakPrint = 0
	}
	
	Groups =
	{
		slot0 = 
		{
			none =
			{
				weight = 100
				ents =
				[
				]
			}
			junk1 =
			{
				weight = 100
				ents =
				[
					{type = "prop", mdl = "models/props_junk/cardboard_box03.mdl", pos = Vector(0.0, 0.0, 9.0), ang = QAngle(0.0, 90.0, 0.0)},
				]
			}
			junk2 =
			{
				weight = 100
				ents =
				[
					{type = "prop", mdl = "models/props_junk/cardboard_box05.mdl"},
					{type = "prop", mdl = "models/props_junk/cardboard_box05.mdl"},
					{type = "prop", mdl = "models/props_junk/cardboard_box05.mdl"},
				]
			}
			junk3 =
			{
				weight = 100
				ents =
				[
					{type = "prop", mdl = "models/props_junk/cardboard_box07.mdl"},
					{type = "prop", mdl = "models/props_junk/cardboard_box07.mdl"},
					{type = "prop", mdl = "models/props_junk/cardboard_box07.mdl"},
				]
			}
			junk4 =
			{
				weight = 100
				ents =
				[
					{type = "prop", mdl = "models/props_junk/garbage_plasticbottle001a.mdl"},
					{type = "prop", mdl = "models/props_junk/garbage_plasticbottle002a.mdl"},
					{type = "prop", mdl = "models/props_junk/garbage_plasticbottle003a.mdl"},
				]
			}
			junk5 =
			{
				weight = 100
				ents =
				[
					{type = "prop", mdl = "models/props_debris/paintbucket01.mdl"},
					{type = "prop", mdl = "models/props_junk/metal_paintcan001a.mdl"},
					{type = "prop", mdl = "models/props_junk/metal_paintcan001b.mdl"},
					{type = "prop", mdl = "models/props_junk/garbage_spraypaintcan01a.mdl"},
				]
			}
			junk6 =
			{
				weight = 100
				ents =
				[
					{type = "prop", mdl = "models/props_lab/monitor02.mdl"},
					{type = "prop", mdl = "models/props_lab/harddrive01.mdl"},
					{type = "prop", mdl = "models/props_lab/harddrive02.mdl"},
					{type = "prop", mdl = "models/props/cs_office/computer_caseb_p9.mdl"},
					{type = "prop", mdl = "models/props/cs_office/computer_caseb_p9a.mdl"},
					{type = "prop", mdl = "models/props_lab/powerbox02d.mdl"},
					{type = "prop", mdl = "models/props_lab/reciever01a.mdl"},
					{type = "prop", mdl = "models/props_lab/reciever01b.mdl"},
					{type = "prop", mdl = "models/props_lab/reciever01d.mdl"},
				]
			}
			junk7 =
			{
				weight = 100
				ents =
				[
					{type = "prop", mdl = "models/props_unique/airport/luggage1.mdl"},
					{type = "prop", mdl = "models/props_unique/airport/luggage2.mdl"},
					{type = "prop", mdl = "models/props_unique/airport/luggage3.mdl"},
					{type = "prop", mdl = "models/props_unique/airport/luggage4.mdl"},
					{type = "prop", mdl = "models/props/cs_office/paper_towels.mdl"},
				]
			}
			healing1 =
			{
				weight = 5
				ents =
				[
					{type = "prop", mdl = "models/props_debris/paintbucket01.mdl"},
					{type = "prop", mdl = "models/props_junk/metal_paintcan001a.mdl"},
					{type = "prop", mdl = "models/props_junk/metal_paintcan001b.mdl"},
					{type = "prop", mdl = "models/props_junk/garbage_spraypaintcan01a.mdl"},
					{type = "weapon", name = "weapon_first_aid_kit"},
					{type = "weapon", name = "weapon_defibrillator"},
				]
			}
			medicine1 =
			{
				weight = 10
				ents =
				[
					{type = "prop", mdl = "models/props/cs_office/paper_towels.mdl"},
					{type = "prop", mdl = "models/props/cs_office/paper_towels.mdl"},
					{type = "weapon", name = "weapon_pain_pills"},
					{type = "weapon", name = "weapon_adrenaline"},
				]
			}
			grenade1 =
			{
				weight = 10
				ents =
				[
					{type = "prop", mdl = "models/props_junk/cardboard_box05.mdl"},
					{type = "prop", mdl = "models/props_junk/cardboard_box05.mdl"},
					{type = "prop", mdl = "models/props_junk/cardboard_box05.mdl"},
					{type = "weapon", name = "weapon_molotov"},
					{type = "weapon", name = "weapon_pipe_bomb"},
					{type = "weapon", name = "weapon_vomitjar"},
				]
			}
			pistol1 =
			{
				weight = 10
				ents =
				[
					{type = "prop", mdl = "models/props_junk/cardboard_box05.mdl"},
					{type = "weapon", name = "weapon_pistol"},
					{type = "weapon", name = "weapon_pistol_magnum"},
				]
			}
			melee1 =
			{
				weight = 5
				ents =
				[
					{type = "prop", mdl = "models/props_junk/cardboard_box03.mdl"},
					{type = "weapon", name = "weapon_melee"},
					{type = "weapon", name = "weapon_melee", melee = "any"},
				]
			}
			melee2 =
			{
				weight = 1
				ents =
				[
					{type = "prop", mdl = "models/items/l4d_gift.mdl"},
					{type = "weapon", name = "weapon_melee", melee = "fireaxe"},
					{type = "weapon", name = "weapon_melee", melee = "fireaxe"},
					{type = "weapon", name = "weapon_melee", melee = "katana"},
					{type = "weapon", name = "weapon_melee", melee = "katana"},
				]
			}
			smg1 =
			{
				weight = 10
				ents =
				[
					{type = "prop", mdl = "models/props_unique/airport/luggage1.mdl"},
					{type = "prop", mdl = "models/props_unique/airport/luggage2.mdl"},
					{type = "weapon", name = "weapon_smg", ammo = [0, 650], clip = [0, 50]},
					{type = "weapon", name = "weapon_smg_silenced", ammo = [0, 650], clip = [0, 50]},
					{type = "weapon", name = "weapon_smg_mp5", ammo = [0, 650], clip = [0, 50]},
				]
			}
			smg_upgrade1 =
			{
				weight = 5
				ents =
				[
					{type = "prop", mdl = "models/props_unique/airport/luggage3.mdl"},
					{type = "prop", mdl = "models/props_unique/airport/luggage4.mdl"},
					{type = "weapon", name = "weapon_smg", ammo = 50, clip = 50, upgrade = 5, ammo_upgrade = [0, 50]},
					{type = "weapon", name = "weapon_smg_silenced", ammo = 50, clip = 50, upgrade = 5, ammo_upgrade = [0, 50]},
					{type = "weapon", name = "weapon_smg_mp5", ammo = 50, clip = 50, upgrade = 5, ammo_upgrade = [0, 50]},
				]
			}
			upgrade1 =
			{
				weight = 5
				ents =
				[
					{type = "weapon", name = "upgrade_laser_sight", pos = Vector(0.0, 0.0, -10.0)},
					{type = "weapon", name = "upgrade_ammo_explosive", pos = Vector(0.0, 0.0, 10.0)},
					{type = "weapon", name = "upgrade_ammo_incendiary", pos = Vector(0.0, 0.0, 30.0)},
				]
			}
			ammo1 = 
			{
				weight = 5
				ents =
				[
					{type = "weapon", name = "weapon_ammo"},
					{type = "weapon", name = "weapon_ammo", mdl = "models/props_unique/airport/luggage4.mdl"},
				]
			}
			carryable1 =
			{
				weight = 10
				ents =
				[
					{type = "weapon", name = "weapon_gascan"},
					{type = "weapon", name = "weapon_fireworkcrate"},
					{type = "weapon", name = "weapon_propanetank"},
					{type = "weapon", name = "weapon_oxygentank"},
				]
			}
			gnome1 =
			{
				weight = 1
				ents =
				[
					{type = "weapon", name = "weapon_gnome"},
				]
			}
			ragdoll1 =
			{
				weight = 5
				ents =
				[
					{type = "ragdoll", mdl = "models/infected/limbs/exploded_boomer_steak1.mdl"},
					{type = "ragdoll", mdl = "models/infected/limbs/exploded_boomer_steak2.mdl"},
					{type = "ragdoll", mdl = "models/infected/limbs/exploded_boomer_steak3.mdl"},
				]
			}
			ragdoll2 =
			{
				weight = 5
				ents =
				[
					{type = "ragdoll", mdl = "models/infected/limbs/exploded_boomer.mdl"},
				]
			}
		}
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("PropLoot/Settings");
		if (Table == null)
		{
			local Array =
			[
				"PropsToCheck ="
				"{"
				"	[\"models/props_junk/wood_crate001a.mdl\"] = \"slot0\","
				"	[\"models/props_junk/wood_crate002a.mdl\"] = \"slot0\","
				"}"
				"FilesToLoad ="
				"{"
				"	slot0 = [\"groups\", \"groups1\"]"
				"}"
				"BreakPrint = 0"
			]
			
			HelperLib.SaveTable("PropLoot/Settings", {}, Array);
		}
		else
		{
			PropLoot.Settings.PropsToCheck.clear();
			PropLoot.Settings.FilesToLoad.clear();
			PropLoot.Groups.clear();
			
			foreach(name, value in Table)
			{
				if(name in PropLoot.Settings)
				{
					PropLoot.Settings[name] = value;
				}
			}
		}
		
		if(FileToString("PropLoot/Groups.tbl") == null)
		{
			local Array = 
			[
				"none ="
				"{"
				"	weight = 100"
				"	ents ="
				"	["
				"	]"
				"}"
				"junk1 ="
				"{"
				"	weight = 100"
				"	ents ="
				"	["
				"		{type = \"prop\", mdl = \"models/props_junk/cardboard_box03.mdl\", pos = Vector(0.0, 0.0, 9.0), ang = QAngle(0.0, 90.0, 0.0)},"
				"	]"
				"}"
				"junk2 ="
				"{"
				"	weight = 100"
				"	ents ="
				"	["
				"		{type = \"prop\", mdl = \"models/props_junk/cardboard_box05.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_junk/cardboard_box05.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_junk/cardboard_box05.mdl\"},"
				"	]"
				"}"
				"junk3 ="
				"{"
				"	weight = 100"
				"	ents ="
				"	["
				"		{type = \"prop\", mdl = \"models/props_junk/cardboard_box07.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_junk/cardboard_box07.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_junk/cardboard_box07.mdl\"},"
				"	]"
				"}"
				"junk4 ="
				"{"
				"	weight = 100"
				"	ents ="
				"	["
				"		{type = \"prop\", mdl = \"models/props_junk/garbage_plasticbottle001a.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_junk/garbage_plasticbottle002a.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_junk/garbage_plasticbottle003a.mdl\"},"
				"	]"
				"}"
				"junk5 ="
				"{"
				"	weight = 100"
				"	ents ="
				"	["
				"		{type = \"prop\", mdl = \"models/props_debris/paintbucket01.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_junk/metal_paintcan001a.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_junk/metal_paintcan001b.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_junk/garbage_spraypaintcan01a.mdl\"},"
				"	]"
				"}"
				"junk6 ="
				"{"
				"	weight = 100"
				"	ents ="
				"	["
				"		{type = \"prop\", mdl = \"models/props_lab/monitor02.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_lab/harddrive01.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_lab/harddrive02.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props/cs_office/computer_caseb_p9.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props/cs_office/computer_caseb_p9a.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_lab/powerbox02d.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_lab/reciever01a.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_lab/reciever01b.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_lab/reciever01d.mdl\"},"
				"	]"
				"}"
				"junk7 ="
				"{"
				"	weight = 100"
				"	ents ="
				"	["
				"		{type = \"prop\", mdl = \"models/props_unique/airport/luggage1.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_unique/airport/luggage2.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_unique/airport/luggage3.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_unique/airport/luggage4.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props/cs_office/paper_towels.mdl\"},"
				"	]"
				"}"
				"healing1 ="
				"{"
				"	weight = 5"
				"	ents ="
				"	["
				"		{type = \"prop\", mdl = \"models/props_debris/paintbucket01.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_junk/metal_paintcan001a.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_junk/metal_paintcan001b.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_junk/garbage_spraypaintcan01a.mdl\"},"
				"		{type = \"weapon\", name = \"weapon_first_aid_kit\"},"
				"		{type = \"weapon\", name = \"weapon_defibrillator\"},"
				"	]"
				"}"
				"medicine1 ="
				"{"
				"	weight = 10"
				"	ents ="
				"	["
				"		{type = \"prop\", mdl = \"models/props/cs_office/paper_towels.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props/cs_office/paper_towels.mdl\"},"
				"		{type = \"weapon\", name = \"weapon_pain_pills\"},"
				"		{type = \"weapon\", name = \"weapon_adrenaline\"},"
				"	]"
				"}"
				"grenade1 ="
				"{"
				"	weight = 10"
				"	ents ="
				"	["
				"		{type = \"prop\", mdl = \"models/props_junk/cardboard_box05.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_junk/cardboard_box05.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_junk/cardboard_box05.mdl\"},"
				"		{type = \"weapon\", name = \"weapon_molotov\"},"
				"		{type = \"weapon\", name = \"weapon_pipe_bomb\"},"
				"		{type = \"weapon\", name = \"weapon_vomitjar\"},"
				"	]"
				"}"
				"pistol1 ="
				"{"
				"	weight = 10"
				"	ents ="
				"	["
				"		{type = \"prop\", mdl = \"models/props_junk/cardboard_box05.mdl\"},"
				"		{type = \"weapon\", name = \"weapon_pistol\"},"
				"		{type = \"weapon\", name = \"weapon_pistol_magnum\"},"
				"	]"
				"}"
				"melee1 ="
				"{"
				"	weight = 5"
				"	ents ="
				"	["
				"		{type = \"prop\", mdl = \"models/props_junk/cardboard_box03.mdl\"},"
				"		{type = \"weapon\", name = \"weapon_melee\"},"
				"		{type = \"weapon\", name = \"weapon_melee\", melee = \"any\"},"
				"	]"
				"}"
				"melee2 ="
				"{"
				"	weight = 1"
				"	ents ="
				"	["
				"		{type = \"prop\", mdl = \"models/items/l4d_gift.mdl\"},"
				"		{type = \"weapon\", name = \"weapon_melee\", melee = \"fireaxe\"},"
				"		{type = \"weapon\", name = \"weapon_melee\", melee = \"fireaxe\"},"
				"		{type = \"weapon\", name = \"weapon_melee\", melee = \"katana\"},"
				"		{type = \"weapon\", name = \"weapon_melee\", melee = \"katana\"},"
				"	]"
				"}"
				"smg1 ="
				"{"
				"	weight = 10"
				"	ents ="
				"	["
				"		{type = \"prop\", mdl = \"models/props_unique/airport/luggage1.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_unique/airport/luggage2.mdl\"},"
				"		{type = \"weapon\", name = \"weapon_smg\", ammo = [0, 650], clip = [0, 50]},"
				"		{type = \"weapon\", name = \"weapon_smg_silenced\", ammo = [0, 650], clip = [0, 50]},"
				"		{type = \"weapon\", name = \"weapon_smg_mp5\", ammo = [0, 650], clip = [0, 50]},"
				"	]"
				"}"
				"smg_upgrade1 ="
				"{"
				"	weight = 5"
				"	ents ="
				"	["
				"		{type = \"prop\", mdl = \"models/props_unique/airport/luggage3.mdl\"},"
				"		{type = \"prop\", mdl = \"models/props_unique/airport/luggage4.mdl\"},"
				"		{type = \"weapon\", name = \"weapon_smg\", ammo = 50, clip = 50, upgrade = 5, ammo_upgrade = [0, 50]},"
				"		{type = \"weapon\", name = \"weapon_smg_silenced\", ammo = 50, clip = 50, upgrade = 5, ammo_upgrade = [0, 50]},"
				"		{type = \"weapon\", name = \"weapon_smg_mp5\", ammo = 50, clip = 50, upgrade = 5, ammo_upgrade = [0, 50]},"
				"	]"
				"}"
				"upgrade1 ="
				"{"
				"	weight = 5"
				"	ents ="
				"	["
				"		{type = \"weapon\", name = \"upgrade_laser_sight\", pos = Vector(0.0, 0.0, -10.0)},"
				"		{type = \"weapon\", name = \"upgrade_ammo_explosive\", pos = Vector(0.0, 0.0, 10.0)},"
				"		{type = \"weapon\", name = \"upgrade_ammo_incendiary\", pos = Vector(0.0, 0.0, 30.0)},"
				"	]"
				"}"
				"ammo1 ="
				"{"
				"	weight = 5"
				"	ents ="
				"	["
				"		{type = \"weapon\", name = \"weapon_ammo\"},"
				"		{type = \"weapon\", name = \"weapon_ammo\", mdl = \"models/props_unique/airport/luggage4.mdl\"},"
				"	]"
				"}"
				"carryable1 ="
				"{"
				"	weight = 10"
				"	ents ="
				"	["
				"		{type = \"weapon\", name = \"weapon_gascan\"},"
				"		{type = \"weapon\", name = \"weapon_fireworkcrate\"},"
				"		{type = \"weapon\", name = \"weapon_propanetank\"},"
				"		{type = \"weapon\", name = \"weapon_oxygentank\"},"
				"	]"
				"}"
				"gnome1 ="
				"{"
				"	weight = 1"
				"	ents ="
				"	["
				"		{type = \"weapon\", name = \"weapon_gnome\"},"
				"	]"
				"}"
				"ragdoll1 ="
				"{"
				"	weight = 5"
				"	ents ="
				"	["
				"		{type = \"ragdoll\", mdl = \"models/infected/limbs/exploded_boomer_steak1.mdl\"},"
				"		{type = \"ragdoll\", mdl = \"models/infected/limbs/exploded_boomer_steak2.mdl\"},"
				"		{type = \"ragdoll\", mdl = \"models/infected/limbs/exploded_boomer_steak3.mdl\"},"
				"	]"
				"}"
				"ragdoll2 ="
				"{"
				"	weight = 5"
				"	ents ="
				"	["
				"		{type = \"ragdoll\", mdl = \"models/infected/limbs/exploded_boomer.mdl\"},"
				"	]"
				"}"
			]
			
			HelperLib.SaveTable("PropLoot/Groups", {}, Array);
		}
		
		if(FileToString("PropLoot/Groups1.tbl") == null)
		{
			StringToFile("PropLoot/Groups1.tbl", "{\n\n}\n");
		}
		
		if(typeof(PropLoot.Settings.PropsToCheck) != "table")
		{
			PropLoot.Settings.PropsToCheck = {};
		}
		
		if(typeof(PropLoot.Settings.FilesToLoad) != "table")
		{
			PropLoot.Settings.FilesToLoad = {};
		}
		
		foreach(slot, paths in PropLoot.Settings.FilesToLoad)
		{
			if(typeof(paths) != "array")
				paths = [paths];
			
			foreach(i, path in paths)
			{
				Table = HelperLib.LoadTable("PropLoot/" + path);
				
				if(Table != null)
				{
					if(!(slot in PropLoot.Groups))
						PropLoot.Groups[slot] <- {};
					
					foreach(name, tbl in Table)
					{
						if(typeof(tbl) == "table" && "weight" in tbl && "ents" in tbl)
						{
							PropLoot.Groups[slot][name] <- tbl;
						}
					}
				}
			}
		}
		
		delete LoadSettings;
	}
	
	WeightCache = 
	{
		slot0 =
		{
			total = 0
			threshold = []
			names = []
		}
	}
	
	GetGroupTable = function(model)
	{
		if(!(model in this.Settings.PropsToCheck))
			return null;
		
		local where = this.Settings.PropsToCheck[model];
		
		if(!(where in this.WeightCache) || this.WeightCache[where].total <= 0)
		{
			return null;
		}
		
		local num = RandomInt(1, this.WeightCache[where].total);
		local name = null;
		foreach(i, t in this.WeightCache[where].threshold)
		{
			if(num <= t)
			{
				name = this.WeightCache[where].names[i];
				break;
			}
		}
		
		if(name && name in this.Groups[where])
		{
			return this.Groups[where][name];
		}
		
		return null;
	}
}

::PropLootEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		PropLoot.LoadSettings();
		
		local max_int;
		try
		{
			max_int = (1<<((_intsize_<<3)-1))-1;
		}
		catch(x)
		{
			max_int = 2147483647;
		}
		
		local w = PropLoot.WeightCache;
		
		local LoadCache = !("CacheLib" in getroottable() && "Melees" in ::CacheLib);
		
		foreach(a, b in PropLoot.Groups)
		{
			w[a] <-
			{
				total = 0
				threshold = []
				names = []
			}
			
			foreach(c, d in b)
			{
				w[a].total += d.weight;
				if(w[a].total < 0)
				{
					error("\n********\n");
					error(format("[PropLoot] The total weight exceeds %d!", max_int));
					error("\n********\n");
					break;
				}
				
				w[a].threshold.append(w[a].total);
				w[a].names.append(c);
				
				foreach(e, f in d.ents)
				{
					if("mdl" in f)
					{
						if(!IsModelPrecached(f.mdl))
						{
							PrecacheModel(f.mdl);
						}
					}
					
					if(LoadCache)
					{
						if("name" in f && f.name == "weapon_melee")
						{
							IncludeScript("CacheLib/Melees");
							LoadCache = false;
						}
					}
				}
			}
		}
		
		local prob = FileToString("PropLoot/probabilities.txt");
		if(prob == null)
		{
			local max_length = 0;
			local len;
			local tbl = {};
			local group;
			
			foreach(mdl, s in PropLoot.Settings.PropsToCheck)
			{
				tbl[mdl] <- [];
				
				if(s in PropLoot.Groups)
				{
					group = PropLoot.Groups[s];
					
					foreach(a, b in group)
					{
						len = a.len();
						if(len > max_length)
							max_length = len;
					}
					
					foreach(a, b in group)
					{
						tbl[mdl].append(format("%-" + max_length.tostring() + "s = %9.6f %%", a, b.weight.tofloat()/w[s].total.tofloat()*100.0))
					}
					
					tbl[mdl].sort();
				}
			}
			
			local text = "\n※Delete this file and reload the map to recalculate the probabilities※\n"
			
			foreach(a, b in tbl)
			{
				text += "\n\"" + a + "\":";
				
				if(0 in b)
				{
					foreach(c, d in b)
					{
						text += "\n" + d;
					}
				}
				else
				{
					text += "\n(none)"
				}
				
				text += "\n";
			}
			
			StringToFile("PropLoot/probabilities.txt", text);
		}
		
		PropLootEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_break_prop = function (params)
	{
		if(!("entindex" in params))
			return;
		
		local ent = EntIndexToHScript(params.entindex);
		if(!ent)
			return;
		
		if(this.Settings.BreakPrint)
		{
			printl("prop broken:");
			printl(format("classname: \"%s\"", ent.GetClassname()));
			printl(format("model: \"%s\"", ent.GetModelName()));
			printl("-");
		}
		
		local ent_model = ent.GetModelName();
		local group = this.GetGroupTable(ent_model);
		if(group == null)
			return;
		
		local pos = ent.GetCenter();
		local ang = ent.GetAngles();
		local item, item_pos, item_ang, item_skin;
		
		foreach(i, tbl in group.ents)
		{
			if(!("type" in tbl))
				continue;
			
			item_pos = "pos" in tbl ? pos + ang.Forward().Scale(tbl.pos.x) + ang.Left().Scale(tbl.pos.y) + ang.Up().Scale(tbl.pos.z) : pos;
			item_ang = "ang" in tbl ? (ang + tbl.ang).ToKVString() : ang.ToKVString();
			item_skin = "skin" in tbl ? (typeof(tbl.skin) == "array" ? RandomInt(tbl.skin[0], tbl.skin[1]) : tbl.skin) : 0;
			
			switch(tbl.type)
			{
				case "prop":
				{
					if(!("mdl" in tbl))
						break;
					
					item = SpawnEntityFromTable("prop_physics_override", 
					{
						origin = item_pos
						angles = item_ang
						model = tbl.mdl
						skin = item_skin
						solid = 0
						spawnflags = 8196
						disableshadows = 1
					});
					
					if(item)
					{
						DoEntFire("!self", "RunScriptCode", @"
						NetProps.SetPropInt(self, ""m_nRenderFX"", RENDERFX_FADE_FAST);
						DoEntFire(""!self"", ""Kill"", """", 1.0, null, self);
						", 10.0, null, item);
						
						item.ApplyAbsVelocityImpulse(Vector(RandomFloat(-50.0, 50.0), RandomFloat(-50.0, 50.0), RandomFloat(0.0, 200.0)));
						item.ApplyLocalAngularVelocityImpulse(Vector(RandomFloat(0.0, 100.0), RandomFloat(0.0, 100.0), 0.0));
					}
					
					break;
				}
				case "ragdoll":
				{
					if(!("mdl" in tbl))
						break;
					
					item = SpawnEntityFromTable("prop_ragdoll", 
					{
						origin = item_pos
						angles = item_ang
						model = tbl.mdl
						skin = item_skin
						solid = 0
						spawnflags = 4
						disableshadows = 1
					});
					
					if(item)
					{
						DoEntFire("!self", "FadeAndRemove", "1.0", 10.0, null, item);
						
						item.ApplyAbsVelocityImpulse(Vector(RandomFloat(-50.0, 50.0), RandomFloat(-50.0, 50.0), RandomFloat(0.0, 200.0)));
						item.ApplyLocalAngularVelocityImpulse(Vector(RandomFloat(0.0, 100.0), RandomFloat(0.0, 100.0), 0.0));
					}
					
					break;
				}
				case "weapon":
				{
					if(!("name" in tbl))
						break;
					
					local weapon_type = 0;
					
					switch(tbl.name)
					{
						case "weapon_melee":
						{
							if(!("melee" in tbl) || tbl.melee == "any")
							{
								item = SpawnEntityFromTable("weapon_melee_spawn", 
								{
									origin = item_pos
									angles = item_ang
									weaponskin = item_skin
									melee_weapon = "any"
									solid = 0
									count = 1
									spawnflags = 1
								});
							}
							else
							{
								if(::CacheLib.ValidateMelee(tbl.melee))
								{
									item = SpawnEntityFromTable("weapon_melee", 
									{
										origin = item_pos
										angles = item_ang
										skin = item_skin
										melee_script_name = tbl.melee
									});
								}
								else
								{
									item = null;
								}
							}
							
							break;
						}
						case "upgrade_laser_sight": case "upgrade_ammo_incendiary": case "upgrade_ammo_explosive": 
						{
							item = SpawnEntityFromTable(tbl.name, 
							{
								origin = item_pos
								angles = item_ang
								weaponskin = item_skin
								spawnflags = 1
							});
							
							weapon_type = 1;
							
							break;
						}
						case "weapon_ammo": case "ammo":
						{
							item = SpawnEntityFromTable("weapon_ammo_spawn", 
							{
								origin = item_pos
								angles = item_ang
								model = "mdl" in tbl ? tbl.mdl : "models/props/terror/ammo_stack.mdl"
								weaponskin = item_skin
								spawnflags = 1
							});
							
							break;
						}
						case "weapon_gascan":
						{
							item = SpawnEntityFromTable("prop_physics", 
							{
								origin = item_pos
								angles = item_ang
								model = "models/props_junk/gascan001a.mdl"
								skin = item_skin
							});
							
							weapon_type = 2;
							
							break;
						}
						case "weapon_fireworkcrate":
						{
							item = SpawnEntityFromTable("prop_physics", 
							{
								origin = item_pos
								angles = item_ang
								model = "models/props_junk/explosive_box001.mdl"
								skin = item_skin
							});
							
							weapon_type = 2;
							
							break;
						}
						case "weapon_propanetank":
						{
							item = SpawnEntityFromTable("prop_physics", 
							{
								origin = item_pos
								angles = item_ang
								model = "models/props_junk/propanecanister001a.mdl"
								skin = item_skin
							});
							
							weapon_type = 2;
							
							break;
						}
						case "weapon_oxygentank":
						{
							item = SpawnEntityFromTable("prop_physics", 
							{
								origin = item_pos
								angles = item_ang
								model = "models/props_equipment/oxygentank01.mdl"
								skin = item_skin
							});
							
							weapon_type = 2;
							
							break;
						}
						default:
						{
							item = SpawnEntityFromTable(tbl.name, 
							{
								origin = item_pos
								angles = item_ang
								skin = item_skin
							});
							
							break;
						}
					}
					
					if(item)
					{
						item.ApplyAbsVelocityImpulse(Vector(RandomFloat(-50.0, 50.0), RandomFloat(-50.0, 50.0), RandomFloat(0.0, 200.0)));
						item.ApplyLocalAngularVelocityImpulse(Vector(RandomFloat(0.0, 100.0), RandomFloat(0.0, 100.0), 0.0));
						
						if(weapon_type == 1)
						{
							DoEntFire("!self", "RunScriptCode", @"
							self.SetVelocity(Vector(0.0,0.0,0.0));
							local ang = self.GetAngles();
							ang.x = 0.0;
							ang.z = 0.0;
							self.SetAngles(ang);
							", 5.0, null, item);
							
							DoEntFire("!self", "RunScriptCode", @"
							self.SetVelocity(Vector(0.0,0.0,0.0));
							local ang = self.GetAngles();
							ang.x = 0.0;
							ang.z = 0.0;
							self.SetAngles(ang);
							", 10.0, null, item);
						}
						else if(weapon_type == 2)
						{
							NetProps.SetPropInt(item, "m_takedamage", 0);
							NetProps.SetPropInt(item, "m_CollisionGroup", COLLISION_GROUP_WEAPON);
							
							DoEntFire("!self", "RunScriptCode", @"
							NetProps.SetPropInt(self, ""m_takedamage"", 2);
							", 2.0, null, item);
						}
						
						if("ammo" in tbl)
						{
							if(NetProps.HasProp(item, "m_iExtraPrimaryAmmo"))
							{
								local reserve = typeof(tbl.ammo) == "array" ? RandomInt(tbl.ammo[0], tbl.ammo[1]) : tbl.ammo;
								if(reserve > 0)
								{
									NetProps.SetPropInt(item, "m_iExtraPrimaryAmmo", reserve);
								}
							}
						}
						if("clip" in tbl)
						{
							if("SetClip1" in item)
							{
								local clip = typeof(tbl.clip) == "array" ? RandomInt(tbl.clip[0], tbl.clip[1]) : tbl.clip;
								if(clip >= 0)
								{
									item.SetClip1(clip);
								}
							}
						}
						if("upgrade" in tbl)
						{
							if(NetProps.HasProp(item, "m_upgradeBitVec"))
							{
								NetProps.SetPropInt(item, "m_upgradeBitVec", tbl.upgrade);
							}
						}
						if("ammo_upgrade" in tbl)
						{
							if(NetProps.HasProp(item, "m_upgradeBitVec"))
							{
								if(NetProps.GetPropInt(item, "m_upgradeBitVec") & 3)
								{
									local reserve_upgrade = typeof(tbl.ammo_upgrade) == "array" ? RandomInt(tbl.ammo_upgrade[0], tbl.ammo_upgrade[1]) : tbl.ammo_upgrade;
									if(reserve_upgrade > 0)
									{
										NetProps.SetPropInt(item, "m_nUpgradedPrimaryAmmoLoaded", reserve_upgrade);
									}
									else
									{
										NetProps.SetPropInt(item, "m_upgradeBitVec", NetProps.GetPropInt(item, "m_upgradeBitVec") & (~3));
									}
								}
							}
						}
					}
					
					break;
				}
			}
		}
	}.bindenv(::PropLoot)
}

__CollectEventCallbacks(::PropLootEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);