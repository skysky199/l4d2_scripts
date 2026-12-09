/*
	Weapon Count Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("WeaponLib/WeaponLib");

::WeaponCountModifier <-
{
	Settings = 
	{
		IgnoreInf = 1
		
		Weapons = 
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
			weapon_grenade_launcher			= 0
			weapon_rifle_m60				= 0
			
			weapon_pistol					= 0
			weapon_pistol_magnum			= 0
			weapon_chainsaw					= 0
			weapon_melee					= 0
			
			weapon_pipe_bomb				= 0
			weapon_molotov					= 0
			weapon_vomitjar					= 0
			
			weapon_first_aid_kit			= 0
			weapon_defibrillator			= 0
			weapon_upgradepack_explosive	= 0
			weapon_upgradepack_incendiary	= 0
			
			weapon_pain_pills				= 0
			weapon_adrenaline				= 0
		}
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("WeaponCountModifier/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"IgnoreInf = 1"
				""
				"Weapons ="
				"{"
				"	weapon_smg						= 0"
				"	weapon_smg_silenced				= 0"
				"	weapon_smg_mp5					= 0"
				"	weapon_shotgun_chrome			= 0"
				"	weapon_pumpshotgun				= 0"
				"	weapon_shotgun_spas				= 0"
				"	weapon_autoshotgun				= 0"
				"	weapon_rifle					= 0"
				"	weapon_rifle_ak47				= 0"
				"	weapon_rifle_desert				= 0"
				"	weapon_rifle_sg552				= 0"
				"	weapon_hunting_rifle			= 0"
				"	weapon_sniper_military			= 0"
				"	weapon_sniper_scout				= 0"
				"	weapon_sniper_awp				= 0"
				"	weapon_grenade_launcher			= 0"
				"	weapon_rifle_m60				= 0"
				""
				"	weapon_pistol					= 0"
				"	weapon_pistol_magnum			= 0"
				"	weapon_chainsaw					= 0"
				"	weapon_melee					= 0"
				""	
				"	weapon_pipe_bomb				= 0"
				"	weapon_molotov					= 0"
				"	weapon_vomitjar					= 0"
				""
				"	weapon_first_aid_kit			= 0"
				"	weapon_defibrillator			= 0"
				"	weapon_upgradepack_explosive	= 0"
				"	weapon_upgradepack_incendiary	= 0"
				""	
				"	weapon_pain_pills				= 0"
				"	weapon_adrenaline				= 0"
				"}"
			]
			HelperLib.SaveTable("WeaponCountModifier/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in WeaponCountModifier.Settings)
				{
					WeaponCountModifier.Settings[name] = val;
				}
			}
		}
		
		WeaponCountModifier.Settings.IgnoreInf = !!WeaponCountModifier.Settings.IgnoreInf;
		
		if(typeof(WeaponCountModifier.Settings.Weapons) != "table")
			WeaponCountModifier.Settings.Weapons = {};
		
		foreach(weapon, value in WeaponCountModifier.Settings.Weapons)
		{
			if(typeof(value) == "array")
			{
				if(value.len() <= 1)
					WeaponCountModifier.Settings.Weapons[weapon] = (0 in value) ? value[0].tointeger() : 0;
				else
				{
					WeaponCountModifier.Settings.Weapons[weapon][0] = value[0].tointeger();
					WeaponCountModifier.Settings.Weapons[weapon][1] = value[1].tointeger();
					
					if(value[0] > value[1])
					{
						local temp = value[0];
						WeaponCountModifier.Settings.Weapons[weapon][0] = value[1];
						WeaponCountModifier.Settings.Weapons[weapon][1] = temp;
					}
				}
			}
			else
			{
				WeaponCountModifier.Settings.Weapons[weapon] = value.tointeger();
			}
		}
		
		delete LoadSettings;
	}
}

::WeaponCountModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		WeaponCountModifier.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", @"
			DoEntFire(""weapon_*"", ""RunScriptCode"", @""
			if(!self.GetOwnerEntity() && !(""""WeaponCountModifier_ItemCount"""" in this))
			{
				::WeaponCountModifierEvents.OnGameEvent_weapon_spawn_visible({subject = self.GetEntityIndex()})
			}"", 0.0, null, null);
		", 0.1, null, Entities.First());
		
		WeaponCountModifierEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	//For late spawned, e.g. by scripts.
	OnGameEvent_weapon_spawn_visible = function (params)
	{
		local Spawner = "subject" in params ? EntIndexToHScript(params.subject) : null;
		if(!Spawner)
			return;
		
		local weaponid = ::WeaponLib.GetWeaponID(Spawner, false);
		if(weaponid == 0)
			return;
		
		local spawnflags = NetProps.GetPropInt(Spawner, "m_spawnflags");
		if(spawnflags & 8)
		{
			if(this.Settings.IgnoreInf)
				return;
		}
		
		if(!Spawner.ValidateScriptScope())
			return;
		
		local Scope = Spawner.GetScriptScope();
		if("WeaponCountModifier_ItemCount" in Scope)
			return;
		
		local WeaponName = ::WeaponLib.GetWeaponNameFromID(weaponid);
		if(WeaponName == null)
			return;
		
		local Weapons = this.Settings.Weapons;
		
		if(WeaponName in Weapons)
		{
			local Count = (typeof(Weapons[WeaponName]) == "array") ? RandomInt(Weapons[WeaponName][0], Weapons[WeaponName][1]) : Weapons[WeaponName];
			if(WeaponName == "weapon_rifle_m60" || WeaponName ==  "weapon_grenade_launcher")
				Count--;
			
			if(Count > 0)
			{
				Scope.WeaponCountModifier_ItemCount <- Count;
				
				if(spawnflags & 8)
					NetProps.SetPropInt(Spawner, "m_spawnflags", spawnflags & (~8));
				NetProps.SetPropInt(Spawner, "m_itemCount", Count);
			}
			else
				Scope.WeaponCountModifier_ItemCount <- 0;
		}
	}.bindenv(::WeaponCountModifier)
	
	OnGameEvent_spawner_give_item = function (params)
    {
		local Spawner = EntIndexToHScript(params.spawner);
		if(!Spawner)
			return;
		
		local spawnflags = NetProps.GetPropInt(Spawner, "m_spawnflags");
		if(spawnflags & 8)
		{
			if(this.Settings.IgnoreInf)
				return;
		}
		
		if(!Spawner.ValidateScriptScope())
			return;
		
		local Scope = Spawner.GetScriptScope();
		if("WeaponCountModifier_ItemCount" in Scope)
		{
			if(Scope.WeaponCountModifier_ItemCount == 0)
				return;
		}
		else
		{
			Scope.WeaponCountModifier_ItemCount <- -1;
		}
		
		local WeaponName = ::WeaponLib.GetWeaponNameFromID(::WeaponLib.GetWeaponID(Spawner));
		if(WeaponName == null)
			return;
		
		local Weapons = this.Settings.Weapons;
		
		switch(WeaponName)
		{
			case "weapon_rifle_m60": case "weapon_grenade_launcher":
			{
				if(Scope.WeaponCountModifier_ItemCount == -1)
				{
					if(WeaponName in Weapons)
					{
						local Count = (typeof(Weapons[WeaponName]) == "array") ? RandomInt(Weapons[WeaponName][0], Weapons[WeaponName][1]) : Weapons[WeaponName];
						if(Count > 1)
						{
							local new = SpawnEntityFromTable(WeaponName + "_spawn", 
							{
								origin = Spawner.GetOrigin()
								angles = Spawner.GetAngles().ToKVString()
								count = 1
							});
							
							Spawner.Kill();
							
							if(new && new.ValidateScriptScope())
								new.GetScriptScope().WeaponCountModifier_ItemCount <- Count - 2;
						}
						else
						{
							Scope.WeaponCountModifier_ItemCount = 0;
						}
					}
					else
					{
						Scope.WeaponCountModifier_ItemCount = 0;
					}
				}
				else if(Scope.WeaponCountModifier_ItemCount > 0)
				{
					local new = SpawnEntityFromTable(WeaponName + "_spawn", 
					{
						origin = Spawner.GetOrigin()
						angles = Spawner.GetAngles().ToKVString()
						count = 1
					});
					
					Spawner.Kill();
					
					if(new && new.ValidateScriptScope())
						new.GetScriptScope().WeaponCountModifier_ItemCount <- Scope.WeaponCountModifier_ItemCount - 1;
				}
				
				break;
			}
			default:
			{
				Scope.WeaponCountModifier_ItemCount = 0;
				
				if(WeaponName in Weapons)
				{
					local Count = (typeof(Weapons[WeaponName]) == "array") ? RandomInt(Weapons[WeaponName][0], Weapons[WeaponName][1]) : Weapons[WeaponName];
					if(Count > 0)
					{
						if(spawnflags & 8)
							NetProps.SetPropInt(Spawner, "m_spawnflags", spawnflags & (~8));
						NetProps.SetPropInt(Spawner, "m_itemCount", Count);
					}
				}
				
				break;
			}
		}
    }.bindenv(::WeaponCountModifier)
}

__CollectEventCallbacks(::WeaponCountModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);