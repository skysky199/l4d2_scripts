/*
	Weapons Converter by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("TimerLib/TimerLib");
IncludeScript("HelperLib/HelperLib");
IncludeScript("CacheLib/IsFirstRound");

::WeaponsConverter <-
{
	Settings =
	{
		WeaponCount = [4 4]
		PistolCount = [4 4]
		MagnumCount = [4 4]
		MeleeCount = [1 1]
		GernadeCount = [1 1]
		StartCheckpoint = true
		EndCheckpoint = true
		Finale = true
		ValidateMelee = false
		ReplaceSame = false
		PrintConsole = false
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("WeaponsConverter/Settings");
		
		if (Table == null)
		{
			local Array =
			[
				"WeaponCount = [4 4]"
				"PistolCount = [4 4]"
				"MagnumCount = [4 4]"
				"MeleeCount = [1 1]"
				"GernadeCount = [1 1]"
				"StartCheckpoint = true"
				"EndCheckpoint = true"
				"Finale = true"
				"ValidateMelee = false"
				"ReplaceSame = false"
				"PrintConsole = false"
			]
			
			HelperLib.SaveTable("WeaponsConverter/Settings", {}, Array);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in WeaponsConverter.Settings)
				{
					if(typeof (value) == "array")
					{
						value[0] = value[0].tointeger();
						value[1] = value[1].tointeger();
						
						if(value[0] < 0)
							value[0] = 0;
						if(value[1] < 0)
							value[1] = 0;
						
						if(value[0] > value[1])
						{
							local temp = value[0];
							value[0] = value[1];
							value[1] = temp;
						}
					}
					
					WeaponsConverter.Settings[name] = value;
				}
			}
		}
		delete LoadSettings;
	}
	
	ConvertTable =
	{
		weapon_smg						= "weapon_smg"
		weapon_smg_silenced				= "weapon_smg_silenced"
		weapon_smg_mp5					= "weapon_smg_mp5"
		weapon_shotgun_chrome			= "weapon_shotgun_chrome"
		weapon_pumpshotgun				= "weapon_pumpshotgun"
		weapon_shotgun_spas				= "weapon_shotgun_spas"
		weapon_autoshotgun				= "weapon_autoshotgun"
		weapon_rifle					= "weapon_rifle"
		weapon_rifle_ak47				= "weapon_rifle_ak47"
		weapon_rifle_desert				= "weapon_rifle_desert"
		weapon_rifle_sg552				= "weapon_rifle_sg552"
		weapon_hunting_rifle			= "weapon_hunting_rifle"
		weapon_sniper_military			= "weapon_sniper_military"
		weapon_sniper_scout				= "weapon_sniper_scout"
		weapon_sniper_awp				= "weapon_sniper_awp"
		weapon_grenade_launcher			= "weapon_grenade_launcher"
		weapon_rifle_m60				= "weapon_rifle_m60"
		
		weapon_pistol					= "weapon_pistol"
		weapon_pistol_magnum			= "weapon_pistol_magnum"
		weapon_chainsaw					= "weapon_chainsaw"
		baseball_bat					= "baseball_bat"
		cricket_bat						= "cricket_bat"
		crowbar							= "crowbar"
		electric_guitar					= "electric_guitar"
		fireaxe							= "fireaxe"
		frying_pan						= "frying_pan"
		golfclub						= "golfclub"
		katana							= "katana"
		knife							= "knife"
		machete							= "machete"
		pitchfork						= "pitchfork"
		shovel							= "shovel"
		tonfa							= "tonfa"
		
		weapon_pipe_bomb				= "weapon_pipe_bomb"
		weapon_molotov					= "weapon_molotov"
		weapon_vomitjar					= "weapon_vomitjar"
		
		weapon_first_aid_kit			= "weapon_first_aid_kit"
		weapon_defibrillator			= "weapon_defibrillator"
		weapon_upgradepack_explosive	= "weapon_upgradepack_explosive"
		weapon_upgradepack_incendiary	= "weapon_upgradepack_incendiary"
		
		weapon_pain_pills				= "weapon_pain_pills"
		weapon_adrenaline				= "weapon_adrenaline"
		
		weapon_gascan					= "weapon_gascan"
		weapon_fireworkcrate			= "weapon_fireworkcrate"
		weapon_propanetank				= "weapon_propanetank"
		weapon_oxygentank				= "weapon_oxygentank"
		weapon_gnome					= "weapon_gnome"
		weapon_cola_bottles				= "weapon_cola_bottles"
		
		weapon_ammo						= "weapon_ammo"
		upgrade_laser_sight				= "upgrade_laser_sight"
		upgrade_ammo_explosive			= "upgrade_ammo_explosive"
		upgrade_ammo_incendiary			= "upgrade_ammo_incendiary"
	}
	
	//Code name to weapon name
	CodeNameTable = {}
	
	function LoadCodeNames()
	{
		local Table = HelperLib.LoadTable("WeaponsConverter/CodeNames Default");
		
		if (Table == null)
		{
			CodeNameTable = 
			{
				tier1_any =
				[
					"weapon_smg", "weapon_smg_silenced", "weapon_smg_mp5", "weapon_shotgun_chrome", "weapon_pumpshotgun"
				]
				tier2_any =
				[
					"weapon_shotgun_spas", "weapon_autoshotgun", "weapon_rifle", "weapon_rifle_ak47", "weapon_rifle_desert",
					"weapon_rifle_sg552", "weapon_hunting_rifle", "weapon_sniper_military", "weapon_sniper_scout", "weapon_sniper_awp"
				]
				any_smg =
				[
					"weapon_smg", "weapon_smg_silenced", "weapon_smg_mp5"
				]
				any_rifle = 
				[
					"weapon_rifle", "weapon_rifle_ak47", "weapon_rifle_desert", "weapon_rifle_sg552"
				]
				any_sniper_rifle =
				[
					"weapon_hunting_rifle", "weapon_sniper_military", "weapon_sniper_scout", "weapon_sniper_awp"
				]
				any_shotgun =
				[
					"weapon_shotgun_chrome", "weapon_pumpshotgun", "weapon_shotgun_spas", "weapon_autoshotgun"
				]
				tier1_shotgun =
				[
					"weapon_shotgun_chrome", "weapon_pumpshotgun"
				]
				tier2_shotgun =
				[
					"weapon_shotgun_spas", "weapon_autoshotgun"
				]
				any_pistol =
				[
					"weapon_pistol", "weapon_pistol_magnum"
				]
				any_melee =
				[
					"baseball_bat", "cricket_bat", "crowbar", "electric_guitar", "fireaxe", "frying_pan", "golfclub",
					"katana", "knife", "machete", "pitchfork", "shovel", "tonfa"
				]
				any_slot0 =
				[
					"weapon_smg", "weapon_smg_silenced", "weapon_smg_mp5",
					"weapon_shotgun_chrome", "weapon_pumpshotgun", "weapon_shotgun_spas", "weapon_autoshotgun",
					"weapon_rifle", "weapon_rifle_ak47", "weapon_rifle_desert", "weapon_rifle_sg552",
					"weapon_hunting_rifle", "weapon_sniper_military", "weapon_sniper_scout", "weapon_sniper_awp",
					"weapon_grenade_launcher", "weapon_rifle_m60"
				]
				any_slot1 =
				[
					"weapon_pistol", "weapon_pistol_magnum", 
					"baseball_bat", "cricket_bat", "crowbar", "electric_guitar", "fireaxe", "frying_pan", "golfclub",
					"katana", "knife", "machete", "pitchfork", "shovel", "tonfa"
				]
				any_slot2 =
				[
					"weapon_pipe_bomb", "weapon_molotov", "weapon_vomitjar"
				]
				any_slot3 =
				[
					"weapon_first_aid_kit", "weapon_defibrillator", "weapon_upgradepack_explosive", "weapon_upgradepack_incendiary"
				]
				any_slot4 =
				[
					"weapon_pain_pills", "weapon_adrenaline"
				]
				any_upgrade =
				[
					"upgrade_laser_sight", "upgrade_ammo_explosive", "upgrade_ammo_incendiary", "weapon_ammo"
				]
				any_other =
				[
					"weapon_gascan", "weapon_fireworkcrate", "weapon_propanetank", "weapon_oxygentank", "weapon_gnome", "weapon_cola_bottles"
				]
				any_item =
				[
					"weapon_pipe_bomb", "weapon_molotov", "weapon_vomitjar", "weapon_first_aid_kit", "weapon_defibrillator",
					"weapon_upgradepack_explosive", "weapon_upgradepack_incendiary", "weapon_pain_pills", "weapon_adrenaline"
				]
				any_item_other =
				[
					"weapon_pipe_bomb", "weapon_molotov", "weapon_vomitjar", "weapon_first_aid_kit", "weapon_defibrillator",
					"weapon_upgradepack_explosive", "weapon_upgradepack_incendiary", "weapon_pain_pills", "weapon_adrenaline",
					"weapon_gascan", "weapon_fireworkcrate", "weapon_propanetank", "weapon_oxygentank",
					"weapon_gnome", "weapon_cola_bottles"
				]
				any_healitem =
				[
					"weapon_first_aid_kit", "weapon_defibrillator", "weapon_pain_pills", "weapon_adrenaline"
				]
				any_all =
				[
					"weapon_smg", "weapon_smg_silenced", "weapon_smg_mp5",
					"weapon_shotgun_chrome", "weapon_pumpshotgun", "weapon_shotgun_spas", "weapon_autoshotgun",
					"weapon_rifle", "weapon_rifle_ak47", "weapon_rifle_desert", "weapon_rifle_sg552", "weapon_hunting_rifle",
					"weapon_sniper_military", "weapon_sniper_scout", "weapon_sniper_awp",
					"weapon_grenade_launcher", "weapon_rifle_m60",
					"weapon_pistol", "weapon_pistol_magnum", "weapon_chainsaw",
					"baseball_bat", "cricket_bat", "crowbar", "electric_guitar", "fireaxe", "frying_pan", "golfclub",
					"katana", "knife", "machete", "pitchfork", "shovel", "tonfa",
					"weapon_pipe_bomb", "weapon_molotov", "weapon_vomitjar",
					"weapon_first_aid_kit", "weapon_defibrillator", "weapon_upgradepack_explosive", "weapon_upgradepack_incendiary",
					"weapon_pain_pills", "weapon_adrenaline",
					"upgrade_laser_sight", "upgrade_ammo_explosive", "upgrade_ammo_incendiary", "weapon_ammo"
				]
				any_all_other =
				[
					"weapon_smg", "weapon_smg_silenced", "weapon_smg_mp5",
					"weapon_shotgun_chrome", "weapon_pumpshotgun", "weapon_shotgun_spas", "weapon_autoshotgun",
					"weapon_rifle", "weapon_rifle_ak47", "weapon_rifle_desert", "weapon_rifle_sg552", "weapon_hunting_rifle",
					"weapon_sniper_military", "weapon_sniper_scout", "weapon_sniper_awp",
					"weapon_grenade_launcher", "weapon_rifle_m60",
					"weapon_pistol", "weapon_pistol_magnum", "weapon_chainsaw",
					"baseball_bat", "cricket_bat", "crowbar", "electric_guitar", "fireaxe", "frying_pan", "golfclub",
					"katana", "knife", "machete", "pitchfork", "shovel", "tonfa",
					"weapon_pipe_bomb", "weapon_molotov", "weapon_vomitjar",
					"weapon_first_aid_kit", "weapon_defibrillator", "weapon_upgradepack_explosive", "weapon_upgradepack_incendiary",
					"weapon_pain_pills", "weapon_adrenaline",
					"upgrade_laser_sight", "upgrade_ammo_explosive", "upgrade_ammo_incendiary", "weapon_ammo",
					"weapon_gascan", "weapon_fireworkcrate", "weapon_propanetank", "weapon_oxygentank", "weapon_gnome", "weapon_cola_bottles"
				]
				tier3_any =
				[
					"weapon_grenade_launcher", "weapon_rifle_m60"
				]
				any_cs =
				[
					"weapon_smg_mp5", "weapon_rifle_sg552", "weapon_sniper_scout", "weapon_sniper_awp"
				]
				melee = 
				[
					"any"
				]
				melee_custom1 =
				[
					"weapon_morgenstern"
					"weapon_shadowhand"
					"weapon_sof"
					"weapon_chalice"
				]
			}
			
			local Array =
			[
				"tier1_any"
				"tier2_any"
				"any_smg"
				"any_rifle"
				"any_sniper_rifle"
				"any_shotgun"
				"tier1_shotgun"
				"tier2_shotgun"
				"any_pistol"
				"any_melee"
				"any_slot0"
				"any_slot1"
				"any_slot2"
				"any_slot3"
				"any_slot4"
				"any_upgrade"
				"any_other"
				"any_item"
				"any_item_other"
				"any_healitem"
				"any_all"
				"any_all_other"
				"tier3_any"
				"any_cs"
				"melee"
				"melee_custom1"
			]
			
			local FileText = "{";
			
			foreach(idx, cn in Array)
			{
				FileText += format("\n%s =\n[", cn);
				foreach(a, b in WeaponsConverter.CodeNameTable[cn])
				{
					FileText += "\n	\"" + b + "\"";
				}
				FileText += "\n]";
			}
			
			FileText += "\n}\n";
			StringToFile("WeaponsConverter/CodeNames Default.tbl", FileText);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (typeof (value) == "array")
				{
					if(value.len() == 0)
						value = [""];
					
					WeaponsConverter.CodeNameTable[name] <- value;
				}
			}
		}
		
		Table = HelperLib.LoadTable("WeaponsConverter/CodeNames");
		
		if(Table == null)
		{
			HelperLib.SaveTable("WeaponsConverter/CodeNames", {});
		}
		else
		{
			foreach(name, value in Table)
			{
				if (typeof (value) == "array")
				{
					if(value.len() == 0)
						value = [""];
					
					WeaponsConverter.CodeNameTable[name] <- value;
				}
			}
		}
		
		delete LoadCodeNames;
	}
	
	LoadConvertTable = function()
	{
		local Table = HelperLib.LoadTable("WeaponsConverter/Convert");
		local Result = {};
		
		if (Table == null)
		{
			local Array =
			[
				"weapon_smg						= \"weapon_smg\""
				"weapon_smg_silenced				= \"weapon_smg_silenced\""
				"weapon_smg_mp5					= \"weapon_smg_mp5\""
				"weapon_shotgun_chrome			= \"weapon_shotgun_chrome\""
				"weapon_pumpshotgun				= \"weapon_pumpshotgun\""
				"weapon_shotgun_spas				= \"weapon_shotgun_spas\""
				"weapon_autoshotgun				= \"weapon_autoshotgun\""
				"weapon_rifle					= \"weapon_rifle\""
				"weapon_rifle_ak47				= \"weapon_rifle_ak47\""
				"weapon_rifle_desert				= \"weapon_rifle_desert\""
				"weapon_rifle_sg552				= \"weapon_rifle_sg552\""
				"weapon_hunting_rifle			= \"weapon_hunting_rifle\""
				"weapon_sniper_military			= \"weapon_sniper_military\""
				"weapon_sniper_scout				= \"weapon_sniper_scout\""
				"weapon_sniper_awp				= \"weapon_sniper_awp\""
				"weapon_grenade_launcher			= \"weapon_grenade_launcher\""
				"weapon_rifle_m60				= \"weapon_rifle_m60\""
				""
				"weapon_pistol					= \"weapon_pistol\""
				"weapon_pistol_magnum			= \"weapon_pistol_magnum\""
				"weapon_chainsaw					= \"weapon_chainsaw\""
				"baseball_bat					= \"baseball_bat\""
				"cricket_bat						= \"cricket_bat\""
				"crowbar							= \"crowbar\""
				"electric_guitar					= \"electric_guitar\""
				"fireaxe							= \"fireaxe\""
				"frying_pan						= \"frying_pan\""
				"golfclub						= \"golfclub\""
				"katana							= \"katana\""
				"knife							= \"knife\""
				"machete							= \"machete\""
				"pitchfork						= \"pitchfork\""
				"shovel							= \"shovel\""
				"tonfa							= \"tonfa\""
				""
				"weapon_pipe_bomb				= \"weapon_pipe_bomb\""
				"weapon_molotov					= \"weapon_molotov\""
				"weapon_vomitjar					= \"weapon_vomitjar\""
				""
				"weapon_first_aid_kit			= \"weapon_first_aid_kit\""
				"weapon_defibrillator			= \"weapon_defibrillator\""
				"weapon_upgradepack_explosive	= \"weapon_upgradepack_explosive\""
				"weapon_upgradepack_incendiary	= \"weapon_upgradepack_incendiary\""
				""
				"weapon_pain_pills				= \"weapon_pain_pills\""
				"weapon_adrenaline				= \"weapon_adrenaline\""
				""
				"weapon_gascan					= \"weapon_gascan\""
				"weapon_fireworkcrate			= \"weapon_fireworkcrate\""
				"weapon_propanetank				= \"weapon_propanetank\""
				"weapon_oxygentank				= \"weapon_oxygentank\""
				"weapon_gnome					= \"weapon_gnome\""
				"weapon_cola_bottles				= \"weapon_cola_bottles\""
				""
				"weapon_ammo						= \"weapon_ammo\""
				"upgrade_laser_sight				= \"upgrade_laser_sight\""
				"upgrade_ammo_explosive			= \"upgrade_ammo_explosive\""
				"upgrade_ammo_incendiary			= \"upgrade_ammo_incendiary\""
			]
			
			HelperLib.SaveTable("WeaponsConverter/Convert", {}, Array);
		}
		else
		{
			foreach(from, to in Table)
			{
				if(typeof(to) == "table")
				{
					foreach(f, t in to)
					{
						f = f.tolower();
						
						if (t in WeaponsConverter.CodeNameTable)
						{
							Result[f] <- WeaponsConverter.CodeNameTable[t][RandomInt(0, WeaponsConverter.CodeNameTable[t].len()-1)].tolower();
							continue;
						}
						
						if (t.find("rng_") != null)
						{
							local temp = t.slice(t.find("rng_")+4, t.len());
							if(temp in WeaponsConverter.CodeNameTable)
							{
								Result[f] <- WeaponsConverter.CodeNameTable[temp];
								continue;
							}
						}
						
						t = t.tolower();
						Result[f] <- t;
					}
				}
				else
				{
					from = from.tolower();
					
					if (to in WeaponsConverter.CodeNameTable)
					{
						Result[from] <- WeaponsConverter.CodeNameTable[to][RandomInt(0, WeaponsConverter.CodeNameTable[to].len()-1)].tolower();
						continue;
					}
					
					if (to.find("rng_") != null)
					{
						local temp = to.slice(to.find("rng_")+4, to.len());
						if(temp in WeaponsConverter.CodeNameTable)
						{
							Result[from] <- WeaponsConverter.CodeNameTable[temp];
							continue;
						}
					}
					
					to = to.tolower();
					Result[from] <- to;
				}
			}
		}
		
		WeaponsConverter.ConvertTable = Result;
		
		delete LoadConvertTable;
	}
	
	ValidWeapons = 
	{
		weapon_smg						= {spawntype = 0, model = "models/w_models/weapons/w_smg_uzi.mdl"}
		weapon_smg_silenced				= {spawntype = 0, model = "models/w_models/weapons/w_smg_a.mdl"}
		weapon_smg_mp5					= {spawntype = 0, model = "models/w_models/weapons/w_smg_mp5.mdl"}
		weapon_shotgun_chrome			= {spawntype = 0, model = "models/w_models/weapons/w_pumpshotgun_a.mdl"}
		weapon_pumpshotgun				= {spawntype = 0, model = "models/w_models/weapons/w_shotgun.mdl"}
		weapon_shotgun_spas				= {spawntype = 0, model = "models/w_models/weapons/w_shotgun_spas.mdl"}
		weapon_autoshotgun				= {spawntype = 0, model = "models/w_models/weapons/w_autoshot_m4super.mdl"}
		weapon_rifle					= {spawntype = 0, model = "models/w_models/weapons/w_rifle_m16a2.mdl"}
		weapon_rifle_ak47				= {spawntype = 0, model = "models/w_models/weapons/w_rifle_ak47.mdl"}
		weapon_rifle_desert				= {spawntype = 0, model = "models/w_models/weapons/w_desert_rifle.mdl"}
		weapon_rifle_sg552				= {spawntype = 0, model = "models/w_models/weapons/w_rifle_sg552.mdl"}
		weapon_hunting_rifle			= {spawntype = 0, model = "models/w_models/weapons/w_sniper_mini14.mdl"}
		weapon_sniper_military			= {spawntype = 0, model = "models/w_models/weapons/w_sniper_military.mdl"}
		weapon_sniper_scout				= {spawntype = 0, model = "models/w_models/weapons/w_sniper_scout.mdl"}
		weapon_sniper_awp				= {spawntype = 0, model = "models/w_models/weapons/w_sniper_awp.mdl"}
		weapon_grenade_launcher			= {spawntype = 1, model = "models/w_models/weapons/w_grenade_launcher.mdl"}
		weapon_rifle_m60				= {spawntype = 1, model = "models/w_models/weapons/w_m60.mdl"}
		
		weapon_pistol					= {spawntype = 0, model = "models/w_models/weapons/w_pistol_B.mdl"}
		weapon_pistol_magnum			= {spawntype = 0, model = "models/w_models/weapons/w_desert_eagle.mdl"}
		weapon_chainsaw					= {spawntype = 1, model = "models/weapons/melee/w_chainsaw.mdl"}
		
		weapon_pipe_bomb				= {spawntype = 1, model = "models/w_models/weapons/w_eq_pipebomb.mdl"}
		weapon_molotov					= {spawntype = 1, model = "models/w_models/weapons/w_eq_molotov.mdl"}
		weapon_vomitjar					= {spawntype = 1, model = "models/w_models/weapons/w_eq_bile_flask.mdl"}
		
		weapon_first_aid_kit			= {spawntype = 1, model = "models/w_models/weapons/w_eq_medkit.mdl"}
		weapon_defibrillator			= {spawntype = 1, model = "models/w_models/weapons/w_eq_defibrillator.mdl"}
		weapon_upgradepack_explosive	= {spawntype = 1, model = "models/w_models/weapons/w_eq_explosive_ammopack.mdl"}
		weapon_upgradepack_incendiary	= {spawntype = 1, model = "models/w_models/weapons/w_eq_incendiary_ammopack.mdl"}
		
		weapon_pain_pills				= {spawntype = 1, model = "models/w_models/weapons/w_eq_painpills.mdl"}
		weapon_adrenaline				= {spawntype = 1, model = "models/w_models/weapons/w_eq_adrenaline.mdl"}
		
		weapon_gascan					= {spawntype = 2, model = "models/props_junk/gascan001a.mdl"}
		weapon_fireworkcrate			= {spawntype = 2, model = "models/props_junk/explosive_box001.mdl"}
		weapon_propanetank				= {spawntype = 2, model = "models/props_junk/propanecanister001a.mdl"}
		weapon_oxygentank				= {spawntype = 2, model = "models/props_equipment/oxygentank01.mdl"}
		weapon_gnome					= {spawntype = 2, model = "models/props_junk/gnome.mdl"}
		weapon_cola_bottles				= {spawntype = 2, model = "models/w_models/weapons/w_cola.mdl"}
		
		weapon_ammo						= {spawntype = 4, model = ["models/props_unique/spawn_apartment/coffeeammo.mdl",
											"models/props/terror/Ammo_Can.mdl",
											"models/props/terror/ammo_stack.mdl",
											"models/props/de_prodigy/ammo_can_02.mdl"]}
		upgrade_laser_sight				= {spawntype = 3, model = "models/w_models/Weapons/w_laser_sights.mdl"}
		upgrade_ammo_explosive			= {spawntype = 3, model = "models/props/terror/exploding_ammo.mdl"}
		upgrade_ammo_incendiary			= {spawntype = 3, model = "models/props/terror/incendiary_ammo.mdl"}
	}
	
	ValidateMelees = function()
	{
		local basemelee = SpawnEntityFromTable("weapon_melee", {melee_script_name = ""});
		if(!basemelee)
			return;
			
		//models/v_models/weapons/v_claw_hunter.mdl
		local basemodel = basemelee.GetModelName();
		basemelee.Kill();
	
		local modelname = null;
		
		foreach(from, to in WeaponsConverter.ConvertTable)
		{
			if(!(from in WeaponsConverter.ValidWeapons) && from != "any")
			{
				local ent = SpawnEntityFromTable("weapon_melee", {melee_script_name = from});
				if(!ent)
					continue;
				
				modelname = ent.GetModelName();
				if(modelname && modelname != basemodel)
					WeaponsConverter.ValidWeapons[from] <- {spawntype = 5, model = modelname};
				
				ent.Kill();
			}
			
			if(typeof(to) == "array")
			{
				foreach(idx, weapon in to)
				{
					weapon = weapon.tolower();
					if(weapon in WeaponsConverter.ValidWeapons)
						continue;
					if(weapon == "" || weapon == "any")
						continue;
					
					local ent = SpawnEntityFromTable("weapon_melee", {melee_script_name = weapon});
					if(!ent)
						continue;
					
					modelname = ent.GetModelName();
					if(modelname && modelname != basemodel)
						WeaponsConverter.ValidWeapons[weapon] <- {spawntype = 5, model = modelname};
					
					ent.Kill();
				}
			}
			else
			{
				if(to in WeaponsConverter.ValidWeapons)
					continue;
				if(to == "" || to == "any")
					continue;
				
				local ent = SpawnEntityFromTable("weapon_melee", {melee_script_name = to});
				if(!ent)
					continue;
				
				modelname = ent.GetModelName();
				if(modelname && modelname != basemodel)
					WeaponsConverter.ValidWeapons[to] <- {spawntype = 5, model = modelname};
				
				ent.Kill();
			}
		}
		
		local melee_arr = 
		[
			"baseball_bat"
			"cricket_bat"
			"crowbar"
			"electric_guitar"
			"fireaxe"
			"frying_pan"
			"golfclub"
			"katana"
			"knife"
			"machete"
			"pitchfork"
			"shovel"
			"tonfa"
		]
		
		foreach(idx, m in melee_arr)
		{
			if(!(m in WeaponsConverter.ValidWeapons))
			{
				local ent = SpawnEntityFromTable("weapon_melee", {melee_script_name = m});
				if(!ent)
					continue;
				
				modelname = ent.GetModelName();
				if(modelname && modelname != basemodel)
					WeaponsConverter.ValidWeapons[m] <- {spawntype = 5, model = modelname};
				
				ent.Kill();
			}
		}
	}
	
	IsConverted = []
	
	ReplaceWeapons = function(weapon, FromName, ToName)
	{
		if (WeaponsConverter.IsConverted.find(weapon.GetEntityIndex()) != null)
			return;
		if(!WeaponsConverter.Settings.StartCheckpoint && HelperLib.IsEntityInStartArea(weapon))
			return;
		if(!WeaponsConverter.Settings.EndCheckpoint && HelperLib.IsEntityInEndArea(weapon))
			return;
		if(!WeaponsConverter.Settings.Finale && HelperLib.IsEntityInFinale(weapon))
			return;
		
		if(typeof(ToName) == "array")
			ToName = ToName[RandomInt(0, ToName.len()-1)].tolower();
			
		if(!WeaponsConverter.Settings.ReplaceSame)
		{
			if(FromName == ToName)
				return;
		}
			
		if (ToName != "")
		{
			local new_weapon = null;
			local spawntype = 5;
		
			if(ToName in WeaponsConverter.ValidWeapons)
				spawntype = WeaponsConverter.ValidWeapons[ToName].spawntype;
			else if(ToName == "any")
				spawntype = 5;
			else if(WeaponsConverter.Settings.ValidateMelee)
				ToName = "any";
			
			switch(spawntype)
			{
				case 0:
				{
					if(ToName == "weapon_pistol")
					{
						new_weapon = SpawnEntityFromTable("weapon_spawn", 
						{
							origin  = weapon.GetOrigin(),
							count	= RandomInt(WeaponsConverter.Settings.PistolCount[0], WeaponsConverter.Settings.PistolCount[1]),
							spawn_without_director = 1,
							no_cs_weapons = false,
							weapon_selection = ToName
						});
						
						if(new_weapon)
						{
							new_weapon.SetAngles(weapon.GetAngles());
							NetProps.SetPropInt(new_weapon, "movetype", MOVETYPE_NONE);
							WeaponsConverter.IsConverted.append(new_weapon.GetEntityIndex());
						}
					}
					else if (ToName == "weapon_pistol_magnum")
					{
						new_weapon = SpawnEntityFromTable("weapon_spawn", 
						{
							origin  = weapon.GetOrigin(),
							count	= RandomInt(WeaponsConverter.Settings.MagnumCount[0], WeaponsConverter.Settings.MagnumCount[1]),
							spawn_without_director = 1,
							no_cs_weapons = false,
							weapon_selection = ToName
						});
						
						if(new_weapon)
						{
							new_weapon.SetAngles(weapon.GetAngles());
							NetProps.SetPropInt(new_weapon, "movetype", MOVETYPE_NONE);
							WeaponsConverter.IsConverted.append(new_weapon.GetEntityIndex());
						}
					}
					else
					{
						new_weapon = SpawnEntityFromTable("weapon_spawn", 
						{
							origin  = weapon.GetOrigin(),
							count	= RandomInt(WeaponsConverter.Settings.WeaponCount[0], WeaponsConverter.Settings.WeaponCount[1]),
							spawn_without_director = 1,
							no_cs_weapons = false,
							weapon_selection = ToName
						});
						
						if(new_weapon)
						{
							new_weapon.SetAngles(weapon.GetAngles());
							NetProps.SetPropInt(new_weapon, "movetype", MOVETYPE_NONE);
							WeaponsConverter.IsConverted.append(new_weapon.GetEntityIndex());
						}
					}
					
					break;
				}
				case 1:
				{
					new_weapon = SpawnEntityFromTable(ToName + "_spawn", 
					{
						origin  = weapon.GetOrigin(),
						count	= RandomInt(WeaponsConverter.Settings.GernadeCount[0], WeaponsConverter.Settings.GernadeCount[1]) //Works for gernades only
					});
					
					if(new_weapon)
					{
						new_weapon.SetAngles(weapon.GetAngles());
						NetProps.SetPropInt(new_weapon, "movetype", MOVETYPE_NONE);
						WeaponsConverter.IsConverted.append(new_weapon.GetEntityIndex());
					}
					
					break;
				}
				case 2:
				{
					TimerLib.AddTimer(0.5, function(args)
					{
						local new = SpawnEntityFromTable("prop_physics", 
						{
							origin  = args.pos,
							model = args.model,
						});
						
						if(new)
						{
							new.SetAngles(args.ang);
							NetProps.SetPropInt(new, "movetype", MOVETYPE_VPHYSICS);
						}
						
						return false;
					}, {pos = weapon.GetOrigin(), ang = weapon.GetAngles(), model = WeaponsConverter.ValidWeapons[ToName].model});
					
					break;
				}
				case 3:
				{
					new_weapon = SpawnEntityFromTable(ToName, 
					{
						origin  = weapon.GetOrigin(),
						spawnflags = 2,
						count = 4
					});
					
					if(new_weapon)
					{
						NetProps.SetPropInt(new_weapon, "movetype", MOVETYPE_NONE);
						WeaponsConverter.IsConverted.append(new_weapon.GetEntityIndex());
					}
					
					break;
				}
				case 4:
				{
					new_weapon = SpawnEntityFromTable("weapon_ammo_spawn", 
					{
						origin  = weapon.GetOrigin(),
						count = 1
					});

					if(new_weapon)
					{
						NetProps.SetPropInt(new_weapon, "movetype", MOVETYPE_NONE);
						WeaponsConverter.IsConverted.append(new_weapon.GetEntityIndex());
					}
					
					break;
				}
				case 5:
				{
					new_weapon = SpawnEntityFromTable("weapon_melee_spawn", 
					{
						origin  = weapon.GetOrigin(),
						count	= RandomInt(WeaponsConverter.Settings.MeleeCount[0], WeaponsConverter.Settings.MeleeCount[1]),
						melee_weapon = ToName
					});
					
					if(new_weapon)
					{
						new_weapon.SetAngles(weapon.GetAngles());
						NetProps.SetPropInt(new_weapon, "movetype", MOVETYPE_NONE);
						WeaponsConverter.IsConverted.append(new_weapon.GetEntityIndex());
					}
					
					break;
				}
			}
		}
		
		weapon.Kill();
		
		if(WeaponsConverter.Settings.PrintConsole)
		{
			local name1 = FromName;
			local name2 = ToName;
			if(name1.find("weapon_") != null)
				name1 = name1.slice(name1.find("weapon_")+7, name1.len());
			if(name2.find("weapon_") != null)
				name2 = name2.slice(name2.find("weapon_")+7, name2.len());
			
			if(name2 == "")
				printl(format("Weapons Converter: Deleted %s.", name1));
			else
				printl(format("Weapons Converter: Converted %s to %s.", name1, name2));
		}
	}
	
	//Convert Weapons
	Convert = function()
	{
		foreach (FromName, ToName in WeaponsConverter.ConvertTable)
		{
			if (FromName == "weapon_gascan")
			{
				if (HelperLib.IsScavengeFinale())
					continue;
			}
			
			local FromModel = null;
			
			if(FromName != "weapon_ammo" && FromName in WeaponsConverter.ValidWeapons)
				FromModel = WeaponsConverter.ValidWeapons[FromName].model;
			
			if (FromModel == null)
			{
				for(local weapon = null; (weapon = Entities.FindByClassname(weapon, FromName)) != null; )
				{
					if(NetProps.HasProp(weapon, "m_hOwner"))
					{
						if(NetProps.GetPropEntity(weapon, "m_hOwner"))
							continue;
					}
					
					WeaponsConverter.ReplaceWeapons(weapon, FromName, ToName);
				}
				
				local from = FromName + "_spawn";
				for(local weapon = null; (weapon = Entities.FindByClassname(weapon, from)) != null; )
				{
					WeaponsConverter.ReplaceWeapons(weapon, FromName, ToName);
				}
			}
			else
			{
				for(local weapon = null; (weapon = Entities.FindByModel(weapon, FromModel)) != null; )
				{
					if(NetProps.HasProp(weapon, "m_hOwner"))
					{
						if(NetProps.GetPropEntity(weapon, "m_hOwner"))
							continue;
					}
					
					WeaponsConverter.ReplaceWeapons(weapon, FromName, ToName);
				}
			}
		}
		
		delete ::WeaponsConverter;
		delete ::WeaponsConverterEvents;
		
		return false;
	}
}

::WeaponsConverterEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		//Do not change the order.
		WeaponsConverter.LoadSettings();
		WeaponsConverter.LoadCodeNames();
		WeaponsConverter.LoadConvertTable();
		WeaponsConverter.ValidateMelees();
		
		if(CacheLib.IsFirstRound)
		{
			TimerLib.AddTimer(0.2, function()
			{
				if(Entities.FindByClassname(null, "player"))
				{
					TimerLib.AddTimer(0.05, WeaponsConverter.Convert);
					return false;
				}
				
				return true;
			}, null, TIMER_REPEAT);
		}
		else
		{
			TimerLib.AddTimer(0.05, WeaponsConverter.Convert);
		}
		
		WeaponsConverterEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::WeaponsConverterEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
