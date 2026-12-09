/*
	Switch to Infected Team on Death by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnSpawn");
IncludeScript("EventLib/OnGiveDamage");
IncludeScript("EventLib/OnChatTriggers");
IncludeScript("EventLib/OnConnected");

::InfectedTeamOnDeath <-
{
	Phrases =
	{
		InCoolDown = 
		{
			english 	= "{orange}Switch Team On Death{default}: Unable to switch team due to {olive}cooldown{default}."
			tchinese 	= "{orange}Switch Team On Death{default}: {olive}冷卻期間{default}, 無法切換隊伍"
			schinese 	= "{orange}Switch Team On Death{default}: {olive}冷却期间{default}, 无法切换队伍"
		}
		NoRemainingCount =
		{
			english 	= "{orange}Switch Team On Death{default}: Unable to switch team due to {olive}no remaining count{default}."
			tchinese 	= "{orange}Switch Team On Death{default}: {olive}次數用盡{default}, 無法切換隊伍"
			schinese 	= "{orange}Switch Team On Death{default}: {olive}次数用尽{default}, 无法切换队伍"
		}
		SpawnFailed = 
		{
			english 	= "{orange}Switch Team On Death{default}: Unable to switch team due to {olive}spawn failure{default}."
			tchinese 	= "{orange}Switch Team On Death{default}: {olive}生成失敗{default}, 無法切換隊伍"
			schinese 	= "{orange}Switch Team On Death{default}: {olive}生成失败{default}, 无法切换队伍"
		}
		InvalidPosition = 
		{
			english 	= "{orange}Switch Team On Death{default}: Unable to switch team due to {olive}invalid position{default}."
			tchinese 	= "{orange}Switch Team On Death{default}: {olive}位置不合法{default}, 無法切換隊伍"
			schinese 	= "{orange}Switch Team On Death{default}: {olive}位置不合法{default}, 无法切换队伍"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/InfectedTeamOnDeath");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/InfectedTeamOnDeath", Phrases);
		}
		else 
		{
			foreach(name, lan in Table)
			{
				if (name in Phrases)
				{
					Phrases[name] = {};
					
					foreach(lang, phrase in lan)
					{
						if(phrase && phrase != "")
							Phrases[name][lang] <- phrase;
					}
				}
			}
		}
		
		foreach(name, lan in Phrases)
		{
			foreach(lang, phrase in lan)
			{
				phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
				phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
				phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
				phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
				Phrases[name][lang] = "\x01" + phrase;
			}
		}
		
		delete LoadPhrases;
	}
	
	Settings = 
	{
		EnableTime = 3
		DamageMul = 1.0
		HumanTank = false
		Cooldown = 5.0
		SwitchTimes = 99
		TeleportOnSpawn = false
		FFOnly = false
		SwitchTrigger = ""
		AllowChoose = false
		AllowVisible = false
		MinDistance = 250.0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("InfectedTeamOnDeath/Settings", InfectedTeamOnDeath.Settings.len());
		
		if (Table == null)
		{
			local Array =
			[
				"EnableTime = 3"
				"DamageMul = 1.0"
				"HumanTank = false"
				"Cooldown = 5.0"
				"SwitchTimes = 99"
				"TeleportOnSpawn = false"
				"FFOnly = false"
				"SwitchTrigger = \"\""
				"AllowChoose = false"
				"AllowVisible = false"
				"MinDistance = 250.0"
			]
			
			HelperLib.SaveTable("InfectedTeamOnDeath/Settings", InfectedTeamOnDeath.Settings, Array);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in InfectedTeamOnDeath.Settings)
				{
					InfectedTeamOnDeath.Settings[setting] = val;
				}
			}
		}
		
		InfectedTeamOnDeath.Settings.SwitchTimes = InfectedTeamOnDeath.Settings.SwitchTimes.tointeger();
		
		InfectedTeamOnDeath.Settings.DamageMul = InfectedTeamOnDeath.Settings.DamageMul.tofloat();
		if(InfectedTeamOnDeath.Settings.DamageMul >= 1.0)
		{
			delete ::EventLib.OnGiveDamage.Specials_Tank.InfectedTeamOnDeath;
		}
		else if (InfectedTeamOnDeath.Settings.DamageMul <= 0.0)
		{
			::EventLib.OnGiveDamage.Specials_Tank.InfectedTeamOnDeath <- function (Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
			{
				if (IsPlayerABot(Attacker))
					return;
					
				damagetable.DamageDone = 0.0;
			}
		}
		
		InfectedTeamOnDeath.Settings.Cooldown = InfectedTeamOnDeath.Settings.Cooldown.tofloat();
		if(InfectedTeamOnDeath.Settings.Cooldown <= 0.0)
			InfectedTeamOnDeath.Settings.Cooldown = 0;
		else if (InfectedTeamOnDeath.Settings.Cooldown <= 0.1)
			InfectedTeamOnDeath.Settings.Cooldown = 0.1;
		
		InfectedTeamOnDeath.Settings.EnableTime = InfectedTeamOnDeath.Settings.EnableTime.tointeger();
		
		if(InfectedTeamOnDeath.Settings.SwitchTrigger == null)
			InfectedTeamOnDeath.Settings.SwitchTrigger = "";
		else
			InfectedTeamOnDeath.Settings.SwitchTrigger = InfectedTeamOnDeath.Settings.SwitchTrigger.tostring();
		
		if(InfectedTeamOnDeath.Settings.SwitchTrigger != "")
			delete EventLib.OnSpawn.Specials_Tank.InfectedTeamOnDeath;
		
		InfectedTeamOnDeath.Settings.MinDistance = (InfectedTeamOnDeath.Settings.MinDistance * InfectedTeamOnDeath.Settings.MinDistance).tofloat();
			
		
		delete LoadSettings;
	}
	
	WaitSwitch = []
	ModelPostion = {}
	RemainTimes = {}
	
	IsInCooldownGlobal = false
	IsRoundEnd = false
	
	LocationOfStartCheckpoint = null
	AreaOfStartCheckpoint = null
	
	ReplaceTankCheck = function (Player)
	{
		if(!Player || !this.Settings.HumanTank || this.IsInCooldownGlobal || this.IsRoundEnd)
			return false;
		if(!Player.IsValid())
			return false;
		if(!(Player.IsDead() || Player.IsDying()))
			return false;
		
		local PlayerID = Player.GetPlayerUserId();
		
		if(!this.RemainTimes[PlayerID])
			return false;
		
		local Team = NetProps.GetPropInt(Player, "m_iTeamNum");
			
		foreach(tank in HelperLib.GetTanks())
		{
			if(!IsPlayerABot(tank) || tank.IsOnFire() || 
			NetProps.GetPropInt(tank, "m_hasVisibleThreats") || NetProps.GetPropInt(tank, "movetype") == MOVETYPE_NONE)
				continue;
			
			local DeathModel = HelperLib.GetSurvivorDeathModel(Player);
			NetProps.SetPropInt(Player, "m_iTeamNum", L4D_TEAM_INFECTED);
			
			if(HelperLib.SpawnZombie(8, tank.GetOrigin(), tank.GetAngles()))
			{
				this.RemainTimes[PlayerID]--;
				
				if(DeathModel)
				{
					this.ModelPostion[PlayerID] <- 
					{
						DeathModel = DeathModel.GetEntityIndex()
						Position = DeathModel.GetOrigin()
					}
					DeathModel.SetOrigin(Vector(0,0,0));
				}
				
				//FireGameEvent("player_first_spawn", {userid = PlayerID, map_name = Director.GetMapName(), isbot = false});
				
				Player.SetHealth(tank.GetHealth());
				if(Director.IsFinale())
				{
					NetProps.SetPropInt(tank, "m_nRenderMode", RENDER_NONE);
					NetProps.SetPropInt(tank, "movetype", MOVETYPE_NONE);
					NetProps.SetPropInt(tank, "m_CollisionGroup", COLLISION_GROUP_DEBRIS);
					TimerLib.AddTimer(1.0, function()
					{
						if(tank)
						{
							tank.Kill();
						}
					});
					//DoEntFire("!self", "Kill", "", 1.0, null, tank);
				}
				else
				{
					tank.Kill();
				}
				
				this.IsInCooldownGlobal = true;
				TimerLib.AddTimer(0.5, function(scope)
				{
					scope.IsInCooldownGlobal = false
				}, this);
				
				return true;
			}
		}
		
		NetProps.SetPropInt(Player, "m_iTeamNum", Team);
		return false;
	}
	
	SwitchPlayer = function(Player, PlayerID, ZClass)
	{
		if(ZClass == 8)
		{
			if(this.Settings.HumanTank)
			{
				if(this.ReplaceTankCheck(Player))
					return;
				else
				{
					this.WaitSwitch.append(PlayerID);
					return;
				}
			}
			else
			{
				this.WaitSwitch.append(PlayerID);
				return;
			}
		}
		else if (!this.Settings.AllowChoose)
		{
			if(this.Settings.HumanTank)
			{
				if(this.ReplaceTankCheck(Player))
					return;
			}
		}
		
		local pos = Player.GetOrigin();
		local original_pos = Vector(pos.x,pos.y,pos.z);
		local spawn_pos = HelperLib.GetPositionBelow(Player);
		
		if(!spawn_pos)
		{
			PrintLib.TPrintToChat(Player, this.Phrases.InvalidPosition);
			this.WaitSwitch.append(PlayerID);
			return;
		}
		
		local max = 100;
		local nav;
		while ((nav = NavMesh.GetNearestNavArea(spawn_pos, 50.0, true, true)) == null)
		{
			max--;
			pos.z += 10.0;
			Player.SetOrigin(pos);
			spawn_pos = HelperLib.GetPositionBelow(Player);
			
			if(!spawn_pos || max <= 0)
			{
				PrintLib.TPrintToChat(Player, this.Phrases.InvalidPosition);
				Player.SetOrigin(original_pos);
				this.WaitSwitch.append(PlayerID);
				return;
			}
		}
		
		Player.SetOrigin(original_pos);
		
		local pos1 = Vector(spawn_pos.x,spawn_pos.y,spawn_pos.z+70.0);
		
		foreach(player in HelperLib.GetAliveSurvivors())
		{
			if(!this.Settings.AllowVisible)
			{
				if(HelperLib.CanTraceToPosition(player, spawn_pos, TRACE_MASK_VISION)) 
				{
					PrintLib.TPrintToChat(Player, this.Phrases.InvalidPosition);
					this.WaitSwitch.append(PlayerID);
					return;
				}
				if(HelperLib.CanTraceToPosition(player, pos1, TRACE_MASK_VISION)) 
				{
					PrintLib.TPrintToChat(Player, this.Phrases.InvalidPosition);
					this.WaitSwitch.append(PlayerID);
					return;
				}
			}
			
			if((player.GetOrigin() - spawn_pos).LengthSqr() < this.Settings.MinDistance)
			{
				PrintLib.TPrintToChat(Player, this.Phrases.InvalidPosition);
				this.WaitSwitch.append(PlayerID);
				return;
			}
		}
		
		this.IsInCooldownGlobal = true;
		TimerLib.AddTimer(0.5, function (scope)
		{
			scope.IsInCooldownGlobal = false
		}, this);
		
		local DeathModel = HelperLib.GetSurvivorDeathModel(Player);
		NetProps.SetPropInt(Player, "m_iTeamNum", L4D_TEAM_INFECTED);
		
		if(HelperLib.SpawnZombie(ZClass, spawn_pos, Player.GetAngles()))
		{
			Player.SetOrigin(spawn_pos);
			this.RemainTimes[PlayerID]--;
			
			if(DeathModel)
			{
				this.ModelPostion[PlayerID] <- 
				{
					DeathModel = DeathModel.GetEntityIndex()
					Position = DeathModel.GetOrigin()
				}
				DeathModel.SetOrigin(Vector(0,0,0));
			}
			
			//FireGameEvent("player_first_spawn", {userid = Player.GetPlayerUserId(), map_name = Director.GetMapName(), isbot = false});
		}
		else
		{
			PrintLib.TPrintToChat(Player, this.Phrases.SpawnFailed);
			this.WaitSwitch.append(PlayerID);
			NetProps.SetPropInt(Player, "m_iTeamNum", L4D_TEAM_SURVIVOR);
		}
	}
	
	HasZeroDelayObeserverMode = "L4D2Lxc_ZDOM" in getroottable()
}

::InfectedTeamOnDeath.ReplaceTankCheck = ::InfectedTeamOnDeath.ReplaceTankCheck.bindenv(::InfectedTeamOnDeath)
::InfectedTeamOnDeath.SwitchPlayer = ::InfectedTeamOnDeath.SwitchPlayer.bindenv(::InfectedTeamOnDeath)

::InfectedTeamOnDeathEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		InfectedTeamOnDeath.LoadSettings();
		
		if(InfectedTeamOnDeath.Settings.SwitchTrigger != "")
			InfectedTeamOnDeath.LoadPhrases();
		else
			delete InfectedTeamOnDeath.Phrases;
		
		if(!(InfectedTeamOnDeath.Settings.EnableTime & 3) || InfectedTeamOnDeath.Settings.SwitchTimes <= 0)
		{
			delete ::InfectedTeamOnDeathEvents;
			delete ::InfectedTeamOnDeath;
			::EventLib.OnGiveDamage.Specials_Tank.InfectedTeamOnDeath <- function (a,b,c,d,e,f,g,h,i,j,k){};
			delete ::EventLib.OnGiveDamage.Specials_Tank.InfectedTeamOnDeath;
			::EventLib.OnConnected.Player.InfectedTeamOnDeath <- function (a,b){};
			delete ::EventLib.OnConnected.Player.InfectedTeamOnDeath;
			::EventLib.OnSpawn.Specials_Tank.InfectedTeamOnDeath <- function (a,b){};
			delete ::EventLib.OnSpawn.Specials_Tank.InfectedTeamOnDeath;
		}
		else
		{
			InfectedTeamOnDeathEvents.OnGameEvent_round_start_post_nav = function (params) {}
			if(!InfectedTeamOnDeath.Settings.TeleportOnSpawn)
				InfectedTeamOnDeathEvents.OnGameEvent_player_left_safe_area = function(params) {}
		}
	}
	
	OnGameEvent_player_left_safe_area = function (params)
	{
		local Areas = {};
		local Pos = Vector(0,0,0);
		local Center = Vector(0,0,0);
		local Nums = 0;
		
		NavMesh.GetAllAreas(Areas);
		
		foreach(area in Areas)
		{
			if(area.HasSpawnAttributes(TERROR_NAV_CHECKPOINT))
			{
				Center = area.GetCenter();
				if(GetFlowPercentForPosition(Center, false) <= 10.0)
				{
					Pos += Center;
					Nums++;
				}
			}
		}
		
		Pos = Nums == 0 ? false : Pos.Scale(1.0/Nums);
		
		if(Nums)
		{
			Pos.z += 50.0;
			local navArea = NavMesh.GetNearestNavArea(Pos, 1000, true, true);
			if(navArea != null)
			{
				this.AreaOfStartCheckpoint = navArea;
				this.LocationOfStartCheckpoint = navArea.FindRandomSpot();
			}
		}
	}.bindenv(::InfectedTeamOnDeath)
	
	OnGameEvent_tank_spawn = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if (!Player)
			return;
		if(!IsPlayerABot(Player))
			return;
		
		local Name = Player.GetPlayerName();
		
		SetFakeClientConVarValue(Player, "name", "ImmobilizedTank");
		
		HelperLib.RequestFrame(function()
		{
			if(!Player.IsValid())
				return;
			
			if(Player.IsImmobilized())
			{
				HelperLib.SpawnBotTank(Player.GetOrigin(), Player.GetAngles());
				
				if(Director.IsFinale())
				{
					NetProps.SetPropInt(Player, "m_nRenderMode", RENDER_NONE);
					NetProps.SetPropInt(Player, "movetype", MOVETYPE_NONE);
					NetProps.SetPropInt(Player, "m_CollisionGroup", COLLISION_GROUP_DEBRIS);
					TimerLib.AddTimer(1.0, function()
					{
						if(Player.IsValid())
						{
							Player.Kill();
						}
					});
					//DoEntFire("!self", "Kill", "", 1.0, null, Player);
				}
				else
				{
					Player.Kill();
				}
			}
			else
			{
				SetFakeClientConVarValue(Player, "name", Name);
			}
		});
	}
	
	OnGameEvent_tank_frustrated = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if (!Player)
			return;
		
		local GhostCheck = function()
		{
			if(!Player.IsValid())
				return false;
			else if (Player.IsGhost())
			{
				ZSpawn({type = RandomInt(0, 6)})
				return true;
			}
			
			return false;
		}
		
		HelperLib.RequestFrame(GhostCheck);
		TimerLib.AddTimer(0.1, GhostCheck, null, TIMER_REPEAT);
	}
	
	OnGameEvent_player_death = function (params)
	{
		local Player = "userid" in params ? GetPlayerFromUserID(params.userid) : null;
		if (!Player)
			return;
		if (IsPlayerABot(Player))
			return;
		
		local PlayerID = params.userid;
		
		if(NetProps.GetPropInt(Player, "m_iTeamNum") == L4D_TEAM_INFECTED)
		{
			local scope = this;
			TimerLib.AddTimer(0.0, function()
			{
				if(!Player.IsValid())
					return;
				if (!(Player.IsDead() || Player.IsDying()))
					return;
				
				NetProps.SetPropInt(Player, "m_iTeamNum", L4D_TEAM_SURVIVOR);
				
				//Zero Delay Observer Mode [VScript]
				//https://steamcommunity.com/sharedfiles/filedetails/?id=3619807400
				if(scope.HasZeroDelayObeserverMode)
				{
					TimerLib.AddTimer(0.1, function()
					{
						if (NetProps.GetPropInt(Player, "pl.deadflag") == 0)
							return false;
						
						local death_time = NetProps.GetPropFloat(Player, "localdata.m_flDeathTime");
						NetProps.SetPropFloat(Player, "localdata.m_flDeathTime", 0);
						
						// restore death time
						DoEntFire("!self", "RunScriptCode", @"NetProps.SetPropFloat(self, ""localdata.m_flDeathTime"", " + death_time + @");", 0.0033, null, Player);
						
						return false;
					});
				}
				
				if(scope.Settings.Cooldown)
				{
					TimerLib.AddTimerByName("ITOD" + PlayerID.tostring(), scope.Settings.Cooldown, function(s)
					{
						if(PlayerID in s.RemainTimes)
						{
							if(s.RemainTimes[PlayerID] > 0)
							{
								s.WaitSwitch.insert(0, PlayerID);
							}
						}
						return false;
					}, scope, TIMER_NO_REPLACE);
				}
				else
				{
					scope.WaitSwitch.insert(0, PlayerID);
				}
				
				if(PlayerID in scope.ModelPostion)
				{
					local DeathModel = EntIndexToHScript(scope.ModelPostion[PlayerID].DeathModel);
					if(DeathModel && DeathModel.GetClassname() == "survivor_death_model")
					{
						DeathModel.SetOrigin(scope.ModelPostion[PlayerID].Position);
					}
					
					delete scope.ModelPostion[PlayerID];
				}
			});
		}
		else
		{
			if(this.Settings.FFOnly)
			{
				local Attacker = "attacker" in params ? GetPlayerFromUserID(params.attacker) : null;
				if(Attacker)
				{
					if(!Attacker.IsSurvivor())
					{
						return;
					}
				}
				else
				{
					return;
				}
			}
			
			this.RemainTimes[PlayerID] <- this.Settings.SwitchTimes;
			
			if(this.Settings.Cooldown)
			{
				TimerLib.AddTimerByName("ITOD" + PlayerID.tostring(), this.Settings.Cooldown, function(s)
				{
					if(PlayerID in s.RemainTimes)
					{
						if(s.RemainTimes[PlayerID] > 0)
						{
							s.WaitSwitch.insert(0, PlayerID);
						}
					}
					return false;
				}, this, TIMER_NO_REPLACE);
			}
			else
			{
				this.WaitSwitch.insert(0, PlayerID);
			}
		}
	}.bindenv(::InfectedTeamOnDeath)
	
	OnGameEvent_round_end = function (params)
	{
		local scope = ::InfectedTeamOnDeath;
		scope.IsRoundEnd = true;
		
		local PlayerID;
		foreach(player in HelperLib.GetHumans())
		{
			PlayerID = player.GetPlayerUserId();
			TimerLib.KillTimer("ITOD" + PlayerID.tostring());
			
			if (NetProps.GetPropInt(player, "m_iTeamNum") == L4D_TEAM_INFECTED)
			{
				if(PlayerID in scope.ModelPostion)
					player.SetOrigin(scope.ModelPostion[PlayerID].Position);
				
				HelperLib.KillPlayer(player);
				HelperLib.KillPlayer(player);
					
				NetProps.SetPropInt(player, "m_iTeamNum", L4D_TEAM_SURVIVOR);
			}
		}
		
		delete ::InfectedTeamOnDeathEvents;
	}
	
	OnGameEvent_mission_lost = function (params)
	{
		this.OnGameEvent_round_end(params);
	}
	OnGameEvent_finale_vehicle_leaving = function (params)
	{
		this.OnGameEvent_round_end(params);
	}
	
	OnGameEvent_map_transition = function (params)
	{
		local scope = ::InfectedTeamOnDeath;
		scope.IsRoundEnd = true;
		
		local weapon, character;
		foreach(player in HelperLib.GetHumans())
		{
			local PlayerID = player.GetPlayerUserId();
			TimerLib.KillTimer("ITOD" + PlayerID.tostring());
			
			if (NetProps.GetPropInt(player, "m_iTeamNum") == L4D_TEAM_INFECTED)
			{
				if(PlayerID in scope.ModelPostion)
				{
					player.SetOrigin(scope.ModelPostion[PlayerID].Position);
				}
				
				weapon = player.GetActiveWeapon();
				
				if(weapon)
					weapon.Kill();
				
				NetProps.SetPropInt(player, "m_iTeamNum", L4D_TEAM_SURVIVOR);
				
				character = GetCharacterDisplayName(player);
				if(character)
				{
					switch(character.tolower())
					{
						case "nick":
						{
							player.SetModel("models/survivors/survivor_gambler.mdl");
							break;
						}
						case "ellis":
						{
							player.SetModel("models/survivors/survivor_mechanic.mdl");
							break;
						}
						case "coach":
						{
							player.SetModel("models/survivors/survivor_coach.mdl");
							break;
						}
						case "rochelle":
						{
							player.SetModel("models/survivors/survivor_producer.mdl");
							break;
						}
						case "francis":
						{
							player.SetModel("models/survivors/survivor_biker.mdl");
							break;
						}
						case "bill":
						{
							player.SetModel("models/survivors/survivor_namvet.mdl");
							break;
						}
						case "zoey":
						{
							player.SetModel("models/survivors/survivor_teenangst.mdl");
							break;
						}
						case "louis":
						{
							player.SetModel("models/survivors/survivor_manager.mdl");
							break;
						}
					}
				}
				
				HelperLib.KillPlayer(player);
				HelperLib.KillPlayer(player);
			}
		}
		
		delete ::InfectedTeamOnDeathEvents;
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(!params.disconnect || params.isbot)
			return;
			
		local PlayerID = params.userid;
		local Player = GetPlayerFromUserID(PlayerID);
		if (!Player)
			return;
		
		TimerLib.KillTimer("ITOD" + PlayerID.tostring());
		
		if(NetProps.GetPropInt(Player, "m_iTeamNum") == L4D_TEAM_INFECTED)
		{
			if(PlayerID in this.ModelPostion)
			{
				local DeathModel = EntIndexToHScript(this.ModelPostion[PlayerID].DeathModel);
				if(DeathModel)
				{
					if (DeathModel.GetClassname() == "survivor_death_model")
						DeathModel.SetOrigin(this.ModelPostion[PlayerID].Position);
				}
				
				Player.SetOrigin(this.ModelPostion[PlayerID].Position);
				
				delete this.ModelPostion[PlayerID];
			}
			
			NetProps.SetPropInt(Player, "m_iTeamNum", L4D_TEAM_SURVIVOR);
		}
	}.bindenv(::InfectedTeamOnDeath)
}

__CollectEventCallbacks(::InfectedTeamOnDeathEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnSpawn.Specials_Tank.InfectedTeamOnDeath <- function(Player, PlayerID)
{
	if (Director.IsFinale())
	{
		if (!(this.Settings.EnableTime & 2))
		{
			return;
		}
	}
	else if (!(this.Settings.EnableTime & 1))
	{
		return;
	}
	
	if(this.IsInCooldownGlobal || this.IsRoundEnd || !this.WaitSwitch.len())
		return;
	
	if (!IsPlayerABot(Player) || NetProps.GetPropInt(Player, "m_iTeamNum") != L4D_TEAM_INFECTED)
		return;
		
	local ZClass = Player.GetZombieType();
	
	if(ZClass == 8)
	{
		if(Player.IsImmobilized())
			return;
		if(!this.Settings.HumanTank)
			return;
	}
	
	local PlayerID = this.WaitSwitch.pop();
	
	if(this.RemainTimes[PlayerID] <= 0)
		return;
	
	local Survivor = GetPlayerFromUserID(PlayerID);
	
	if(this.ReplaceTankCheck(Survivor))
		return;
		
	if(Survivor)
	{
		if(!IsPlayerABot(Survivor) && Survivor.IsSurvivor() && (Survivor.IsDead() || Survivor.IsDying()))
		{
			this.IsInCooldownGlobal = true;
			TimerLib.AddTimer(0.5, function(scope)
			{
				scope.IsInCooldownGlobal = false;
			}, this);
			
			local DeathModel = HelperLib.GetSurvivorDeathModel(Survivor);
			NetProps.SetPropInt(Survivor, "m_iTeamNum", L4D_TEAM_INFECTED);
			
			local spawn_pos = null;
			
			if(this.Settings.TeleportOnSpawn)
			{
				if(!Director.IsAnySurvivorInStartArea())
				{
					if(this.AreaOfStartCheckpoint != null)
					{
						if(!this.AreaOfStartCheckpoint.IsCompletelyVisibleToTeam(2))
							spawn_pos = this.LocationOfStartCheckpoint;
					}
					
				}
			}
			if(!spawn_pos)
				spawn_pos = Player.GetOrigin();
				
			if(HelperLib.SpawnZombie(ZClass, spawn_pos, Player.GetAngles()))
			{
				this.RemainTimes[PlayerID]--;
				
				if(DeathModel)
				{
					this.ModelPostion[PlayerID] <- 
					{
						DeathModel = DeathModel.GetEntityIndex()
						Position = DeathModel.GetOrigin()
					}
					
					DeathModel.SetOrigin(Vector(0,0,0));
				}
				
				//FireGameEvent("player_first_spawn", {userid = Survivor.GetPlayerUserId(), map_name = Director.GetMapName(), isbot = false});
				Player.Kill();
			}
			else
			{
				this.WaitSwitch.insert(0, PlayerID);
				NetProps.SetPropInt(Survivor, "m_iTeamNum", L4D_TEAM_SURVIVOR);
			}
		}
	}
}.bindenv(::InfectedTeamOnDeath)

::EventLib.OnGiveDamage.Specials_Tank.InfectedTeamOnDeath <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (IsPlayerABot(Attacker))
		return;
		
	damagetable.DamageDone *= this.DamageMul;
}.bindenv(::InfectedTeamOnDeath.Settings)

::EventLib.OnConnected.Player.InfectedTeamOnDeath <- function(Player, PlayerID)
{
	if(IsPlayerABot(Player))
		return;
	
	this.RemainTimes[PlayerID] <- this.Settings.SwitchTimes;
	
	foreach(player in HelperLib.GetHumans())
	{
		if (player.IsDead() || player.IsDying())
		{
			local ID = player.GetPlayerUserId();
			
			if(this.Settings.Cooldown)
			{
				TimerLib.AddTimerByName("ITOD" + PlayerID.tostring(), this.Settings.Cooldown, function(s)
				{
					if(ID in s.RemainTimes)
					{
						if(s.RemainTimes[ID] > 0)
						{
							s.WaitSwitch.insert(0, ID);
						}
					}
					return false;
				}, this, TIMER_NO_REPLACE);
			}
			else
			{
				this.WaitSwitch.insert(0, PlayerID);
			}
		}
	}
}.bindenv(::InfectedTeamOnDeath)

::EventLib.OnChatTriggers.Player.InfectedTeamOnDeath <- function(Player, PlayerID, args, length, text)
{
	local trigger = args[0].tolower();
	
	if (trigger == "killme")
	{
		if (NetProps.GetPropInt(Player, "m_iTeamNum") == L4D_TEAM_INFECTED)
		{
			HelperLib.KillPlayer(Player);
			HelperLib.KillPlayer(player);
			
			if(Player.IsDead() || Player.IsDying())
			{
				this.RemainTimes[PlayerID]++;
			}
		}
	}
	else if(trigger == this.Settings.SwitchTrigger)	
	{
		if (Director.IsFinale())
		{
			if (!(this.Settings.EnableTime & 2))
			{
				return;
			}
		}
		else if (!(this.Settings.EnableTime & 1))
		{
			return;
		}
			
		if(IsPlayerABot(Player) || !Player.IsSurvivor() || !(Player.IsDead() || Player.IsDying()))
			return;
		
		if(this.IsInCooldownGlobal || this.IsRoundEnd)
		{
			PrintLib.TPrintToChat(Player, this.Phrases.InCoolDown);
			return;
		}
		
		//In case not assigned somehow.
		if(!(PlayerID in this.RemainTimes))
		{
			this.RemainTimes[PlayerID] <- this.Settings.SwitchTimes;
		}
		
		if(this.RemainTimes[PlayerID] <= 0)
		{
			PrintLib.TPrintToChat(Player, this.Phrases.NoRemainingCount);
			return;
		}
		
		local idx = this.WaitSwitch.find(PlayerID);
		if(idx == null)
		{
			PrintLib.TPrintToChat(Player, this.Phrases.InCoolDown);
			return;
		}
		
		this.WaitSwitch.remove(idx);
		
		while((idx = this.WaitSwitch.find(PlayerID)) != null)
			this.WaitSwitch.remove(idx);
		
		local ZType;
		if(this.Settings.AllowChoose && length >= 2)
		{
			switch(args[1].tolower())
			{
				case "s":
				{
					ZType = RandomInt(0, 1) ? 1 : 4;
					break;
				}
				case "smoker": case "sm": case "1":
				{
					ZType = 1;
					break;
				}
				case "boomer": case "b": case "bo": case "2":
				{
					ZType = 2;
					break;
				}
				case "hunter": case "h": case "hu": case "3":
				{
					ZType = 3;
					break;
				}
				case "spitter": case "sp": case "4":
				{
					ZType = 4;
					break;
				}
				case "jockey": case "j": case "jo": case "5":
				{
					ZType = 5;
					break;
				}
				case "charger": case "c": case "ch": case "6":
				{
					ZType = 6;
					break;
				}
				case "tank": case "t": case "ta": case "8":
				{
					ZType = 8;
					break;
				}
				default:
				{
					ZType = RandomInt(1,6);
					break;
				}
			}
		}
		else
		{
			ZType = RandomInt(1,6);
		}
			
		this.SwitchPlayer(Player, PlayerID, ZType);
	}
}.bindenv(::InfectedTeamOnDeath)