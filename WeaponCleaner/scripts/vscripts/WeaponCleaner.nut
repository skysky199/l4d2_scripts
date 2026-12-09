/*
	Weapon Cleaner by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D/L4D2] Weapon Cleaner
*	Author	:	xZk
*	Descrp	:	Clean drop weapons on the ground with delay timer, like KF.
*	Link	:	https://forums.alliedmods.net/showthread.php?p=2644083
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("WeaponLib/WeaponLib");

::WeaponCleaner <-
{
	Settings = 
	{
		Life = 300
		InitDelay = 1.0
		RealTime = 0
		IgnoreSpawner = 1
		Visible = 0
		VisibleMode = 1
		Effect = 1
		EffectTime = 80
		GlowRange = 1000
		GlowColor = [128 128 128]
		BlackList = 1
		List = 
		[
			//"weapon_smg"
			//"weapon_smg_silenced"
			//"weapon_smg_mp5"
			//"weapon_shotgun_chrome"
			//"weapon_pumpshotgun"
			//"weapon_shotgun_spas"
			//"weapon_autoshotgun"
			//"weapon_rifle"
			//"weapon_rifle_ak47"
			//"weapon_rifle_desert"
			//"weapon_rifle_sg552"
			//"weapon_hunting_rifle"
			//"weapon_sniper_military"
			//"weapon_sniper_scout"
			//"weapon_sniper_awp"
			//"weapon_grenade_launcher"
			//"weapon_rifle_m60"
			
			//"weapon_pistol"
			//"weapon_pistol_magnum"
			//"weapon_chainsaw"
			//"weapon_melee"
			
			//"weapon_pipe_bomb"
			//"weapon_molotov"
			//"weapon_vomitjar"
			
			//"weapon_first_aid_kit"
			//"weapon_defibrillator"
			//"weapon_upgradepack_explosive"
			//"weapon_upgradepack_incendiary"
			
			//"weapon_pain_pills"
			//"weapon_adrenaline"
			
			"weapon_gascan"
			"weapon_fireworkcrate"
			"weapon_propanetank"
			"weapon_oxygentank"
			"weapon_gnome"
			"weapon_cola_bottles"
			
			"weapon_ammo"
		]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("WeaponCleaner/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Life = 300"
				"InitDelay = 1.0"
				"RealTime = 0"
				"IgnoreSpawner = 1"
				"Visible = 0"
				"VisibleMode = 1"
				"Effect = 1"
				"EffectTime = 80"
				"GlowRange = 1000"
				"GlowColor = [128 128 128]"
				"BlackList = 1"
				"List = "
				"["
				"	//\"weapon_smg\""
				"	//\"weapon_smg_silenced\""
				"	//\"weapon_smg_mp5\""
				"	//\"weapon_shotgun_chrome\""
				"	//\"weapon_pumpshotgun\""
				"	//\"weapon_shotgun_spas\""
				"	//\"weapon_autoshotgun\""
				"	//\"weapon_rifle\""
				"	//\"weapon_rifle_ak47\""
				"	//\"weapon_rifle_desert\""
				"	//\"weapon_rifle_sg552\""
				"	//\"weapon_hunting_rifle\""
				"	//\"weapon_sniper_military\""
				"	//\"weapon_sniper_scout\""
				"	//\"weapon_sniper_awp\""
				"	//\"weapon_grenade_launcher\""
				"	//\"weapon_rifle_m60\""
				""
				"	//\"weapon_pistol\""
				"	//\"weapon_pistol_magnum\""
				"	//\"weapon_chainsaw\""
				"	//\"weapon_melee\""
				""
				"	//\"weapon_pipe_bomb\""
				"	//\"weapon_molotov\""
				"	//\"weapon_vomitjar\""
				""
				"	//\"weapon_first_aid_kit\""
				"	//\"weapon_defibrillator\""
				"	//\"weapon_upgradepack_explosive\""
				"	//\"weapon_upgradepack_incendiary\""
				""
				"	//\"weapon_pain_pills\""
				"	//\"weapon_adrenaline\""
				""
				"	\"weapon_gascan\""
				"	\"weapon_fireworkcrate\""
				"	\"weapon_propanetank\""
				"	\"weapon_oxygentank\""
				"	\"weapon_gnome\""
				"	\"weapon_cola_bottles\""
				""
				"	\"weapon_ammo\""
				"]"
			]
			HelperLib.SaveTable("WeaponCleaner/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in WeaponCleaner.Settings)
				{
					WeaponCleaner.Settings[name] = val;
				}
			}
		}
		
		WeaponCleaner.Settings.Life = WeaponCleaner.Settings.Life.tointeger();
		if(WeaponCleaner.Settings.Life < 0)
			WeaponCleaner.Settings.Life = 0;
		
		WeaponCleaner.Settings.InitDelay = WeaponCleaner.Settings.InitDelay.tofloat();
		if(WeaponCleaner.Settings.InitDelay < 0.0)
			WeaponCleaner.Settings.InitDelay = 0.0;
		
		WeaponCleaner.Settings.RealTime = !!WeaponCleaner.Settings.RealTime;
		
		WeaponCleaner.Settings.IgnoreSpawner = !!WeaponCleaner.Settings.IgnoreSpawner;
		
		WeaponCleaner.Settings.Visible = WeaponCleaner.Settings.Visible.tointeger();
		if(WeaponCleaner.Settings.Visible > 2 || WeaponCleaner.Settings.Visible < 0)
			WeaponCleaner.Settings.Visible = 0;
		
		WeaponCleaner.Settings.VisibleMode = !!WeaponCleaner.Settings.VisibleMode;
		
		WeaponCleaner.Settings.Effect = WeaponCleaner.Settings.Effect.tointeger() & 3;
		
		WeaponCleaner.Settings.EffectTime = WeaponCleaner.Settings.EffectTime.tointeger();
		if(WeaponCleaner.Settings.EffectTime < 0)
			WeaponCleaner.Settings.EffectTime = 0;
		else if (WeaponCleaner.Settings.EffectTime > 100)
			WeaponCleaner.Settings.EffectTime = 100;
			
		WeaponCleaner.Settings.GlowRange = WeaponCleaner.Settings.GlowRange.tointeger();
		if(WeaponCleaner.Settings.GlowRange < 0)
			WeaponCleaner.Settings.GlowRange = 0;
		
		try
		{
			WeaponCleaner.Settings.GlowColor[0] = WeaponCleaner.Settings.GlowColor[0].tointeger();
			WeaponCleaner.Settings.GlowColor[1] = WeaponCleaner.Settings.GlowColor[1].tointeger();
			WeaponCleaner.Settings.GlowColor[2] = WeaponCleaner.Settings.GlowColor[2].tointeger();
			
			if(WeaponCleaner.Settings.GlowColor[0] > 255)
				WeaponCleaner.Settings.GlowColor[0] = 255;
			else if(WeaponCleaner.Settings.GlowColor[0] < 0)
				WeaponCleaner.Settings.GlowColor[0] = 0;
			
			if(WeaponCleaner.Settings.GlowColor[1] > 255)
				WeaponCleaner.Settings.GlowColor[1] = 255;
			else if(WeaponCleaner.Settings.GlowColor[1] < 0)
				WeaponCleaner.Settings.GlowColor[1] = 0;
			
			if(WeaponCleaner.Settings.GlowColor[2] > 255)
				WeaponCleaner.Settings.GlowColor[2] = 255;
			else if(WeaponCleaner.Settings.GlowColor[2] < 0)
				WeaponCleaner.Settings.GlowColor[2] = 0;
		}
		catch(aaa)
		{
			WeaponCleaner.Settings.GlowColor = [128 128 128];
		}
		
		WeaponCleaner.Settings.BlackList = !!WeaponCleaner.Settings.BlackList;
		
		if(typeof(WeaponCleaner.Settings.List) != "array")
		{
			WeaponCleaner.Settings.List = 
			[
				"weapon_gascan"
				"weapon_fireworkcrate"
				"weapon_propanetank"
				"weapon_oxygentank"
				"weapon_gnome"
				"weapon_cola_bottles"
				"weapon_ammo"
			];
		}
		
		delete LoadSettings;
	}
	
	Data = null
	
	Init = function()
	{
		WeaponCleaner.Data =
		{
			life = WeaponCleaner.Settings.Life
			visible = WeaponCleaner.Settings.Visible
			visible_mode = WeaponCleaner.Settings.VisibleMode
			effect = WeaponCleaner.Settings.Effect
			effect_time = WeaponCleaner.Settings.EffectTime
			effect_glowrange = WeaponCleaner.Settings.GlowRange
			effect_glowcolor = HelperLib.GetColor24(WeaponCleaner.Settings.GlowColor[0], WeaponCleaner.Settings.GlowColor[1], WeaponCleaner.Settings.GlowColor[2])
			Weapons = {}
			Players = []
			SetEffects = function(weapon, remain)
			{
				if(effect & 1)
				{
					if (remain <= effect_time / 5)
						NetProps.SetPropInt(weapon, "m_nRenderFX", RENDERFX_EXPLODE);
					else if (remain <= effect_time / 4)
						NetProps.SetPropInt(weapon, "m_nRenderFX", RENDERFX_PULSE_FAST_WIDE);
					else if (remain <= effect_time / 3)
						NetProps.SetPropInt(weapon, "m_nRenderFX", RENDERFX_PULSE_SLOW_WIDE);
					else if (remain <= effect_time / 2)
						NetProps.SetPropInt(weapon, "m_nRenderFX", RENDERFX_PULSE_FAST);
					else if (remain <= effect_time)
						NetProps.SetPropInt(weapon, "m_nRenderFX", RENDERFX_PULSE_SLOW);
				}
				
				if(effect & 2)
				{
					if (remain <= effect_time)
					{
						HelperLib.SetEntityGlow(weapon, 2, effect_glowrange, 0, effect_glowcolor, 0);
					}
				}
			}
			RemoveEffects = function(weapon)
			{
				if(effect & 1)
				{
					NetProps.SetPropInt(weapon, "m_nRenderFX", RENDERFX_NONE);
				}
				
				if(effect & 2)
				{
					HelperLib.SetEntityGlow(weapon);
				}
			}
			IsVisibleToSurvivors = function(weapon)
			{
				if(visible == 1)
				{
					foreach(p in Players)
					{
						if(HelperLib.CanSeeOtherEntity(p, weapon))
							return true;
					}
				}
				else if(visible == 2)
				{
					foreach(p in Players)
					{
						if(HelperLib.GetLookingEntity(p) == weapon)
							return true;
					}
				}
				
				return false;
			}
			Main = function()
			{
				if(Weapons.len() <= 0)
					return;
				
				if(visible)
				{
					Players.clear();
					foreach(p in HelperLib.GetAliveSurvivors())
						Players.append(p);
				}
				
				//g_ModeScript.DeepPrintTable(Weapons);
				local table = clone(Weapons);
				foreach(index, tbl in table)
				{
					if(tbl.entity.IsValid())
					{
						if(tbl.entity.GetOwnerEntity())
						{
							if(effect)
								RemoveEffects(tbl.entity);
							
							delete Weapons[index];
							continue;
						}
				
						if(IsVisibleToSurvivors(tbl.entity))
						{
							if(visible_mode)
								Weapons[index].time = life;
							
							if(effect)
								RemoveEffects(tbl.entity);
						}
						else
						{
							Weapons[index].time--;
							
							if(effect)
								SetEffects(tbl.entity, Weapons[index].time * 100 / life);
						}
						
						if(tbl.time < 0)
						{
							tbl.entity.Kill();
							delete Weapons[index];
						}
					}
					else
					{
						delete Weapons[index];
					}
				}
			}
		}
		
		TimerLib.AddTimerByName("WeaponCleaner", 1.0, function(data)
		{
			data.Main();
			return true;
		}, WeaponCleaner.Data, TIMER_REPEAT);
		
		local IsAnyProp =  WeaponCleaner.Settings.List.find("weapon_gascan")			!= null || WeaponCleaner.Settings.List.find("weapon_fireworkcrate")	!= null
						|| WeaponCleaner.Settings.List.find("weapon_propanetank")	!= null	|| WeaponCleaner.Settings.List.find("weapon_oxygentank")		!= null
						|| WeaponCleaner.Settings.List.find("weapon_gnome")			!= null || WeaponCleaner.Settings.List.find("weapon_cola_bottles")	!= null;
		
		local IgnoreSpawner = WeaponCleaner.Settings.IgnoreSpawner;
		
		if(!WeaponCleaner.Settings.RealTime)
			return;
		
		IncludeScript("EventLib/OnEntitySpawned");
		
		if(WeaponCleaner.Settings.BlackList)
		{
			EventLib.OnEntitySpawned.Scanner.WeaponCleaner <- function(Entity, EntityIndex, Classname)
			{
				if(Entity.GetOwnerEntity())
					return;
				
				local IsWeapon = false;
				switch(Classname)
				{
					case "prop_physics":
					{
						if(IsAnyProp && NetProps.GetPropInt(Entity, "m_isCarryable"))
						{
							Classname = WeaponLib.GetWeaponNameFromModel(Entity, 5);
							IsWeapon = Classname ? true : false;
						}
						
						break;
					}
					default:
					{
						if(Classname.find("weapon_") != null)
						{
							IsWeapon = true;
							
							if(NetProps.HasProp(Entity, "m_weaponID"))
							{
								local id = NetProps.GetPropInt(Entity, "m_weaponID");
								if(IgnoreSpawner && id != 54)
									return;
								
								Classname = WeaponLib.GetWeaponNameFromID(id);
							}
						}
						
						break;
					}
				}
				
				if(IsWeapon && WeaponCleaner.Settings.List.find(Classname) == null)
				{
					WeaponCleaner.Data.Weapons[EntityIndex] <- {entity = Entity, time = WeaponCleaner.Data.life};
				}
			}
		}
		else
		{
			if(WeaponCleaner.Settings.List.len())
			{
				EventLib.OnEntitySpawned.Scanner.WeaponCleaner <- function(Entity, EntityIndex, Classname)
				{
					if(Entity.GetOwnerEntity())
						return;
					
					local IsWeapon = false;
					switch(Classname)
					{
						case "prop_physics":
						{
							if(IsAnyProp && NetProps.GetPropInt(Entity, "m_isCarryable"))
							{
								Classname = WeaponLib.GetWeaponNameFromModel(Entity, 5);
								IsWeapon = Classname ? true : false;
							}
							
							break;
						}
						default:
						{
							if(Classname.find("weapon_") != null)
							{
								IsWeapon = true;
								
								if(NetProps.HasProp(Entity, "m_weaponID"))
								{
									local id = NetProps.GetPropInt(Entity, "m_weaponID");
									if(IgnoreSpawner && id != 54)
										return;
									
									Classname = WeaponLib.GetWeaponNameFromID(id);
								}
							}
							
							break;
						}
					}
					
					if(IsWeapon && WeaponCleaner.Settings.List.find(Classname) != null)
					{
						WeaponCleaner.Data.Weapons[EntityIndex] <- {entity = Entity, time = WeaponCleaner.Data.life};
					}
				}
			}
		}
		
		delete WeaponCleaner.Init;
	}
}

::WeaponCleanerEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		WeaponCleaner.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", "::WeaponCleaner.Init();", WeaponCleaner.Settings.InitDelay, null, Entities.First());
		
		WeaponCleanerEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_weapon_drop = function (params)
    {
		if(WeaponCleaner.Data && "propid" in params)
		{
			local weapon = EntIndexToHScript(params.propid);
			if(weapon)
			{
				if(WeaponCleaner.Settings.BlackList)
				{
					if(WeaponCleaner.Settings.List.find(weapon.GetClassname()) != null)
						return;
				}
				else
				{
					if(WeaponCleaner.Settings.List.find(weapon.GetClassname()) == null)
						return;
				}
				
				WeaponCleaner.Data.Weapons[params.propid] <- {entity = weapon, time = WeaponCleaner.Data.life};
				
				if(WeaponCleaner.Data.effect)
					WeaponCleaner.Data.RemoveEffects(weapon);
			}
		}
    }
	
	OnGameEvent_weapon_drop_to_prop = function (params)
    {
		if(WeaponCleaner.Data && "propid" in params && "item" in params)
		{
			local weapon = EntIndexToHScript(params.propid);
			if(weapon)
			{
				if(WeaponCleaner.Settings.BlackList)
				{
					if(WeaponCleaner.Settings.List.find("weapon_" + params.item) != null)
						return;
				}
				else
				{
					if(WeaponCleaner.Settings.List.find("weapon_" + params.item) == null)
						return;
				}
				
				WeaponCleaner.Data.Weapons[params.propid] <- {entity = weapon, time = WeaponCleaner.Data.life};
				
				if(WeaponCleaner.Data.effect)
					WeaponCleaner.Data.RemoveEffects(weapon);
			}
		}
    }
	
	OnGameEvent_round_end = function (params)
	{
		if(WeaponCleaner.Data)
		{
			WeaponCleaner.Data.clear();
			WeaponCleaner.Data = null;
			TimerLib.RemoveTimer("WeaponCleaner");
			
			try
			{
				EventLib.OnEntitySpawned.Scanner.WeaponCleaner <- function(Entity, EntityIndex, Classname){};
				delete EventLib.OnEntitySpawned.Scanner.WeaponCleaner;
			}
			catch(aaa)
			{
				
			}
		}
	}
	OnGameEvent_map_transition = function (params)
	{
		WeaponCleanerEvents.OnGameEvent_round_end({});
	}
	OnGameEvent_mission_lost = function (params)
	{
		WeaponCleanerEvents.OnGameEvent_round_end({});
	}
	OnGameEvent_finale_vehicle_leaving = function (params)
	{
		WeaponCleanerEvents.OnGameEvent_round_end({});
	}
}

__CollectEventCallbacks(::WeaponCleanerEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);