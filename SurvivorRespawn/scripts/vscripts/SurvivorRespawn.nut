/*
	Survivor Respawn by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::SurvivorRespawn <-
{
	Phrases = 
	{
		RemainTime = 
		{
			english = "Next respawn check in %.2f seconds."
			tchinese = "距離下次復活判定還有 %.2f 秒"
			schinese = "距离下次复活判定还有 %.2f 秒"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/SurvivorRespawn");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/SurvivorRespawn", Phrases);
		}
		else 
		{
			foreach(name, lan in Table)
			{
				if (name in Phrases)
				{
					foreach(lang, phrase in lan)
					{
						if(phrase == "")
						{
							Phrases[name][lang] <- "(o゜▽゜)o☆";
							delete Phrases[name][lang];
						}
						else
							Phrases[name][lang] <- phrase;
					}
				}
			}
		}
		
		local StringReplace = ::HelperLib.StringReplace.bindenv(::HelperLib);
		
		foreach(name, lan in Phrases)
		{
			foreach(lang, phrase in lan)
			{
				phrase = StringReplace(phrase, "{default}", "\x01");
				phrase = StringReplace(phrase, "{lightgreen}", "\x03");
				phrase = StringReplace(phrase, "{orange}", "\x04");
				phrase = StringReplace(phrase, "{olive}", "\x05");
				Phrases[name][lang] = phrase;
			}
		}
		
		delete LoadPhrases;
	}
	
	Settings = 
	{
		RespawnTimes = -1
		RespawnDelay = [30.0, 60.0]
		RespawnDelayIncremental = 0
		Incremental = [40.0, 10.0, 20.0, 30.0, 40.0]
		RespawnWeapons = ["weapon_pistol", "weapon_pistol"]
		RespawnWeaponGroups = 
		[
			//["weapon_pistol", "weapon_pistol"],
			//["weapon_pistol"],
			//[],
		]
		RespawnHealth = [100, 100]
		RespawnTempHealth = [0.0, 0.0]
		RespawnPosition = 1
		RespawnMethod = 0
		RespawnTimeLimit = 0.0
		RespawnTimeDeathIncrease = [0.0, 0.0]
		ClosetUsageLimit = -1
		ClosetDistance = [0.0, 0.0]
		Hint = 0
		HintInterval = 0.0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("SurvivorRespawn/Settings", SurvivorRespawn.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"RespawnTimes = -1"
				"RespawnDelay = [30.0, 60.0]"
				"RespawnDelayIncremental = 0"
				"Incremental = [40.0, 10.0, 20.0, 30.0, 40.0]"
				"RespawnWeapons = [\"weapon_pistol\", \"weapon_pistol\"]"
				"RespawnWeaponGroups ="
				"["
				"	//[\"weapon_pistol\", \"weapon_pistol\"],"
				"	//[\"weapon_pistol\"],"
				"	//[],"
				"]"
				"RespawnHealth = [100, 100]"
				"RespawnTempHealth = [0.0, 0.0]"
				"RespawnPosition = 1"
				"RespawnMethod = 0"
				"RespawnTimeLimit = 0.0"
				"RespawnTimeDeathIncrease = [0.0, 0.0]"
				"ClosetUsageLimit = -1"
				"ClosetDistance = [0.0, 0.0]"
				"Hint = 0"
				"HintInterval = 0.0"
			]
			HelperLib.SaveTable("SurvivorRespawn/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in SurvivorRespawn.Settings)
				{
					SurvivorRespawn.Settings[name] = val;
				}
			}
		}
		
		local temp;
		
		SurvivorRespawn.Settings.RespawnTimes = SurvivorRespawn.Settings.RespawnTimes.tointeger();
		
		SurvivorRespawn.Settings.RespawnDelay[0] = SurvivorRespawn.Settings.RespawnDelay[0].tofloat();
		SurvivorRespawn.Settings.RespawnDelay[1] = SurvivorRespawn.Settings.RespawnDelay[1].tofloat();
		if(SurvivorRespawn.Settings.RespawnDelay[0] > SurvivorRespawn.Settings.RespawnDelay[1])
		{
			temp = SurvivorRespawn.Settings.RespawnDelay[0];
			SurvivorRespawn.Settings.RespawnDelay[0] = SurvivorRespawn.Settings.RespawnDelay[1];
			SurvivorRespawn.Settings.RespawnDelay[1] = temp;
		}
		if(SurvivorRespawn.Settings.RespawnDelay[0] < 0.01)
			SurvivorRespawn.Settings.RespawnDelay[0] = 0.01;
		if(SurvivorRespawn.Settings.RespawnDelay[1] < 0.01)
			SurvivorRespawn.Settings.RespawnDelay[1] = 0.01;
			
		SurvivorRespawn.Settings.RespawnDelayIncremental = SurvivorRespawn.Settings.RespawnDelayIncremental.tointeger();
		
		if(SurvivorRespawn.Settings.RespawnDelayIncremental)
		{
			if(0 in SurvivorRespawn.Settings.Incremental)
			{
				foreach(idx, val in SurvivorRespawn.Settings.Incremental)
				{
					SurvivorRespawn.Settings.Incremental[idx] = val.tofloat();
				}
			}
			else
			{
				SurvivorRespawn.Settings.RespawnDelayIncremental = 0;
			}
		}
		
		foreach(idx, val in SurvivorRespawn.Settings.RespawnWeapons)
		{
			SurvivorRespawn.Settings.RespawnWeapons[idx] = val.tostring();
		}
		
		foreach(idx, val in SurvivorRespawn.Settings.RespawnWeaponGroups)
		{
			if(typeof(val) == "array")
			{
				foreach(i, v in val)
				{
					SurvivorRespawn.Settings.RespawnWeaponGroups[idx][i] = v.tostring();
				}
			}
			else
			{
				SurvivorRespawn.Settings.RespawnWeaponGroups[idx] = [v.tostring()];
			}
		}
		
		SurvivorRespawn.Settings.RespawnHealth[0] = SurvivorRespawn.Settings.RespawnHealth[0].tointeger();
		SurvivorRespawn.Settings.RespawnHealth[1] = SurvivorRespawn.Settings.RespawnHealth[1].tointeger();
		if(SurvivorRespawn.Settings.RespawnHealth[0] > SurvivorRespawn.Settings.RespawnHealth[1])
		{
			temp = SurvivorRespawn.Settings.RespawnHealth[0];
			SurvivorRespawn.Settings.RespawnHealth[0] = SurvivorRespawn.Settings.RespawnHealth[1];
			SurvivorRespawn.Settings.RespawnHealth[1] = temp;
		}
		if(SurvivorRespawn.Settings.RespawnHealth[0] < 1)
			SurvivorRespawn.Settings.RespawnHealth[0] = 1;
		if(SurvivorRespawn.Settings.RespawnHealth[1] < 1)
			SurvivorRespawn.Settings.RespawnHealth[1] = 1;
		
		SurvivorRespawn.Settings.RespawnTempHealth[0] = SurvivorRespawn.Settings.RespawnTempHealth[0].tofloat();
		SurvivorRespawn.Settings.RespawnTempHealth[1] = SurvivorRespawn.Settings.RespawnTempHealth[1].tofloat();
		if(SurvivorRespawn.Settings.RespawnTempHealth[0] > SurvivorRespawn.Settings.RespawnTempHealth[1])
		{
			temp = SurvivorRespawn.Settings.RespawnTempHealth[0];
			SurvivorRespawn.Settings.RespawnTempHealth[0] = SurvivorRespawn.Settings.RespawnTempHealth[1];
			SurvivorRespawn.Settings.RespawnTempHealth[1] = temp;
		}
		
		if(SurvivorRespawn.Settings.RespawnTempHealth[0] < 0.0)
			SurvivorRespawn.Settings.RespawnTempHealth[0] = 0.0;
		else if(SurvivorRespawn.Settings.RespawnTempHealth[0] > 200.0)
			SurvivorRespawn.Settings.RespawnTempHealth[0] = 200.0;
		if(SurvivorRespawn.Settings.RespawnTempHealth[1] < 0.0)
			SurvivorRespawn.Settings.RespawnTempHealth[1] = 0.0;
		else if(SurvivorRespawn.Settings.RespawnTempHealth[1] > 200.0)
			SurvivorRespawn.Settings.RespawnTempHealth[1] = 200.0;
		
		if(typeof(SurvivorRespawn.Settings.RespawnPosition) == "array")
		{
			if(1 in SurvivorRespawn.Settings.RespawnPosition)
			{
				foreach(idx, v in SurvivorRespawn.Settings.RespawnPosition)
				{
					SurvivorRespawn.Settings.RespawnPosition[idx] = v.tointeger();
				}
			}
			else
			{
				SurvivorRespawn.Settings.RespawnPosition = 1;
			}
		}
		else
		{
			SurvivorRespawn.Settings.RespawnPosition = SurvivorRespawn.Settings.RespawnPosition.tointeger();
		}
		
		if(typeof(SurvivorRespawn.Settings.RespawnMethod) == "array")
		{
			if(1 in SurvivorRespawn.Settings.RespawnMethod)
			{
				foreach(idx, v in SurvivorRespawn.Settings.RespawnMethod)
				{
					SurvivorRespawn.Settings.RespawnMethod[idx] = v.tointeger();
				}
			}
			else
			{
				SurvivorRespawn.Settings.RespawnMethod = 0;
			}
		}
		else
		{
			SurvivorRespawn.Settings.RespawnMethod = SurvivorRespawn.Settings.RespawnMethod.tointeger();
		}
		
		if(typeof(SurvivorRespawn.Settings.RespawnTimeLimit) == "array")
		{
			if(1 in SurvivorRespawn.Settings.RespawnTimeLimit)
			{
				foreach(idx, v in SurvivorRespawn.Settings.RespawnTimeLimit)
				{
					SurvivorRespawn.Settings.RespawnTimeLimit[idx] = v.tofloat();
				}
			}
			else
			{
				SurvivorRespawn.Settings.RespawnTimeLimit = 0.0;
			}
		}
		else
		{
			SurvivorRespawn.Settings.RespawnTimeLimit = SurvivorRespawn.Settings.RespawnTimeLimit.tofloat();
		}
		
		if(typeof(SurvivorRespawn.Settings.RespawnTimeDeathIncrease) == "array")
		{
			if(0 in SurvivorRespawn.Settings.RespawnTimeDeathIncrease)
			{
				foreach(i, v in SurvivorRespawn.Settings.RespawnTimeDeathIncrease)
				{
					SurvivorRespawn.Settings.RespawnTimeDeathIncrease[i] = v.tofloat();
				}
			}
			else
			{
				SurvivorRespawn.Settings.RespawnTimeDeathIncrease = [0.0];
			}
		}
		else
		{
			SurvivorRespawn.Settings.RespawnTimeDeathIncrease = [SurvivorRespawn.Settings.RespawnTimeDeathIncrease.tofloat()];
		}
		
		if(typeof(SurvivorRespawn.Settings.ClosetUsageLimit) == "array")
		{
			if(1 in SurvivorRespawn.Settings.ClosetUsageLimit)
			{
				foreach(idx, v in SurvivorRespawn.Settings.ClosetUsageLimit)
				{
					SurvivorRespawn.Settings.ClosetUsageLimit[idx] = v.tointeger();
				}
			}
			else
			{
				SurvivorRespawn.Settings.ClosetUsageLimit = 0;
			}
		}
		else
		{
			SurvivorRespawn.Settings.ClosetUsageLimit = SurvivorRespawn.Settings.ClosetUsageLimit.tointeger();
		}
		
		if(typeof(SurvivorRespawn.Settings.ClosetDistance) == "array" && 1 in SurvivorRespawn.Settings.ClosetDistance)
		{
			SurvivorRespawn.Settings.ClosetDistance[0] = SurvivorRespawn.Settings.ClosetDistance[0].tofloat();
			SurvivorRespawn.Settings.ClosetDistance[1] = SurvivorRespawn.Settings.ClosetDistance[1].tofloat();
		}
		else
		{
			SurvivorRespawn.Settings.ClosetDistance = [0.0, 0.0];
		}
		
		SurvivorRespawn.Settings.Hint = SurvivorRespawn.Settings.Hint.tointeger();
		
		SurvivorRespawn.Settings.HintInterval = SurvivorRespawn.Settings.HintInterval.tofloat();
		
		delete LoadSettings;
	}
	
	PosOfRescueCloset = []
	
	GetBestClosetPos = function()
	{
		if(!(0 in this.PosOfRescueCloset))
			return false;
		
		local Survivor = Director.GetLowestFlowSurvivor();
		if(!Survivor)
			return null;
		
		local pos = Survivor.GetOrigin();
		local LowestFlow = GetFlowPercentForPosition(pos, false) + 1.0;
		
		local min = this.Settings.ClosetDistance[0];
		local max = this.Settings.ClosetDistance[1];
		local dist;
		
		local best_idx = null;
		local ret = null;
		foreach(idx, tbl in this.PosOfRescueCloset)
		{
			if(max > 0.0)
			{
				dist = (pos - tbl.pos).Length();
				if(dist < min)
					continue;
				else if(dist > max)
					continue;
			}
			
			if(tbl.flow <= LowestFlow)
			{
				if(tbl.remain == 0)
				{
					continue;
				}
				else if(tbl.remain > 0)
				{
					best_idx = idx;
				}
				
				ret = tbl.pos;
			}
		}
		
		if(best_idx != null)
		{
			this.PosOfRescueCloset[best_idx].remain--;
		}
		
		return ret;
	}
	
	WaitRespawn = function(Player)
	{
		if(!Player.IsValid())
			return false;
		if(!(Player.IsDead() || Player.IsDying()) || !Player.IsSurvivor())
			return false;
		
		local Position = this.Settings.RespawnPosition;
		if(typeof(Position) == "array")
			Position = Position[RandomInt(0, Position.len()-1)];
		
		local pos;
		switch(Position)
		{
			case 1:
			{
				pos = this.GetBestClosetPos();
				
				if(pos == false)
				{
					return false;
				}
				if(pos == null)
				{
					::TimerLib.AddTimerByName("SurvivorRespawn_WaitRespawn_" + Player.GetPlayerUserId().tostring(), this.GetDelay(Player), this.WaitRespawn, Player);
					return false;
				}
				
				break;
			}
			case 2:
			{
				pos = this.GetBestClosetPos();
				
				if(!pos)
				{
					local Survivor = Director.GetLowestFlowSurvivor();
					if(!Survivor)
					{
						::TimerLib.AddTimerByName("SurvivorRespawn_WaitRespawn_" + Player.GetPlayerUserId().tostring(), this.GetDelay(Player), this.WaitRespawn, Player);
						return false;
					}
					
					pos = Survivor.GetOrigin();
					
					local nav = NavMesh.GetNearestNavArea(pos, 200.0, true, true);
					if(nav)
					{
						pos = nav.FindRandomSpot();
					}
				}
				
				break;
			}
			default:
			{
				local Survivor = Director.GetLowestFlowSurvivor();
				if(!Survivor)
				{
					::TimerLib.AddTimerByName("SurvivorRespawn_WaitRespawn_" + Player.GetPlayerUserId().tostring(), this.GetDelay(Player), this.WaitRespawn, Player);
					return false;
				}
				
				pos = Survivor.GetOrigin();
				
				local nav = NavMesh.GetNearestNavArea(pos, 200.0, true, true);
				if(nav)
				{
					pos = nav.FindRandomSpot();
				}
				
				break;
			}
		}
		
		local Method = this.Settings.RespawnMethod;
		if(typeof(Method) == "array")
			Method = Method[RandomInt(0, Method.len()-1)];
		
		switch(Method)
		{
			case 1:
			{
				Player.ReviveByDefib();
				
				if(Player.IsDead() || Player.IsDying())
				{
					local Model = Player.GetModelName();
					if(Model)
					{
						if(!IsModelPrecached(Model))
							PrecacheModel(Model);
					}
					
					local DeathModel = SpawnEntityFromTable("survivor_death_model", {origin = pos});
					if(!DeathModel)
					{
						::TimerLib.AddTimerByName("SurvivorRespawn_WaitRespawn_" + Player.GetPlayerUserId().tostring(), this.GetDelay(Player), this.WaitRespawn, Player);
						return false;
					}
					
					NetProps.SetPropInt(DeathModel, "m_nCharacterType", NetProps.GetPropInt(Player, "m_survivorCharacter"));
					
					Player.ReviveByDefib();
					
					if(Player.IsDead() || Player.IsDying())
					{
						
					}
					else
					{
						FireGameEvent("defibrillator_used", {subject = Player.GetPlayerUserId(), userid = 0});
					}
				}
				else
				{
					Player.SetOrigin(pos);
					
					FireGameEvent("defibrillator_used", {subject = Player.GetPlayerUserId(), userid = 0});
				}
				
				break;
			}
			default:
			{
				local Model = Player.GetModelName();
				if(Model)
				{
					if(!IsModelPrecached(Model))
						PrecacheModel(Model);
				}
				
				local rescue = SpawnEntityFromTable("info_survivor_rescue", {origin = pos});
				if(!rescue)
				{
					::TimerLib.AddTimerByName("SurvivorRespawn_WaitRespawn_" + Player.GetPlayerUserId().tostring(), this.GetDelay(Player), this.WaitRespawn, Player);
					return false;
				}
				
				NetProps.SetPropEntity(rescue, "m_survivor", Player);
				
				DoEntFire("!self", "Rescue", "", 0.0, null, rescue);
				DoEntFire("!self", "Kill", "", 0.0, null, rescue);
				
				DoEntFire("!self", "CancelCurrentScene", "", 0.01, null, Player);
				
				break;
			}
		}
		
		::TimerLib.AddTimer(0.0, function(scope)
		{
			if(!Player.IsValid())
				return false;
			
			if(Player.IsDead() || Player.IsDying())
			{
				::TimerLib.AddTimerByName("SurvivorRespawn_WaitRespawn_" + userid.tostring(), this.GetDelay(Player), this.WaitRespawn, Player);
			}
			else
			{
				local inv = {};
				GetInvTable(Player, inv);
				foreach(s, w in inv)
				{
					::HelperLib.DropItemNoFireEvents(Player, w.GetClassname());
					w.Kill();
				}
				
				foreach(idx, wep in scope.Settings.RespawnWeapons)
				{
					Player.GiveItem(wep);
				}
				
				if(0 in scope.Settings.RespawnWeaponGroups)
				{
					local arr = scope.Settings.RespawnWeaponGroups[RandomInt(0, scope.Settings.RespawnWeaponGroups.len()-1)];
					
					foreach(idx, wep in arr)
					{
						Player.GiveItem(wep);
					}
				}
				
				Player.SetHealth(RandomInt(scope.Settings.RespawnHealth[0], scope.Settings.RespawnHealth[1]));
				Player.SetHealthBuffer(RandomFloat(scope.Settings.RespawnTempHealth[0], scope.Settings.RespawnTempHealth[1]));
				
				NetProps.SetPropInt(Player, "m_takedamage", 0);
				
				::TimerLib.AddTimer(0.5, function()
				{
					if(Player.IsValid())
					{
						NetProps.SetPropInt(Player, "m_takedamage", 2);
					}
					
					return false;
				});
			}
			
			return false;
		}, this);
		
		return false;
	}
	
	GetAliveSurvivorCount = function()
	{
		local player;
		local count = 0;
		for(local i = 1; i <= MaxClients; i++)
		{
			player = PlayerInstanceFromIndex(i);
			if(player)
			{
				if(player.IsSurvivor() && !(player.IsDead() || player.IsDying()))
				{
					count++;
				}
			}
		}
		
		return count;
	}
	
	GetDelay = function(Player)
	{
		local userid = Player.GetPlayerUserId();
		local delay = RandomFloat(this.Settings.RespawnDelay[0], this.Settings.RespawnDelay[1]);
		local count;
		
		if(this.Settings.RespawnDelayIncremental)
		{
			count = this.GetAliveSurvivorCount();
			delay += count in this.Settings.Incremental ? this.Settings.Incremental[count] : this.Settings.Incremental[0];
		}
		
		if(userid in this.DeathCount)
		{
			count = this.DeathCount[userid];
			delay += count in this.Settings.RespawnTimeDeathIncrease ? this.Settings.RespawnTimeDeathIncrease[count] : this.Settings.RespawnTimeDeathIncrease[0];
		}
		
		if(delay < 0.01)
		{
			delay = 0.01;
		}
		
		if(this.Settings.Hint && !IsPlayerABot(Player))
		{
			local where = (this.Settings.Hint == 2) ? HUD_PRINTTALK : HUD_PRINTCENTER;
			local lan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
			local text = ::PrintLib.FormatPhrase(lan, this.Phrases.RemainTime, delay);
			if(text)
			{
				ClientPrint(Player, where, text);
				
				if(this.Settings.HintInterval < 1.0)
				{
					::TimerLib.AddTimerByName("SurvivorRespawn_Hint_" + userid.tostring(), delay - 3.0, function()
					{
						if(!Player.IsValid())
							return false;
						if(!Player.IsSurvivor())
							return false;
						if(!Player.IsDead() && !Player.IsDying())
							return false;
						
						text = ::PrintLib.FormatPhrase(lan, this.Phrases.RemainTime, 3.0);
						ClientPrint(Player, where, text);
						
						return false;
					}.bindenv(this));
				}
				else
				{
					local t0 = 0.0;
					local t = 0.0;
					while(t0 < delay)
					{
						t = t0;
						t0 += this.Settings.HintInterval;
					}
					
					if(t >= 1.0)
					{
						t0 = delay - t;
						
						::TimerLib.AddTimerByName("SurvivorRespawn_Hint_" + userid.tostring(), t0, function()
						{
							if(!Player.IsValid())
								return false;
							if(!Player.IsSurvivor())
								return false;
							if(!Player.IsDead() && !Player.IsDying())
								return false;
							
							t0 = t;
							text = ::PrintLib.FormatPhrase(lan, this.Phrases.RemainTime, t0);
							ClientPrint(Player, where, text);
							
							if((t0 - this.Settings.HintInterval) <= 3.0)
							{
								::TimerLib.AddTimerByName("SurvivorRespawn_Hint_" + userid.tostring(), t0 - 3.0, function()
								{
									if(!Player.IsValid())
										return false;
									if(!Player.IsSurvivor())
										return false;
									if(!Player.IsDead() && !Player.IsDying())
										return false;
									
									text = ::PrintLib.FormatPhrase(lan, this.Phrases.RemainTime, 3.0);
									ClientPrint(Player, where, text);
									
									return false;
								}.bindenv(this));
								
								return false;
							}
							else
							{
								::TimerLib.AddTimerByName("SurvivorRespawn_Hint_" + userid.tostring(), this.Settings.HintInterval, function()
								{
									if(!Player.IsValid())
										return false;
									if(!Player.IsSurvivor())
										return false;
									if(!Player.IsDead() && !Player.IsDying())
										return false;
									
									t0 -= this.Settings.HintInterval;
									if(t0 >= this.Settings.HintInterval)
									{
										text = ::PrintLib.FormatPhrase(lan, this.Phrases.RemainTime, t0);
										ClientPrint(Player, where, text);
										
										if((t0 - this.Settings.HintInterval) <= 3.0)
										{
											::TimerLib.AddTimerByName("SurvivorRespawn_Hint_" + userid.tostring(), t0 - 3.0, function()
											{
												if(!Player.IsValid())
													return false;
												if(!Player.IsSurvivor())
													return false;
												if(!Player.IsDead() && !Player.IsDying())
													return false;
												
												text = ::PrintLib.FormatPhrase(lan, this.Phrases.RemainTime, 3.0);
												ClientPrint(Player, where, text);
												
												return false;
											}.bindenv(this));
											
											return false;
										}
										
										return true;
									}
									
									return false;
								}.bindenv(this), null, TIMER_REPEAT);
							}
							
							return false;
						}.bindenv(this));
					}
				}
			}
		}
		
		return delay;
	}
	
	Times = {}
	DeathCount = {}
}

::SurvivorRespawn.WaitRespawn <- ::SurvivorRespawn.WaitRespawn.bindenv(::SurvivorRespawn)

::SurvivorRespawnEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		SurvivorRespawn.LoadSettings();
		
		if(SurvivorRespawn.Settings.Hint)
		{
			SurvivorRespawn.LoadPhrases();
		}
		else
		{
			delete SurvivorRespawn.Phrases;
			delete SurvivorRespawn.LoadPhrases;
		}
		
		local respos = SurvivorRespawn.Settings.RespawnPosition;
		if(typeof(respos) == "array" || respos == 1 || respos == 2)
		{
			local limit = SurvivorRespawn.Settings.ClosetUsageLimit;
			if(typeof(limit) != "array")
				limit = [limit];
			local limit_max_index = limit.len()-1;
			
			local arr = SurvivorRespawn.PosOfRescueCloset;
			local flows = [];
			local pos, flow;
			local rescue = null;
			while(rescue = Entities.FindByClassname(rescue, "info_survivor_rescue"))
			{
				pos = rescue.GetOrigin();
				if(pos)
				{
					flow = GetFlowPercentForPosition(pos, false);
					if(flows.find(flow) == null)
					{
						arr.append({pos = pos, flow = flow, remain = limit[RandomInt(0, limit_max_index)]});
						flows.append(flow);
					}
				}
			}
		
			arr.sort(function(a, b){return (a.flow <=> b.flow)});
		}
		
		SurvivorRespawnEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_left_safe_area = function (params)
	{
		local limit = SurvivorRespawn.Settings.RespawnTimeLimit;
		if(typeof(limit) == "array")
			limit = RandomFloat(limit[0], limit[1]);
		
		if(limit >= 0.01)
		{
			TimerLib.AddTimer(limit, function(s)
			{
				s.OnGameEvent_player_death = function(params){}
				s.OnGameEvent_player_team = function(params){}
			}, this);
		}
		
		this.OnGameEvent_player_left_safe_area = function(params){}
	}
	
	OnGameEvent_player_bot_replace = function (params)
	{
		local bot = params.bot;
		local player = params.player;
		
		if(player in this.Times)
		{
			this.Times[bot] <- this.Times[player];
			delete this.Times[player];
		}
		if(player in this.DeathCount)
		{
			this.DeathCount[bot] <- this.DeathCount[player];
			delete this.DeathCount[player];
		}
	}.bindenv(::SurvivorRespawn)
	
	OnGameEvent_bot_player_replace = function (params)
	{
		local player = params.player;
		local bot = params.bot;
		
		if(bot in this.Times)
		{
			this.Times[player] <- this.Times[bot];
			delete this.Times[bot];
		}
		if(bot in this.DeathCount)
		{
			this.DeathCount[player] <- this.DeathCount[bot];
			delete this.DeathCount[bot];
		}
	}.bindenv(::SurvivorRespawn)
	
	OnGameEvent_player_team = function (params)
	{
		if(params.team != 2)
			return;
		
		local userid = params.userid;
		local Player = GetPlayerFromUserID(userid);
		if(!Player)
			return;
		
		::TimerLib.AddTimer(0.1, function()
		{
			if(!Player.IsValid())
				return false;
			
			if(Player.IsDead() || Player.IsDying())
			{
				if(::TimerLib.IsTimerValid("SurvivorRespawn_WaitRespawn_" + userid.tostring()) == false)
					::SurvivorRespawnEvents.OnGameEvent_player_death({userid = userid});
			}
		});
	}.bindenv(::SurvivorRespawn)
	
	OnGameEvent_player_death = function (params)
    {
		local Player = "userid" in params ? GetPlayerFromUserID(params.userid) : null;
		if(!Player)
			return;
		if(!Player.IsSurvivor())
			return;
		
		local userid = params.userid;
		if(userid in this.DeathCount)
			this.DeathCount[userid]++;
		else
			this.DeathCount[userid] <- 1;
		
		if(this.Settings.RespawnTimes >= 0)
		{
			if(!(userid in this.Times))
				this.Times[userid] <- 0;
			
			if(this.Settings.RespawnTimes <= this.Times[userid])
				return;
			else
				this.Times[userid]++;
		}
		
		::TimerLib.AddTimerByName("SurvivorRespawn_WaitRespawn_" + userid.tostring(), this.GetDelay(Player), this.WaitRespawn, Player);
    }.bindenv(::SurvivorRespawn)
	
	OnGameEvent_survivor_rescued = function (params)
	{
		::TimerLib.KillTimer("SurvivorRespawn_WaitRespawn_" + params.victim.tostring());
	}
	
	OnGameEvent_defibrillator_used = function (params)
	{
		::TimerLib.KillTimer("SurvivorRespawn_WaitRespawn_" + params.subject.tostring());
	}
	
	OnGameEvent_round_end = function (params)
	{
		local id;
		foreach(player in ::HelperLib.GetSurvivors())
		{
			id = player.GetPlayerUserId().tostring();
			::TimerLib.KillTimer("SurvivorRespawn_WaitRespawn_" + id);
			::TimerLib.KillTimer("SurvivorRespawn_Hint_" + id);
		}
		
		this.OnGameEvent_player_death = function(params){}
		this.OnGameEvent_player_team = function(params){}
		this.OnGameEvent_round_end = function(params){}
	}
	
	OnGameEvent_map_transition = function (params)
	{
		this.OnGameEvent_round_end({});
	}
	OnGameEvent_mission_lost = function (params)
	{
		this.OnGameEvent_round_end({});
	}
	OnGameEvent_finale_vehicle_leaving = function (params)
	{
		this.OnGameEvent_round_end({});
	}
}

__CollectEventCallbacks(::SurvivorRespawnEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);