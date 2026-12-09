/*
	Director Options Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnChatTriggers");
IncludeScript("EventLib/OnJoined");

::DirectorOptionsModifier <-
{
	AdminList = {}
	
	OptionList = {}
	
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
		Refresh =
		{
			english = "Refreshed all director option settings."
			tchinese = "已更新所有導演選項設定"
			schinese = "已更新所有导演选项设定"
		}
		Refresh =
		{
			english = "Refreshed all director option settings."
			tchinese = "已更新所有導演選項設定"
			schinese = "已更新所有导演选项设定"
		}
		Add =
		{
			english = "Added \"%s\" to director option settings with value = \"%s\"."
			tchinese = "已新增 \"%s\" 至導演選項設定, 其值為 \"%s\""
			schinese = "已新增 \"%s\" 至导演选项设定, 其值为 \"%s\""
		}
		Modify =
		{
			english = "Modified \"%s\" to \"%s\"."
			tchinese = "\"%s\" 已變更為 \"%s\""
			schinese = "\"%s\" 已变更为 \"%s\""
		}
		Delete =
		{
			english = "Deleted \"%s\" from director option settings."
			tchinese = "已從導演選項設定中刪除 \"%s\""
			schinese = "已从导演选项设定中删除 \"%s\""
		}
		NotFound =
		{
			english = "Failed! Unable to find \"%s\" in director option settings."
			tchinese = "失敗!在導演選項設定中找不到 \"%s\""
			schinese = "失败!在导演选项设定中找不到 \"%s\""
		}
		List = 
		{
			english = "{orange}List of director option settings{default}:"
			tchinese = "{orange}導演選項設定列表{default}:"
			schinese = "{orange}导演选项设定列表{default}:"
		}
		Lookup =
		{
			english = "Current value of \"%s\" in {orange}%s{default} is \"%s\"."
			tchinese = "目前 \"%s\" 的值在 {orange}%s{default} 中為 \"%s\""
			schinese = "目前 \"%s\" 的值在 {orange}%s{default} 中为 \"%s\""
		}
	}
	
	LoadAdmins = function ()
	{
		local table = HelperLib.LoadList("DirectorOptionsModifier/admins.txt");
		
		if (table == null)
		{
			table = {};
			if(IsDedicatedServer())
			{
				StringToFile("DirectorOptionsModifier/admins.txt", "\n");
			}
			else
			{
				EventLib.OnJoined.Player.DirectorOptionsModifier <- function (Player, PlayerID, IP, xuid)
				{
					if(IsPlayerABot(Player))
						return;
					
					foreach(player in HelperLib.GetHumans())
					{
						if(player == GetListenServerHost() || Director.IsSinglePlayerGame())
						{
							StringToFile("DirectorOptionsModifier/admins.txt", player.GetNetworkIDString() + " //" + player.GetPlayerName());
							DirectorOptionsModifier.LoadAdmins();
							delete EventLib.OnJoined.Player.DirectorOptionsModifier;
							break;
						}
					}
				}
				
				return;
			}
		}
		
		DirectorOptionsModifier.AdminList <- table;
		
		delete LoadAdmins;
	}
	
	LoadOptions = function ()
	{
		local Table = HelperLib.LoadTable("DirectorOptionsModifier/Director_Options");
		
		if (Table == null)
		{
			Table =
			{
				cm_SpecialRespawnInterval = 15
				SpecialRespawnInterval = 15
				cm_MaxSpecials = 8
				MaxSpecials = 8
				cm_BaseSpecialLimit = 2
				SpecialInitialSpawnDelayMax = 30
				SpecialInitialSpawnDelayMin = 30
				DominatorLimit = 4
				SpecialInfectedAssault = true
				cm_AggressiveSpecials = true
			}
			
			local Array = 
			[
				"cm_SpecialRespawnInterval = 15"
				"SpecialRespawnInterval = 15"
				"cm_MaxSpecials = 8"
				"MaxSpecials = 8"
				"cm_BaseSpecialLimit = 2"
				"SpecialInitialSpawnDelayMax = 30"
				"SpecialInitialSpawnDelayMin = 30"
				"DominatorLimit = 4"
				"SpecialInfectedAssault = true"
				"cm_AggressiveSpecials = true"
			]
			
			HelperLib.SaveTable("DirectorOptionsModifier/Director_Options", {}, Array);
		}
		
		foreach(name, value in Table)
		{
			SessionOptions[name] <- Table[name];
			printl("Director Options Modifier: Set \"" + name + "\" to \"" + Table[name] + "\"");
		}
		
		OptionList = Table;
		
		delete LoadOptions;
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/DirectorOptionsModifier");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/DirectorOptionsModifier", Phrases);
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
	
	Command = 
	{
		Refresh = function (player)
		{
			local function PrintMessageDelay(args)
			{
				ClientPrint(args.player, HUD_PRINTTALK, "\x04" + "DO Modifier" + "\x01" + ": " + args.str);
				return false;
			}
			
			local Table = HelperLib.LoadTable("DirectorOptionsModifier/Director_Options");
			local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
			local Text;
			
			DirectorOptionsModifier.OptionList = Table;	
			foreach(name, value in Table)
			{
				SessionOptions[name] <- Table[name];
				printl("Director Options Modifier: Set \"" + name + "\" to \"" + Table[name] + "\"");
			}
			
			if (UserLan in DirectorOptionsModifier.Phrases.Refresh)
				Text = DirectorOptionsModifier.Phrases.Refresh[UserLan];
			else 
				Text = DirectorOptionsModifier.Phrases.Refresh.english;
			TimerLib.AddTimer(0.1, PrintMessageDelay, { player = player, str = Text });
		}
		Add = function (player, name, value)
		{
			local function PrintMessageDelay(args)
			{
				ClientPrint(args.player, HUD_PRINTTALK, "\x04" + "DO Modifier" + "\x01" + ": " + args.str);
				return false;
			}
			
			local Table = HelperLib.LoadTable("DirectorOptionsModifier/Director_Options");
			local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
			local Text;
			
			if (name in Table)
			{
				Table[name] = value;
				
				if (UserLan in DirectorOptionsModifier.Phrases.Modify)
					Text = format(DirectorOptionsModifier.Phrases.Modify[UserLan], name, value.tostring());
				else 
					Text = format(DirectorOptionsModifier.Phrases.Modify.english, name, value.tostring());
				TimerLib.AddTimer(0.1, PrintMessageDelay, { player = player, str = Text });
				
				local FileText = FileToString("DirectorOptionsModifier/Director_Options.tbl");
				local NewText;
				if(FileText.find("cm_" + name))
				{
					local index = FileText.find(name);
					if(FileText[index-1] == '_')
						NewText = FileText.slice(0, FileText.find(name, index+1)) + name + " = " + value + FileText.slice(FileText.find("\n", FileText.find(name, index+1)), FileText.len());
					else
						NewText = FileText.slice(0, FileText.find(name)) + name + " = " + value + FileText.slice(FileText.find("\n", FileText.find(name)), FileText.len());
				}
				else
					NewText = FileText.slice(0, FileText.find(name)) + name + " = " + value + FileText.slice(FileText.find("\n", FileText.find(name)), FileText.len());
				
				StringToFile("DirectorOptionsModifier/Director_Options.tbl", NewText);
			}
			else 
			{
				Table[name] <- value;
				
				if (UserLan in DirectorOptionsModifier.Phrases.Add)
					Text = format(DirectorOptionsModifier.Phrases.Add[UserLan], name, value.tostring());
				else 
					Text = format(DirectorOptionsModifier.Phrases.Add.english, name, value.tostring());
				TimerLib.AddTimer(0.1, PrintMessageDelay, { player = player, str = Text });
				
				local FileText = FileToString("DirectorOptionsModifier/Director_Options.tbl");
				local NewText = FileText.slice(0, FileText.find("}")) + name + " = " + value + "\n}\n";
				StringToFile("DirectorOptionsModifier/Director_Options.tbl", NewText);
			}
			
			SessionOptions[name] <- value;
			DirectorOptionsModifier.OptionList = Table;
			printl("Director Options Modifier: Set \"" + name + "\" to \"" + Table[name] + "\"");
		}
		Delete = function (player, name)
		{
			local function PrintMessageDelay(args)
			{
				ClientPrint(args.player, HUD_PRINTTALK, "\x04" + "DO Modifier" + "\x01" + ": " + args.str);
				return false;
			}
			
			local Table = HelperLib.LoadTable("DirectorOptionsModifier/Director_Options");
			local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
			local Text;
			local Find = false;
		
			if (name in Table)
			{
				delete Table[name];
				DirectorOptionsModifier.OptionList = Table;
				
				local FileText = FileToString("DirectorOptionsModifier/Director_Options.tbl");
				local NewText;
				if(FileText.find("cm_" + name))
				{
					local index = FileText.find(name);
					if(FileText[index-1] == '_')
						NewText = FileText.slice(0, FileText.find(name, index+1)) + FileText.slice(FileText.find("\n", FileText.find(name, index+1))+1, FileText.len());
					else
						NewText = FileText.slice(0, FileText.find(name)) + FileText.slice(FileText.find("\n", FileText.find(name))+1, FileText.len());
				}
				else
					NewText = FileText.slice(0, FileText.find(name)) + FileText.slice(FileText.find("\n", FileText.find(name))+1, FileText.len());
				
				StringToFile("DirectorOptionsModifier/Director_Options.tbl", NewText);
				
				Find = true;
			}
			if (name in SessionOptions)
			{
				SessionOptions[name] <- 0;
				delete SessionOptions[name];
				printl("Director Options Modifier: Delete \"" + name + "\"");
				
				Find = true;
			}
			
			if (Find)
			{
				if (UserLan in DirectorOptionsModifier.Phrases.Delete)
					Text = format(DirectorOptionsModifier.Phrases.Delete[UserLan], name);
				else 
					Text = format(DirectorOptionsModifier.Phrases.Delete.english, name);
				TimerLib.AddTimer(0.1, PrintMessageDelay, { player = player, str = Text });
			}
			else
			{
				if (UserLan in DirectorOptionsModifier.Phrases.NotFound)
					Text = format(DirectorOptionsModifier.Phrases.NotFound[UserLan], name);
				else 
					Text = format(DirectorOptionsModifier.Phrases.NotFound.english, name);
				TimerLib.AddTimer(0.1, PrintMessageDelay, { player = player, str = Text });
			}
		}
		List = function (player, pos = -1)
		{
			local function PrintMessageDelay(args)
			{
				ClientPrint(args.player, HUD_PRINTTALK, "\x01" + args.str);
				return false;
			}
			
			local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
			local Text;
			
			if (UserLan in DirectorOptionsModifier.Phrases.List)
				Text = DirectorOptionsModifier.Phrases.List[UserLan];
			else 
				Text = DirectorOptionsModifier.Phrases.List.english;
			TimerLib.AddTimer(0.1, PrintMessageDelay, { player = player, str = Text });
			
			switch (pos)
			{
				case 0:
				{
					foreach(name, value in SessionOptions)
					{
						TimerLib.AddTimer(0.2, PrintMessageDelay, { player = player, str = "\"" + name + "\" = " + value});
					}
				}
				case 1:
				{
					if("DirectorOptions" in DirectorScript)
					{
						foreach(name, value in DirectorScript.DirectorOptions)
						{
							TimerLib.AddTimer(0.2, PrintMessageDelay, { player = player, str = "\"" + name + "\" = " + value});
						}
					}
				}
				case 2:
				{
					if("MapScript" in DirectorScript)
					{
						if("DirectorOptions" in DirectorScript.MapScript)
						{
							foreach(name, value in DirectorScript.MapScript.DirectorOptions)
							{
								TimerLib.AddTimer(0.2, PrintMessageDelay, { player = player, str = "\"" + name + "\" = " + value});
							}
						}
					}
				}
				case 3:
				{
					if("MapScript" in DirectorScript)
					{
						if("LocalScript" in DirectorScript.MapScript)
						{
							if("DirectorOptions" in DirectorScript.MapScript.LocalScript)
							{
								foreach(name, value in DirectorScript.MapScript.LocalScript.DirectorOptions)
								{
									TimerLib.AddTimer(0.2, PrintMessageDelay, { player = player, str = "\"" + name + "\" = " + value});
								}
							}
						}
					}
				}
				case 4:
				{
					if("MapScript" in DirectorScript)
					{
						if("ChallengeScript" in DirectorScript.MapScript)
						{
							if("DirectorOptions" in DirectorScript.MapScript.ChallengeScript)
							{
								foreach(name, value in DirectorScript.MapScript.ChallengeScript.DirectorOptions)
								{
									TimerLib.AddTimer(0.2, PrintMessageDelay, { player = player, str = "\"" + name + "\" = " + value});
								}
							}
						}
					}
				}
				case 5:
				{
					foreach(name, value in DirectorScript.GetDirectorOptions())
					{
						TimerLib.AddTimer(0.2, PrintMessageDelay, { player = player, str = "\"" + name + "\" = " + value});
					}
				}
				default:
				{
					foreach(name, value in DirectorOptionsModifier.OptionList)
					{
						TimerLib.AddTimer(0.2, PrintMessageDelay, { player = player, str = "\"" + name + "\" = " + value});
					}
					
					break;
				}
			}
		}
		/* 
		0 = SessionOptions
		1 = DirectorScript.DirectorOptions (Base DirectorOptions table)
		2 = DirectorScript.MapScript.DirectorOptions (DirectorOptions in MapScript)
		3 = DirectorScript.MapScript.LocalScript.DirectorOptions (DirectorOptions for current Director Script)
		4 = DirectorScript.MapScript.ChallengeScript.DirectorOptions (DirectorOptions for mode scripts)
		*/
		Lookup = function(player, name, pos = -1)
		{
			local function PrintMessageDelay(args)
			{
				ClientPrint(args.player, HUD_PRINTTALK, "\x01" + args.str);
				return false;
			}
			
			local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
			local Text;
			local value = "(none)";
			local position;
			
			switch(pos)
			{
				case 0:
				{
					position = "Session";
					if(name in SessionOptions)
						value = SessionOptions[name];
					break;
				}
				case 1:
				{
					position = "Base Table";
					if("DirectorOptions" in DirectorScript)
					{
						if(name in DirectorScript.DirectorOptions)
							value = DirectorScript.DirectorOptions[name];
					}
					break;
				}
				case 2:
				{
					position = "Map Script";
					if("MapScript" in DirectorScript)
					{
						if("DirectorOptions" in DirectorScript.MapScript)
						{
							if(name in DirectorScript.MapScript.DirectorOptions)
								value = DirectorScript.MapScript.DirectorOptions[name];
						}
					}
					break;
				}
				case 3:
				{
					position = "Local Script";
					if("MapScript" in DirectorScript)
					{
						if("LocalScript" in DirectorScript.MapScript)
						{
							if("DirectorOptions" in DirectorScript.MapScript.LocalScript)
							{
								if(name in DirectorScript.MapScript.LocalScript.DirectorOptions)
									value = DirectorScript.MapScript.LocalScript.DirectorOptions[name];
							}
						}
					}
					break;
				}
				case 4:
				{
					position = "Challenge Script";
					if("MapScript" in DirectorScript)
					{
						if("ChallengeScript" in DirectorScript.MapScript)
						{
							if("DirectorOptions" in DirectorScript.MapScript.ChallengeScript)
							{
								if(name in DirectorScript.MapScript.ChallengeScript.DirectorOptions)
									value = DirectorScript.MapScript.ChallengeScript.DirectorOptions[name];
							}
						}
					}
					break;
				}
				case 5:
				{
					position = "Active";
					if(name in DirectorScript.GetDirectorOptions())
						value = DirectorScript.GetDirectorOptions()[name];
					break;
				}
				default:
				{
					position = "Session";
					if(name in SessionOptions)
						value = SessionOptions[name];
					if (UserLan in DirectorOptionsModifier.Phrases.Lookup)
						Text = format(DirectorOptionsModifier.Phrases.Lookup[UserLan], name, position, value.tostring());
					else 
						Text = format(DirectorOptionsModifier.Phrases.Lookup.english, name, position, value.tostring());
					TimerLib.AddTimer(0.1, PrintMessageDelay, { player = player, str = Text });
					
					position = "Base Table";
					if("DirectorOptions" in DirectorScript)
					{
						if(name in DirectorScript.DirectorOptions)
							value = DirectorScript.DirectorOptions[name];
					}
					if (UserLan in DirectorOptionsModifier.Phrases.Lookup)
						Text = format(DirectorOptionsModifier.Phrases.Lookup[UserLan], name, position, value.tostring());
					else 
						Text = format(DirectorOptionsModifier.Phrases.Lookup.english, name, position, value.tostring());
					TimerLib.AddTimer(0.2, PrintMessageDelay, { player = player, str = Text });
					
					position = "Map Script";
					if("MapScript" in DirectorScript)
					{
						if("DirectorOptions" in DirectorScript.MapScript)
						{
							if(name in DirectorScript.MapScript.DirectorOptions)
								value = DirectorScript.MapScript.DirectorOptions[name];
						}
					}
					if (UserLan in DirectorOptionsModifier.Phrases.Lookup)
						Text = format(DirectorOptionsModifier.Phrases.Lookup[UserLan], name, position, value.tostring());
					else 
						Text = format(DirectorOptionsModifier.Phrases.Lookup.english, name, position, value.tostring());
					TimerLib.AddTimer(0.3, PrintMessageDelay, { player = player, str = Text });
					
					position = "Local Script";
					if("MapScript" in DirectorScript)
					{
						if("LocalScript" in DirectorScript.MapScript)
						{
							if("DirectorOptions" in DirectorScript.MapScript.LocalScript)
							{
								if(name in DirectorScript.MapScript.LocalScript.DirectorOptions)
									value = DirectorScript.MapScript.LocalScript.DirectorOptions[name];
							}
						}
					}
					if (UserLan in DirectorOptionsModifier.Phrases.Lookup)
						Text = format(DirectorOptionsModifier.Phrases.Lookup[UserLan], name, position, value.tostring());
					else 
						Text = format(DirectorOptionsModifier.Phrases.Lookup.english, name, position, value.tostring());
					TimerLib.AddTimer(0.4, PrintMessageDelay, { player = player, str = Text });
					
					position = "Challenge Script";
					if("MapScript" in DirectorScript)
					{
						if("ChallengeScript" in DirectorScript.MapScript)
						{
							if("DirectorOptions" in DirectorScript.MapScript.ChallengeScript)
							{
								if(name in DirectorScript.MapScript.ChallengeScript.DirectorOptions)
									value = DirectorScript.MapScript.ChallengeScript.DirectorOptions[name];
							}
						}
					}
					if (UserLan in DirectorOptionsModifier.Phrases.Lookup)
						Text = format(DirectorOptionsModifier.Phrases.Lookup[UserLan], name, position, value.tostring());
					else 
						Text = format(DirectorOptionsModifier.Phrases.Lookup.english, name, position, value.tostring());
					TimerLib.AddTimer(0.5, PrintMessageDelay, { player = player, str = Text });
					
					position = "Active";
					if(name in DirectorScript.GetDirectorOptions())
						value = DirectorScript.GetDirectorOptions()[name];
					if (UserLan in DirectorOptionsModifier.Phrases.Lookup)
						Text = format(DirectorOptionsModifier.Phrases.Lookup[UserLan], name, position, value.tostring());
					else 
						Text = format(DirectorOptionsModifier.Phrases.Lookup.english, name, position, value.tostring());
					TimerLib.AddTimer(0.6, PrintMessageDelay, { player = player, str = Text });
					
					return;
				}
			}
			
			if (UserLan in DirectorOptionsModifier.Phrases.Lookup)
				Text = format(DirectorOptionsModifier.Phrases.Lookup[UserLan], name, position, value.tostring());
			else 
				Text = format(DirectorOptionsModifier.Phrases.Lookup.english, name, position, value.tostring());
			TimerLib.AddTimer(0.1, PrintMessageDelay, { player = player, str = Text });
		}
	}
}

