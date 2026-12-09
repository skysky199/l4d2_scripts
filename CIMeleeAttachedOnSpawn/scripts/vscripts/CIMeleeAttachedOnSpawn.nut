/*
	CI Melee Attached on Spawn by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D2]CI with melee (僵尸随机手持近战)
*	Author	:	LinLinLin (萌新/幸运星)
*	Descrp	:	A plugins which attach melee to the CI. (僵尸随机手持近战)
*	Link	:	https://forums.alliedmods.net/showthread.php?p=2774654
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=LinLinLin
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("CacheLib/Melees");

::CIMeleeAttachedOnSpawn <-
{
	Settings = 
	{
		Type = 3
		Chance = 100
		ModelScale = 1.2
		AttachMax = 30
		DropMelee = 0
		DropMax = 10
		HandCheck = 0
		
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
		local Table = HelperLib.LoadTable("CIMeleeAttachedOnSpawn/Settings");
		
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
				"HandCheck = 0"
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
			HelperLib.SaveTable("CIMeleeAttachedOnSpawn/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in CIMeleeAttachedOnSpawn.Settings)
				{
					CIMeleeAttachedOnSpawn.Settings[name] = val;
				}
			}
		}
		
		CIMeleeAttachedOnSpawn.Settings.Type = CIMeleeAttachedOnSpawn.Settings.Type.tointeger();
		CIMeleeAttachedOnSpawn.Settings.Chance = CIMeleeAttachedOnSpawn.Settings.Chance.tointeger();
		CIMeleeAttachedOnSpawn.Settings.ModelScale = CIMeleeAttachedOnSpawn.Settings.ModelScale.tofloat();
		CIMeleeAttachedOnSpawn.Settings.AttachMax = CIMeleeAttachedOnSpawn.Settings.AttachMax.tointeger();
		CIMeleeAttachedOnSpawn.Settings.DropMelee = !!CIMeleeAttachedOnSpawn.Settings.DropMelee;
		CIMeleeAttachedOnSpawn.Settings.DropMax = CIMeleeAttachedOnSpawn.Settings.DropMax.tointeger();
		
		if(CIMeleeAttachedOnSpawn.Settings.Chance < 0)
			CIMeleeAttachedOnSpawn.Settings.Chance = 0;
		else if (CIMeleeAttachedOnSpawn.Settings.Chance > 100)
			CIMeleeAttachedOnSpawn.Settings.Chance = 100;
			
		if(CIMeleeAttachedOnSpawn.Settings.ModelScale < 0.1)
			CIMeleeAttachedOnSpawn.Settings.ModelScale = 0.1;
		
		if(CIMeleeAttachedOnSpawn.Settings.AttachMax < 0)
			CIMeleeAttachedOnSpawn.Settings.AttachMax = 0;
		
		if(CIMeleeAttachedOnSpawn.Settings.DropMax < 0)
			CIMeleeAttachedOnSpawn.Settings.DropMax = 0;
		
		CIMeleeAttachedOnSpawn.Settings.HandCheck = !!CIMeleeAttachedOnSpawn.Settings.HandCheck;
			
		if((CIMeleeAttachedOnSpawn.Settings.Type & 3) == 0 || CIMeleeAttachedOnSpawn.Settings.Chance == 0 || CIMeleeAttachedOnSpawn.Settings.AttachMax == 0)
		{
			
		}
		else
		{
			foreach(idx, name in CIMeleeAttachedOnSpawn.Settings.Melees)
			{
				local model = CacheLib.ValidateMelee(name);
				
				if(model)
				{
					CIMeleeAttachedOnSpawn.MeleeNames.append(name);
					CIMeleeAttachedOnSpawn.MeleeModels.append(model);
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
		
		local arr = this.AttachCache;
		local len = arr.len();
		local max = this.Settings.AttachMax;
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
			targetname = "CIMAOS_FakeModel"
			model = "models/infected/hulk.mdl"
			solid = 0
		});
		if(!FakeModel)
			return;
		
		local ran = RandomInt(0, this.MeleeModels.len()-1);
		
		local FakeMelee = SpawnEntityFromTable("prop_dynamic_override",
		{
			targetname = "CIMAOS_FakeMelee"
			model = this.MeleeModels[ran]
			solid = 0
		});
		if(!FakeMelee)
		{
			FakeModel.Kill();
			return;
		}
		
		FakeMelee.SetModelScale(this.Settings.ModelScale, 0.0);
		
		DoEntFire("!self", "SetAttached", "!activator", 0.0, Infected, FakeModel);
		DoEntFire("!self", "TurnOff", "", 0.0, null, FakeModel);
		
		DoEntFire("!self", "SetParent", "!activator", 0.0, FakeModel, FakeMelee);
		
		local rhand = false;
		if(RandomInt(0, 1))
		{
			rhand = true;
			DoEntFire("!self", "SetParentAttachment", "rhand", 0.0, FakeModel, FakeMelee);
			DoEntFire("!self", "RunScriptCode", "self.SetLocalOrigin(Vector(-10.0,-2.0,0.0));self.SetAngles(QAngle(180.0,180.0,0.0))", 0.0, null, FakeMelee);
		}
		else
		{
			DoEntFire("!self", "SetParentAttachment", "lhand", 0.0, FakeModel, FakeMelee);
			DoEntFire("!self", "RunScriptCode", "self.SetLocalOrigin(Vector(-5.0,-2.0,0.0))", 0.0, null, FakeMelee);
		}
		
		Infected.GetScriptScope().CIMAOS_Attachments <-
		{
			prop_dynamic_ornament = FakeModel
			prop_dynamic_override = FakeMelee
			melee_name = this.MeleeNames[ran]
			is_right_hand = rhand
		}
		
		arr.append(FakeModel.weakref());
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
		
		local arr = this.MeleeCache;
		arr.append(Melee.weakref());
		local len = arr.len();
		local max = this.Settings.DropMax;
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

::CIMeleeAttachedOnSpawnEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		CIMeleeAttachedOnSpawn.LoadSettings();
		
		if(CIMeleeAttachedOnSpawn.MeleeModels.len() <= 0 || (CIMeleeAttachedOnSpawn.Settings.Type & 3) == 0 || CIMeleeAttachedOnSpawn.Settings.Chance == 0 || CIMeleeAttachedOnSpawn.Settings.AttachMax == 0)
		{
			delete ::CIMeleeAttachedOnSpawn;
			delete ::CIMeleeAttachedOnSpawnEvents;
			try
			{
				delete EventLib.OnInfectedSpawned.Scanner.CIMeleeAttachedOnSpawn;
			}
			catch(a)
			{
			}
			
			return;
		}
		else
		{
			IncludeScript("EventLib/OnInfectedSpawned");
			
			EventLib.OnInfectedSpawned.Scanner.CIMeleeAttachedOnSpawn <- function(Entity, EntityIndex, Gender)
			{
				if(this.Settings.Chance > RandomInt(0, 99))
				{
					switch(Gender)
					{
						case GENDER_CEDA: case GENDER_MUDMAN:
						case GENDER_ROADCREW: case GENDER_FALLENSURVIVOR:
						case GENDER_RIOT: case GENDER_CLOWN: case GENDER_JIMMY:
						{
							if(this.Settings.Type & 2)
								this.AttachMelee(Entity);
							break;
						}
						default:
						{
							if(this.Settings.Type & 1)
								this.AttachMelee(Entity);
							break;
						}
					}
				}
			}.bindenv(::CIMeleeAttachedOnSpawn)
		}
		
		CIMeleeAttachedOnSpawnEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_infected_hurt = function(params)
	{
		if(!this.Settings.HandCheck)
			return;
		
		local Infected = EntIndexToHScript(params.entityid);
		if(!Infected)
			return;
		if(Infected.GetClassname() != "infected")
			return;
		
		local Scope = Infected.GetScriptScope();
		if(!Scope)
			return;
		if(!("CIMAOS_Attachments" in Scope))
			return;
		
		local Wound1, Wound2;
		local rhand1 = -1;
		local rhand2 = -1;
		
		local Gender = NetProps.GetPropInt(Infected, "m_Gender");
		switch(Gender)
		{
			case GENDER_FEMALE: case GENDER_FEMALE_L4D1: 
			{
				Wound1 = NetProps.GetPropInt(Infected, "m_iRequestedWound1");
				Wound2 = NetProps.GetPropInt(Infected, "m_iRequestedWound2");
				
				switch(Wound1)
				{
					case 12: case 10: case 11: 
					{
						rhand1 = 1;
						
						break;
					}
					case 18: case 17: case 9:
					{
						rhand1 = 0;
						
						break;
					}
				}
				
				switch(Wound2)
				{
					case 12: case 9: case 10: case 11: 
					{
						rhand2 = 1;
						
						break;
					}
					case 18: case 17:
					{
						rhand2 = 0;
						
						break;
					}
				}
				
				break;
			}
			case GENDER_MALE: case GENDER_MALE_L4D1: case GENDER_POLICE_L4D1:
			case GENDER_MUDMAN: case GENDER_ROADCREW: case GENDER_CLOWN: case GENDER_FALLENSURVIVOR: 
			{
				Wound1 = NetProps.GetPropInt(Infected, "m_iRequestedWound1");
				Wound2 = NetProps.GetPropInt(Infected, "m_iRequestedWound2");
				
				switch(Wound1)
				{
					case 13: case 11: case 12:
					{
						rhand1 = 1;
						
						break;
					}
					case 19: case 10: case 18:
					{
						rhand1 = 0;
						
						break;
					}
				}
				
				switch(Wound2)
				{
					case 13: case 11: case 12:
					{
						rhand1 = 1;
						
						break;
					}
					case 19: case 10: case 18:
					{
						rhand1 = 0;
						
						break;
					}
				}
				
				break;
			}
			case GENDER_CEDA:
			{
				Wound1 = NetProps.GetPropInt(Infected, "m_iRequestedWound1");
				Wound2 = NetProps.GetPropInt(Infected, "m_iRequestedWound2");
				
				switch(Wound1)
				{
					case 3: case 2:
					{
						rhand1 = 1;
						
						break;
					}
					case 7: case 6:
					{
						rhand1 = 0;
						
						break;
					}
				}
				
				switch(Wound2)
				{
					case 3: case 2:
					{
						rhand1 = 1;
						
						break;
					}
					case 7: case 6:
					{
						rhand1 = 0;
						
						break;
					}
				}
				
				break;
			}
			default:
			{
				break;
			}
		}
		
		if(((rhand1 == 1 || rhand2 == 1) && Scope.CIMAOS_Attachments.is_right_hand)
		|| ((rhand1 == 0 || rhand2 == 0) && !Scope.CIMAOS_Attachments.is_right_hand))
		{
			local ornament = Scope.CIMAOS_Attachments.prop_dynamic_ornament;
			if(ornament && ornament.IsValid())
			{
				DoEntFire("!self", "KillHierarchy", "", 0.0, null, ornament);
			}
			
			if(this.Settings.DropMelee)
			{
				local override = Scope.CIMAOS_Attachments.prop_dynamic_override;
				if(override && override.IsValid())
				{
					this.ConvertMelee(override, Scope.CIMAOS_Attachments.melee_name);
				}
			}
			
			delete Scope.CIMAOS_Attachments;
		}
		
	}.bindenv(::CIMeleeAttachedOnSpawn)
	
	
	OnGameEvent_player_death = function (params)
    {
		local Infected = "userid" in params ? null : EntIndexToHScript(params.entityid);
		if(!Infected)
			return;
		
		local Scope = Infected.GetScriptScope();
		if(!Scope)
			return;
		
		if("CIMAOS_Attachments" in Scope)
		{
			local ornament = Scope.CIMAOS_Attachments.prop_dynamic_ornament;
			if(ornament && ornament.IsValid())
			{
				DoEntFire("!self", "KillHierarchy", "", 0.0, null, ornament);
			}
			
			if(this.Settings.DropMelee)
			{
				local override = Scope.CIMAOS_Attachments.prop_dynamic_override;
				if(override && override.IsValid())
				{
					this.ConvertMelee(override, Scope.CIMAOS_Attachments.melee_name);
				}
			}
			
			delete Scope.CIMAOS_Attachments;
		}
    }.bindenv(::CIMeleeAttachedOnSpawn)
}

__CollectEventCallbacks(::CIMeleeAttachedOnSpawnEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);