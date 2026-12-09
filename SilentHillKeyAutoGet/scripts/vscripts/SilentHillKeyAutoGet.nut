/*
	Silent Hill Key Auto Get by skysky199 (STEAM_1:0:56199937)
*/

switch(Director.GetMapName().tolower())
{
	case "sh_01":
	{
		EntFire("buildingroom_button", "RunScriptCode", "self.ValidateScriptScope()");
		EntFire("buildingroom_button", "RunScriptCode", @"
		this.InputUse <- function()
		{
			if(Entities.FindByName(null, ""time_button_infect_worker*""))
			{
				EntFire(""time_button_infect_worker*"", ""Use"", """", 0.0, activator);
				return false;
			}
			else
			{
				this.InputUse = function(){return true;}
			}
			
			return true;
		}
		");
		
		EntFire("time_button_infect_worker*", "AddOutput", "OnTimeUp monster_key*:Use::1.0:-1");
		EntFire("saferoom_button", "AddOutput", "OnUseLocked dogkeybutton*:Use::0.0:1");
		
		local glow_optional = Entities.FindByName(null, "glow_hint_optional");
		if(!glow_optional)
		{
			glow_optional = SpawnEntityFromTable("prop_dynamic_ornament", 
			{
				targetname = "glow_hint_optional"
				solid = 0
				glowstate = 3
				glowrange = 0
				glowrangemin = 100
				glowcolor = "255 165 0"
				rendermode = 10
				spawnflags = 128
			});
			if(glow_optional.ValidateScriptScope())
			{
				glow_optional.GetScriptScope().SetAttachedTo <- function(entity, targetname = null)
				{
					if(entity && entity.IsValid())
					{
						self.SetOrigin(entity.GetOrigin());
						self.SetModel(entity.GetModelName());
						self.SetAngles(entity.GetAngles());
						DoEntFire("!self", "ClearParent", "", 0.0, null, self);
						DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
					}
					else if(targetname)
					{
						entity = null;
						while(entity = Entities.FindByName(entity, targetname))
						{
							if(NetProps.GetPropInt(entity, "m_fEffects") & 32)
								continue;
							
							self.SetOrigin(entity.GetOrigin());
							self.SetModel(entity.GetModelName());
							self.SetAngles(entity.GetAngles());
							DoEntFire("!self", "ClearParent", "", 0.0, null, self);
							DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
						}
					}
				}
			}
		}
		
		local glow_goal = Entities.FindByName(null, "glow_hint_goal");
		if(!glow_goal)
		{
			glow_goal = SpawnEntityFromTable("prop_dynamic_ornament", 
			{
				targetname = "glow_hint_goal"
				solid = 0
				glowstate = 3
				glowrange = 0
				glowrangemin = 100
				glowcolor = "127 166 201"
				rendermode = 10
				spawnflags = 128
			});
			if(glow_goal.ValidateScriptScope())
			{
				glow_goal.GetScriptScope().SetAttachedTo <- function(entity, targetname = null)
				{
					if(entity && entity.IsValid())
					{
						self.SetOrigin(entity.GetOrigin());
						self.SetModel(entity.GetModelName());
						self.SetAngles(entity.GetAngles());
						DoEntFire("!self", "ClearParent", "", 0.0, null, self);
						DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
					}
					else if(targetname)
					{
						entity = null;
						while(entity = Entities.FindByName(entity, targetname))
						{
							if(NetProps.GetPropInt(entity, "m_fEffects") & 32)
								continue;
							
							self.SetOrigin(entity.GetOrigin());
							self.SetModel(entity.GetModelName());
							self.SetAngles(entity.GetAngles());
							DoEntFire("!self", "ClearParent", "", 0.0, null, self);
							DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
						}
					}
				}
			}
		}
		
		//glow_optional
		EntFire("ragdoll_infected_worker*", "RunScriptCode", "self.ValidateScriptScope()", 1.0);
		
		EntFire("ragdoll_infected_worker*", "RunScriptCode", "activator.GetScriptScope().SetAttachedTo(self)", 1.0, glow_optional);
		
		EntFire("time_button_infect_worker*", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnTimeUp"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"doghousekey*"""")"", 1.0, 1);
		");
		
		EntFire("dogkeybutton*", "AddOutput", "OnPressed glow_hint_optional:Kill::0.0:1");
		
		//glow_goal
		EntFire("buildingdoor", "RunScriptCode", "self.ValidateScriptScope()", 1.0);
		
		EntFire("buildingdoor", "RunScriptCode", "activator.GetScriptScope().SetAttachedTo(self)", 1.0, glow_goal);
		
		EntFire("buildingroom_button", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"checkpointdoor"""")"", 1.0, 1);
		");
		
		break;
	}
	case "sh_02":
	{
		local glow_goal = Entities.FindByName(null, "glow_hint_goal");
		if(!glow_goal)
		{
			glow_goal = SpawnEntityFromTable("prop_dynamic_ornament", 
			{
				targetname = "glow_hint_goal"
				solid = 0
				glowstate = 3
				glowrange = 0
				glowrangemin = 100
				glowcolor = "127 166 201"
				rendermode = 10
				spawnflags = 128
			});
			if(glow_goal.ValidateScriptScope())
			{
				glow_goal.GetScriptScope().SetAttachedTo <- function(entity, targetname = null)
				{
					if(entity && entity.IsValid())
					{
						self.SetOrigin(entity.GetOrigin());
						self.SetModel(entity.GetModelName());
						self.SetAngles(entity.GetAngles());
						DoEntFire("!self", "ClearParent", "", 0.0, null, self);
						DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
					}
					else if(targetname)
					{
						entity = null;
						while(entity = Entities.FindByName(entity, targetname))
						{
							if(NetProps.GetPropInt(entity, "m_fEffects") & 32)
								continue;
							
							self.SetOrigin(entity.GetOrigin());
							self.SetModel(entity.GetModelName());
							self.SetAngles(entity.GetAngles());
							DoEntFire("!self", "ClearParent", "", 0.0, null, self);
							DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
						}
					}
				}
			}
		}
		
		EntFire("ragdoll_infected_worker", "RunScriptCode", "self.ValidateScriptScope()", 1.0);
		EntFire("ragdoll_infected_worker", "RunScriptCode", "activator.GetScriptScope().SetAttachedTo(self)", 1.0, glow_goal);
		
		EntFire("monster_key_button", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"sewer_door_locked_nr1"""")"", 0.0, 1);
		");
		
		EntFire("graveyard_door_button", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"gravestone_prop"""")"", 0.0, 1);
		");
		
		EntFire("graveyard_key_button", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"supply_room_door"""")"", 0.0, 1);
		");
		
		EntFire("supply_room_button", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"machine_room_prop"""")"", 0.0, 1);
		");
		
		EntFire("machine_room_button", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"electrical_door"""")"", 0.0, 1);
		");
		
		EntFire("fakedoor_button", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"dl"""")"", 0.0, 1);
		");
		
		EntFire("bh", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"radio"""")"", 0.0, 1);
		");
		
		EntFire("radiobutton", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_goal"", ""Kill"", """", 0.0, 1);
		");
		
		break;
	}
	case "sh_03":
	{
		EntFire("saferoom", "AddOutput", "OnUseLocked saferoombutton*:Use::0.0:1");
		EntFire("cafedoor", "AddOutput", "OnUseLocked cafebutton*:Use::0.0:1");
		EntFire("motelroom", "AddOutput", "OnUseLocked motelbutton*:Use::0.0:1");
		
		EntFire("fencedoor", "RunScriptCode", "self.ValidateScriptScope()");
		EntFire("fencedoor", "RunScriptCode", @"
		this.InputUse <- function()
		{
			EntFire(""fencedoorbutton*"", ""Use"", """", 0.1, activator);
			this.InputUse = function(){return true;}
			return true;
		}
		");
		
		local glow_optional = Entities.FindByName(null, "glow_hint_optional*");
		if(!glow_optional)
		{
			for(local i = 1; i <= 2; i++)
			{
				glow_optional = SpawnEntityFromTable("prop_dynamic_ornament", 
				{
					targetname = "glow_hint_optional_" + i.tostring()
					solid = 0
					glowstate = 3
					glowrange = 0
					glowrangemin = 100
					glowcolor = "255 165 0"
					rendermode = 10
					spawnflags = 128
				});
				if(glow_optional.ValidateScriptScope())
				{
					glow_optional.GetScriptScope().SetAttachedTo <- function(entity, targetname = null)
					{
						if(self.GetModelScale() != 1.0)
							self.SetModelScale(1.0, 0.0);
						
						if(entity && entity.IsValid())
						{
							self.SetOrigin(entity.GetOrigin());
							self.SetModel(entity.GetModelName());
							self.SetAngles(entity.GetAngles());
							DoEntFire("!self", "ClearParent", "", 0.0, null, self);
							DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
						}
						else if(targetname)
						{
							entity = null;
							local iskey = targetname.find("key") != null;
							
							while(entity = Entities.FindByName(entity, targetname))
							{
								if(NetProps.GetPropInt(entity, "m_fEffects") & 32)
									continue;
								
								self.SetOrigin(entity.GetOrigin());
								self.SetModel(entity.GetModelName());
								self.SetAngles(entity.GetAngles());
								
								if(iskey)
								{
									DoEntFire("!self", "SetAttached", "!activator", 0.0, entity, self);
									DoEntFire("!self", "ClearParent", "", 0.01, null, self);
									self.SetModelScale(3.0, 0.0);
								}
								else
								{
									DoEntFire("!self", "ClearParent", "", 0.0, null, self);
									DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
								}
							}
						}
					}
				}
			}
		}
		
		local glow_goal = Entities.FindByName(null, "glow_hint_goal");
		if(!glow_goal)
		{
			glow_goal = SpawnEntityFromTable("prop_dynamic_ornament", 
			{
				targetname = "glow_hint_goal"
				solid = 0
				glowstate = 3
				glowrange = 0
				glowrangemin = 100
				glowcolor = "127 166 201"
				rendermode = 10
				spawnflags = 128
			});
			if(glow_goal.ValidateScriptScope())
			{
				glow_goal.GetScriptScope().SetAttachedTo <- function(entity, targetname = null)
				{
					if(entity && entity.IsValid())
					{
						self.SetOrigin(entity.GetOrigin());
						self.SetModel(entity.GetModelName());
						self.SetAngles(entity.GetAngles());
						DoEntFire("!self", "ClearParent", "", 0.0, null, self);
						DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
					}
					else if(targetname)
					{
						entity = null;
						while(entity = Entities.FindByName(entity, targetname))
						{
							if(NetProps.GetPropInt(entity, "m_fEffects") & 32)
								continue;
							
							self.SetOrigin(entity.GetOrigin());
							self.SetModel(entity.GetModelName());
							self.SetAngles(entity.GetAngles());
							DoEntFire("!self", "ClearParent", "", 0.0, null, self);
							DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
						}
					}
				}
			}
		}
		
		//glow_optional
		EntFire("glow_hint_optional_1", "RunScriptCode", @"this.SetAttachedTo(null, ""cafekey*"")", 1.0);
		
		EntFire("cafebutton*", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional_1"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"cafe5to2entrancedoor"""")"", 0.0, 1);
		");
		
		EntFire("saferoombutton", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional_1"", ""Kill"", """", 0.0, 1);
		");
		
		EntFire("glow_hint_optional_2", "RunScriptCode", @"this.SetAttachedTo(null, ""motelkey*"")", 1.0);
		
		EntFire("motelbutton*", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional_2"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"roomdoor"""")"", 0.0, 1);
		");
		
		EntFire("fencedoorbutton", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional_2"", ""Kill"", """", 0.0, 1);
		");
		
		//glow_goal
		EntFire("saferoomdoor", "RunScriptCode", "self.ValidateScriptScope()", 1.0);
		EntFire("saferoomdoor", "RunScriptCode", "activator.GetScriptScope().SetAttachedTo(self)", 1.0, glow_goal);
		
		break;
	}
	case "sh_04":
	{
		local glow_goal = Entities.FindByName(null, "glow_hint_goal");
		if(!glow_goal)
		{
			glow_goal = SpawnEntityFromTable("prop_dynamic_ornament", 
			{
				targetname = "glow_hint_goal"
				solid = 0
				glowstate = 3
				glowrange = 0
				glowrangemin = 100
				glowcolor = "127 166 201"
				rendermode = 10
				spawnflags = 128
			});
			if(glow_goal.ValidateScriptScope())
			{
				glow_goal.GetScriptScope().SetAttachedTo <- function(entity, targetname = null)
				{
					if(entity && entity.IsValid())
					{
						self.SetOrigin(entity.GetOrigin());
						self.SetModel(entity.GetModelName());
						self.SetAngles(entity.GetAngles());
						DoEntFire("!self", "ClearParent", "", 0.0, null, self);
						DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
					}
					else if(targetname)
					{
						entity = null;
						while(entity = Entities.FindByName(entity, targetname))
						{
							if(NetProps.GetPropInt(entity, "m_fEffects") & 32)
								continue;
							
							self.SetOrigin(entity.GetOrigin());
							self.SetModel(entity.GetModelName());
							self.SetAngles(entity.GetAngles());
							DoEntFire("!self", "ClearParent", "", 0.0, null, self);
							DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
						}
					}
				}
			}
		}
		
		EntFire("helldoorbutton", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"mannequinn_Parts"""")"", 0.0, 1);
		");
		
		EntFire("mannequinn_key_button", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"exitdoor3stairs2"""")"", 0.0, 1);
		");
		
		EntFire("exitdoor3stairs2_button", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"absolutepressure"""")"", 0.0, 1);
		");
		
		EntFire("exitdoor3stairs2_button", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"absolutepressure"""")"", 0.0, 1);
		");
		
		EntFire("func_button", "RunScriptCode", @"
		if(NetProps.GetPropInt(self, ""m_iHammerID"") == 1448511)
			EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"startdoor2"""")"", 0.0, 1);
		");
		
		EntFire("Second_floor_button_startarea", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"newspaper_Cult_4"""")"", 0.0, 1);
		");
		
		EntFire("saferoom_key_button", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"saferoomdoor"""")"", 0.0, 1);
		");
		
		break;
	}
	case "sh_05":
	{
		EntFire("saferoom_button", "AddOutput", "OnUseLocked time_button_infect_worker:Use::0.0:-1");
		EntFire("time_button_infect_worker", "AddOutput", "OnTimeUp monster_key_button*:Use::1.0:-1");
		
		local glow_optional = Entities.FindByName(null, "glow_hint_optional");
		if(!glow_optional)
		{
			glow_optional = SpawnEntityFromTable("prop_dynamic_ornament", 
			{
				targetname = "glow_hint_optional"
				solid = 0
				glowstate = 3
				glowrange = 0
				glowrangemin = 100
				glowcolor = "255 165 0"
				rendermode = 10
				spawnflags = 128
			});
			if(glow_optional.ValidateScriptScope())
			{
				glow_optional.GetScriptScope().SetAttachedTo <- function(entity, targetname = null)
				{
					if(entity && entity.IsValid())
					{
						self.SetOrigin(entity.GetOrigin());
						self.SetModel(entity.GetModelName());
						self.SetAngles(entity.GetAngles());
						DoEntFire("!self", "ClearParent", "", 0.0, null, self);
						DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
					}
					else if(targetname)
					{
						entity = null;
						while(entity = Entities.FindByName(entity, targetname))
						{
							if(NetProps.GetPropInt(entity, "m_fEffects") & 32)
								continue;
							
							self.SetOrigin(entity.GetOrigin());
							self.SetModel(entity.GetModelName());
							self.SetAngles(entity.GetAngles());
							DoEntFire("!self", "ClearParent", "", 0.0, null, self);
							DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
						}
					}
				}
			}
		}
		
		local glow_goal = Entities.FindByName(null, "glow_hint_goal");
		if(!glow_goal)
		{
			glow_goal = SpawnEntityFromTable("prop_dynamic_ornament", 
			{
				targetname = "glow_hint_goal"
				solid = 0
				glowstate = 3
				glowrange = 0
				glowrangemin = 100
				glowcolor = "127 166 201"
				rendermode = 10
				spawnflags = 128
			});
			if(glow_goal.ValidateScriptScope())
			{
				glow_goal.GetScriptScope().SetAttachedTo <- function(entity, targetname = null)
				{
					if(entity && entity.IsValid())
					{
						self.SetOrigin(entity.GetOrigin());
						self.SetModel(entity.GetModelName());
						self.SetAngles(entity.GetAngles());
						DoEntFire("!self", "ClearParent", "", 0.0, null, self);
						DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
					}
					else if(targetname)
					{
						entity = null;
						while(entity = Entities.FindByName(entity, targetname))
						{
							if(NetProps.GetPropInt(entity, "m_fEffects") & 32)
								continue;
							
							self.SetOrigin(entity.GetOrigin());
							self.SetModel(entity.GetModelName());
							self.SetAngles(entity.GetAngles());
							DoEntFire("!self", "ClearParent", "", 0.0, null, self);
							DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
						}
					}
				}
			}
		}
		
		//glow_optional
		EntFire("ragdoll_infected_worker", "RunScriptCode", "self.ValidateScriptScope()", 1.0);
		EntFire("ragdoll_infected_worker", "RunScriptCode", "activator.GetScriptScope().SetAttachedTo(self);", 1.0, glow_optional);
		
		EntFire("monster_key_button", "RunScriptCode", @"
		if(Entities.FindByName(null, ""fb1""))
		{
			EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"fl0"""")"", 0.0, 1);
			EntityOutputs.AddOutput(self, ""OnPressed"", ""fb1"", ""AddOutput"", ""OnPressed glow_hint_optional:Kill::0.0:1"", 0.0, 1);
		}
		else
		{
			EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""Kill"", """", 0.0, 1);
		}
		");
		
		//glow_goal
		EntFire("bob", "RunScriptCode", "self.ValidateScriptScope()", 1.0);
		EntFire("bob", "RunScriptCode", "activator.GetScriptScope().SetAttachedTo(self)", 1.0, glow_goal);
		
		EntFire("func_button_timed", "RunScriptCode", @"
		if(self.GetName() == """")
		{
			EntityOutputs.AddOutput(self, ""OnTimeUp"", ""fb1"", ""Use"", """", 1.0, 1);
			EntityOutputs.AddOutput(self, ""OnTimeUp"", ""fb2"", ""Use"", """", 1.0, 1);
			EntityOutputs.AddOutput(self, ""OnTimeUp"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"saferoomdoor"""")"", 1.0, 1);
		}
		");
		
		EntFire("fb1", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"saferoomdoor"""")"", 0.0, 1);
		");
		
		break;
	}
	case "sh_06":
	{
		EntFire("cardreader_1_button", "AddOutput", "OnUseLocked Keycard_button_1:Use::0.0:-1");
		EntFire("cardreader_1_button", "AddOutput", "OnUseLocked Keycard_button_2:Use::0.0:-1");
		EntFire("cardreader_1_button", "AddOutput", "OnUseLocked Keycard_button_3:Use::0.0:-1");
		EntFire("cardreader_1_button", "AddOutput", "OnUseLocked Keycard_button_4:Use::0.0:-1");
		EntFire("cardreader_1_button", "AddOutput", "OnUseLocked Keycard_button_5:Use::0.0:-1");
		
		EntFire("cardreader_2_button", "AddOutput", "OnUseLocked Keycard_button_1_1:Use::0.0:-1");
		EntFire("cardreader_2_button", "AddOutput", "OnUseLocked Keycard_button_2_2:Use::0.0:-1");
		EntFire("cardreader_2_button", "AddOutput", "OnUseLocked Keycard_button_3_3:Use::0.0:-1");
		EntFire("cardreader_2_button", "AddOutput", "OnUseLocked Keycard_button_4_4:Use::0.0:-1");
		
		EntFire("cardreader_3_button", "AddOutput", "OnUseLocked Keycard_button_1_1_1:Use::0.0:-1");
		EntFire("cardreader_3_button", "AddOutput", "OnUseLocked Keycard_button_2_2_2:Use::0.0:-1");
		EntFire("cardreader_3_button", "AddOutput", "OnUseLocked Keycard_button_3_3_3:Use::0.0:-1");
		EntFire("cardreader_3_button", "AddOutput", "OnUseLocked Keycard_button_4_4_4:Use::0.0:-1");
		EntFire("cardreader_3_button", "AddOutput", "OnUseLocked Keycard_button_5_5_5:Use::0.0:-1");
		
		local glow_optional = Entities.FindByName(null, "glow_hint_optional");
		if(!glow_optional)
		{
			glow_optional = SpawnEntityFromTable("prop_dynamic_ornament", 
			{
				targetname = "glow_hint_optional"
				solid = 0
				glowstate = 3
				glowrange = 0
				glowrangemin = 100
				glowcolor = "255 165 0"
				rendermode = 10
				spawnflags = 128
			});
			if(glow_optional.ValidateScriptScope())
			{
				glow_optional.GetScriptScope().SetAttachedTo <- function(entity, targetname = null)
				{
					if(self.GetModelScale() != 1.0)
						self.SetModelScale(1.0, 0.0);
					
					if(entity && entity.IsValid())
					{
						if(NetProps.GetPropInt(entity, "m_fEffects") & 32)
							return;
						
						self.SetOrigin(entity.GetOrigin());
						self.SetModel(entity.GetModelName());
						self.SetAngles(entity.GetAngles());
						DoEntFire("!self", "SetAttached", "!activator", 0.0, entity, self);
						DoEntFire("!self", "ClearParent", "", 0.01, null, self);
						
						DoEntFire("!self", "RunScriptCode", "self.SetModelScale(5.0, 0.0);", 0.1, null, self);
					}
					else if(targetname)
					{
						entity = null;
						while(entity = Entities.FindByName(entity, targetname))
						{
							if(NetProps.GetPropInt(entity, "m_fEffects") & 32)
								continue;
							
							self.SetOrigin(entity.GetOrigin());
							self.SetModel(entity.GetModelName());
							self.SetAngles(entity.GetAngles());
							DoEntFire("!self", "SetAttached", "!activator", 0.0, entity, self);
							DoEntFire("!self", "ClearParent", "", 0.01, null, self);
							
							DoEntFire("!self", "RunScriptCode", "self.SetModelScale(5.0, 0.0);", 0.1, null, self);
						}
					}
				}
			}
		}
		
		local glow_goal = Entities.FindByName(null, "glow_hint_goal");
		if(!glow_goal)
		{
			glow_goal = SpawnEntityFromTable("prop_dynamic_ornament", 
			{
				targetname = "glow_hint_goal"
				solid = 0
				glowstate = 3
				glowrange = 0
				glowrangemin = 100
				glowcolor = "127 166 201"
				rendermode = 10
				spawnflags = 128
			});
			if(glow_goal.ValidateScriptScope())
			{
				glow_goal.GetScriptScope().SetAttachedTo <- function(entity, targetname = null)
				{
					if(entity && entity.IsValid())
					{
						self.SetOrigin(entity.GetOrigin());
						self.SetModel(entity.GetModelName());
						self.SetAngles(entity.GetAngles());
						DoEntFire("!self", "ClearParent", "", 0.0, null, self);
						DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
					}
					else if(targetname)
					{
						entity = null;
						while(entity = Entities.FindByName(entity, targetname))
						{
							if(NetProps.GetPropInt(entity, "m_fEffects") & 32)
								continue;
							
							self.SetOrigin(entity.GetOrigin());
							self.SetModel(entity.GetModelName());
							self.SetAngles(entity.GetAngles());
							DoEntFire("!self", "ClearParent", "", 0.0, null, self);
							DoEntFire("!self", "SetAttached", "!activator", 0.01, entity, self);
						}
					}
				}
			}
		}
		
		//glow_optional
		EntFire("keycard_1", "RunScriptCode", "self.ValidateScriptScope()", 1.0);
		EntFire("keycard_2", "RunScriptCode", "self.ValidateScriptScope()", 1.0);
		EntFire("keycard_3", "RunScriptCode", "self.ValidateScriptScope()", 1.0);
		EntFire("keycard_4", "RunScriptCode", "self.ValidateScriptScope()", 1.0);
		EntFire("keycard_5", "RunScriptCode", "self.ValidateScriptScope()", 1.0);
		EntFire("keycard_1", "RunScriptCode", "activator.GetScriptScope().SetAttachedTo(self)", 1.0, glow_optional);
		EntFire("keycard_2", "RunScriptCode", "activator.GetScriptScope().SetAttachedTo(self)", 1.0, glow_optional);
		EntFire("keycard_3", "RunScriptCode", "activator.GetScriptScope().SetAttachedTo(self)", 1.0, glow_optional);
		EntFire("keycard_4", "RunScriptCode", "activator.GetScriptScope().SetAttachedTo(self)", 1.0, glow_optional);
		EntFire("keycard_5", "RunScriptCode", "activator.GetScriptScope().SetAttachedTo(self)", 1.0, glow_optional);
		
		EntFire("Keycard_button_1", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_1_1"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_2_2"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_3_3"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_4_4"""")"", 0.0, 1);
		");
		
		EntFire("Keycard_button_2", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_1_1"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_2_2"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_3_3"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_4_4"""")"", 0.0, 1);
		");
		
		EntFire("Keycard_button_3", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_1_1"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_2_2"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_3_3"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_4_4"""")"", 0.0, 1);
		");
		
		EntFire("Keycard_button_4", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_1_1"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_2_2"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_3_3"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_4_4"""")"", 0.0, 1);
		");
		
		EntFire("Keycard_button_5", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_1_1"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_2_2"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_3_3"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_4_4"""")"", 0.0, 1);
		");
		
		EntFire("Keycard_button_1_1", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_1_1_1"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_2_2_2"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_3_3_3"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_4_4_4"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_5_5_5"""")"", 0.0, 1);
		");
		
		EntFire("Keycard_button_2_2", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_1_1_1"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_2_2_2"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_3_3_3"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_4_4_4"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_5_5_5"""")"", 0.0, 1);
		");
		
		EntFire("Keycard_button_3_3", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_1_1_1"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_2_2_2"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_3_3_3"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_4_4_4"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_5_5_5"""")"", 0.0, 1);
		");
		
		EntFire("Keycard_button_4_4", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_1_1_1"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_2_2_2"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_3_3_3"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_4_4_4"""")"", 0.0, 1);
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"keycard_5_5_5"""")"", 0.0, 1);
		");
		
		EntFire("Keycard_button_1_1_1", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""Kill"", """", 0.0, 1);
		");
		
		EntFire("Keycard_button_2_2_2", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""Kill"", """", 0.0, 1);
		");
		
		EntFire("Keycard_button_3_3_3", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""Kill"", """", 0.0, 1);
		");
		
		EntFire("Keycard_button_4_4_4", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""Kill"", """", 0.0, 1);
		");
		
		EntFire("Keycard_button_5_5_5", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnPressed"", ""glow_hint_optional"", ""Kill"", """", 0.0, 1);
		");
		
		//glow_goal
		EntFire("cardreader_1", "RunScriptCode", "self.ValidateScriptScope()", 1.0);
		EntFire("cardreader_1", "RunScriptCode", "activator.GetScriptScope().SetAttachedTo(self)", 1.0, glow_goal);
		
		EntFire("cardreader_1_button", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnTimeUp"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"cardreader_2"""")"", 0.0, 1);
		");
		
		EntFire("cardreader_2_button", "RunScriptCode", @"
		EntityOutputs.AddOutput(self, ""OnTimeUp"", ""glow_hint_goal"", ""RunScriptCode"", @""this.SetAttachedTo(null, """"cardreader_3"""")"", 0.0, 1);
		");
		
		EntFire("cardreader_3_button", "AddOutput", "OnTimeUp glow_hint_goal:Kill::0.0:1");
		
		break;
	}
}