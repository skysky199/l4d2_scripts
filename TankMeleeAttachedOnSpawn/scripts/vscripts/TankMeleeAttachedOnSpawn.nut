/*
	Tank Melee Attached on Spawn by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("CacheLib/Melees");

::TankMeleeAttachedOnSpawn <-
{
	Settings = 
	{
		Chance = 100
		ModelScale = 1.5
		AttachMax = 5
		DropMelee = 0
		DropMax = 5
		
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
		local Table = HelperLib.LoadTable("TankMeleeAttachedOnSpawn/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Chance = 100"
				"ModelScale = 1.5"
				"AttachMax = 5"
				"DropMelee = 0"
				"DropMax = 5"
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
			HelperLib.SaveTable("TankMeleeAttachedOnSpawn/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in TankMeleeAttachedOnSpawn.Settings)
				{
					TankMeleeAttachedOnSpawn.Settings[name] = val;
				}
			}
		}
		
		TankMeleeAttachedOnSpawn.Settings.Chance = TankMeleeAttachedOnSpawn.Settings.Chance.tointeger();
		TankMeleeAttachedOnSpawn.Settings.ModelScale = TankMeleeAttachedOnSpawn.Settings.ModelScale.tofloat();
		TankMeleeAttachedOnSpawn.Settings.AttachMax = TankMeleeAttachedOnSpawn.Settings.AttachMax.tointeger();
		TankMeleeAttachedOnSpawn.Settings.DropMelee = !!TankMeleeAttachedOnSpawn.Settings.DropMelee;
		TankMeleeAttachedOnSpawn.Settings.DropMax = TankMeleeAttachedOnSpawn.Settings.DropMax.tointeger();
		
		if(TankMeleeAttachedOnSpawn.Settings.Chance < 0)
			TankMeleeAttachedOnSpawn.Settings.Chance = 0;
		else if (TankMeleeAttachedOnSpawn.Settings.Chance > 100)
			TankMeleeAttachedOnSpawn.Settings.Chance = 100;
			
		if(TankMeleeAttachedOnSpawn.Settings.ModelScale < 0.1)
			TankMeleeAttachedOnSpawn.Settings.ModelScale = 0.1;
		
		if(TankMeleeAttachedOnSpawn.Settings.AttachMax < 0)
			TankMeleeAttachedOnSpawn.Settings.AttachMax = 0;
		
		if(TankMeleeAttachedOnSpawn.Settings.DropMax < 0)
			TankMeleeAttachedOnSpawn.Settings.DropMax = 0;
			
		if(TankMeleeAttachedOnSpawn.Settings.Chance == 0 || TankMeleeAttachedOnSpawn.Settings.AttachMax == 0)
		{
			
		}
		else
		{
			foreach(idx, name in TankMeleeAttachedOnSpawn.Settings.Melees)
			{
				local model = CacheLib.ValidateMelee(name);
				
				if(model)
				{
					TankMeleeAttachedOnSpawn.MeleeNames.append(name);
					TankMeleeAttachedOnSpawn.MeleeModels.append(model);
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
		
		local arr = TankMeleeAttachedOnSpawn.AttachCache;
		local len = arr.len();
		local max = TankMeleeAttachedOnSpawn.Settings.AttachMax;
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
			targetname = "TMAOS_FakeModel"
			model = "models/infected/hulk.mdl"
			solid = 0
		});
		if(!FakeModel)
			return;
		
		local ran = RandomInt(0, TankMeleeAttachedOnSpawn.MeleeModels.len()-1);
		
		local FakeMelee = SpawnEntityFromTable("prop_dynamic_override",
		{
			targetname = "TMAOS_FakeMelee"
			model = TankMeleeAttachedOnSpawn.MeleeModels[ran]
			solid = 0
		});
		if(!FakeMelee)
		{
			FakeModel.Kill();
			return;
		}
		
		FakeMelee.SetModelScale(TankMeleeAttachedOnSpawn.Settings.ModelScale, 0.0);
		
		DoEntFire("!self", "SetAttached", "!activator", 0.0, Infected, FakeModel);
		DoEntFire("!self", "TurnOff", "", 0.0, null, FakeModel);
		
		DoEntFire("!self", "SetParent", "!activator", 0.0, FakeModel, FakeMelee);
		if(RandomInt(0, 1))
		{
			DoEntFire("!self", "SetParentAttachment", "rhand", 0.0, FakeModel, FakeMelee);
			DoEntFire("!self", "RunScriptCode", "self.SetLocalOrigin(Vector(-4.0, 0.0, 3.0));self.SetAngles(QAngle(0.0, -11.0,100.0))", 0.0, null, FakeMelee);
		}
		else
		{
			DoEntFire("!self", "SetParentAttachment", "lhand", 0.0, FakeModel, FakeMelee);
			DoEntFire("!self", "RunScriptCode", "self.SetLocalOrigin(Vector(4.0, 0.0, -3.0));self.SetAngles(QAngle(0.0, -11.0,100.0))", 0.0, null, FakeMelee);
		}
		
		Infected.GetScriptScope().TMAOS_Attachments <-
		{
			prop_dynamic_ornament = FakeModel
			prop_dynamic_override = FakeMelee
			melee_name = TankMeleeAttachedOnSpawn.MeleeNames[ran]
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
		
		local arr = TankMeleeAttachedOnSpawn.MeleeCache;
		arr.append(Melee);
		local len = arr.len();
		local max = TankMeleeAttachedOnSpawn.Settings.DropMax;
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

::TankMeleeAttachedOnSpawnEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		TankMeleeAttachedOnSpawn.LoadSettings();
		
		if(TankMeleeAttachedOnSpawn.MeleeModels.len() <= 0 || TankMeleeAttachedOnSpawn.Settings.Chance == 0 || TankMeleeAttachedOnSpawn.Settings.AttachMax == 0)
		{
			delete ::TankMeleeAttachedOnSpawn;
			delete ::TankMeleeAttachedOnSpawnEvents;
			try
			{
				delete EventLib.OnInfectedSpawned.Scanner.TankMeleeAttachedOnSpawn;
			}
			catch(a)
			{
			}
			
			return;
		}
		else
		{
			
		}
		
		TankMeleeAttachedOnSpawnEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_bot_replace = function (params)
    {
		local Tank = GetPlayerFromUserID(params.bot);
		if(!Tank)
			return;
		if(Tank.GetZombieType() != 8)
			return;
		if(Tank.IsIncapacitated() || Tank.IsDead() || Tank.IsDying())
			return;
		
		if(TankMeleeAttachedOnSpawn.Settings.Chance > RandomInt(0, 99))
		{
			TankMeleeAttachedOnSpawn.AttachMelee(Tank);
		}
    }
	
	OnGameEvent_bot_player_replace = function (params)
    {
		local Tank = GetPlayerFromUserID(params.bot);
		if(!Tank)
			return;
		if(Tank.GetZombieType() != 8)
			return;
		
		if(Tank.ValidateScriptScope())
		{
			local Scope = Tank.GetScriptScope();
			if("TMAOS_Attachments" in Scope)
			{
				local ornament = Scope.TMAOS_Attachments.prop_dynamic_ornament;
				if(ornament && ornament.IsValid())
				{
					DoEntFire("!self", "KillHierarchy", "", 0.0, null, ornament);
				}
				
				delete Scope.TMAOS_Attachments;
			}
		}
    }
	
	OnGameEvent_tank_spawn = function (params)
    {
		if(TankMeleeAttachedOnSpawn.Settings.Chance > RandomInt(0, 99))
		{
			local Tank = GetPlayerFromUserID(params.userid);
			if(!Tank)
				return;
			if(!IsPlayerABot(Tank))
				return;
			
			TankMeleeAttachedOnSpawn.AttachMelee(Tank);
		}
    }
	
	OnGameEvent_tank_killed = function (params)
    {
		local Tank = GetPlayerFromUserID(params.userid);
		if(Tank)
		{
			if(IsPlayerABot(Tank) && Tank.ValidateScriptScope())
			{
				local Scope = Tank.GetScriptScope();
				if("TMAOS_Attachments" in Scope)
				{
					local ornament = Scope.TMAOS_Attachments.prop_dynamic_ornament;
					if(ornament && ornament.IsValid())
					{
						DoEntFire("!self", "KillHierarchy", "", 0.0, null, ornament);
					}
					
					if(TankMeleeAttachedOnSpawn.Settings.DropMelee)
					{
						local override = Scope.TMAOS_Attachments.prop_dynamic_override;
						if(override && override.IsValid())
						{
							TankMeleeAttachedOnSpawn.ConvertMelee(override, Scope.TMAOS_Attachments.melee_name);
						}
					}
				}
			}
		}
    }
}

__CollectEventCallbacks(::TankMeleeAttachedOnSpawnEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);