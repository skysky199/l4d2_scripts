/*
	Upgrades Feature Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("CacheLib/IsFirstRound");

::UpgradesAmountModifier <-
{	
	Settings = 
	{
		PickTimes = 
		{
			Incendiary = [4 4]
			Explosive = [4 4]
		}
		Magzine = 
		{
			Incendiary = [1 1]
			Explosive = [1 1]
		}
		Conversion = 
		{
			Incendiary = [100 0 0]
			Explosive = [0 100 0]
			Laser = [0 0 100]
		}
		Deployment = 
		{
			Incendiary = [100 0 0]
			Explosive = [0 100 0]
		}
		RemoveTime =
		{
			Incendiary = [0]
			Explosive = [0]
		}
		M60 = 0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("UpgradesAmountModifier/Settings", UpgradesAmountModifier.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"PickTimes = "
				"{"
				"	Incendiary = [4 4]"
				"	Explosive = [4 4]"
				"}"
				"Magzine = "
				"{"
				"	Incendiary = [1 1]"
				"	Explosive = [1 1]"
				"}"
				"Conversion = "
				"{"
				"	Incendiary = [100 0 0]"
				"	Explosive = [0 100 0]"
				"	Laser = [0 0 100]"
				"}"
				"Deployment = "
				"{"
				"	Incendiary = [100 0 0]"
				"	Explosive = [0 100 0]"
				"}"
				"RemoveTime ="
				"{"
				"	Incendiary = [0.0]"
				"	Explosive = [0.0]"
				"}"
				"M60 = 0"
			]
			HelperLib.SaveTable("UpgradesAmountModifier/Settings", {}, Array);
		}
		else 
		{
			foreach(setting, value in Table)
			{
				if (setting in UpgradesAmountModifier.Settings)
				{
					if(typeof(value) == "table")
					{
						foreach(n, v in value)
						{
							if (n in UpgradesAmountModifier.Settings[setting])
							{
								if(typeof(v) == "array")
								{
									UpgradesAmountModifier.Settings[setting][n].clear();
									if(n == "RemoveTime")
									{
										foreach(na, va in v)
											UpgradesAmountModifier.Settings[setting][n].append(va.tofloat());
									}
									else
									{
										foreach(na, va in v)
											UpgradesAmountModifier.Settings[setting][n].append(va.tointeger());
									}
								}
							}
						}
					}
					else
					{
						UpgradesAmountModifier.Settings[setting] = value.tointeger();
					}
				}
			}
		}
		
		local temp;
		
		foreach(n, v in UpgradesAmountModifier.Settings.PickTimes)
		{
			if(UpgradesAmountModifier.Settings.PickTimes[n][0] > UpgradesAmountModifier.Settings.PickTimes[n][1])
			{
				temp = UpgradesAmountModifier.Settings.PickTimes[n][1];
				UpgradesAmountModifier.Settings.PickTimes[n][1] = UpgradesAmountModifier.Settings.PickTimes[n][0];
				UpgradesAmountModifier.Settings.PickTimes[n][0] = temp;
			}
		}
		
		foreach(n, v in UpgradesAmountModifier.Settings.Magzine)
		{
			if(UpgradesAmountModifier.Settings.Magzine[n][0] <= 0)
				UpgradesAmountModifier.Settings.Magzine[n][0] = 1;
			if(UpgradesAmountModifier.Settings.Magzine[n][1] <= 0)
				UpgradesAmountModifier.Settings.Magzine[n][1] = 1;
			
			if(UpgradesAmountModifier.Settings.Magzine[n][0] > UpgradesAmountModifier.Settings.Magzine[n][1])
			{
				temp = UpgradesAmountModifier.Settings.Magzine[n][1];
				UpgradesAmountModifier.Settings.Magzine[n][1] = UpgradesAmountModifier.Settings.Magzine[n][0];
				UpgradesAmountModifier.Settings.Magzine[n][0] = temp;
			}
		}
		
		temp = array(3);
		
		if(UpgradesAmountModifier.Settings.Conversion.Incendiary[0] < 0)
			UpgradesAmountModifier.Settings.Conversion.Incendiary[0] = 0;
		if(UpgradesAmountModifier.Settings.Conversion.Incendiary[1] < 0)
			UpgradesAmountModifier.Settings.Conversion.Incendiary[1] = 0;
		if(UpgradesAmountModifier.Settings.Conversion.Incendiary[2] < 0)
			UpgradesAmountModifier.Settings.Conversion.Incendiary[2] = 0;
			
		temp[0] = UpgradesAmountModifier.Settings.Conversion.Incendiary[0] + UpgradesAmountModifier.Settings.Conversion.Incendiary[1] + UpgradesAmountModifier.Settings.Conversion.Incendiary[2];
		temp[1] = UpgradesAmountModifier.Settings.Conversion.Incendiary[1];
		temp[2] = UpgradesAmountModifier.Settings.Conversion.Incendiary[1] + UpgradesAmountModifier.Settings.Conversion.Incendiary[2];
		
		UpgradesAmountModifier.Settings.Conversion.Incendiary[0] = temp[0];
		UpgradesAmountModifier.Settings.Conversion.Incendiary[1] = temp[1];
		UpgradesAmountModifier.Settings.Conversion.Incendiary[2] = temp[2];
		
		if(UpgradesAmountModifier.Settings.Conversion.Explosive[0] < 0)
			UpgradesAmountModifier.Settings.Conversion.Explosive[0] = 0;
		if(UpgradesAmountModifier.Settings.Conversion.Explosive[1] < 0)
			UpgradesAmountModifier.Settings.Conversion.Explosive[1] = 0;
		if(UpgradesAmountModifier.Settings.Conversion.Explosive[2] < 0)
			UpgradesAmountModifier.Settings.Conversion.Explosive[2] = 0;
			
		temp[0] = UpgradesAmountModifier.Settings.Conversion.Explosive[0] + UpgradesAmountModifier.Settings.Conversion.Explosive[1] + UpgradesAmountModifier.Settings.Conversion.Explosive[2];
		temp[1] = UpgradesAmountModifier.Settings.Conversion.Explosive[0];
		temp[2] = UpgradesAmountModifier.Settings.Conversion.Explosive[0] + UpgradesAmountModifier.Settings.Conversion.Explosive[2];
		
		UpgradesAmountModifier.Settings.Conversion.Explosive[0] = temp[0];
		UpgradesAmountModifier.Settings.Conversion.Explosive[1] = temp[1];
		UpgradesAmountModifier.Settings.Conversion.Explosive[2] = temp[2];
		
		if(UpgradesAmountModifier.Settings.Conversion.Laser[0] < 0)
			UpgradesAmountModifier.Settings.Conversion.Laser[0] = 0;
		if(UpgradesAmountModifier.Settings.Conversion.Laser[1] < 0)
			UpgradesAmountModifier.Settings.Conversion.Laser[1] = 0;
		if(UpgradesAmountModifier.Settings.Conversion.Laser[2] < 0)
			UpgradesAmountModifier.Settings.Conversion.Laser[2] = 0;
			
		temp[0] = UpgradesAmountModifier.Settings.Conversion.Laser[0] + UpgradesAmountModifier.Settings.Conversion.Laser[1] + UpgradesAmountModifier.Settings.Conversion.Laser[2];
		temp[1] = UpgradesAmountModifier.Settings.Conversion.Laser[0];
		temp[2] = UpgradesAmountModifier.Settings.Conversion.Laser[0] + UpgradesAmountModifier.Settings.Conversion.Laser[1];
		
		UpgradesAmountModifier.Settings.Conversion.Laser[0] = temp[0];
		UpgradesAmountModifier.Settings.Conversion.Laser[1] = temp[1];
		UpgradesAmountModifier.Settings.Conversion.Laser[2] = temp[2];
		
		if(UpgradesAmountModifier.Settings.Deployment.Incendiary[0] < 0)
			UpgradesAmountModifier.Settings.Deployment.Incendiary[0] = 0;
		if(UpgradesAmountModifier.Settings.Deployment.Incendiary[1] < 0)
			UpgradesAmountModifier.Settings.Deployment.Incendiary[1] = 0;
		if(UpgradesAmountModifier.Settings.Deployment.Incendiary[2] < 0)
			UpgradesAmountModifier.Settings.Deployment.Incendiary[2] = 0;
			
		temp[0] = UpgradesAmountModifier.Settings.Deployment.Incendiary[0] + UpgradesAmountModifier.Settings.Deployment.Incendiary[1] + UpgradesAmountModifier.Settings.Deployment.Incendiary[2];
		temp[1] = UpgradesAmountModifier.Settings.Deployment.Incendiary[1];
		temp[2] = UpgradesAmountModifier.Settings.Deployment.Incendiary[1] + UpgradesAmountModifier.Settings.Deployment.Incendiary[2];
		
		UpgradesAmountModifier.Settings.Deployment.Incendiary[0] = temp[0];
		UpgradesAmountModifier.Settings.Deployment.Incendiary[1] = temp[1];
		UpgradesAmountModifier.Settings.Deployment.Incendiary[2] = temp[2];
		
		if(UpgradesAmountModifier.Settings.Deployment.Explosive[0] < 0)
			UpgradesAmountModifier.Settings.Deployment.Explosive[0] = 0;
		if(UpgradesAmountModifier.Settings.Deployment.Explosive[1] < 0)
			UpgradesAmountModifier.Settings.Deployment.Explosive[1] = 0;
		if(UpgradesAmountModifier.Settings.Deployment.Explosive[2] < 0)
			UpgradesAmountModifier.Settings.Deployment.Explosive[2] = 0;
			
		temp[0] = UpgradesAmountModifier.Settings.Deployment.Explosive[0] + UpgradesAmountModifier.Settings.Deployment.Explosive[1] + UpgradesAmountModifier.Settings.Deployment.Explosive[2];
		temp[1] = UpgradesAmountModifier.Settings.Deployment.Explosive[0];
		temp[2] = UpgradesAmountModifier.Settings.Deployment.Explosive[0] + UpgradesAmountModifier.Settings.Deployment.Explosive[2];
		
		UpgradesAmountModifier.Settings.Deployment.Explosive[0] = temp[0];
		UpgradesAmountModifier.Settings.Deployment.Explosive[1] = temp[1];
		UpgradesAmountModifier.Settings.Deployment.Explosive[2] = temp[2];
		
		delete LoadSettings;
	}
	
	Convert = function()
	{
		local Converted = [];
		
		if(UpgradesAmountModifier.Settings.Conversion.Incendiary[1] || UpgradesAmountModifier.Settings.Conversion.Incendiary[2])
		{
			local ran;
			local ent = null;
			local picktimes;
			
			while(ent = Entities.FindByClassname(ent, "upgrade_ammo_incendiary"))
			{
				if(Converted.find(ent))
					continue;
				
				ran = RandomInt(0, UpgradesAmountModifier.Settings.Conversion.Incendiary[0]-1);
				
				if(ran < UpgradesAmountModifier.Settings.Conversion.Incendiary[1])
				{
					local new = SpawnEntityFromTable("upgrade_ammo_explosive", 
					{
						origin  = ent.GetOrigin(),
						angles = ent.GetAngles().ToKVString(),
						spawnflags = 2,
						count = 4
					});
					
					if(new)
					{
						NetProps.SetPropInt(new, "movetype", MOVETYPE_NONE);
						ent.Kill();
						
						picktimes = RandomInt(UpgradesAmountModifier.Settings.PickTimes.Explosive[0], UpgradesAmountModifier.Settings.PickTimes.Explosive[1]);
						NetProps.SetPropInt(new, "m_itemCount", picktimes);
						
						if(picktimes <= 0)
						{
							local length = UpgradesAmountModifier.Settings.RemoveTime.Explosive.len()
							if(length > 0)
							{
								local time = UpgradesAmountModifier.Settings.RemoveTime.Explosive[RandomInt(0, length-1)];
								if(time > 0.0)
									DoEntFire("!self", "Kill", "", time, null, new);
							}
						}
						
						if(new.ValidateScriptScope())
						{
							local Scope = new.GetScriptScope();
							Scope.UFM_Magzine <- RandomInt(UpgradesAmountModifier.Settings.Magzine.Explosive[0], UpgradesAmountModifier.Settings.Magzine.Explosive[1]);
							Scope.UFM_Times <- picktimes > 0 ? ((picktimes + 3) >> 2) : 0; //i.e. ceil(times/4)
						}
						Converted.append(new);
					}
				}
				else if (ran < UpgradesAmountModifier.Settings.Conversion.Incendiary[2])
				{
					local new = SpawnEntityFromTable("upgrade_laser_sight", 
					{
						origin  = ent.GetOrigin(),
						angles = ent.GetAngles().ToKVString(),
						spawnflags = 2,
						count = 0
					});
					
					if(new)
					{
						NetProps.SetPropInt(new, "movetype", MOVETYPE_NONE);
						ent.Kill();
						Converted.append(new);
					}
				}
				else
				{
					picktimes = RandomInt(UpgradesAmountModifier.Settings.PickTimes.Incendiary[0], UpgradesAmountModifier.Settings.PickTimes.Incendiary[1]);
					NetProps.SetPropInt(ent, "m_itemCount", picktimes);
					
					if(picktimes <= 0)
					{
						local length = UpgradesAmountModifier.Settings.RemoveTime.Incendiary.len()
						if(length > 0)
						{
							local time = UpgradesAmountModifier.Settings.RemoveTime.Incendiary[RandomInt(0, length-1)];
							if(time > 0.0)
								DoEntFire("!self", "Kill", "", time, null, ent);
						}
					}
					
					if(ent.ValidateScriptScope())
					{
						local Scope = ent.GetScriptScope();
						Scope.UFM_Magzine <- RandomInt(UpgradesAmountModifier.Settings.Magzine.Incendiary[0], UpgradesAmountModifier.Settings.Magzine.Incendiary[1]);
						Scope.UFM_Times <- picktimes > 0 ? ((picktimes + 3) >> 2) : 0; //i.e. ceil(times/4)
					}
					Converted.append(ent);
				}
			}
		}
		else if (!UpgradesAmountModifier.Settings.Conversion.Incendiary[0])
		{
			local ent = null;
			while(ent = Entities.FindByClassname(ent, "upgrade_ammo_incendiary"))
				ent.Kill();
		}
		
		if(UpgradesAmountModifier.Settings.Conversion.Explosive[1] || UpgradesAmountModifier.Settings.Conversion.Explosive[2])
		{
			local ran;
			local ent = null;
			local picktimes;
			
			while(ent = Entities.FindByClassname(ent, "upgrade_ammo_explosive"))
			{
				if(Converted.find(ent))
					continue;
				
				ran = RandomInt(0, UpgradesAmountModifier.Settings.Conversion.Explosive[0]-1);
				
				if(ran < UpgradesAmountModifier.Settings.Conversion.Explosive[1])
				{
					local new = SpawnEntityFromTable("upgrade_ammo_incendiary", 
					{
						origin  = ent.GetOrigin(),
						angles = ent.GetAngles().ToKVString(),
						spawnflags = 2,
						count = 4
					});
					
					if(new)
					{
						NetProps.SetPropInt(new, "movetype", MOVETYPE_NONE);
						ent.Kill();
						
						picktimes = RandomInt(UpgradesAmountModifier.Settings.PickTimes.Incendiary[0], UpgradesAmountModifier.Settings.PickTimes.Incendiary[1]);
						NetProps.SetPropInt(new, "m_itemCount", picktimes);
						
						if(picktimes <= 0)
						{
							local length = UpgradesAmountModifier.Settings.RemoveTime.Incendiary.len()
							if(length > 0)
							{
								local time = UpgradesAmountModifier.Settings.RemoveTime.Incendiary[RandomInt(0, length-1)];
								if(time > 0.0)
									DoEntFire("!self", "Kill", "", time, null, new);
							}
						}
						
						if(new.ValidateScriptScope())
						{
							local Scope = new.GetScriptScope();
							Scope.UFM_Magzine <- RandomInt(UpgradesAmountModifier.Settings.Magzine.Incendiary[0], UpgradesAmountModifier.Settings.Magzine.Incendiary[1]);
							Scope.UFM_Times <- picktimes > 0 ? ((picktimes + 3) >> 2) : 0; //i.e. ceil(times/4)
						}
						Converted.append(new);
					}
				}
				else if (ran < UpgradesAmountModifier.Settings.Conversion.Explosive[2])
				{
					local new = SpawnEntityFromTable("upgrade_laser_sight", 
					{
						origin  = ent.GetOrigin(),
						angles = ent.GetAngles().ToKVString(),
						spawnflags = 2,
						count = 0
					});
					
					if(new)
					{
						NetProps.SetPropInt(new, "movetype", MOVETYPE_NONE);
						ent.Kill();
						Converted.append(new);
					}
				}
				else
				{
					picktimes = RandomInt(UpgradesAmountModifier.Settings.PickTimes.Explosive[0], UpgradesAmountModifier.Settings.PickTimes.Explosive[1]);
					NetProps.SetPropInt(ent, "m_itemCount", picktimes);
					
					if(picktimes <= 0)
					{
						local length = UpgradesAmountModifier.Settings.RemoveTime.Explosive.len()
						if(length > 0)
						{
							local time = UpgradesAmountModifier.Settings.RemoveTime.Explosive[RandomInt(0, length-1)];
							if(time > 0.0)
								DoEntFire("!self", "Kill", "", time, null, ent);
						}
					}
					
					if(ent.ValidateScriptScope())
					{
						local Scope = ent.GetScriptScope();
						Scope.UFM_Magzine <- RandomInt(UpgradesAmountModifier.Settings.Magzine.Explosive[0], UpgradesAmountModifier.Settings.Magzine.Explosive[1]);
						Scope.UFM_Times <- picktimes > 0 ? ((picktimes + 3) >> 2) : 0; //i.e. ceil(times/4)
					}
					Converted.append(ent);
				}
			}
		}
		else if (!UpgradesAmountModifier.Settings.Conversion.Explosive[0])
		{
			local ent = null;
			while(ent = Entities.FindByClassname(ent, "upgrade_ammo_explosive"))
				ent.Kill();
		}
		
		if(UpgradesAmountModifier.Settings.Conversion.Laser[1] || UpgradesAmountModifier.Settings.Conversion.Laser[2])
		{
			local ran;
			local ent = null;
			local picktimes;
			
			while(ent = Entities.FindByClassname(ent, "upgrade_laser_sight"))
			{
				if(Converted.find(ent))
					continue;
				
				ran = RandomInt(0, UpgradesAmountModifier.Settings.Conversion.Laser[0]-1);
				
				if(ran < UpgradesAmountModifier.Settings.Conversion.Laser[1])
				{
					local new = SpawnEntityFromTable("upgrade_ammo_incendiary", 
					{
						origin  = ent.GetOrigin(),
						angles = ent.GetAngles().ToKVString(),
						spawnflags = 2,
						count = 4
					});
					
					if(new)
					{
						NetProps.SetPropInt(new, "movetype", MOVETYPE_NONE);
						ent.Kill();
						
						picktimes = RandomInt(UpgradesAmountModifier.Settings.PickTimes.Incendiary[0], UpgradesAmountModifier.Settings.PickTimes.Incendiary[1]);
						NetProps.SetPropInt(new, "m_itemCount", picktimes);
						
						if(picktimes <= 0)
						{
							local length = UpgradesAmountModifier.Settings.RemoveTime.Incendiary.len()
							if(length > 0)
							{
								local time = UpgradesAmountModifier.Settings.RemoveTime.Incendiary[RandomInt(0, length-1)];
								if(time > 0.0)
									DoEntFire("!self", "Kill", "", time, null, new);
							}
						}
						
						if(new.ValidateScriptScope())
						{
							local Scope = new.GetScriptScope();
							Scope.UFM_Magzine <- RandomInt(UpgradesAmountModifier.Settings.Magzine.Incendiary[0], UpgradesAmountModifier.Settings.Magzine.Incendiary[1]);
							Scope.UFM_Times <- picktimes > 0 ? ((picktimes + 3) >> 2) : 0; //i.e. ceil(times/4)
						}
						Converted.append(new);
					}
				}
				else if (ran < UpgradesAmountModifier.Settings.Conversion.Laser[2])
				{
					local new = SpawnEntityFromTable("upgrade_ammo_explosive", 
					{
						origin  = ent.GetOrigin(),
						angles = ent.GetAngles().ToKVString(),
						spawnflags = 2,
						count = 4
					});
					
					if(new)
					{
						NetProps.SetPropInt(new, "movetype", MOVETYPE_NONE);
						ent.Kill();
						
						picktimes = RandomInt(UpgradesAmountModifier.Settings.PickTimes.Explosive[0], UpgradesAmountModifier.Settings.PickTimes.Explosive[1]);
						NetProps.SetPropInt(new, "m_itemCount", picktimes);
						
						if(picktimes <= 0)
						{
							local length = UpgradesAmountModifier.Settings.RemoveTime.Explosive.len()
							if(length > 0)
							{
								local time = UpgradesAmountModifier.Settings.RemoveTime.Explosive[RandomInt(0, length-1)];
								if(time > 0.0)
									DoEntFire("!self", "Kill", "", time, null, new);
							}
						}
						
						if(new.ValidateScriptScope())
						{
							local Scope = new.GetScriptScope();
							Scope.UFM_Magzine <- RandomInt(UpgradesAmountModifier.Settings.Magzine.Explosive[0], UpgradesAmountModifier.Settings.Magzine.Explosive[1]);
							Scope.UFM_Times <- picktimes > 0 ? ((picktimes + 3) >> 2) : 0; //i.e. ceil(times/4)
						}
						Converted.append(new);
					}
				}
				else
				{
					Converted.append(ent);
				}
			}
		}
		else if (!UpgradesAmountModifier.Settings.Conversion.Laser[0])
		{
			local ent = null;
			while(ent = Entities.FindByClassname(ent, "upgrade_laser_sight"))
				ent.Kill();
		}
		
		if("Convert" in UpgradesAmountModifier)
			delete UpgradesAmountModifier.Convert;
	}
}

::UpgradesAmountModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		UpgradesAmountModifier.LoadSettings();
		
		if(!UpgradesAmountModifier.Settings.Deployment.Incendiary[0] && !UpgradesAmountModifier.Settings.Deployment.Explosive[0])
			UpgradesAmountModifierEvents.OnGameEvent_upgrade_pack_used = function(params) {}
		
		if (!CacheLib.IsFirstRound)
			TimerLib.AddTimerByName("UFM_Convert", 0.2, UpgradesAmountModifier.Convert);
		
		UpgradesAmountModifierEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	OnGameEvent_player_transitioned = function (params)
	{
		TimerLib.AddTimerByName("UFM_Convert", 0.2, UpgradesAmountModifier.Convert);
		
		UpgradesAmountModifierEvents.OnGameEvent_player_transitioned = function (params) {}
	}
	
	OnGameEvent_upgrade_pack_used = function (params)
	{
		local Upgrade = EntIndexToHScript(params.upgradeid);
		if(!Upgrade)
			return;
		
		local count = NetProps.GetPropInt(Upgrade, "m_itemCount");
		if(count <= 0)
			return;
			
		local picktimes;
		
		switch(Upgrade.GetClassname()[13])
		{
			case 'i':
			{
				if(!UpgradesAmountModifier.Settings.Deployment.Incendiary[0])
					break;
				
				local ran = RandomInt(0, UpgradesAmountModifier.Settings.Deployment.Incendiary[0]-1);
				
				if(ran < UpgradesAmountModifier.Settings.Deployment.Incendiary[1])
				{
					local new = SpawnEntityFromTable("upgrade_ammo_explosive", 
					{
						origin  = Upgrade.GetOrigin(),
						angles = Upgrade.GetAngles().ToKVString(),
						spawnflags = 2,
						count = count
					});
					
					if(new)
					{
						NetProps.SetPropInt(new, "movetype", MOVETYPE_NONE);
						Upgrade.Kill();
						
						picktimes = RandomInt(UpgradesAmountModifier.Settings.PickTimes.Explosive[0], UpgradesAmountModifier.Settings.PickTimes.Explosive[1]);
						NetProps.SetPropInt(new, "m_itemCount", picktimes);
						
						if(picktimes <= 0)
						{
							local length = UpgradesAmountModifier.Settings.RemoveTime.Explosive.len()
							if(length > 0)
							{
								local time = UpgradesAmountModifier.Settings.RemoveTime.Explosive[RandomInt(0, length-1)];
								if(time > 0.0)
									DoEntFire("!self", "Kill", "", time, null, new);
							}
						}
						
						if(new.ValidateScriptScope())
						{
							local Scope = new.GetScriptScope();
							Scope.UFM_Magzine <- RandomInt(UpgradesAmountModifier.Settings.Magzine.Explosive[0], UpgradesAmountModifier.Settings.Magzine.Explosive[1]);
							Scope.UFM_Times <- picktimes > 0 ? (picktimes + count - 1) / count : 0; //i.e. ceil(times/count)
						}
						break;
					}
				}
				else if (ran < UpgradesAmountModifier.Settings.Deployment.Incendiary[2])
				{
					local new = SpawnEntityFromTable("upgrade_laser_sight", 
					{
						origin  = Upgrade.GetOrigin(),
						angles = Upgrade.GetAngles().ToKVString(),
						spawnflags = 2,
						count = 0
					});
					
					if(new)
					{
						NetProps.SetPropInt(new, "movetype", MOVETYPE_NONE);
						Upgrade.Kill();
						break;
					}
				}
				
				picktimes = RandomInt(UpgradesAmountModifier.Settings.PickTimes.Incendiary[0], UpgradesAmountModifier.Settings.PickTimes.Incendiary[1]);
				NetProps.SetPropInt(Upgrade, "m_itemCount", picktimes);
				
				if(picktimes <= 0)
				{
					local length = UpgradesAmountModifier.Settings.RemoveTime.Incendiary.len()
					if(length > 0)
					{
						local time = UpgradesAmountModifier.Settings.RemoveTime.Incendiary[RandomInt(0, length-1)];
						if(time > 0.0)
							DoEntFire("!self", "Kill", "", time, null, Upgrade);
					}
				}
				
				if(Upgrade.ValidateScriptScope())
				{
					local Scope = Upgrade.GetScriptScope();
					Scope.UFM_Magzine <- RandomInt(UpgradesAmountModifier.Settings.Magzine.Incendiary[0], UpgradesAmountModifier.Settings.Magzine.Incendiary[1]);
					Scope.UFM_Times <- picktimes > 0 ? (picktimes + count - 1) / count : 0; //i.e. ceil(times/count)
				}
				break;
			}
			case 'e':
			{
				if(!UpgradesAmountModifier.Settings.Deployment.Explosive[0])
					break;
				
				local ran = RandomInt(0, UpgradesAmountModifier.Settings.Deployment.Explosive[0]-1);
				
				if(ran < UpgradesAmountModifier.Settings.Deployment.Explosive[1])
				{
					local new = SpawnEntityFromTable("upgrade_ammo_incendiary", 
					{
						origin  = Upgrade.GetOrigin(),
						angles = Upgrade.GetAngles().ToKVString(),
						spawnflags = 2,
						count = count
					});
					
					if(new)
					{
						NetProps.SetPropInt(new, "movetype", MOVETYPE_NONE);
						Upgrade.Kill();
						
						picktimes = RandomInt(UpgradesAmountModifier.Settings.PickTimes.Incendiary[0], UpgradesAmountModifier.Settings.PickTimes.Incendiary[1]);
						NetProps.SetPropInt(new, "m_itemCount", picktimes);
						
						if(picktimes <= 0)
						{
							local length = UpgradesAmountModifier.Settings.RemoveTime.Incendiary.len()
							if(length > 0)
							{
								local time = UpgradesAmountModifier.Settings.RemoveTime.Incendiary[RandomInt(0, length-1)];
								if(time > 0.0)
									DoEntFire("!self", "Kill", "", time, null, new);
							}
						}
						
						if(new.ValidateScriptScope())
						{
							local Scope = new.GetScriptScope();
							Scope.UFM_Magzine <- RandomInt(UpgradesAmountModifier.Settings.Magzine.Incendiary[0], UpgradesAmountModifier.Settings.Magzine.Incendiary[1]);
							Scope.UFM_Times <- picktimes > 0 ? (picktimes + count - 1) / count : 0; //i.e. ceil(times/count)
						}
						break;
					}
				}
				else if (ran < UpgradesAmountModifier.Settings.Deployment.Explosive[2])
				{
					local new = SpawnEntityFromTable("upgrade_laser_sight", 
					{
						origin  = Upgrade.GetOrigin(),
						angles = Upgrade.GetAngles().ToKVString(),
						spawnflags = 2,
						count = 0
					});
					
					if(new)
					{
						NetProps.SetPropInt(new, "movetype", MOVETYPE_NONE);
						Upgrade.Kill();
						
						break;
					}
				}
				
				picktimes = RandomInt(UpgradesAmountModifier.Settings.PickTimes.Explosive[0], UpgradesAmountModifier.Settings.PickTimes.Explosive[1]);
				NetProps.SetPropInt(Upgrade, "m_itemCount", picktimes);
				
				if(picktimes <= 0)
				{
					local length = UpgradesAmountModifier.Settings.RemoveTime.Explosive.len()
					if(length > 0)
					{
						local time = UpgradesAmountModifier.Settings.RemoveTime.Explosive[RandomInt(0, length-1)];
						if(time > 0.0)
							DoEntFire("!self", "Kill", "", time, null, Upgrade);
					}
				}
				
				if(Upgrade.ValidateScriptScope())
				{
					local Scope = Upgrade.GetScriptScope();
					Scope.UFM_Magzine <- RandomInt(UpgradesAmountModifier.Settings.Magzine.Explosive[0], UpgradesAmountModifier.Settings.Magzine.Explosive[1]);
					Scope.UFM_Times <- picktimes > 0 ? (picktimes + count - 1) / count : 0; //i.e. ceil(times/count)
				}
				break;
			}
		}
	}
	
	OnGameEvent_upgrade_pack_added = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
			
		local Upgrade = EntIndexToHScript(params.upgradeid);
		if(!Upgrade)
			return;
		
		switch(Upgrade.GetClassname()[13])
		{
			case 'i': case 'e':
			{
				if(!Upgrade.ValidateScriptScope())
					break;
					
				local count = NetProps.GetPropInt(Upgrade, "m_itemCount");
				local Scope = Upgrade.GetScriptScope();
				
				if(count < 1)
				{
					local UpdateMask = function()
					{
						if(Upgrade.IsValid())
						{
							NetProps.SetPropInt(Upgrade, "m_iUsedBySurvivorsMask", 0);
							NetProps.SetPropInt(Upgrade, "m_itemCount", -1);
						}
					}
					HelperLib.RequestFrame(UpdateMask);
					
					if("UFM_Magzine" in Scope)
					{
						if(Scope.UFM_Magzine > 1)
						{
							local inv = {}
							GetInvTable(Player, inv);
							
							if(inv.slot0.GetClassname() == "weapon_rifle_m60")
							{
								local clip = inv.slot0.Clip1();
								local defaultclip = inv.slot0.GetDefaultClip1();
								local upgradeammo;
								
								if(UpgradesAmountModifier.Settings.M60 == 1)
								{
									upgradeammo = defaultclip * Scope.UFM_Magzine;
									
									if(upgradeammo > 255)
										upgradeammo = 255;
									if(clip < upgradeammo)
										inv.slot0.SetClip1(upgradeammo);
								}
								else
								{
									upgradeammo = HelperLib.GetUpgradeAmmoLoaded(inv.slot0) + defaultclip * (Scope.UFM_Magzine - 1);
								}
								
								HelperLib.SetUpgradeAmmoLoaded(inv.slot0, upgradeammo);
							}
							else
							{
								local defaultclip = inv.slot0.GetDefaultClip1();
								local upgradeammo = HelperLib.GetUpgradeAmmoLoaded(inv.slot0) + defaultclip * (Scope.UFM_Magzine - 1);
								local reserveammo = HelperLib.GetReserveAmmo(inv.slot0, Player) + defaultclip * (Scope.UFM_Magzine - 1);
								HelperLib.SetUpgradeAmmoLoaded(inv.slot0, upgradeammo);
								HelperLib.SetReserveAmmo(inv.slot0, reserveammo, Player);
							}
						}
						else
						{
							Scope.UFM_Times <- 0;
							Scope.UFM_Magzine <- 1;
							
							local inv = {}
							GetInvTable(Player, inv);
							
							if(inv.slot0.GetClassname() == "weapon_rifle_m60")
							{
								local clip = inv.slot0.Clip1();
								local defaultclip = inv.slot0.GetDefaultClip1();
								local upgradeammo;
								
								if(UpgradesAmountModifier.Settings.M60 == 1)
								{
									upgradeammo = defaultclip;
									
									if(upgradeammo > 255)
										upgradeammo = 255;
									if(clip < upgradeammo)
										inv.slot0.SetClip1(upgradeammo);
								}
								else
								{
									break;
								}
								
								HelperLib.SetUpgradeAmmoLoaded(inv.slot0, upgradeammo);
							}
						}
					}
				}
				else if (count == 1)
				{
					if("UFM_Magzine" in Scope)
					{
						if(Scope.UFM_Magzine > 1)
						{
							local inv = {}
							GetInvTable(Player, inv);
							
							if(inv.slot0.GetClassname() == "weapon_rifle_m60")
							{
								local clip = inv.slot0.Clip1();
								local defaultclip = inv.slot0.GetDefaultClip1();
								local upgradeammo;
								
								if(UpgradesAmountModifier.Settings.M60 == 1)
								{
									upgradeammo = defaultclip * Scope.UFM_Magzine;
									
									if(upgradeammo > 255)
										upgradeammo = 255;
									if(clip < upgradeammo)
										inv.slot0.SetClip1(upgradeammo);
								}
								else
								{
									upgradeammo = HelperLib.GetUpgradeAmmoLoaded(inv.slot0) + defaultclip * (Scope.UFM_Magzine - 1);
								}
								
								HelperLib.SetUpgradeAmmoLoaded(inv.slot0, upgradeammo);
							}
							else
							{
								local defaultclip = inv.slot0.GetDefaultClip1();
								local upgradeammo = HelperLib.GetUpgradeAmmoLoaded(inv.slot0) + defaultclip * (Scope.UFM_Magzine - 1);
								local reserveammo = HelperLib.GetReserveAmmo(inv.slot0, Player) + defaultclip * (Scope.UFM_Magzine - 1);
								HelperLib.SetUpgradeAmmoLoaded(inv.slot0, upgradeammo);
								HelperLib.SetReserveAmmo(inv.slot0, reserveammo, Player);
							}
							break;
						}
					}
					
					local inv = {}
					GetInvTable(Player, inv);
					
					if(inv.slot0.GetClassname() == "weapon_rifle_m60")
					{
						local clip = inv.slot0.Clip1();
						local defaultclip = inv.slot0.GetDefaultClip1();
						local upgradeammo;
						
						if(UpgradesAmountModifier.Settings.M60 == 1)
						{
							upgradeammo = defaultclip;
							
							if(upgradeammo > 255)
								upgradeammo = 255;
							if(clip < upgradeammo)
								inv.slot0.SetClip1(upgradeammo);
						}
						else
						{
							break;
						}
						
						HelperLib.SetUpgradeAmmoLoaded(inv.slot0, upgradeammo);
					}
				}
				else
				{
					if("UFM_Magzine" in Scope)
					{
						if(Scope.UFM_Magzine > 1)
						{
							local inv = {}
							GetInvTable(Player, inv);
							
							if(inv.slot0.GetClassname() == "weapon_rifle_m60")
							{
								local clip = inv.slot0.Clip1();
								local defaultclip = inv.slot0.GetDefaultClip1();
								local upgradeammo;
								
								if(UpgradesAmountModifier.Settings.M60 == 1)
								{
									upgradeammo = defaultclip * Scope.UFM_Magzine;
									
									if(upgradeammo > 255)
										upgradeammo = 255;
									if(clip < upgradeammo)
										inv.slot0.SetClip1(upgradeammo);
								}
								else
								{
									upgradeammo = HelperLib.GetUpgradeAmmoLoaded(inv.slot0) + defaultclip * (Scope.UFM_Magzine - 1);
								}
								
								HelperLib.SetUpgradeAmmoLoaded(inv.slot0, upgradeammo);
							}
							else
							{
								local defaultclip = inv.slot0.GetDefaultClip1();
								local upgradeammo = HelperLib.GetUpgradeAmmoLoaded(inv.slot0) + defaultclip * (Scope.UFM_Magzine - 1);
								local reserveammo = HelperLib.GetReserveAmmo(inv.slot0, Player) + defaultclip * (Scope.UFM_Magzine - 1);
								HelperLib.SetUpgradeAmmoLoaded(inv.slot0, upgradeammo);
								HelperLib.SetReserveAmmo(inv.slot0, reserveammo, Player);
							}
						}
						else
						{
							local inv = {}
							GetInvTable(Player, inv);
							
							if(inv.slot0.GetClassname() == "weapon_rifle_m60")
							{
								local clip = inv.slot0.Clip1();
								local defaultclip = inv.slot0.GetDefaultClip1();
								local upgradeammo;
								
								if(UpgradesAmountModifier.Settings.M60 == 1)
								{
									upgradeammo = defaultclip;
									
									if(upgradeammo > 255)
										upgradeammo = 255;
									if(clip < upgradeammo)
										inv.slot0.SetClip1(upgradeammo);
									
									HelperLib.SetUpgradeAmmoLoaded(inv.slot0, upgradeammo);
								}
							}
						}
					}
					else
					{
						Scope.UFM_Times <- ((count + 3) >> 2); //i.e. ceil((count)/4)
						Scope.UFM_Magzine <- 1;
						
						local inv = {}
						GetInvTable(Player, inv);
						
						if(inv.slot0.GetClassname() == "weapon_rifle_m60")
						{
							local clip = inv.slot0.Clip1();
							local defaultclip = inv.slot0.GetDefaultClip1();
							local upgradeammo;
							
							if(UpgradesAmountModifier.Settings.M60 == 1)
							{
								upgradeammo = defaultclip;
								
								if(upgradeammo > 255)
									upgradeammo = 255;
								if(clip < upgradeammo)
									inv.slot0.SetClip1(upgradeammo);
								
								HelperLib.SetUpgradeAmmoLoaded(inv.slot0, upgradeammo);
							}
						}
					}
					
					local character = NetProps.GetPropInt(Player, "m_survivorCharacter");
					local who = "UFM_" + character.tostring();
					if(who in Scope)
						Scope[who]++;
					else
						Scope[who] <- 1;
					
					if(Scope[who] < Scope.UFM_Times)
					{
						local UpdateMask = function()
						{
							if(Upgrade.IsValid())
								NetProps.SetPropInt(Upgrade, "m_iUsedBySurvivorsMask", NetProps.GetPropInt(Upgrade, "m_iUsedBySurvivorsMask") & (~(1 << character)));
						}
						HelperLib.RequestFrame(UpdateMask);
					}
				}
				break;
			}
		}
	}
}

__CollectEventCallbacks(::UpgradesAmountModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);