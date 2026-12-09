/*
	Spawn Weapons on Round Start by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("CacheLib/Melees");

::SpawnWeaponsOnRoundStart <-
{
	Settings = 
	{
		DisableCollision = 0
		Weapons =
		{
			weapon_smg						= {chance = 0, count = [1 1]}
			weapon_smg_silenced				= {chance = 0, count = [1 1]}
			weapon_smg_mp5					= {chance = 0, count = [1 1]}
			weapon_shotgun_chrome			= {chance = 0, count = [1 1]}
			weapon_pumpshotgun				= {chance = 0, count = [1 1]}
			weapon_shotgun_spas				= {chance = 0, count = [1 1]}
			weapon_autoshotgun				= {chance = 0, count = [1 1]}
			weapon_rifle					= {chance = 0, count = [1 1]}
			weapon_rifle_ak47				= {chance = 0, count = [1 1]}
			weapon_rifle_desert				= {chance = 0, count = [1 1]}
			weapon_rifle_sg552				= {chance = 0, count = [1 1]}
			weapon_hunting_rifle			= {chance = 0, count = [1 1]}
			weapon_sniper_military			= {chance = 0, count = [1 1]}
			weapon_sniper_scout				= {chance = 0, count = [1 1]}
			weapon_sniper_awp				= {chance = 0, count = [1 1]}
			weapon_grenade_launcher			= {chance = 0, count = [1 1]}
			weapon_rifle_m60				= {chance = 0, count = [1 1]}
			
			weapon_pistol					= {chance = 0, count = [1 1]}
			weapon_pistol_magnum			= {chance = 0, count = [1 1]}
			weapon_chainsaw					= {chance = 0, count = [1 1]}
			weapon_melee					= {chance = 0, count = [1 1]}
			baseball_bat					= {chance = 0, count = [1 1]}
			cricket_bat						= {chance = 0, count = [1 1]}
			crowbar							= {chance = 0, count = [1 1]}
			electric_guitar					= {chance = 0, count = [1 1]}
			fireaxe							= {chance = 0, count = [1 1]}
			frying_pan						= {chance = 0, count = [1 1]}
			golfclub						= {chance = 0, count = [1 1]}
			katana							= {chance = 0, count = [1 1]}
			knife							= {chance = 0, count = [1 1]}
			machete							= {chance = 0, count = [1 1]}
			pitchfork						= {chance = 0, count = [1 1]}
			shovel							= {chance = 0, count = [1 1]}
			tonfa							= {chance = 0, count = [1 1]}
			
			weapon_pipe_bomb				= {chance = 0, count = [1 1]}
			weapon_molotov					= {chance = 0, count = [1 1]}
			weapon_vomitjar					= {chance = 0, count = [1 1]}

			weapon_first_aid_kit			= {chance = 0, count = [1 1]}
			weapon_defibrillator			= {chance = 0, count = [1 1]}
			weapon_upgradepack_explosive	= {chance = 0, count = [1 1]}
			weapon_upgradepack_incendiary	= {chance = 0, count = [1 1]}

			weapon_pain_pills				= {chance = 0, count = [1 1]}
			weapon_adrenaline				= {chance = 0, count = [1 1]}

			weapon_gascan					= {chance = 0, count = [1 1]}
			weapon_fireworkcrate			= {chance = 0, count = [1 1]}
			weapon_propanetank				= {chance = 0, count = [1 1]}
			weapon_oxygentank				= {chance = 0, count = [1 1]}
			weapon_gnome					= {chance = 0, count = [1 1]}
			weapon_cola_bottles				= {chance = 0, count = [1 1]}
		}
		
		MeleeBanned =
		[
			//"baseball_bat"
			//"cricket_bat"
			//"crowbar"
			//"electric_guitar"
			//"fireaxe"
			//"frying_pan"
			//"golfclub"
			//"katana"
			//"knife"
			//"machete"
			//"pitchfork"
			//"shovel"
			//"tonfa"
		]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("SpawnWeaponsOnRoundStart/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"DisableCollision = 0"
				"Weapons = "
				"{"
				"	weapon_smg						= {chance = 0, count = [1 1]}"
				"	weapon_smg_silenced				= {chance = 0, count = [1 1]}"
				"	weapon_smg_mp5					= {chance = 0, count = [1 1]}"
				"	weapon_shotgun_chrome			= {chance = 0, count = [1 1]}"
				"	weapon_pumpshotgun				= {chance = 0, count = [1 1]}"
				"	weapon_shotgun_spas				= {chance = 0, count = [1 1]}"
				"	weapon_autoshotgun				= {chance = 0, count = [1 1]}"
				"	weapon_rifle					= {chance = 0, count = [1 1]}"
				"	weapon_rifle_ak47				= {chance = 0, count = [1 1]}"
				"	weapon_rifle_desert				= {chance = 0, count = [1 1]}"
				"	weapon_rifle_sg552				= {chance = 0, count = [1 1]}"
				"	weapon_hunting_rifle			= {chance = 0, count = [1 1]}"
				"	weapon_sniper_military			= {chance = 0, count = [1 1]}"
				"	weapon_sniper_scout				= {chance = 0, count = [1 1]}"
				"	weapon_sniper_awp				= {chance = 0, count = [1 1]}"
				"	weapon_grenade_launcher			= {chance = 0, count = [1 1]}"
				"	weapon_rifle_m60				= {chance = 0, count = [1 1]}"
				""
				"	weapon_pistol					= {chance = 0, count = [1 1]}"
				"	weapon_pistol_magnum			= {chance = 0, count = [1 1]}"
				"	weapon_chainsaw					= {chance = 0, count = [1 1]}"
				"	weapon_melee					= {chance = 0, count = [1 1]}"
				"	baseball_bat					= {chance = 0, count = [1 1]}"
				"	cricket_bat						= {chance = 0, count = [1 1]}"
				"	crowbar							= {chance = 0, count = [1 1]}"
				"	electric_guitar					= {chance = 0, count = [1 1]}"
				"	fireaxe							= {chance = 0, count = [1 1]}"
				"	frying_pan						= {chance = 0, count = [1 1]}"
				"	golfclub						= {chance = 0, count = [1 1]}"
				"	katana							= {chance = 0, count = [1 1]}"
				"	knife							= {chance = 0, count = [1 1]}"
				"	machete							= {chance = 0, count = [1 1]}"
				"	pitchfork						= {chance = 0, count = [1 1]}"
				"	shovel							= {chance = 0, count = [1 1]}"
				"	tonfa							= {chance = 0, count = [1 1]}"
				""
				"	weapon_pipe_bomb				= {chance = 0, count = [1 1]}"
				"	weapon_molotov					= {chance = 0, count = [1 1]}"
				"	weapon_vomitjar					= {chance = 0, count = [1 1]}"
				""
				"	weapon_first_aid_kit			= {chance = 0, count = [1 1]}"
				"	weapon_defibrillator			= {chance = 0, count = [1 1]}"
				"	weapon_upgradepack_explosive	= {chance = 0, count = [1 1]}"
				"	weapon_upgradepack_incendiary	= {chance = 0, count = [1 1]}"
				""
				"	weapon_pain_pills				= {chance = 0, count = [1 1]}"
				"	weapon_adrenaline				= {chance = 0, count = [1 1]}"
				""
				"	weapon_gascan					= {chance = 0, count = [1 1]}"
				"	weapon_fireworkcrate			= {chance = 0, count = [1 1]}"
				"	weapon_propanetank				= {chance = 0, count = [1 1]}"
				"	weapon_oxygentank				= {chance = 0, count = [1 1]}"
				"	weapon_gnome					= {chance = 0, count = [1 1]}"
				"	weapon_cola_bottles				= {chance = 0, count = [1 1]}"
				"}"
				"MeleeBanned ="
				"["
				"	//\"baseball_bat\""
				"	//\"cricket_bat\""
				"	//\"crowbar\""
				"	//\"electric_guitar\""
				"	//\"fireaxe\""
				"	//\"frying_pan\""
				"	//\"golfclub\""
				"	//\"katana\""
				"	//\"knife\""
				"	//\"machete\""
				"	//\"pitchfork\""
				"	//\"shovel\""
				"	//\"tonfa\""
				"]"
			]
			HelperLib.SaveTable("SpawnWeaponsOnRoundStart/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in SpawnWeaponsOnRoundStart.Settings)
				{
					SpawnWeaponsOnRoundStart.Settings[name] = val;
				}
			}
		}
		
		SpawnWeaponsOnRoundStart.Settings.DisableCollision = !!SpawnWeaponsOnRoundStart.Settings.DisableCollision;
		
		foreach(n, tbl in SpawnWeaponsOnRoundStart.Settings.Weapons)
		{
			if(n in SpawnWeaponsOnRoundStart.WeaponType)
				continue;
			
			CacheLib.ValidateMelee(n);
		}
		
		Table = clone(SpawnWeaponsOnRoundStart.Settings.Weapons)
		foreach(n, tbl in Table)
		{
			if(typeof(tbl) != "table")
			{
				delete SpawnWeaponsOnRoundStart.Settings.Weapons[n];
				continue;
			}
			if(!("chance" in tbl) || !("count" in tbl))
			{
				delete SpawnWeaponsOnRoundStart.Settings.Weapons[n];
				continue;
			}
			if(typeof(tbl.count) != "array")
				tbl.count = [tbl.count.tointeger(), tbl.count.tointeger()];
			
			tbl.chance = tbl.chance.tointeger();
			tbl.count[0] = tbl.count[0].tointeger();
			tbl.count[1] = tbl.count[1].tointeger();
			
			if(tbl.chance < 0)
				tbl.chance = 0;
			else if(tbl.chance > 100)
				tbl.chance = 100;
			
			if(tbl.count[0] < 0)
				tbl.count[0] = 0;
			
			if(tbl.count[1] < 0)
				tbl.count[1] = 0;
			
			if(tbl.count[0] > tbl.count[1])
			{
				local temp = tbl.count[1];
				tbl.count[1] = tbl.count[0];
				tbl.count[0] = temp;
			}
			
			if(tbl.chance <= 0 || (tbl.count[0] <= 0 && tbl.count[1] <= 0))
			{
				delete SpawnWeaponsOnRoundStart.Settings.Weapons[n];
				continue;
			}
			
			if(RandomInt(1, 100) <= tbl.chance)
			{
				for(local i = RandomInt(tbl.count[0], tbl.count[1]); i > 0; i--)
				{
					SpawnWeaponsOnRoundStart.Weapons.append(n);
				}
			}
		}
		
		try
		{
			foreach(idx, n in SpawnWeaponsOnRoundStart.Settings.MeleeBanned)
				SpawnWeaponsOnRoundStart.Settings.MeleeBanned[idx] = n.tostring();
		}
		catch(a)
		{
			SpawnWeaponsOnRoundStart.Settings.MeleeBanned = [];
		}
		
		delete LoadSettings;
	}
	
	WeaponType =
	{
		weapon_smg						= 0
		weapon_smg_silenced				= 0
		weapon_smg_mp5					= 0
		weapon_shotgun_chrome			= 0
		weapon_pumpshotgun				= 0
		weapon_shotgun_spas				= 0
		weapon_autoshotgun				= 0
		weapon_rifle					= 0
		weapon_rifle_ak47				= 0
		weapon_rifle_desert				= 0
		weapon_rifle_sg552				= 0
		weapon_hunting_rifle			= 0
		weapon_sniper_military			= 0
		weapon_sniper_scout				= 0
		weapon_sniper_awp				= 0
		weapon_grenade_launcher			= 1
		weapon_rifle_m60				= 1

		weapon_pistol					= 0
		weapon_pistol_magnum			= 0
		weapon_chainsaw					= 1
		
		weapon_pipe_bomb				= 1
		weapon_molotov					= 1
		weapon_vomitjar					= 1

		weapon_first_aid_kit			= 1
		weapon_defibrillator			= 1
		weapon_upgradepack_explosive	= 1
		weapon_upgradepack_incendiary	= 1

		weapon_pain_pills				= 1
		weapon_adrenaline				= 1

		weapon_gascan					= 2
		weapon_fireworkcrate			= 2
		weapon_propanetank				= 2
		weapon_oxygentank				= 2
		weapon_gnome					= 2
		weapon_cola_bottles				= 2
		
		weapon_melee					= 3
		baseball_bat					= 3
		cricket_bat						= 3
		crowbar							= 3
		electric_guitar					= 3
		fireaxe							= 3
		frying_pan						= 3
		golfclub						= 3
		katana							= 3
		knife							= 3
		machete							= 3
		pitchfork						= 3
		shovel							= 3
		tonfa							= 3
	}
	
	Weapons = []
	
	ValidateMelees = function()
	{
		local melee = null;
		local name;
		while(melee = Entities.FindByClassname(melee, "weapon_melee*"))
		{
			if(melee.GetClassname() == "weapon_melee")
			{
				name = NetProps.GetPropString(melee, "m_strMapSetScriptName");
				if(name && name.len() > 0)
					CacheLib.ValidateMelee(name);
			}
			else
			{
				name = NetProps.GetPropString(melee, "m_iszMeleeWeapon");
				if(name && name.len() > 0 && name != "any")
					CacheLib.ValidateMelee(name);
			}
		}
	}
	
	SpawnWeapons = function()
	{
		local survior = Director.GetLowestFlowSurvivor();
		if(!survior)
		{
			DoEntFire("!self", "RunScriptCode", "::SpawnWeaponsOnRoundStart.SpawnWeapons()", 1.0, null, Entities.First());
			return;
		}
		
		local pos = survior.GetOrigin();
		
		local area = NavMesh.GetNearestNavArea(pos, 500.0, true, true);
		if(area)
		{
			pos = area.FindRandomSpot();
		}
		
		pos.z += 50.0;
		local MeleeCheck = SpawnWeaponsOnRoundStart.Settings.MeleeBanned.len() > 0;
		local melees = null;
		local weapon;
		
		foreach(i, name in SpawnWeaponsOnRoundStart.Weapons)
		{
			switch(name in SpawnWeaponsOnRoundStart.WeaponType ? SpawnWeaponsOnRoundStart.WeaponType[name] : 3)
			{
				case 0:
				{
					weapon = SpawnEntityFromTable("weapon_spawn", 
					{
						origin  = pos
						angles = Vector(0.0, RandomFloat(0.0, 360.0), 0.0)
						count	= 1
						spawn_without_director = 1
						no_cs_weapons = 0
						weapon_selection = name
						spawnflags = 1
					});
					
					if(weapon)
					{
						if(weapon.ValidateScriptScope())
							weapon.GetScriptScope().SWORS_Weapon <- true;
						
						if(SpawnWeaponsOnRoundStart.Settings.DisableCollision)
							NetProps.SetPropInt(weapon, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
					}
					
					break;
				}
				case 1:
				{
					weapon = SpawnEntityFromTable(name + "_spawn", 
					{
						origin  = pos
						angles = Vector(0.0, RandomFloat(0.0, 360.0), 0.0)
						count	= 1
						spawnflags = 1
					});
					
					if(weapon)
					{
						if(weapon.ValidateScriptScope())
							weapon.GetScriptScope().SWORS_Weapon <- true;
						
						if(SpawnWeaponsOnRoundStart.Settings.DisableCollision)
							NetProps.SetPropInt(weapon, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
					}
					
					break;
				}
				case 2:
				{
					weapon = SpawnEntityFromTable(name, 
					{
						origin  = pos
						angles = Vector(0.0, RandomFloat(0.0, 360.0), 0.0)
					});
					
					if(weapon)
					{
						if(SpawnWeaponsOnRoundStart.Settings.DisableCollision)
							NetProps.SetPropInt(weapon, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
					}
					
					break;
				}
				case 3:
				{
					if(name == "weapon_melee")
					{
						if(MeleeCheck)
						{
							weapon = SpawnEntityFromTable("weapon_melee_spawn", 
							{
								origin  = pos
								angles = Vector(0.0, RandomFloat(0.0, 360.0), 0.0)
								melee_weapon = "any"
								spawnflags = 1 + 16 + 4
								count = 1
							});
							if(!weapon)
								break;
							
							local model = weapon.GetModelName();
							
							foreach(n, m in CacheLib.Melees)
							{
								if(model == m)
								{
									name = n;
									break;
								}
							}
							if(SpawnWeaponsOnRoundStart.Settings.MeleeBanned.find(name) != null)
							{
								weapon.Kill();
								
								if(melees == null)
								{
									melees = [];
									foreach(n, m in CacheLib.Melees)
									{
										if(m != null && SpawnWeaponsOnRoundStart.Settings.MeleeBanned.find(n) == null)
											melees.append(n);
										break;
									}
								}
								
								if(melees.len())
								{
									weapon = SpawnEntityFromTable("weapon_melee_spawn", 
									{
										origin  = pos
										angles = Vector(0.0, RandomFloat(0.0, 360.0), 0.0)
										melee_weapon = melees[RandomInt(0, melees.len()-1)]
										spawnflags = 1
										count = 1
									});
									
									if(weapon)
									{
										if(weapon.ValidateScriptScope())
											weapon.GetScriptScope().SWORS_Weapon <- true;
										
										if(SpawnWeaponsOnRoundStart.Settings.DisableCollision)
											NetProps.SetPropInt(weapon, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
									}
								}
							}
							else
							{
								if(weapon)
								{
									if(weapon.ValidateScriptScope())
										weapon.GetScriptScope().SWORS_Weapon <- true;
									
									if(SpawnWeaponsOnRoundStart.Settings.DisableCollision)
										NetProps.SetPropInt(weapon, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
								}
							}
						}
						else
						{
							weapon = SpawnEntityFromTable("weapon_melee_spawn", 
							{
								origin  = pos
								angles = Vector(0.0, RandomFloat(0.0, 360.0), 0.0)
								melee_weapon = "any"
								spawnflags = 1
								count = 1
							});
							
							if(weapon)
							{
								if(weapon.ValidateScriptScope())
									weapon.GetScriptScope().SWORS_Weapon <- true;
								
								if(SpawnWeaponsOnRoundStart.Settings.DisableCollision)
									NetProps.SetPropInt(weapon, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
							}
						}
					}
					else if(CacheLib.ValidateMelee(name))
					{
						weapon = SpawnEntityFromTable("weapon_melee_spawn", 
						{
							origin  = pos
							angles = Vector(0.0, RandomFloat(0.0, 360.0), 0.0)
							melee_weapon = name
							spawnflags = 1
							count = 1
						});
						
						if(weapon)
						{
							if(weapon.ValidateScriptScope())
								weapon.GetScriptScope().SWORS_Weapon <- true;
							
							if(SpawnWeaponsOnRoundStart.Settings.DisableCollision)
								NetProps.SetPropInt(weapon, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
						}
					}
					
					break;
				}
			}
		}
		
		delete ::SpawnWeaponsOnRoundStart;
	}
}

::SpawnWeaponsOnRoundStartEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		SpawnWeaponsOnRoundStart.LoadSettings();
		
		SpawnWeaponsOnRoundStart.ValidateMelees();
		SpawnWeaponsOnRoundStart.SpawnWeapons();
		
		SpawnWeaponsOnRoundStartEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_spawner_give_item = function (params)
	{
		local Spawner = EntIndexToHScript(params.spawner);
		if(Spawner)
		{
			if(Spawner.ValidateScriptScope())
			{
				if("SWORS_Weapon" in Spawner.GetScriptScope())
				{
					if(NetProps.GetPropInt(Spawner, "m_itemCount") <= 1)
						Spawner.Kill();
				}
			}
		}
	}
}

__CollectEventCallbacks(::SpawnWeaponsOnRoundStartEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);