/*
	Custom Deaths Door by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("CacheLib/IsFirstRound");
IncludeScript("EventLib/OnChatTriggers");
IncludeScript("EventLib/OnJoined");

if (!("CustomDeathsDoorCache" in getroottable()))
{
	::CustomDeathsDoorCache <- {Health = {}}
	RestoreTable("CDD_HealthTable", CustomDeathsDoorCache.Health);
	
	if(CustomDeathsDoorCache.Health == null)
		CustomDeathsDoorCache.Health = {}
}

::CustomDeathsDoor <-
{
	IsHeartbeatOn = {}
	
	Phrases = 
	{
		AdminsOnly = //Copy from SourceMod
		{
			english = "Only Admins have access to this command."
			tchinese = "你無權使用該指令"
			schinese = "你无权使用该指令"
			koreana = "당신은 이 명령을 사용할 권한이 없습니다"
			japanese = "このコマンドにアクセスする権限がありません"
			russian = "У вас нет доступа к этой команде"
			vietnamese = "Bạn không có quyền sử dụng lệnh này"
		}
		Modify =
		{
			english = "{orange}Death's Door{default}: Modified \"%s\" to \"%s\"."
			tchinese = "{orange}Death's Door{default}: \"%s\" 已變更為 \"%s\""
			schinese = "{orange}Death's Door{default}: \"%s\" 已变更为 \"%s\""
		}
		NotFound =
		{
			english = "{orange}Death's Door{default}: Failed! Unable to find \"%s\" in settings."
			tchinese = "{orange}Death's Door{default}: 失敗! 在設定中找不到 \"%s\""
			schinese = "{orange}Death's Door{default}: 失败! 在设定中找不到 \"%s\""
		}
		LookUp =
		{
			english = "{orange}Death's Door{default}: Current setting value of \"%s\" is \"%s\"."
			tchinese = "{orange}Death's Door{default}: 目前 \"%s\" 的值為 \"%s\""
			schinese = "{orange}Death's Door{default}: 目前 \"%s\" 的值为 \"%s\""
		}
		List = 
		{
			english = "{orange}List of Death's Door settings{default}:"
			tchinese = "{orange}Death's Door 設定列表{default}:"
			schinese = "{orange}Death's Door 设定列表{default}:"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/CustomDeathsDoor");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/CustomDeathsDoor", Phrases);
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
		
		foreach(name, lan in Phrases)
		{
			foreach(lang, phrase in lan)
			{
				phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
				phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
				phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
				phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
				Phrases[name][lang] = phrase;
			}
		}
		
		delete LoadPhrases;
	}
	
	AdminList = {}
	
	LoadAdmins = function ()
	{
		local table = HelperLib.LoadList("CustomDeathsDoor/admins.txt");
		
		if (table == null)
		{
			table = {};
			if(IsDedicatedServer())
			{
				StringToFile("CustomDeathsDoor/admins.txt", "\n");
			}
			else
			{
				EventLib.OnJoined.Player.CustomDeathsDoor <- function (Player, PlayerID, IP, xuid)
				{
					if(IsPlayerABot(Player))
						return;
					
					foreach(player in HelperLib.GetHumans())
					{
						if(player == GetListenServerHost() || Director.IsSinglePlayerGame())
						{
							StringToFile("CustomDeathsDoor/admins.txt", player.GetNetworkIDString() + " //" + player.GetPlayerName());
							CustomDeathsDoor.LoadAdmins();
							delete EventLib.OnJoined.Player.CustomDeathsDoor;
							break;
						}
					}
				}
				
				return;
			}
		}
		
		CustomDeathsDoor.AdminList <- table;
		
		delete LoadAdmins;
	}
	
	Settings =
	{
		Enable = true
		MaxHeal = 100
		HealthTrans = 100
		TempTrans = 0
		HealthDefib = 50
		TempDefib = 0
		BlackWhite = false
		Heartbeat = false
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("CustomDeathsDoor/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Enable = true"
				"MaxHeal = 100"
				"HealthTrans = 100"
				"TempTrans = 0"
				"HealthDefib = 50"
				"TempDefib = 0"
				"BlackWhite = false"
				"Heartbeat = false"
			]
			
			HelperLib.SaveTable("CustomDeathsDoor/Settings", {}, Array);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					switch(value)
					{
						case true: case false:
						{
							Settings[name] = value;
							break;
						}
						default:
						{
							Settings[name] = value.tointeger();
							if (Settings[name] < 0)
								Settings[name] = 0;
							break;
						}
					}
				}
			}
		}
		
		delete LoadSettings;
	}
	
	CheckHealth = function (player)
	{
		if (!player.IsValid())
			return false;
		if (IsPlayerABot(player))
			return false;
			
		if (CustomDeathsDoor.Settings.Heartbeat)
		{
			local index = player.GetEntityIndex();
			if (!(index in CustomDeathsDoor.IsHeartbeatOn))
				CustomDeathsDoor.IsHeartbeatOn[index] <- false;
			
			if (player.IsDead() || player.IsDying())
			{
				if (CustomDeathsDoor.IsHeartbeatOn[index])
				{
					StopSoundOn("Player.Heartbeat", player);
					CustomDeathsDoor.IsHeartbeatOn[index] = false;
				}
				return false;
			}
				
			local health = player.GetHealth();
			
			if (CustomDeathsDoor.IsHeartbeatOn[index])
			{
				if (health >= (player.GetMaxHealth() >> 2))
				{
					StopSoundOn("Player.Heartbeat", player);
					CustomDeathsDoor.IsHeartbeatOn[index] = false;
				}
			}
			else 
			{
				if (health < (player.GetMaxHealth() >> 2))
				{
					EmitSoundOnClient("Player.Heartbeat", player);
					CustomDeathsDoor.IsHeartbeatOn[index] = true;
				}
			}
		}
		
		if (CustomDeathsDoor.Settings.BlackWhite)
		{
			if (player.IsDead() || player.IsDying())
				return false;
				
			local health = player.GetHealth();
			
			if (health == 1)
			{
				NetProps.SetPropInt(player, "m_bIsOnThirdStrike", 1);
				NetProps.SetPropInt(player, "m_isGoingToDie", 1);
			}
		}
		
		return false;
	}
	
	Command = 
	{
		List = function (player)
		{
			PrintLib.TPrintToChatEx(0.1, player, CustomDeathsDoor.Phrases.List);
			
			foreach (n, val in CustomDeathsDoor.Settings)
				PrintLib.PrintToChatEx(0.2, player, format("\"%s\" = \"%s\"", n, val.tostring()));
		}
		
		LookUp = function (player, name)
		{
			if (name.len() >= 4)
			{
				foreach (n, val in CustomDeathsDoor.Settings)
				{
					if (name.tolower().slice(0, 4) == n.tolower().slice(0, 4))
					{
						PrintLib.TPrintToChatEx(0.1, player, CustomDeathsDoor.Phrases.LookUp, n, val.tostring());
						return;
					}
				}
			}
			
			PrintLib.TPrintToChatEx(0.1, player, CustomDeathsDoor.Phrases.NotFound, name);
		}
		
		Modify = function (player, name, value)
		{
			if (name.len() >= 4)
			{
				foreach (n, val in CustomDeathsDoor.Settings)
				{
					if (name.tolower().slice(0, 4) == n.tolower().slice(0, 4))
					{
						local temp = value;
						
						if (temp == "true")
							temp = true;
						else if (temp == "false")
							temp = false;
						else
							temp = temp.tointeger();
							
						CustomDeathsDoor.Settings[n] = temp;
						
						local FileText = FileToString("CustomDeathsDoor/Settings.tbl");
						local NewText = FileText.slice(0, FileText.find(n)) + n + " = " + value + FileText.slice(FileText.find("\n", FileText.find(n)), FileText.len());
						StringToFile("CustomDeathsDoor/Settings.tbl", NewText);
						
						if (CustomDeathsDoor.Settings.Enable)
						{
							if ("CloneEvents" in CustomDeathsDoor)
							{
								::CustomDeathsDoorEvents <- ::CustomDeathsDoor.CloneEvents;
								delete ::CustomDeathsDoor.CloneEvents;
								Convars.SetValue("survivor_max_incapacitated_count", 0);
								__CollectEventCallbacks(::CustomDeathsDoorEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
							}
						}
						else
						{
							if (!("CloneEvents" in CustomDeathsDoor))
							{
								::CustomDeathsDoor.CloneEvents <- clone(::CustomDeathsDoorEvents);
								delete ::CustomDeathsDoorEvents;
								Convars.SetValue("survivor_max_incapacitated_count", 2);
							}
						}
						
						PrintLib.TPrintToChatEx(0.1, player, CustomDeathsDoor.Phrases.Modify, n, value);
						return;
					}
				}
			}
			PrintLib.TPrintToChatEx(0.1, player, CustomDeathsDoor.Phrases.NotFound, name);
		}
	}
}

::CustomDeathsDoorGeneralEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		CustomDeathsDoor.LoadSettings();
		CustomDeathsDoor.LoadPhrases();
		CustomDeathsDoor.LoadAdmins();
		
		if (CustomDeathsDoor.Settings.Enable)
		{
			Convars.SetValue("survivor_max_incapacitated_count", 0);
			
			if (!CacheLib.IsFirstRound)
			{
				if (CustomDeathsDoorCache.Health.len())
				{
					local SetHealthDelay = function (player)
					{
						if(player.IsValid())
							return false;
						
						local CharName = GetCharacterDisplayName(player);
						if (!(CharName in CustomDeathsDoorCache.Health))
							return false;
							
						player.SetHealth(CustomDeathsDoorCache.Health[CharName].RHealth);
						player.SetHealthBuffer(CustomDeathsDoorCache.Health[CharName].THealth);
						NetProps.SetPropInt(player, "m_bIsOnThirdStrike", 0);
						NetProps.SetPropInt(player, "m_isGoingToDie", 0);
						CustomDeathsDoor.CheckHealth(player);
						
						return false;
					}
					
					foreach(Player in HelperLib.GetAliveSurvivors())
					{
						TimerLib.AddTimerByName("CDD_SetHealthDelay" + Player.GetEntityIndex().tostring(), 0.5, SetHealthDelay, Player);
						CustomDeathsDoor.IsHeartbeatOn[Player.GetEntityIndex()] <- false;
					}
				}
			}
			else if (!IsDedicatedServer())
			{
				EventLib.OnConnected.Player.CustomDeathsDoor <- function (Player, PlayerID)
				{
					if(Player == GetListenServerHost())
						return;
					if(IsPlayerABot(Player))
						return;
					if ("HostTransTime" in CustomDeathsDoor)
					{
						if (Time() - CustomDeathsDoor.HostTransTime >= 0.4)
						{
							delete EventLib.OnConnected.Player.CustomDeathsDoor;
							return;
						}
					}
					
					local SetHealthDelay = function (player)
					{
						if(player.IsValid())
							return false;
						
						local CharName = GetCharacterDisplayName(player);
						if (!(CharName in CustomDeathsDoorCache.Health))
							return false;
							
						player.SetHealth(CustomDeathsDoorCache.Health[CharName].RHealth);
						player.SetHealthBuffer(CustomDeathsDoorCache.Health[CharName].THealth);
						NetProps.SetPropInt(player, "m_bIsOnThirdStrike", 0);
						NetProps.SetPropInt(player, "m_isGoingToDie", 0);
						CustomDeathsDoor.CheckHealth(player);
						
						return false;
					}
					
					TimerLib.AddTimerByName("CDD_SetHealthDelay" + Player.GetEntityIndex().tostring(), 0.5, SetHealthDelay, Player);
					CustomDeathsDoor.IsHeartbeatOn[Player.GetEntityIndex()] <- false;
				}
			}
		}
		else
		{
			::CustomDeathsDoor.CloneEvents <- clone(::CustomDeathsDoorEvents);
			delete ::CustomDeathsDoorEvents;
			Convars.SetValue("survivor_max_incapacitated_count", 2);
		}
		
		CustomDeathsDoorGeneralEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

::CustomDeathsDoorEvents <-
{
	OnGameEvent_player_transitioned = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if (!Player)
			return;
		if(Player == GetListenServerHost())
			CustomDeathsDoor.HostTransTime <- Time();
		
		if (!Player.IsSurvivor())
			return;
		
		local PlayerIndex = Player.GetEntityIndex();
			
		local SetHealthDelay = function (player)
		{
			if (!CustomDeathsDoorCache.Health.len())
				return false;
				
			local CharName = GetCharacterDisplayName(player);
			if (!(CharName in CustomDeathsDoorCache.Health))
				return false;
				
			player.SetHealth(CustomDeathsDoorCache.Health[CharName].RHealth);
			player.SetHealthBuffer(CustomDeathsDoorCache.Health[CharName].THealth);
			NetProps.SetPropInt(player, "m_bIsOnThirdStrike", 0);
			NetProps.SetPropInt(player, "m_isGoingToDie", 0);
			CustomDeathsDoor.CheckHealth(player);
			
			return false;
		}
		
		TimerLib.AddTimerByName("CDD_SetHealthDelay" + PlayerIndex.tostring(), 0.5, SetHealthDelay, Player);
		CustomDeathsDoor.IsHeartbeatOn[PlayerIndex] <- false;
	}
	
	OnGameEvent_player_first_spawn = function (params)
	{
		local player = GetPlayerFromUserID(params.userid);
		if (!player)
			return;
		if (!player.IsSurvivor())
			return;
		
		CustomDeathsDoor.IsHeartbeatOn[player.GetEntityIndex()] <- false;
	}
	
	OnGameEvent_map_transition = function (params)
    {
		local HealthTable = {};
		RestoreTable("CDD_HealthTable", HealthTable);
		
		foreach (player in HelperLib.GetSurvivors())
		{
			local CharName = GetCharacterDisplayName(player);
			local oldhp = 0;
			local oldtemp = 0;
			local newhp;
			local newtemp;
			local maxhp = player.GetMaxHealth();
			
			if (player.IsDead() || player.IsDying())
			{
				if (CharName in HealthTable)
				{
					if ("EnterTime" in HealthTable[CharName])
					{
						local rate = Convars.GetFloat("pain_pills_decay_rate");
						if (rate > 0.0)
							HealthTable[CharName].THealth -= (Time() - HealthTable[CharName].EnterTime)*rate;
						if (HealthTable[CharName].THealth < 0.0)
							HealthTable[CharName].THealth = 0.0;
							
						oldhp = HealthTable[CharName].RHealth;
						oldtemp = HealthTable[CharName].THealth;
					}
				}
			}
			else
			{
				oldhp = player.GetHealth();
				oldtemp = player.GetHealthBuffer();
			}
			
			if (oldhp < CustomDeathsDoor.Settings.MaxHeal)
			{
				newhp = oldhp + CustomDeathsDoor.Settings.HealthTrans;
				if (newhp > CustomDeathsDoor.Settings.MaxHeal)
					newhp = CustomDeathsDoor.Settings.MaxHeal;
				if (newhp > maxhp)
					newhp = maxhp;
			}
			else
			{
				newhp = oldhp;
			}
			
			newtemp = player.GetHealthBuffer() + CustomDeathsDoor.Settings.TempTrans + 0.5;
			if ((newhp + newtemp) > maxhp + 0.5)
				newtemp = maxhp - newhp + 0.5;
				
			if (newhp < 1)
				newhp = 1;
			if (newtemp < 0)
				newtemp = 0;
				
			HealthTable[CharName] <- {};
			HealthTable[CharName].RHealth <- newhp;
			HealthTable[CharName].THealth <- newtemp;
		}
		
		SaveTable("CDD_HealthTable", HealthTable);
	}
	
	OnGameEvent_player_hurt_concise = function (params)
	{
		local player = GetPlayerFromUserID(params.userid);
		if (!player || !player.IsSurvivor() || player.IsHangingFromLedge())
			return;

		if (NetProps.GetPropInt(player, "m_bIsOnThirdStrike") == 0)
			CustomDeathsDoor.CheckHealth(player);
	}
	
	OnGameEvent_defibrillator_used = function (params)
	{
		local player = GetPlayerFromUserID(params.subject);
		if (!player)
			return;
			
		local maxhealth = player.GetMaxHealth();
		
		if (!CustomDeathsDoor.Settings.HealthDefib)
			CustomDeathsDoor.Settings.HealthDefib = 1;
		
		if (CustomDeathsDoor.Settings.HealthDefib < maxhealth)
			player.SetHealth(CustomDeathsDoor.Settings.HealthDefib);
		else
			player.SetHealth(CustomDeathsDoor.Settings.HealthDefib);
			
		if (CustomDeathsDoor.Settings.HealthDefib + CustomDeathsDoor.Settings.TempDefib < maxhealth + 0.5)
			player.SetHealthBuffer(CustomDeathsDoor.Settings.TempDefib + 0.5);
		else
			player.SetHealthBuffer(maxhealth - CustomDeathsDoor.Settings.HealthDefib + 0.5);
		
		CustomDeathsDoor.CheckHealth(player);
	}
	
	OnGameEvent_heal_success = function (params)
	{
		local player = GetPlayerFromUserID(params.subject);
		if (!player)
			return;

		CustomDeathsDoor.CheckHealth(player);
	}
	
	OnGameEvent_revive_success = function (params)
	{
		local player = GetPlayerFromUserID(params.subject);
		if (!params.ledge_hang || !player)
			return;

		if (NetProps.GetPropInt(player, "m_bIsOnThirdStrike") == 0)
			TimerLib.AddTimer(0.1, CustomDeathsDoor.CheckHealth, player);
	}
	
	OnGameEvent_player_death = function (params)
	{
		if (!("userid" in params))
			return;

		local player = GetPlayerFromUserID(params.userid);
		if (!player || !player.IsSurvivor())
			return;
		
		CustomDeathsDoor.CheckHealth(player);
	}
	OnGameEvent_player_entered_checkpoint = function (params)
	{
		if (!("userid" in params))
			return;

		local player = GetPlayerFromUserID(params.userid);
		if (!player || !player.IsSurvivor())
			return;
		
		if (GetCurrentFlowPercentForPlayer(player) > 50.0)
		{
			local HealthTable = {};
			RestoreTable("CDD_HealthTable", HealthTable);
			
			local CharName = GetCharacterDisplayName(player);
			
			HealthTable[CharName] <-
			{
				RHealth = player.GetHealth()
				THealth = player.GetHealthBuffer()
				EnterTime = Time()
			}
			
			SaveTable("CDD_HealthTable", HealthTable);
		}
	}
	OnGameEvent_player_bot_replace = function (params)
	{
		if (!CustomDeathsDoor.Settings.Heartbeat)
			return;
			
		local player = GetPlayerFromUserID(params.player);
		if (!player || !player.IsSurvivor()) // in case an infected player uses jointeam 1
			return;
			
		local index = player.GetEntityIndex();
		
		if(index in CustomDeathsDoor.IsHeartbeatOn)
		{
			if (CustomDeathsDoor.IsHeartbeatOn[index])
			{
				StopSoundOn("Player.Heartbeat", player);
				CustomDeathsDoor.IsHeartbeatOn[index] = false;
			}
		}
	}

	OnGameEvent_bot_player_replace = function (params)
	{
		if (!CustomDeathsDoor.Settings.Heartbeat)
			return;
			
		local player = GetPlayerFromUserID(params.player);
		if (!player)
			return;
		
		local index = player.GetEntityIndex();
		CustomDeathsDoor.IsHeartbeatOn[index] <- false;
		
		if (!player.IsDead()) // in case jointeam 2 or sb_takecontrol was used on a dead bot
		{
			if (player.GetHealth() < (player.GetMaxHealth() >> 2))
				CustomDeathsDoor.IsHeartbeatOn[index] = true; // unreliable if sb_takecontrol was used
			else
				StopSoundOn("Player.Heartbeat", player);
		}
	}

	OnGameEvent_player_complete_sacrifice = function (params)
	{
		local player = GetPlayerFromUserID(params.userid);
		if (!player)
			return;

		NetProps.SetPropInt(player, "m_takedamage", 0);
		NetProps.SetPropInt(player, "m_isIncapacitated", 1);
	}
	
	OnGameEvent_finale_vehicle_leaving = function (params)
	{
		SaveTable("CDD_HealthTable", {});
	}
}

__CollectEventCallbacks(::CustomDeathsDoorGeneralEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
__CollectEventCallbacks(::CustomDeathsDoorEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnChatTriggers::Player::CustomDeathsDoor (Player, PlayerID, args, length, text)
{
	if (args[0].tolower() == "dd")
	{
		if (!HelperLib.IsIDInList(Player, CustomDeathsDoor.AdminList))
		{
			PrintLib.TPrintToChatEx(0.1, Player, CustomDeathsDoor.Phrases.AdminsOnly);
			return;
		}
			
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "Usage: dd <setting's name> <new value>");
				break;
			}
			case 2:
			{
				if (args[1].tolower() == "list")
					CustomDeathsDoor.Command.List(Player);
				else
					CustomDeathsDoor.Command.LookUp(Player, args[1]);
				break;
			}
			default:
			{
				CustomDeathsDoor.Command.Modify(Player, args[1], args[2]);
				break;
			}
		}
	}
}