::DirectorOptionsModifierEvents <-
{
    OnGameEvent_round_start_post_nav = function (params)
    {
		DirectorOptionsModifier.LoadAdmins();
		DirectorOptionsModifier.LoadPhrases();
		
		DirectorOptionsModifierEvents.OnGameEvent_round_start_post_nav = function (params) {}
    }
}

__CollectEventCallbacks(::DirectorOptionsModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnChatTriggers::Player::DirectorOptionsModifier (Player, PlayerID, args, length, text)
{
	if (args[0].tolower() == "do")
	{
		local function PrintMessageDelay(args)
		{
			ClientPrint(args.player, HUD_PRINTTALK, "\x04" + "DO Modifier" + "\x01" + ": " + args.str);
			return false;
		}
		
		if (!HelperLib.IsIDInList(Player, DirectorOptionsModifier.AdminList))
		{
			local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
			local Text;
			if (UserLan in DirectorOptionsModifier.Phrases.AdminsOnly)
				Text = DirectorOptionsModifier.Phrases.AdminsOnly[UserLan];
			else 
				Text = DirectorOptionsModifier.Phrases.AdminsOnly.english;
				
			TimerLib.AddTimer(0.1, PrintMessageDelay, { player = Player, str = Text });
			return;
		}
			
		if (length == 1)
			TimerLib.AddTimer(0.1, PrintMessageDelay, { player = Player, str = "Usage: do <operation> <do's name> <value>" });
		else
		{
			switch(args[1].tolower())
			{
				case "list":
				{
					if(length <= 2)
						DirectorOptionsModifier.Command.List(Player);
					else
					{
						switch(args[2].tolower())
						{
							case "session": case "ses": //SessionOptions
							{
								DirectorOptionsModifier.Command.List(Player, 0);
								break;
							}
							case "base": //DirectorScript.DirectorOptions
							{
								DirectorOptionsModifier.Command.List(Player, 1);
								break;
							}
							case "map": case "mapscript": //DirectorScript.MapScript.DirectorOptions
							{
								DirectorOptionsModifier.Command.List(Player, 2);
								break;
							}
							case "local": case "localscript": //DirectorScript.MapScript.LocalScript.DirectorOptions
							{
								DirectorOptionsModifier.Command.List(Player, 3);
								break;
							}
							case "challenge": case "cha": //DirectorScript.MapScript.ChalengeScript.DirectorOptions
							{
								DirectorOptionsModifier.Command.List(Player, 4);
								break;
							}
							case "active": case "act":
							{
								DirectorOptionsModifier.Command.List(Player, 5);
								break;
							}
							default:
							{
								DirectorOptionsModifier.Command.List(Player);
								break;
							}
						}
					}
					break;
				}
				case "add":
				{
					if(length == 2)
						TimerLib.AddTimer(0.1, PrintMessageDelay, { player = Player, str = "Usage: do add <do's name> <value>" });
					if(length == 3)
						DirectorOptionsModifier.Command.Lookup(Player, args[2], 0);
					else
						DirectorOptionsModifier.Command.Add(Player, args[2], args[3]);
					break;
				}
				case "del": case "delete":
				{
					if(length <= 2)
						TimerLib.AddTimer(0.1, PrintMessageDelay, { player = Player, str = "Usage: do del <do's name>" });
					else
						DirectorOptionsModifier.Command.Delete(Player, args[2]);
					
					break;
				}
				case "reload": case "refresh":
				{
					DirectorOptionsModifier.Command.Refresh(Player);
					break;
				}
				default:
				{
					if(length <= 2)
						DirectorOptionsModifier.Command.Lookup(Player, args[1]);
					else
					{
						switch (args[2].tolower())
						{
							case "session": case "ses": //SessionOptions
							{
								DirectorOptionsModifier.Command.Lookup(Player, args[1], 0);
								break;
							}
							case "base": //DirectorScript.DirectorOptions
							{
								DirectorOptionsModifier.Command.Lookup(Player, args[1], 1);
								break;
							}
							case "map": case "mapscript": //DirectorScript.MapScript.DirectorOptions
							{
								DirectorOptionsModifier.Command.Lookup(Player, args[1], 2);
								break;
							}
							case "local": case "localscript": //DirectorScript.MapScript.LocalScript.DirectorOptions
							{
								DirectorOptionsModifier.Command.Lookup(Player, args[1], 3);
								break;
							}
							case "challenge": case "cha": //DirectorScript.MapScript.ChalengeScript.DirectorOptions
							{
								DirectorOptionsModifier.Command.Lookup(Player, args[1], 4);
								break;
							}
							case "active": case "act":
							{
								DirectorOptionsModifier.Command.Lookup(Player, args[1], 5);
								break;
							}
							default:
							{
								DirectorOptionsModifier.Command.Lookup(Player, args[1]);
								break;
							}
						}
					}
				}
			}
		}
	}
}