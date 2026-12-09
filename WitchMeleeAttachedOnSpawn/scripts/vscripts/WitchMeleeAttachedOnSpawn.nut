/*
	Witch Melee Attached on Spawn by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("CacheLib/Melees");

::WitchMeleeAttachedOnSpawn <-
{
	Settings = 
	{
		Type = 3
		Chance = 100
		ModelScale = 1.2
		AttachMax = 30
		DropMelee = 0
		DropMax = 10
		
		Melees = 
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
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("WitchMeleeAttachedOnSpawn/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Type = 3"
				"Chance = 100"
				"ModelScale = 1.2"
				"AttachMax = 30"
				"DropMelee = 0"
				"DropMax = 10"
				""
				"Melees ="
				"["
				"	\"baseball_bat\""
				"	\"cricket_bat\""
				"	\"crowbar\""
				"	\"electric_guitar\""
				"	\"fireaxe\""
				"	\"frying_pan\""
				"	\"golfclub\""
				"	\"katana\""
				"	\"knife\""
				"	\"machete\""
				"	\"pitchfork\""
				"	\"shovel\""
				"	\"tonfa\""
				"]"
			]
			HelperLib.SaveTable("WitchMeleeAttachedOnSpawn/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in WitchMeleeAttachedOnSpawn.Settings)
				{
					WitchMeleeAttachedOnSpawn.Settings[name] = val;
				}
			}
		}
		
		WitchMeleeAttachedOnSpawn.Settings.Type = WitchMeleeAttachedOnSpawn.Settings.Type.tointeger();
		WitchMeleeAttachedOnSpawn.Settings.Chance = WitchMeleeAttachedOnSpawn.Settings.Chance.tointeger();
		WitchMeleeAttachedOnSpawn.Settings.ModelScale = WitchMeleeAttachedOnSpawn.Settings.ModelScale.tofloat();
		WitchMeleeAttachedOnSpawn.Settings.AttachMax = WitchMeleeAttachedOnSpawn.Settings.AttachMax.tointeger();
		WitchMeleeAttachedOnSpawn.Settings.DropMelee = !!WitchMeleeAttachedOnSpawn.Settings.DropMelee;
		WitchMeleeAttachedOnSpawn.Settings.DropMax = WitchMeleeAttachedOnSpawn.Settings.DropMax.tointeger();
		
		if(WitchMeleeAttachedOnSpawn.Settings.Chance < 0)
			WitchMeleeAttachedOnSpawn.Settings.Chance = 0;
		else if (WitchMeleeAttachedOnSpawn.Settings.Chance > 100)
			WitchMeleeAttachedOnSpawn.Settings.Chance = 100;
			
		if(WitchMeleeAttachedOnSpawn.Settings.ModelScale < 0.1)
			WitchMeleeAttachedOnSpawn.Settings.ModelScale = 0.1;
		
		if(WitchMeleeAttachedOnSpawn.Settings.AttachMax < 0)
			WitchMeleeAttachedOnSpawn.Settings.AttachMax = 0;
		
		if(WitchMeleeAttachedOnSpawn.Settings.DropMax < 0)
			WitchMeleeAttachedOnSpawn.Settings.DropMax = 0;
			
		if((WitchMeleeAttachedOnSpawn.Settings.Type & 3) == 0 || WitchMeleeAttachedOnSpawn.Settings.Chance == 0 || WitchMeleeAttachedOnSpawn.Settings.AttachMax == 0)
		{
			
		}
		else
		{
			foreach(idx, name in WitchMeleeAttachedOnSpawn.Settings.Melees)
			{
				local model = CacheLib.ValidateMelee(name);
				
				if(model)
				{
					WitchMeleeAttachedOnSpawn.MeleeNames.append(name);
					WitchMeleeAttachedOnSpawn.MeleeModels.append(model);
				}
			}
		}
		
		delete LoadSettings;
	}
	
	MeleeNames = []
	MeleeModels = []
	MeleeCache = []
	AttachCache = []
	
	AttachMelee = function(Infected)
	{
		if(!Infected.ValidateScriptScope())
			return;
		
		local arr = WitchMeleeAttachedOnSpawn.AttachCache;
		local len = arr.len();
		local max = WitchMeleeAttachedOnSpawn.Settings.AttachMax;
		if(len >= max)
		{
			for(local i = len-1; i >= 0; i--)
			{
				if(arr[i] == null)
				{
					arr.remove(i);
					len--;
				}
				else if(!arr[i].IsValid())
				{
					arr.remove(i);
					len--;
				}
			}
			
			if(len >= max)
			{
				return;
			}
		}
		
		local FakeModel = SpawnEntityFromTable("prop_dynamic_ornament", 
		{
			targetname = "WMAOS_FakeModel"
			model = "models/infected/hulk.mdl"
			solid = 0
		});
		if(!FakeModel)
			return;
		
		local ran = RandomInt(0, WitchMeleeAttachedOnSpawn.MeleeModels.len()-1);
		
		local FakeMelee = SpawnEntityFromTable("prop_dynamic_override",
		{
			targetname = "WMAOS_FakeMelee"
			model = WitchMeleeAttachedOnSpawn.MeleeModels[ran]
			solid = 0
		});
		if(!FakeMelee)
		{
			FakeModel.Kill();
			return;
		}
		
		FakeMelee.SetModelScale(WitchMeleeAttachedOnSpawn.Settings.ModelScale, 0.0);
		
		DoEntFire("!self", "SetAttached", "!activator", 0.0, Infected, FakeModel);
		DoEntFire("!self", "TurnOff", "", 0.0, null, FakeModel);
		
		DoEntFire("!self", "SetParent", "!activator", 0.0, FakeModel, FakeMelee);
		if(RandomInt(0, 1))
		{
			DoEntFire("!self", "SetParentAttachment", "rhand", 0.0, FakeModel, FakeMelee);
			DoEntFire("!self", "RunScriptCode", "self.SetLocalOrigin(Vector(-10.0,-2.0,0.0));self.SetAngles(QAngle(180.0,180.0,0.0))", 0.0, null, FakeMelee);
		}
		else
		{
			DoEntFire("!self", "SetParentAttachment", "lhand", 0.0, FakeModel, FakeMelee);
			DoEntFire("!self", "RunScriptCode", "self.SetLocalOrigin(Vector(-5.0,-2.0,0.0))", 0.0, null, FakeMelee);
		}
		
		Infected.GetScriptScope().WMAOS_Attachments <-
		{
			prop_dynamic_ornament = FakeModel
			prop_dynamic_override = FakeMelee
			melee_name = WitchMeleeAttachedOnSpawn.MeleeNames[ran]
		}
		
		arr.append(FakeModel);
	}
	
	ConvertMelee = function(FakeMelee, melee_name)
	{
		local Melee = SpawnEntityFromTable("weapon_melee",
		{
			origin = FakeMelee.GetOrigin()
			melee_script_name = melee_name
		});
		
		if(!Melee)
			return;
		
		local arr = WitchMeleeAttachedOnSpawn.MeleeCache;
		arr.append(Melee);
		local len = arr.len();
		local max = WitchMeleeAttachedOnSpawn.Settings.DropMax;
		if(len > max)
		{
			for(local i = len-1; i >= 0; i--)
			{
				if(arr[i] == null)
				{
					arr.remove(i);
					len--;
				}
				else if(!arr[i].IsValid())
				{
					arr.remove(i);
					len--;
				}
				else if(arr[i].GetOwnerEntity())
				{
					arr.remove(i);
					len--;
				}
			}
			
			if(len > max)
			{
				arr[0].Kill();
				arr.remove(0);
			}
		}
	}
}

::WitchMeleeAttachedOnSpawnEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		WitchMeleeAttachedOnSpawn.LoadSettings();
		
		if(WitchMeleeAttachedOnSpawn.MeleeModels.len() <= 0 || (WitchMeleeAttachedOnSpawn.Settings.Type & 3) == 0 || WitchMeleeAttachedOnSpawn.Settings.Chance == 0 || WitchMeleeAttachedOnSpawn.Settings.AttachMax == 0)
		{
			delete ::WitchMeleeAttachedOnSpawn;
			delete ::WitchMeleeAttachedOnSpawnEvents;
			try
			{
				delete EventLib.OnInfectedSpawned.Scanner.WitchMeleeAttachedOnSpawn;
			}
			catch(a)
			{
			}
			
			return;
		}
		else
		{
			if((WitchMeleeAttachedOnSpawn.Settings.Type & 3) == 3)
			{
				WitchMeleeAttachedOnSpawnEvents.OnGameEvent_witch_spawn = function(params)
				{
					if(WitchMeleeAttachedOnSpawn.Settings.Chance > RandomInt(0, 99))
					{
						local Witch = EntIndexToHScript(params.witchid);
						if(!Witch)
							return;
						
						WitchMeleeAttachedOnSpawn.AttachMelee(Witch);
					}
				}
			}
		}
		
		WitchMeleeAttachedOnSpawnEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_witch_spawn = function (params)
    {
		if(WitchMeleeAttachedOnSpawn.Settings.Chance > RandomInt(0, 99))
		{
			local Witch = EntIndexToHScript(params.witchid);
			if(!Witch)
				return;
			
			local Gender = NetProps.GetPropInt(Witch, "m_Gender");
			
			if(Gender == GENDER_WITCHBRIDE)
			{
				if(WitchMeleeAttachedOnSpawn.Settings.Type & 2)
					WitchMeleeAttachedOnSpawn.AttachMelee(Witch);
			}
			else
			{
				if(WitchMeleeAttachedOnSpawn.Settings.Type & 1)
					WitchMeleeAttachedOnSpawn.AttachMelee(Witch);
			}
		}
    }
	
	OnGameEvent_witch_killed = function (params)
    {
		local Witch = EntIndexToHScript(params.witchid);
		if(Witch)
		{
			if(Witch.ValidateScriptScope())
			{
				local Scope = Witch.GetScriptScope();
				if("WMAOS_Attachments" in Scope)
				{
					local ornament = Scope.WMAOS_Attachments.prop_dynamic_ornament;
					if(ornament && ornament.IsValid())
					{
						DoEntFire("!self", "KillHierarchy", "", 0.0, null, ornament);
					}
					
					if(WitchMeleeAttachedOnSpawn.Settings.DropMelee)
					{
						local override = Scope.WMAOS_Attachments.prop_dynamic_override;
						if(override && override.IsValid())
						{
							WitchMeleeAttachedOnSpawn.ConvertMelee(override, Scope.WMAOS_Attachments.melee_name);
						}
					}
				}
			}
		}
    }
}

__CollectEventCallbacks(::WitchMeleeAttachedOnSpawnEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);