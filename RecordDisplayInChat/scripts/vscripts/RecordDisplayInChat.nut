/*
	Record Display in Chat by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnSpawn");
IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnTakeDamage_Post_Player");
IncludeScript("EventLib/OnDeath");
IncludeScript("EventLib/OnChatTriggers");

if (!("RecordDisplayInChatCache" in getroottable()))
{
	::RecordDisplayInChatCache <- 
	{
		Records =
		{
			kills = 
			{
				round = 
				{
					kill_si = {}
					headshot_si = {}
					damage_si = {}
					kill_ci = {}
					headshot_ci = {}
					damage_ff = {}
				}
				map = 
				{
					kill_si = {}
					headshot_si = {}
					damage_si = {}
					kill_ci = {}
					headshot_ci = {}
					damage_ff = {}
				}
				campaign = 
				{
					kill_si = {}
					headshot_si = {}
					damage_si = {}
					kill_ci = {}
					headshot_ci = {}
					damage_ff = {}
				}
			}
			playtime =
			{
				map = 0
				campaign = 0
			}
			retry = 
			{
				map = 0
				campaign = 0
			}
		}
	}
	
	local table = {};
	RestoreTable("RDIC_Records", table);
	
	if(table == null)
		table = {}
	
	if(table.len())
	{
		::RecordDisplayInChatCache.Records.kills.campaign <- table.kills;
		::RecordDisplayInChatCache.Records.playtime.campaign <- table.playtime;
		::RecordDisplayInChatCache.Records.retry.campaign <- table.retry;
	}
}

::RecordDisplayInChat <-
{
	Phrases = 
	{
		Record =
		{
			english = "SI: {olive}{RKILL_SI}{default}[{orange}hs{default}: {olive}{RHS_SI}{default}]({orange}dmg{default}: {olive}{RDMG_SI}{default}), CI: {olive}{RKILL_CI}{default}[{orange}hs{default}: {olive}{RHS_CI}{default}], FF: {olive}{RDMG_FF}{default} - {lightgreen}{NAME}"
			tchinese = "特: {olive}{RKILL_SI}{default}[{orange}頭{default}: {olive}{RHS_SI}{default}]({orange}傷{default}: {olive}{RDMG_SI}{default}), 普: {olive}{RKILL_CI}{default}[{orange}頭{default}: {olive}{RHS_CI}{default}], 友: {olive}{RDMG_FF}{default} - {lightgreen}{NAME}"
			schinese = "特: {olive}{RKILL_SI}{default}[{orange}头{default}: {olive}{RHS_SI}{default}]({orange}伤{default}: {olive}{RDMG_SI}{default}), 普: {olive}{RKILL_CI}{default}[{orange}头{default}: {olive}{RHS_CI}{default}], 黑: {olive}{RDMG_FF}{default} - {lightgreen}{NAME}"
		}
		PlayTime =
		{
			english = "{orange}Time{default} - Round: {olive}{RTIME}{default}, Map: {olive}{MTIME}{default}, Campaign: {olive}{CTIME}"
			tchinese = "{orange}時間{default} - 回合: {olive}{RTIME}{default}, 地圖: {olive}{MTIME}{default}, 戰役: {olive}{CTIME}"
			schinese = "{orange}时间{default} - 回合: {olive}{RTIME}{default}, 地图: {olive}{MTIME}{default}, 战役: {olive}{CTIME}"
		}
		Retry = 
		{
			english = "{orange}Retry{default} - Map: {olive}{MRETRY}{default}, Campaign: {olive}{CRETRY}"
			tchinese = "{orange}團滅{default} - 地圖: {olive}{MRETRY}{default}, 戰役: {olive}{CRETRY}"
			schinese = "{orange}团灭{default} - 地图: {olive}{MRETRY}{default}, 战役: {olive}{CRETRY}"
		}
		
		Add = 
		{
			english = "{orange}Record Display{default}: Added your ID to the {orange}%s{default}!"
			tchinese = "{orange}Record Display{default}: 已加入你的ID到{orange}%s{default}中!"
			schinese = "{orange}Record Display{default}: 已加入你的ID到{orange}%s{default}中!"
		}
		Remove =
		{
			english = "{orange}Record Display{default}: Removed your ID from the {orange}%s{default}!"
			tchinese = "{orange}Record Display{default}: 已從{orange}%s{default}中移除你的ID!"
			schinese = "{orange}Record Display{default}: 已從{orange}%s{default}中移除你的ID!"
		}
		Blacklist =
		{
			english = "blacklist"
			tchinese = "黑名單"
			schinese = "黑名单"
		}
		Whitelist =
		{
			english = "whitelist"
			tchinese = "白名單"
			schinese = "白名单"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/RecordDisplayInChat");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/RecordDisplayInChat", Phrases);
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
				if(name != "Blacklist" && name != "Whitelist")
					Phrases[name][lang] = "\x01" + phrase;
			}
		}
		
		delete LoadPhrases;
	}
	
	Settings = 
	{
		BlacklistMode = true
		DisplayCmd = "recs"
		DisplayAll = 0
		Sorting = []
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("RecordDisplayInChat/Settings", RecordDisplayInChat.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"BlacklistMode = true"
				"DisplayCmd = \"recs\""
				"DisplayAll = 0"
				"Sorting = "
				"["
				"	//\"RKILL_SI\""
				"	//\"RHS_SI\""
				"	//\"RDMG_SI\""
				"	//\"RKILL_CI\""
				"	//\"RHS_CI\""
				"	//\"RDMG_FF\""
				""
				"	//\"MKILL_SI\""
				"	//\"MHS_SI\""
				"	//\"MDMG_SI\""
				"	//\"MKILL_CI\""
				"	//\"MHS_CI\""
				"	//\"MDMG_FF\""
				""
				"	//\"CKILL_SI\""
				"	//\"CHS_SI\""
				"	//\"CDMG_SI\""
				"	//\"CKILL_CI\""
				"	//\"CHS_CI\""
				"	//\"CDMG_FF\""
				"]"
				
			]
			HelperLib.SaveTable("RecordDisplayInChat/Settings", {}, Array);
		}
		else 
		{
			foreach(setting, value in Table)
			{
				if (setting in RecordDisplayInChat.Settings)
				{
					RecordDisplayInChat.Settings[setting] = value;
				}
			}
		}
		
		RecordDisplayInChat.Settings.DisplayCmd = RecordDisplayInChat.Settings.DisplayCmd.tostring().tolower();
		
		if(typeof(RecordDisplayInChat.Settings.Sorting) != "array")
			RecordDisplayInChat.Settings.Sorting = [];
			
		RecordDisplayInChat.Settings.DisplayAll = RecordDisplayInChat.Settings.DisplayAll.tointeger();
		
		delete LoadSettings;
	}
	
	PlayerList = {}
	
	function LoadPlayerList()
	{
		local fileContents;
		
		if (RecordDisplayInChat.Settings.BlacklistMode)
			fileContents = FileToString("RecordDisplayInChat/Blacklist.txt");
		else
			fileContents = FileToString("RecordDisplayInChat/Whitelist.txt");
			
		if (fileContents == null)
		{
			StringToFile("RecordDisplayInChat/Blacklist.txt", "\n");
			StringToFile("RecordDisplayInChat/Whitelist.txt", "\n");
			return;
		}
		
		local ListPlayers = split(fileContents, "\r\n");
		
		foreach (Player in ListPlayers)
		{
			if (Player.find("//") != null)
			{
				Player = HelperLib.StringReplace(Player, "//" + ".*", "");
				Player = rstrip(Player);
			}
			if (Player.find("STEAM_0") != null)
				Player = HelperLib.StringReplace(Player, "STEAM_0", "STEAM_1");
			if (Player != "")
				RecordDisplayInChat.PlayerList[Player] <- true;
		}
	}
	
	StartTime = 0
	LastHealth = {}
	MaxHealth = {}
	TotalDamage = {}
	
	function FormatTime()
	{
		if("FormattedTime" in this)
			return;
		
		local RoundTime = Time() - this.StartTime;
		local TimeTable =
		{
			Round = RoundTime.tointeger()
			Map = this.Cache.Records.playtime.map.tointeger()
			Campaign = this.Cache.Records.playtime.campaign.tointeger()
		}
		
		this.FormattedTime <- 
		{
			Round = format("%d:%d:%d", TimeTable.Round/3600, TimeTable.Round/60%60, TimeTable.Round%60)
			Map = format("%d:%d:%d", TimeTable.Map/3600, TimeTable.Map/60%60, TimeTable.Map%60)
			Campaign = format("%d:%d:%d", TimeTable.Campaign/3600, TimeTable.Campaign/60%60, TimeTable.Campaign%60)
		}
	}
	
	function Display(player)
	{
		this.FormatTime();
		
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		
		local Text;
			
		if(UserLan in this.Phrases.Record)
			Text = this.Phrases.Record[UserLan];
		else
			Text = this.Phrases.Record.english;
			
		if (Text != "")
		{
			local survivors = [];
			local SurID;
			local tbl = this.Cache.Records.kills;
			
			foreach(survivor in ::HelperLib.GetSurvivors())
			{
				SurID = survivor.GetPlayerUserId();
				
				survivors.append({survivor = survivor, survivorid = SurID});
				
				if (!(SurID in tbl.round.kill_si))
					tbl.round.kill_si[SurID] <- 0;
				if (!(SurID in tbl.map.kill_si))
					tbl.map.kill_si[SurID] <- 0;
				if (!(SurID in tbl.campaign.kill_si))
					tbl.campaign.kill_si[SurID] <- 0;
				
				if (!(SurID in tbl.round.headshot_si))
					tbl.round.headshot_si[SurID] <- 0;
				if (!(SurID in tbl.map.headshot_si))
					tbl.map.headshot_si[SurID] <- 0;
				if (!(SurID in this.Cache.Records.kills.campaign.headshot_si))
					tbl.campaign.headshot_si[SurID] <- 0;
					
				if (!(SurID in tbl.round.damage_si))
					tbl.round.damage_si[SurID] <- 0;
				if (!(SurID in tbl.map.damage_si))
					tbl.map.damage_si[SurID] <- 0;
				if (!(SurID in tbl.campaign.damage_si))
					tbl.campaign.damage_si[SurID] <- 0;
					
				if (!(SurID in tbl.round.kill_ci))
					tbl.round.kill_ci[SurID] <- 0;
				if (!(SurID in tbl.map.kill_ci))
					tbl.map.kill_ci[SurID] <- 0;
				if (!(SurID in tbl.campaign.kill_ci))
					tbl.campaign.kill_ci[SurID] <- 0;
					
				if (!(SurID in tbl.round.headshot_ci))
					tbl.round.headshot_ci[SurID] <- 0;
				if (!(SurID in tbl.map.headshot_ci))
					tbl.map.headshot_ci[SurID] <- 0;
				if (!(SurID in tbl.campaign.headshot_ci))
					tbl.campaign.headshot_ci[SurID] <- 0;
				
				if (!(SurID in tbl.round.damage_ff))
					tbl.round.damage_ff[SurID] <- 0;
				if (!(SurID in tbl.map.damage_ff))
					tbl.map.damage_ff[SurID] <- 0;
				if (!(SurID in tbl.campaign.damage_ff))
					tbl.campaign.damage_ff[SurID] <- 0;
			}
			
			local length = this.Settings.Sorting.len();
			
			if(length)
			{
				local func = function(a, b)
				{
					local tbl = ::RecordDisplayInChatCache.Records.kills;
					local idx = 0;
					while(idx < length)
					{
						switch(::RecordDisplayInChat.Settings.Sorting[idx])
						{
							case "RKILL_SI":
							{
								if(tbl.round.kill_si[b.survivorid] != tbl.round.kill_si[a.survivorid])
									return tbl.round.kill_si[b.survivorid] - tbl.round.kill_si[a.survivorid];
								break;
							}
							case "RHS_SI":
							{
								if(tbl.round.headshot_si[b.survivorid] != tbl.round.headshot_si[a.survivorid])
									return tbl.round.headshot_si[b.survivorid] - tbl.round.headshot_si[a.survivorid];
								break;
							}
							case "RDMG_SI":
							{
								if(tbl.round.damage_si[b.survivorid] != tbl.round.damage_si[a.survivorid])
									return tbl.round.damage_si[b.survivorid] - tbl.round.damage_si[a.survivorid];
								break;
							}
							case "RKILL_CI":
							{
								if(tbl.round.kill_ci[b.survivorid] != tbl.round.kill_ci[a.survivorid])
									return tbl.round.kill_ci[b.survivorid] - tbl.round.kill_ci[a.survivorid];
								break;
							}
							case "RHS_CI":
							{
								if(tbl.round.headshot_ci[b.survivorid] != tbl.round.headshot_ci[a.survivorid])
									return tbl.round.headshot_ci[b.survivorid] - tbl.round.headshot_ci[a.survivorid];
								break;
							}
							case "RDMG_FF":
							{
								if(tbl.round.damage_ff[b.survivorid] != tbl.round.damage_ff[a.survivorid])
									return tbl.round.damage_ff[b.survivorid] - tbl.round.damage_ff[a.survivorid];
								break;
							}
							
							case "MKILL_SI":
							{
								if(tbl.map.kill_si[b.survivorid] != tbl.map.kill_si[a.survivorid])
									return tbl.map.kill_si[b.survivorid] - tbl.map.kill_si[a.survivorid];
								break;
							}
							case "MHS_SI":
							{
								if(tbl.map.headshot_si[b.survivorid] != tbl.map.headshot_si[a.survivorid])
									return tbl.map.headshot_si[b.survivorid] - tbl.map.headshot_si[a.survivorid];
								break;
							}
							case "MDMG_SI":
							{
								if(tbl.map.damage_si[b.survivorid] != tbl.map.damage_si[a.survivorid])
									return tbl.map.damage_si[b.survivorid] - tbl.map.damage_si[a.survivorid];
								break;
							}
							case "MKILL_CI":
							{
								if(tbl.map.kill_ci[b.survivorid] != tbl.map.kill_ci[a.survivorid])
									return tbl.map.kill_ci[b.survivorid] - tbl.map.kill_ci[a.survivorid];
								break;
							}
							case "MHS_CI":
							{
								if(tbl.map.headshot_ci[b.survivorid] != tbl.map.headshot_ci[a.survivorid])
									return tbl.map.headshot_ci[b.survivorid] - tbl.map.headshot_ci[a.survivorid];
								break;
							}
							case "MDMG_FF":
							{
								if(tbl.map.damage_ff[b.survivorid] != tbl.map.damage_ff[a.survivorid])
									return tbl.map.damage_ff[b.survivorid] - tbl.map.damage_ff[a.survivorid];
								break;
							}
							
							case "CKILL_SI":
							{
								if(tbl.campaign.kill_si[b.survivorid] != tbl.campaign.kill_si[a.survivorid])
									return tbl.campaign.kill_si[b.survivorid] - tbl.campaign.kill_si[a.survivorid];
								break;
							}
							case "CHS_SI":
							{
								if(tbl.campaign.headshot_si[b.survivorid] != tbl.campaign.headshot_si[a.survivorid])
									return tbl.campaign.headshot_si[b.survivorid] - tbl.campaign.headshot_si[a.survivorid];
								break;
							}
							case "CDMG_SI":
							{
								if(tbl.campaign.damage_si[b.survivorid] != tbl.campaign.damage_si[a.survivorid])
									return tbl.campaign.damage_si[b.survivorid] - tbl.campaign.damage_si[a.survivorid];
								break;
							}
							case "CKILL_CI":
							{
								if(tbl.campaign.kill_ci[b.survivorid] != tbl.campaign.kill_ci[a.survivorid])
									return tbl.campaign.kill_ci[b.survivorid] - tbl.campaign.kill_ci[a.survivorid];
								break;
							}
							case "CHS_CI":
							{
								if(tbl.campaign.headshot_ci[b.survivorid] != tbl.campaign.headshot_ci[a.survivorid])
									return tbl.campaign.headshot_ci[b.survivorid] - tbl.campaign.headshot_ci[a.survivorid];
								break;
							}
							case "CDMG_FF":
							{
								if(tbl.campaign.damage_ff[b.survivorid] != tbl.campaign.damage_ff[a.survivorid])
									return tbl.campaign.damage_ff[b.survivorid] - tbl.campaign.damage_ff[a.survivorid];
								break;
							}
						}
						idx++;
					}
					
					return 0;
				}
				
				survivors.sort(@(a, b) func(a,b));
			}
			
			local survivor;
			local SurID;
			local FormatedText;
			local StringReplace = ::HelperLib.StringReplace.bindenv(::HelperLib);
			local tbl = this.Cache.Records.kills;
			
			foreach(idx, val in survivors)
			{
				survivor = val.survivor;
				SurID = val.survivorid;
				FormatedText = Text;
					
				FormatedText = StringReplace(FormatedText, "{RKILL_SI}", tbl.round.kill_si[SurID].tostring());
				FormatedText = StringReplace(FormatedText, "{MKILL_SI}", tbl.map.kill_si[SurID].tostring());
				FormatedText = StringReplace(FormatedText, "{CKILL_SI}", tbl.campaign.kill_si[SurID].tostring());
				FormatedText = StringReplace(FormatedText, "{RHS_SI}", tbl.round.headshot_si[SurID].tostring());
				FormatedText = StringReplace(FormatedText, "{MHS_SI}", tbl.map.headshot_si[SurID].tostring());
				FormatedText = StringReplace(FormatedText, "{CHS_SI}", tbl.campaign.headshot_si[SurID].tostring());
				FormatedText = StringReplace(FormatedText, "{RDMG_SI}", tbl.round.damage_si[SurID].tostring());
				FormatedText = StringReplace(FormatedText, "{MDMG_SI}", tbl.map.damage_si[SurID].tostring());
				FormatedText = StringReplace(FormatedText, "{CDMG_SI}", tbl.campaign.damage_si[SurID].tostring());
				
				FormatedText = StringReplace(FormatedText, "{RKILL_CI}", tbl.round.kill_ci[SurID].tostring());
				FormatedText = StringReplace(FormatedText, "{MKILL_CI}", tbl.map.kill_ci[SurID].tostring());
				FormatedText = StringReplace(FormatedText, "{CKILL_CI}", tbl.campaign.kill_ci[SurID].tostring());
				FormatedText = StringReplace(FormatedText, "{RHS_CI}", tbl.round.headshot_ci[SurID].tostring());
				FormatedText = StringReplace(FormatedText, "{MHS_CI}", tbl.map.headshot_ci[SurID].tostring());
				FormatedText = StringReplace(FormatedText, "{CHS_CI}", tbl.campaign.headshot_ci[SurID].tostring());
				
				FormatedText = StringReplace(FormatedText, "{RDMG_FF}", tbl.round.damage_ff[SurID].tostring());
				FormatedText = StringReplace(FormatedText, "{MDMG_FF}", tbl.map.damage_ff[SurID].tostring());
				FormatedText = StringReplace(FormatedText, "{CDMG_FF}", tbl.campaign.damage_ff[SurID].tostring());
				
				FormatedText = StringReplace(FormatedText, "{NAME}", survivor.GetPlayerName());
				FormatedText = StringReplace(FormatedText, "{CHAR_NAME}", GetCharacterDisplayName(survivor));
				
				ClientPrint(player, HUD_PRINTTALK, "\x01" + FormatedText);
			}
		}
		
		if(UserLan in this.Phrases.PlayTime)
			Text = this.Phrases.PlayTime[UserLan];
		else
			Text = this.Phrases.PlayTime.english;
			
		if(Text != "")
		{
			local FormatedText = Text;
			local StringReplace = ::HelperLib.StringReplace.bindenv(::HelperLib);
			
			FormatedText = StringReplace(FormatedText, "{RTIME}", this.FormattedTime.Round.tostring());
			FormatedText = StringReplace(FormatedText, "{MTIME}", this.FormattedTime.Map.tostring());
			FormatedText = StringReplace(FormatedText, "{CTIME}", this.FormattedTime.Campaign.tostring());
			
			ClientPrint(player, HUD_PRINTTALK, "\x01" + FormatedText);
		}
		
		if(UserLan in this.Phrases.Retry)
			Text = this.Phrases.Retry[UserLan];
		else
			Text = this.Phrases.Retry.english;
			
		if(Text != "")
		{
			local FormatedText = Text;
			local StringReplace = ::HelperLib.StringReplace.bindenv(::HelperLib);
			
			FormatedText = StringReplace(FormatedText, "{MRETRY}", this.Cache.Records.retry.map.tostring());
			FormatedText = StringReplace(FormatedText, "{CRETRY}", this.Cache.Records.retry.campaign.tostring());
			
			ClientPrint(player, HUD_PRINTTALK, "\x01" + FormatedText);
		}
	}
	
	Cache = ::RecordDisplayInChatCache
}

::RecordDisplayInChatEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		RecordDisplayInChat.LoadSettings();
		RecordDisplayInChat.LoadPlayerList();
		RecordDisplayInChat.LoadPhrases();
		
		RecordDisplayInChat.StartTime = Time();
		RecordDisplayInChatCache.Records.kills.round = 
		{
			kill_si = {}
			headshot_si = {}
			damage_si = {}
			kill_ci = {}
			headshot_ci = {}
			damage_ff = {}
		}
		
		if(IsDedicatedServer())
		{
			RecordDisplayInChatEvents.OnGameEvent_player_team = function (params) {}
		}
		
		RecordDisplayInChatEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_player_transitioned = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		
		if(Player)
		{
			if(this.Cache.Records.len())
			{
				local table = clone(this.Cache.Records.kills.campaign);
				local CharName;
				
				foreach(rec, tbl in table)
				{
					foreach(name, val in tbl)
					{
						if(typeof (name) != "string")
							continue;
							
						CharName = GetCharacterDisplayName(Player);
						if(CharName)
						{
							if(CharName.tolower() == name.tolower())
							{
								this.Cache.Records.kills.campaign[rec][params.userid] <- val;
								delete this.Cache.Records.kills.campaign[rec][name];
								break;
							}
						}
					}
				}
			}
		}
		
		::TimerLib.AddTimerByName("RDIC_UpdateRecords", 0.5, function()
		{
			if(this.Cache.Records.len())
			{
				local table = clone(this.Cache.Records.kills.campaign);
				local CharName;
				
				foreach(rec, tbl in table)
				{
					foreach(name, val in tbl)
					{
						if(typeof (name) != "string")
							continue;
						
						foreach(player in ::HelperLib.GetSurvivors())
						{
							CharName = GetCharacterDisplayName(player);
							
							if(CharName)
							{
								if(CharName.tolower() == name.tolower())
								{
									this.Cache.Records.kills.campaign[rec][player.GetPlayerUserId()] <- val;
									delete this.Cache.Records.kills.campaign[rec][name];
									break;
								}
							}
						}
					}
				}
			}
		}.bindenv(this));
	}.bindenv(::RecordDisplayInChat)
	
	OnGameEvent_player_bot_replace = function (params)
	{
		local player = params.player;
		local bot = params.bot;
		
		foreach(r, t in this.Records.kills)
		{
			foreach(rec, tbl in t)
			{
				if(player in tbl)
				{
					this.Records.kills[r][rec][bot] <- this.Records.kills[r][rec][player];
					delete this.Records.kills[r][rec][player];
				}
			}
		}
	}.bindenv(::RecordDisplayInChat.Cache)
	OnGameEvent_bot_player_replace = function (params)
	{
		local player = params.player;
		local bot = params.bot;
		
		foreach(r, t in this.Records.kills)
		{
			foreach(rec, tbl in t)
			{
				if(bot in tbl)
				{
					this.Records.kills[r][rec][player] <- this.Records.kills[r][rec][bot];
					delete this.Records.kills[r][rec][bot];
				}
			}
		}
	}.bindenv(::RecordDisplayInChat.Cache)
	
	OnGameEvent_map_transition = function (params)
	{
		::RecordDisplayInChat.RoundWon <- 1;
		this.OnGameEvent_mission_lost({});
	}
	
	OnGameEvent_finale_vehicle_leaving = function (params)
	{
		::RecordDisplayInChat.RoundWon <- 2;
		this.OnGameEvent_mission_lost({});
	}
	
	OnGameEvent_round_end = function (params)
	{
		this.OnGameEvent_mission_lost({});
	}
	
	OnGameEvent_mission_lost = function (params)
	{
		local GameTime = Time();
		
		::TimerLib.AddTimerByName("RDIC_DisplayRecords", 0.1, function()
		{
			::RecordDisplayInChatEvents.OnGameEvent_mission_lost = function(params) {};
			
			this.Cache.Records.playtime.map += GameTime - this.StartTime;
			this.Cache.Records.playtime.campaign += GameTime - this.StartTime;
			
			if("RoundWon" in this)
			{
				foreach(human in ::HelperLib.GetHumans())
				{
					if (this.Settings.BlacklistMode)
					{
						if (!::HelperLib.IsIDInList(human, this.PlayerList))
							this.Display(human);
					}
					else
					{
						if (::HelperLib.IsIDInList(human, this.PlayerList))
							this.Display(human);
					}
				}
				
				if(this.RoundWon == 1)
				{
					local table = 
					{
						kills = 
						{
							kill_si = {}
							headshot_si = {}
							damage_si = {}
							kill_ci = {}
							headshot_ci = {}
							damage_ff = {}
						}
						playtime = this.Cache.Records.playtime.campaign
						retry = this.Cache.Records.retry.campaign
					}
					
					foreach(rec, tbl in this.Cache.Records.kills.campaign)
					{
						foreach(id, a in tbl)
						{
							if(typeof(id) == "integer")//In case names not be converted to userid somehow.
							{
								local player = GetPlayerFromUserID(id);
								if(player)
								{
									local CharName = GetCharacterDisplayName(player);
									
									if(CharName)
									{
										table.kills[rec][CharName] <- a;
									}
								}
							}
						}
					}
					
					SaveTable("RDIC_Records", table);
				}
				else if(this.RoundWon == 2)
				{
					local temp = {};
					RestoreTable("RDIC_Records", temp);
				}
			}
			else
			{
				this.Cache.Records.retry.map++;
				this.Cache.Records.retry.campaign++;
				
				foreach(human in ::HelperLib.GetHumans())
				{
					if (this.Settings.BlacklistMode)
					{
						if (!::HelperLib.IsIDInList(human, this.PlayerList))
							this.Display(human);
					}
					else
					{
						if (::HelperLib.IsIDInList(human, this.PlayerList))
							this.Display(human);
					}
				}
			}
		}.bindenv(this), null, TIMER_NO_REPLACE);
	}.bindenv(::RecordDisplayInChat)
	
	OnGameEvent_player_team = function (params)
	{
		if(params.disconnect)
		{
			local Player = GetPlayerFromUserID(params.userid);
			if(Player == GetListenServerHost())
			{
				local temp = {};
				RestoreTable("RDIC_Records", temp);
			}
		}
	}
}

__CollectEventCallbacks(::RecordDisplayInChatEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnSpawn.Specials.RecordDisplayInChat <- function(Player, PlayerID)
{
	this.LastHealth[PlayerID] <- 0;
	delete this.LastHealth[PlayerID];
	this.MaxHealth[PlayerID] <- 0;
	delete this.MaxHealth[PlayerID];
	this.TotalDamage[PlayerID] <- 0;
	delete this.TotalDamage[PlayerID];
}.bindenv(::RecordDisplayInChat)

::EventLib.OnTakeDamage.Specials.RecordDisplayInChat <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!this.MaxHealth.rawin(VictimID))
		this.MaxHealth[VictimID] <- Victim.GetHealth();
	
	if (Damage > 0.0)
		this.LastHealth[VictimID] <- Victim.GetHealth();
}.bindenv(::RecordDisplayInChat)

::EventLib.OnTakeDamage.Survivor.RecordDisplayInChat <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage > 0.0)
	{
		if("GetHealthBuffer" in Victim)
			this.LastHealth[VictimID] <- (Victim.GetHealth() + Victim.GetHealthBuffer());
		else
			this.LastHealth[VictimID] <- Victim.GetHealth();
	}
}.bindenv(::RecordDisplayInChat)

::EventLib.OnTakeDamage_Post.Specials.RecordDisplayInChat <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (!AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	
	if(AttackerID == VictimID)
		return;
	
	if (VictimID in this.LastHealth)
	{
		Damage = this.LastHealth[VictimID] - Victim.GetHealth();
	}
	else//Scripted Mode is not enabled, or the pre-event somehow isn't being called.
	{
		if (!this.MaxHealth.rawin(VictimID))
		{
			this.MaxHealth[VictimID] <- Victim.GetHealth() + Damage;
		}
	}
	
	if(VictimID in this.TotalDamage)
		this.TotalDamage[VictimID] += Damage;
	else
		this.TotalDamage[VictimID] <- Damage;
	
	if(this.TotalDamage[VictimID] > this.MaxHealth[VictimID])
	{
		Damage -= (this.TotalDamage[VictimID] - this.MaxHealth[VictimID]);
		this.TotalDamage[VictimID] = this.MaxHealth[VictimID];
	}
	
	local table = this.Cache.Records.kills;
	
	if(table.round.damage_si.rawin(AttackerID))
		table.round.damage_si[AttackerID] += Damage;
	else
		table.round.damage_si[AttackerID] <- Damage;
	
	if(table.map.damage_si.rawin(AttackerID))
		table.map.damage_si[AttackerID] += Damage;
	else
		table.map.damage_si[AttackerID] <- Damage;
	
	if(table.campaign.damage_si.rawin(AttackerID))
		table.campaign.damage_si[AttackerID] += Damage;
	else
		table.campaign.damage_si[AttackerID] <- Damage;
}.bindenv(::RecordDisplayInChat)

::EventLib.OnTakeDamage_Post.Survivor.RecordDisplayInChat <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (!AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	
	if(AttackerID == VictimID)
		return;
	
	if (this.LastHealth.rawin(VictimID))
	{
		local last = this.LastHealth[VictimID];
		delete this.LastHealth[VictimID];
		
		local health = Victim.GetHealth();
		if("GetHealthBuffer" in Victim)
			health += Victim.GetHealthBuffer();
		
		if(health < 0.0)
			health = 0.0;
		
		if(health > last)
			Damage = last.tointeger();
		else if (last > 0.0)
			Damage = (last - health).tointeger();
		else
			Damage = 0;
	}
	else if (Damage > Victim.GetMaxHealth() && !Victim.IsIncapacitated())
		Damage = Victim.GetMaxHealth();
	
	local table = this.Cache.Records.kills;
	
	if(table.round.damage_ff.rawin(AttackerID))
		table.round.damage_ff[AttackerID] += Damage;
	else
		table.round.damage_ff[AttackerID] <- Damage;
	
	if(table.map.damage_ff.rawin(AttackerID))
		table.map.damage_ff[AttackerID] += Damage;
	else
		table.map.damage_ff[AttackerID] <- Damage;
	
	if(table.campaign.damage_ff.rawin(AttackerID))
		table.campaign.damage_ff[AttackerID] += Damage;
	else
		table.campaign.damage_ff[AttackerID] <- Damage;
}.bindenv(::RecordDisplayInChat)

::EventLib.OnDeath.Specials_Tank.RecordDisplayInChat <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	this.LastHealth[VictimID] <- 0;
	delete this.LastHealth[VictimID];
	
	if(!AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	
	if(AttackerID == VictimID)
		return;
	
	local table = this.Cache.Records.kills;
	
	if (DamageType & DMG_HEADSHOT)
	{
		if(table.round.headshot_si.rawin(AttackerID))
			table.round.headshot_si[AttackerID]++;
		else
			table.round.headshot_si[AttackerID] <- 1;
		
		if(table.map.headshot_si.rawin(AttackerID))
			table.map.headshot_si[AttackerID]++;
		else
			table.map.headshot_si[AttackerID] <- 1;
		
		if(table.campaign.headshot_si.rawin(AttackerID))
			table.campaign.headshot_si[AttackerID]++;
		else
			table.campaign.headshot_si[AttackerID] <- 1;
	}
	
	if(table.round.kill_si.rawin(AttackerID))
		table.round.kill_si[AttackerID]++;
	else
		table.round.kill_si[AttackerID] <- 1;
	
	if(table.map.kill_si.rawin(AttackerID))
		table.map.kill_si[AttackerID]++;
	else
		table.map.kill_si[AttackerID] <- 1;
	
	if(table.campaign.kill_si.rawin(AttackerID))
		table.campaign.kill_si[AttackerID]++;
	else
		table.campaign.kill_si[AttackerID] <- 1;
}.bindenv(::RecordDisplayInChat)

::EventLib.OnDeath.Common.RecordDisplayInChat <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(!AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
		
	local table = this.Cache.Records.kills;
	
	if (DamageType & DMG_HEADSHOT)
	{
		if(table.round.headshot_ci.rawin(AttackerID))
			table.round.headshot_ci[AttackerID]++;
		else
			table.round.headshot_ci[AttackerID] <- 1;
		
		if(table.map.headshot_ci.rawin(AttackerID))
			table.map.headshot_ci[AttackerID]++;
		else
			table.map.headshot_ci[AttackerID] <- 1;
		
		if(table.campaign.headshot_ci.rawin(AttackerID))
			table.campaign.headshot_ci[AttackerID]++;
		else
			table.campaign.headshot_ci[AttackerID] <- 1;
	}
	
	if(table.round.kill_ci.rawin(AttackerID))
		table.round.kill_ci[AttackerID]++;
	else
		table.round.kill_ci[AttackerID] <- 1;
	
	if(table.map.kill_ci.rawin(AttackerID))
		table.map.kill_ci[AttackerID]++;
	else
		table.map.kill_ci[AttackerID] <- 1;
	
	if(table.campaign.kill_ci.rawin(AttackerID))
		table.campaign.kill_ci[AttackerID]++;
	else
		table.campaign.kill_ci[AttackerID] <- 1;
}.bindenv(::RecordDisplayInChat)

::EventLib.OnChatTriggers.Player.RecordDisplayInChat <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "clear")
	{
		if(length < 2)
			return;
		
		if(Player != GetListenServerHost())
			return;
		
		switch (args[1].tolower())
		{
			case "kill":
			{
				this.Cache.Records.kills = 
				{
					round = 
					{
						kill_si = {}
						headshot_si = {}
						damage_si = {}
						kill_ci = {}
						headshot_ci = {}
						damage_ff = {}
					}
					map = 
					{
						kill_si = {}
						headshot_si = {}
						damage_si = {}
						kill_ci = {}
						headshot_ci = {}
						damage_ff = {}
					}
					campaign = 
					{
						kill_si = {}
						headshot_si = {}
						damage_si = {}
						kill_ci = {}
						headshot_ci = {}
						damage_ff = {}
					}
				}
				
				::PrintLib.PrintToChatEx(0.1, Player, "Kill records are cleared.");
				break;
			}
			case "time":
			{
				this.Cache.Records.playtime =
				{
					map = 0
					campaign = 0
				}
				if("FormattedTime" in this)
					delete this.FormattedTime;
					
				::PrintLib.PrintToChatEx(0.1, Player, "Time records are cleared.");
				break;
			}
			case "retry":
			{
				this.Cache.Records.retry = 
				{
					map = 0
					campaign = 0
				}
				
				::PrintLib.PrintToChatEx(0.1, Player, "Retry records are cleared.");
				break;
			}
			case "all":
			{
				this.Cache.Records =
				{
					kills = 
					{
						round = 
						{
							kill_si = {}
							headshot_si = {}
							damage_si = {}
							kill_ci = {}
							headshot_ci = {}
							damage_ff = {}
						}
						map = 
						{
							kill_si = {}
							headshot_si = {}
							damage_si = {}
							kill_ci = {}
							headshot_ci = {}
							damage_ff = {}
						}
						campaign = 
						{
							kill_si = {}
							headshot_si = {}
							damage_si = {}
							kill_ci = {}
							headshot_ci = {}
							damage_ff = {}
						}
					}
					playtime =
					{
						map = 0
						campaign = 0
					}
					retry = 
					{
						map = 0
						campaign = 0
					}
				}
				
				if("FormattedTime" in this)
					delete this.FormattedTime;
				
				::PrintLib.PrintToChatEx(0.1, Player, "All records are cleared.");
				break;
			}
		}
	}
	else if (cmd == this.Settings.DisplayCmd)
	{
		local GameTime = Time();
		local MapTime_saved = this.Cache.Records.playtime.map;
		local CampaignTime_saved = this.Cache.Records.playtime.campaign;
		
		this.Cache.Records.playtime.map += GameTime - this.StartTime;
		this.Cache.Records.playtime.campaign += GameTime - this.StartTime;
		
		if(length >= 2)
		{
			switch(args[1].tolower()[0])
			{
				case 'r':
				{
					local table = clone(this.Phrases.Record);
					local StringReplace = ::HelperLib.StringReplace.bindenv(::HelperLib);
					
					foreach(lang, phrase in this.Phrases.Record)
					{
						phrase = StringReplace(phrase, "{MKILL_SI}", "{RKILL_SI}");
						phrase = StringReplace(phrase, "{CKILL_SI}", "{RKILL_SI}");
						phrase = StringReplace(phrase, "{MHS_SI}", "{RHS_SI}");
						phrase = StringReplace(phrase, "{CHS_SI}", "{RHS_SI}");
						phrase = StringReplace(phrase, "{MDMG_SI}", "{RDMG_SI}");
						phrase = StringReplace(phrase, "{CDMG_SI}", "{RDMG_SI}");
						phrase = StringReplace(phrase, "{MKILL_CI}", "{RKILL_CI}");
						phrase = StringReplace(phrase, "{CKILL_CI}", "{RKILL_CI}");
						phrase = StringReplace(phrase, "{MHS_CI}", "{RHS_CI}");
						phrase = StringReplace(phrase, "{CHS_CI}", "{RHS_CI}");
						phrase = StringReplace(phrase, "{MDMG_FF}", "{RDMG_FF}");
						phrase = StringReplace(phrase, "{CDMG_FF}", "{RDMG_FF}");
						this.Phrases.Record[lang] = phrase;
					}
					
					if(this.Settings.DisplayAll == 1)
					{
						foreach(human in ::HelperLib.GetHumans())
						{
							if(human == Player)
								this.Display(human);
							else if (this.Settings.BlacklistMode)
							{
								if (!::HelperLib.IsIDInList(human, this.PlayerList))
									this.Display(human);
							}
							else
							{
								if (::HelperLib.IsIDInList(human, this.PlayerList))
									this.Display(human);
							}
						}
					}
					else if (this.Settings.DisplayAll == 2)
					{
						foreach(human in ::HelperLib.GetHumans())
						{
							this.Display(human);
						}
					}
					else
					{
						this.Display(Player);
					}
					
					this.Phrases.Record = table;
					break;
				}
				case 'm':
				{
					local table = clone(this.Phrases.Record);
					local StringReplace = ::HelperLib.StringReplace.bindenv(::HelperLib);
					
					foreach(lang, phrase in this.Phrases.Record)
					{
					
						phrase = StringReplace(phrase, "{RKILL_SI}", "{MKILL_SI}");
						phrase = StringReplace(phrase, "{CKILL_SI}", "{MKILL_SI}");
						phrase = StringReplace(phrase, "{RHS_SI}", "{MHS_SI}");
						phrase = StringReplace(phrase, "{CHS_SI}", "{MHS_SI}");
						phrase = StringReplace(phrase, "{RDMG_SI}", "{MDMG_SI}");
						phrase = StringReplace(phrase, "{CDMG_SI}", "{MDMG_SI}");
						phrase = StringReplace(phrase, "{RKILL_CI}", "{MKILL_CI}");
						phrase = StringReplace(phrase, "{CKILL_CI}", "{MKILL_CI}");
						phrase = StringReplace(phrase, "{RHS_CI}", "{MHS_CI}");
						phrase = StringReplace(phrase, "{CHS_CI}", "{MHS_CI}");
						phrase = StringReplace(phrase, "{RDMG_FF}", "{MDMG_FF}");
						phrase = StringReplace(phrase, "{CDMG_FF}", "{MDMG_FF}");
						this.Phrases.Record[lang] = phrase;
					}
					
					if(this.Settings.DisplayAll == 1)
					{
						foreach(human in ::HelperLib.GetHumans())
						{
							if(human == Player)
								this.Display(human);
							else if (this.Settings.BlacklistMode)
							{
								if (!::HelperLib.IsIDInList(human, this.PlayerList))
									this.Display(human);
							}
							else
							{
								if (::HelperLib.IsIDInList(human, this.PlayerList))
									this.Display(human);
							}
						}
					}
					else if (this.Settings.DisplayAll == 2)
					{
						foreach(human in ::HelperLib.GetHumans())
						{
							this.Display(human);
						}
					}
					else
					{
						this.Display(Player);
					}
					
					this.Phrases.Record = table;
					break;
				}
				case 'c':
				{	
					local table = clone(this.Phrases.Record);
					local StringReplace = ::HelperLib.StringReplace.bindenv(::HelperLib);
					
					foreach(lang, phrase in this.Phrases.Record)
					{
						phrase = StringReplace(phrase, "{RKILL_SI}", "{CKILL_SI}");
						phrase = StringReplace(phrase, "{MKILL_SI}", "{CKILL_SI}");
						phrase = StringReplace(phrase, "{RHS_SI}", "{CHS_SI}");
						phrase = StringReplace(phrase, "{MHS_SI}", "{CHS_SI}");
						phrase = StringReplace(phrase, "{RDMG_SI}", "{CDMG_SI}");
						phrase = StringReplace(phrase, "{MDMG_SI}", "{CDMG_SI}");
						phrase = StringReplace(phrase, "{RKILL_CI}", "{CKILL_CI}");
						phrase = StringReplace(phrase, "{MKILL_CI}", "{CKILL_CI}");
						phrase = StringReplace(phrase, "{RHS_CI}", "{CHS_CI}");
						phrase = StringReplace(phrase, "{MHS_CI}", "{CHS_CI}");
						phrase = StringReplace(phrase, "{RDMG_FF}", "{CDMG_FF}");
						phrase = StringReplace(phrase, "{MDMG_FF}", "{CDMG_FF}");
						this.Phrases.Record[lang] = phrase;
					}
					
					if(this.Settings.DisplayAll == 1)
					{
						foreach(human in ::HelperLib.GetHumans())
						{
							if(human == Player)
								this.Display(human);
							else if (this.Settings.BlacklistMode)
							{
								if (!::HelperLib.IsIDInList(human, this.PlayerList))
									this.Display(human);
							}
							else
							{
								if (::HelperLib.IsIDInList(human, this.PlayerList))
									this.Display(human);
							}
						}
					}
					else if (this.Settings.DisplayAll == 2)
					{
						foreach(human in ::HelperLib.GetHumans())
						{
							this.Display(human);
						}
					}
					else
					{
						this.Display(Player);
					}
					
					this.Phrases.Record = table;
					break;
				}
				default:
				{
					if(this.Settings.DisplayAll == 1)
					{
						foreach(human in ::HelperLib.GetHumans())
						{
							if(human == Player)
								this.Display(human);
							else if (this.Settings.BlacklistMode)
							{
								if (!::HelperLib.IsIDInList(human, this.PlayerList))
									this.Display(human);
							}
							else
							{
								if (::HelperLib.IsIDInList(human, this.PlayerList))
									this.Display(human);
							}
						}
					}
					else if (this.Settings.DisplayAll == 2)
					{
						foreach(human in ::HelperLib.GetHumans())
						{
							this.Display(human);
						}
					}
					else
					{
						this.Display(Player);
					}
					break;
				}
			}
		}
		else
		{
			if(this.Settings.DisplayAll == 1)
			{
				foreach(human in ::HelperLib.GetHumans())
				{
					if(human == Player)
						this.Display(human);
					else if (this.Settings.BlacklistMode)
					{
						if (!::HelperLib.IsIDInList(human, this.PlayerList))
							this.Display(human);
					}
					else
					{
						if (::HelperLib.IsIDInList(human, this.PlayerList))
							this.Display(human);
					}
				}
			}
			else if (this.Settings.DisplayAll == 2)
			{
				foreach(human in ::HelperLib.GetHumans())
				{
					this.Display(human);
				}
			}
			else
			{
				this.Display(Player);
			}
		}
		
		this.Cache.Records.playtime.map = MapTime_saved;
		this.Cache.Records.playtime.campaign = CampaignTime_saved;
		if("FormattedTime" in this)
			delete this.FormattedTime;
	}
	else if (cmd == "rec")
	{
		local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
		local steamid = Player.GetNetworkIDString();
		local fileContents;
		local Text;
		local mode;
		
		if (this.Settings.BlacklistMode)
		{
			fileContents = FileToString("RecordDisplayInChat/Blacklist.txt");
			if (UserLan in this.Phrases.Blacklist)
				mode = this.Phrases.Blacklist[UserLan];
			else 
				mode = this.Phrases.Blacklist.english;
		}
		else
		{
			fileContents = FileToString("RecordDisplayInChat/Whitelist.txt");
			if (UserLan in this.Phrases.Whitelist)
				mode = this.Phrases.Whitelist[UserLan];
			else 
				mode = this.Phrases.Whitelist.english;
		}
		
		if (::HelperLib.IsIDInList(Player, this.PlayerList))
		{
			local ListPlayers = split(fileContents, "\r\n");
			local newfileContents = null;
			
			foreach (player in ListPlayers)
			{
				if (player == "\n" || player.find(steamid) != null)
					continue;
				if (newfileContents == null)
					newfileContents = player;
				else
					newfileContents += "\n" + player;
			}
			
			fileContents = newfileContents;
			::PrintLib.TPrintToChatEx(0.1, Player, this.Phrases.Remove, mode);
		}
		else
		{
			if (fileContents == null || fileContents == "\n")
				fileContents = steamid + " //" + Player.GetPlayerName();
			else
				fileContents += "\n" + steamid + " //" + Player.GetPlayerName();
			
			::PrintLib.TPrintToChatEx(0.1, Player, this.Phrases.Add, mode);
		}
		
		if (fileContents != null)
		{
			if (this.Settings.BlacklistMode)
				StringToFile("RecordDisplayInChat/Blacklist.txt", fileContents);
			else
				StringToFile("RecordDisplayInChat/Whitelist.txt", fileContents);
		}
		else 
		{
			if (this.Settings.BlacklistMode)
				StringToFile("RecordDisplayInChat/Blacklist.txt", "\n");
			else
				StringToFile("RecordDisplayInChat/Whitelist.txt", "\n");
		}
		
		this.PlayerList.clear();
		this.LoadPlayerList();
	}
}.bindenv(::RecordDisplayInChat)