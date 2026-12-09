/*
	Teleport Command by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnChatTriggers");
IncludeScript("EventLib/OnJoined");

::TeleportCmd <-
{
	Phrases = 
	{
		AdminsOnly = //Copy from SourceMod
		{
			english = "{orange}TP cmd{default}: Only Admins have access to this command."
			tchinese = "{orange}TP cmd{default}: 你無權使用該指令"
			schinese = "{orange}TP cmd{default}: 你无权使用该指令"
			koreana = "{orange}TP cmd{default}: 당신은 이 명령을 사용할 권한이 없습니다"
			japanese = "{orange}TP cmd{default}: このコマンドにアクセスする権限がありません"
			russian = "{orange}TP cmd{default}: У вас нет доступа к этой команде"
			vietnamese = "{orange}TP cmd{default}: Bạn không có quyền sử dụng lệnh này"
		}
		Teleport = 
		{
			english = "{orange}TP cmd{default}: Teleported \"%s\" to \"%s\"."
			tchinese = "{orange}TP cmd{default}: 已傳送 \"%s\" 到 \"%s\""
			schinese = "{orange}TP cmd{default}: 已传送 \"%s\" 到 \"%s\""
		}
		NotFound =
		{
			english = "{orange}TP cmd{default}: Error! Unable to find the target \"%s\"."
			tchinese = "{orange}TP cmd{default}: 錯誤! 找不到目標 \"%s\""
			schinese = "{orange}TP cmd{default}: 错误! 找不到目标 \"%s\""
		}
		PosNotFound =
		{
			english = "{orange}TP cmd{default}: Error! Unable to find the location of \"%s\"."
			tchinese = "{orange}TP cmd{default}: 錯誤! 找不到 \"%s\" 的位置"
			schinese = "{orange}TP cmd{default}: 错误! 找不到 \"%s\" 的位置"
		}
		StartArea = 
		{
			english = "Start Area"
			tchinese = "起點區域"
			schinese = "起点区域"
		}
		EndArea = 
		{
			english = "End Area"
			tchinese = "終點區域"
			schinese = "终点区域"
		}
		FinalArea = 
		{
			english = "Final Rescue Area"
			tchinese = "救援區域"
			schinese = "救援区域"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/TeleportCmd");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/TeleportCmd", Phrases);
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
				if(name != "StartArea" && name != "EndArea" && name != "FinalArea")
					Phrases[name][lang] = "\x01" + phrase;
			}
		}
		
		delete LoadPhrases;
	}
	
	AdminList = {}
	
	LoadAdmins = function ()
	{
		local table = HelperLib.LoadList("TeleportCmd/admins.txt");
		
		if (table == null)
		{
			table = {};
			if(IsDedicatedServer())
			{
				StringToFile("TeleportCmd/admins.txt", "\n");
			}
			else
			{
				EventLib.OnJoined.Player.TeleportCmd <- function (Player, PlayerID, IP, xuid)
				{
					if(IsPlayerABot(Player))
						return;
					
					foreach(Player in HelperLib.GetHumans())
					{
						if(Player == GetListenServerHost() || Director.IsSinglePlayerGame())
						{
							StringToFile("TeleportCmd/admins.txt", Player.GetNetworkIDString() + " //" + Player.GetPlayerName());
							TeleportCmd.LoadAdmins();
							delete EventLib.OnJoined.Player.TeleportCmd;
							break;
						}
					}
				}
				
				return;
			}
		}
		
		TeleportCmd.AdminList <- table;
		
		delete LoadAdmins;
	}
	
	FilterTable = 
	{
		all = true
		l4d1 = true
		bots = true
		me = true
	}
	
	PosFilterTable = 
	{
		look = true
		start = true
		end = true
		finale = true
	}
	
	GetLocationOfStartCheckpoint = function()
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
				Pos = navArea.FindRandomSpot();
		}
		
		return Nums == 0 ? false : Pos;
	}
	
	GetLocationOfEndCheckpoint = function()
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
				if(GetFlowPercentForPosition(Center, false) >= 90.0)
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
			local navArea = NavMesh.GetNearestNavArea(Pos, 1000.0, true, true);
			if(navArea != null)
				Pos = navArea.FindRandomSpot();
		}
		
		return Nums == 0 ? false : Pos;
	}
	
	GetLocationOfFinale = function()
	{
		local entity = null;
		local entity_pos = Vector(0,0,0);
		local navtbl = {};
		local Pos = Vector(0,0,0);
		local Nums = 0;
		
		while ((entity = Entities.FindByClassname(entity, "trigger_finale")))
		{
			entity_pos = entity.GetOrigin();
			entity_pos.z += 50.0;
			NavMesh.GetNavAreasInRadius(entity_pos, 250.0, navtbl);
			
			foreach(navArea in navtbl)
			{
				if(navArea.HasSpawnAttributes(TERROR_NAV_FINALE))
				{
					Pos += navArea.GetCenter();
					Nums++;
				}
			}		
			
			if(Nums)
				break;
		}
		if (!Nums)
		{
			while (entity = Entities.FindByClassname(entity, "func_button"))
			{
				entity_pos = entity.GetOrigin();
				entity_pos.z += 50.0;
				NavMesh.GetNavAreasInRadius(entity_pos, 250.0, navtbl);
				foreach(navArea in navtbl)
				{
					if(navArea.HasSpawnAttributes(TERROR_NAV_FINALE))
					{
						Pos += navArea.GetCenter();
						Nums++;
					}
				}
				
				if(Nums)
					break;
			}
		}
		
		Pos = Nums == 0 ? false : Pos.Scale(1.0/Nums);
		
		if(Nums)
		{
			Pos.z += 50.0;
			local navArea = NavMesh.GetNearestNavArea(Pos, 1000.0, true, true);
			if(navArea != null)
				Pos = navArea.FindRandomSpot();
		}
		
		return Nums == 0 ? false : Pos;
	}
}

::TeleportCmdEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		TeleportCmd.LoadAdmins();
		TeleportCmd.LoadPhrases();
		
		TeleportCmdEvents.OnGameEvent_round_start_post_nav = function (params) {};
	}
}

__CollectEventCallbacks(::TeleportCmdEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnChatTriggers::Player::TeleportCmd (Player, PlayerID, args, length, text)
{
	if (args[0].tolower() == "tp" || args[0].tolower() == "teleport")
	{
		if (!HelperLib.IsIDInList(Player, TeleportCmd.AdminList))
		{
			PrintLib.TPrintToChatEx(0.1, Player, TeleportCmd.Phrases.AdminsOnly);
			return;
		}
		
		if(length == 1)
		{
			PrintLib.PrintToChatEx(0.1, Player, "\x04" + "TP cmd" + "\x01" + ": Usage: !tp <targets> <location>");
			return;
		}
		
		local IsFilter1 = args[1].tolower() in TeleportCmd.FilterTable;
		local IsFilter2 = length < 3 ? false : args[2].tolower() in TeleportCmd.FilterTable;
		
		local IsPosFilter1 = args[1].tolower() in TeleportCmd.PosFilterTable;
		local IsPosFilter2 = length < 3 ? false : args[2].tolower() in TeleportCmd.PosFilterTable;
		
		local Target1 = IsFilter1 || IsPosFilter1 ? args[1].tolower() : HelperLib.GetPlayerFromName(args[1]);
		local Target2 = null;
		if(length >= 3)
			Target2 = IsFilter2 || IsPosFilter2 ? args[2].tolower() : HelperLib.GetPlayerFromName(args[2]);
		
		if(length == 4)
		{
			local Pos = Player.GetOrigin();
			local NewPos = Pos;
			
			if(args[1][0] == '~')
			{
				NewPos.x += args[1].len() > 1 ? args[1].slice(1, args[1].len()).tofloat() : 0.0;
			}
			else
			{
				NewPos.x = args[1].tofloat();
			}
			
			if(args[2][0] == '~')
			{
				NewPos.y += args[2].len() > 1 ? args[2].slice(1, args[2].len()).tofloat() : 0.0;
			}
			else
			{
				NewPos.y = args[2].tofloat();
			}
			
			if(args[3][0] == '~')
			{
				NewPos.z += args[3].len() > 1 ? args[3].slice(1, args[3].len()).tofloat() : 0.0;
			}
			else
			{
				NewPos.z = args[3].tofloat();
			}
			
			Player.SetOrigin(NewPos);
			
			PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
		}
		else if(Target1 && length == 5)
		{
			local Pos = Player.GetOrigin();
			local NewPos = Pos;
			
			if(args[2][0] == '~')
			{
				NewPos.x += args[2].len() > 1 ? args[2].slice(1, args[2].len()).tofloat() : 0.0;
			}
			else
			{
				NewPos.x = args[2].tofloat();
			}
			
			if(args[3][0] == '~')
			{
				NewPos.y += args[3].len() > 1 ? args[3].slice(1, args[3].len()).tofloat() : 0.0;
			}
			else
			{
				NewPos.y = args[3].tofloat();
			}
			
			if(args[4][0] == '~')
			{
				NewPos.z += args[4].len() > 1 ? args[4].slice(1, args[4].len()).tofloat() : 0.0;
			}
			else
			{
				NewPos.z = args[4].tofloat();
			}
			
			if(IsFilter1)
			{
				switch(Target1)
				{
					case "all":
					{
						foreach(survivor in HelperLib.GetAliveSurvivors())
							survivor.SetOrigin(NewPos);
						
						PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "all", format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
						break;
					}
					case "l4d1":
					{
						foreach(survivor in HelperLib.GetL4D1Survivors())
							survivor.SetOrigin(NewPos);
						
						PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "l4d1", format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
						break;
					}
					case "bots":
					{
						foreach(survivor in HelperLib.GetAliveSurvivorBots())
							survivor.SetOrigin(NewPos);
							
						PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "bots", format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
						break;
					}
					case "me":
					{
						Player.SetOrigin(NewPos);
			
						PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
						break;
					}
				}
			}
			else
			{
				Target1.SetOrigin(NewPos);
				
				PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Target1.GetPlayerName(), format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
			}
		}
		else if (Target1 || Target2)
		{
			if(IsFilter1)
			{
				switch(Target1)
				{
					case "all":
					{
						if(IsFilter2)
						{
							switch(Target2)
							{
								case "all":
								{
									foreach(survivor in HelperLib.GetAliveSurvivors())
									{
										foreach(survivor2 in HelperLib.GetAliveSurvivors())
											survivor.SetOrigin(survivor2.GetOrigin());
									}
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "all", "all");
									break;
								}
								case "l4d1":
								{
									foreach(survivor in HelperLib.GetAliveSurvivors())
									{
										foreach(survivor2 in HelperLib.GetL4D1Survivors())
											survivor.SetOrigin(survivor2.GetOrigin());
									}
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "all", "l4d1");
									break;
								}
								case "bots":
								{
									foreach(survivor in HelperLib.GetAliveSurvivors())
									{
										foreach(survivor2 in HelperLib.GetAliveSurvivorBots())
											survivor.SetOrigin(survivor2.GetOrigin());
									}
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "all", "bots");
									break;
								}
								case "me":
								{
									foreach(survivor in HelperLib.GetAliveSurvivorBots())
										survivor.SetOrigin(Player.GetOrigin());
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "all", Player.GetPlayerName());
									break;
								}
							}
						}
						else if (IsPosFilter2)
						{
							switch(Target2)
							{
								case "look":
								{
									local NewPos = HelperLib.GetLookingPosition(Player);
									foreach(survivor in HelperLib.GetAliveSurvivors())
										survivor.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "all", format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
								case "start":
								{
									local NewPos = TeleportCmd.GetLocationOfStartCheckpoint();
									if(typeof(NewPos) != "Vector")
									{
										local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
										local Text;
										if (UserLan in TeleportCmd.Phrases.PosNotFound)
											Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.StartArea ? TeleportCmd.Phrases.StartArea[UserLan] : TeleportCmd.Phrases.StartArea.english);
										else 
											Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.StartArea ? TeleportCmd.Phrases.StartArea[UserLan] : TeleportCmd.Phrases.StartArea.english);
										
										PrintLib.PrintToChatEx(0.1, Player, Text);
										return;
									}
									
									foreach(survivor in HelperLib.GetAliveSurvivors())
										survivor.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "all", format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
								case "end":
								{
									local NewPos = TeleportCmd.GetLocationOfEndCheckpoint();
									if(typeof(NewPos) != "Vector")
									{
										local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
										local Text;
										if (UserLan in TeleportCmd.Phrases.PosNotFound)
											Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.EndArea ? TeleportCmd.Phrases.EndArea[UserLan] : TeleportCmd.Phrases.EndArea.english);
										else 
											Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.EndArea ? TeleportCmd.Phrases.EndArea[UserLan] : TeleportCmd.Phrases.EndArea.english);
										
										PrintLib.PrintToChatEx(0.1, Player, Text);
										return;
									}
									
									foreach(survivor in HelperLib.GetAliveSurvivors())
										survivor.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "all", format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
								case "finale":
								{
									local NewPos = TeleportCmd.GetLocationOfFinale();
									if(typeof(NewPos) != "Vector")
									{
										local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
										local Text;
										if (UserLan in TeleportCmd.Phrases.PosNotFound)
											Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.FinalArea ? TeleportCmd.Phrases.FinalArea[UserLan] : TeleportCmd.Phrases.FinalArea.english);
										else 
											Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.FinalArea ? TeleportCmd.Phrases.FinalArea[UserLan] : TeleportCmd.Phrases.FinalArea.english);
										
										PrintLib.PrintToChatEx(0.1, Player, Text);
										return;
									}
									
									foreach(survivor in HelperLib.GetAliveSurvivors())
										survivor.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "all", format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
							}
						}
						else
						{
							if(Target2)
							{
								foreach(survivor in HelperLib.GetAliveSurvivors())
									survivor.SetOrigin(Target2.GetOrigin());
								
								PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "all", Target2.GetPlayerName());
							}
							else if(length == 2)
							{
								foreach(survivor in HelperLib.GetAliveSurvivors())
									Player.SetOrigin(survivor.GetOrigin());
								
								PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), "all");
							}
							else
							{
								PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.NotFound, args[2]);
							}
						}
						break;
					}
					case "l4d1":
					{
						if(IsFilter2)
						{
							switch(Target2)
							{
								case "all":
								{
									foreach(survivor in HelperLib.GetL4D1Survivors())
									{
										foreach(survivor2 in HelperLib.GetAliveSurvivors())
											survivor.SetOrigin(survivor2.GetOrigin());
									}
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "l4d1", "all");
									break;
								}
								case "l4d1":
								{
									foreach(survivor in HelperLib.GetL4D1Survivors())
									{
										foreach(survivor2 in HelperLib.GetL4D1Survivors())
											survivor.SetOrigin(survivor2.GetOrigin());
									}
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "l4d1", "l4d1");
									break;
								}
								case "bots":
								{
									foreach(survivor in HelperLib.GetL4D1Survivors())
									{
										foreach(survivor2 in HelperLib.GetAliveSurvivorBots())
											survivor.SetOrigin(survivor2.GetOrigin());
									}
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "l4d1", "bots");
									break;
								}
								case "me":
								{
									foreach(survivor in HelperLib.GetL4D1Survivors())
										survivor.SetOrigin(Player.GetOrigin());
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "l4d1", Player.GetPlayerName());
									break;
								}
							}
						}
						else if (IsPosFilter2)
						{
							switch(Target2)
							{
								case "look":
								{
									local NewPos = GetLookingPosition(Player);
									foreach(survivor in HelperLib.GetL4D1Survivors())
										survivor.SetOrigin(NewPos);
										
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "l4d1", format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
								case "start":
								{
									local NewPos = TeleportCmd.GetLocationOfStartCheckpoint();
									if(typeof(NewPos) != "Vector")
									{
										local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
										local Text;
										if (UserLan in TeleportCmd.Phrases.PosNotFound)
											Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.StartArea ? TeleportCmd.Phrases.StartArea[UserLan] : TeleportCmd.Phrases.StartArea.english);
										else 
											Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.StartArea ? TeleportCmd.Phrases.StartArea[UserLan] : TeleportCmd.Phrases.StartArea.english);
										
										PrintLib.PrintToChatEx(0.1, Player, Text);
										return;
									}
									
									foreach(survivor in HelperLib.GetL4D1Survivors())
										survivor.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "l4d1", format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
								case "end":
								{
									local NewPos = TeleportCmd.GetLocationOfEndCheckpoint();
									if(typeof(NewPos) != "Vector")
									{
										local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
										local Text;
										if (UserLan in TeleportCmd.Phrases.PosNotFound)
											Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.EndArea ? TeleportCmd.Phrases.EndArea[UserLan] : TeleportCmd.Phrases.EndArea.english);
										else 
											Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.EndArea ? TeleportCmd.Phrases.EndArea[UserLan] : TeleportCmd.Phrases.EndArea.english);
										
										PrintLib.PrintToChatEx(0.1, Player, Text);
										return;
									}
									
									foreach(survivor in HelperLib.GetL4D1Survivors())
										survivor.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "l4d1", format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
								case "finale":
								{
									local NewPos = TeleportCmd.GetLocationOfFinale();
									if(typeof(NewPos) != "Vector")
									{
										local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
										local Text;
										if (UserLan in TeleportCmd.Phrases.PosNotFound)
											Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.FinalArea ? TeleportCmd.Phrases.FinalArea[UserLan] : TeleportCmd.Phrases.FinalArea.english);
										else 
											Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.FinalArea ? TeleportCmd.Phrases.FinalArea[UserLan] : TeleportCmd.Phrases.FinalArea.english);
										
										PrintLib.PrintToChatEx(0.1, Player, Text);
										return;
									}
									
									foreach(survivor in HelperLib.GetL4D1Survivors())
										survivor.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "l4d1", format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
							}
						}
						else
						{
							if(Target2)
							{
								foreach(survivor in HelperLib.GetL4D1Survivors())
									survivor.SetOrigin(Target2.GetOrigin());
								
								PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "l4d1", Target2.GetPlayerName());
							}
							else if (length == 2)
							{
								foreach(survivor in HelperLib.GetL4D1Survivors())
									Player.SetOrigin(survivor.GetOrigin());
								
								PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), "l4d1");
							}
							else
							{
								PrintLib.TPrintToChatEx(0.1, Player, TeleportCmd.Phrases.NotFound, args[2]);
							}
						}
						break;
					}
					case "bots":
					{
						if(IsFilter2)
						{
							switch(Target2)
							{
								case "all":
								{
									foreach(survivor in HelperLib.GetAliveSurvivorBots())
									{
										foreach(survivor2 in HelperLib.GetAliveSurvivors())
											survivor.SetOrigin(survivor2.GetOrigin());
									}
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "bots", "all");
									break;
								}
								case "l4d1":
								{
									foreach(survivor in HelperLib.GetAliveSurvivorBots())
									{
										foreach(survivor2 in HelperLib.GetL4D1Survivors())
											survivor.SetOrigin(survivor2.GetOrigin());
									}
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "bots", "l4d1");
									break;
								}
								case "bots":
								{
									foreach(survivor in HelperLib.GetAliveSurvivorBots())
									{
										foreach(survivor2 in HelperLib.GetAliveSurvivorBots())
											survivor.SetOrigin(survivor2.GetOrigin());
									}
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "bots", "bots");
									break;
								}
								case "me":
								{
									foreach(survivor in HelperLib.GetAliveSurvivorBots())
										survivor.SetOrigin(Player.GetOrigin());
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "bots", Player.GetPlayerName());
									break;
								}
							}
						}
						else if (IsPosFilter2)
						{
							switch(Target2)
							{
								case "look":
								{
									local NewPos = GetLookingPosition(Player);
									foreach(survivor in HelperLib.GetAliveSurvivorBots())
										survivor.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "bots", format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
								case "start":
								{
									local NewPos = TeleportCmd.GetLocationOfStartCheckpoint();
									if(typeof(NewPos) != "Vector")
									{
										local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
										local Text;
										if (UserLan in TeleportCmd.Phrases.PosNotFound)
											Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.StartArea ? TeleportCmd.Phrases.StartArea[UserLan] : TeleportCmd.Phrases.StartArea.english);
										else 
											Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.StartArea ? TeleportCmd.Phrases.StartArea[UserLan] : TeleportCmd.Phrases.StartArea.english);
										
										PrintLib.PrintToChatEx(0.1, Player, Text);
										return;
									}
									
									foreach(survivor in HelperLib.GetAliveSurvivorBots())
										survivor.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "bots", format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
								case "end":
								{
									local NewPos = TeleportCmd.GetLocationOfEndCheckpoint();
									if(typeof(NewPos) != "Vector")
									{
										local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
										local Text;
										if (UserLan in TeleportCmd.Phrases.PosNotFound)
											Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.EndArea ? TeleportCmd.Phrases.EndArea[UserLan] : TeleportCmd.Phrases.EndArea.english);
										else 
											Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.EndArea ? TeleportCmd.Phrases.EndArea[UserLan] : TeleportCmd.Phrases.EndArea.english);
										
										PrintLib.PrintToChatEx(0.1, Player, Text);
										return;
									}
									
									foreach(survivor in HelperLib.GetAliveSurvivorBots())
										survivor.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "bots", format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
								case "finale":
								{
									local NewPos = TeleportCmd.GetLocationOfFinale();
									if(typeof(NewPos) != "Vector")
									{
										local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
										local Text;
										if (UserLan in TeleportCmd.Phrases.PosNotFound)
											Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.FinalArea ? TeleportCmd.Phrases.FinalArea[UserLan] : TeleportCmd.Phrases.FinalArea.english);
										else 
											Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.FinalArea ? TeleportCmd.Phrases.FinalArea[UserLan] : TeleportCmd.Phrases.FinalArea.english);
										
										PrintLib.PrintToChatEx(0.1, Player, Text);
										return;
									}
									
									foreach(survivor in HelperLib.GetAliveSurvivorBots())
										survivor.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "bots", format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
							}
						}
						else
						{
							if(Target2)
							{
								foreach(survivor in HelperLib.GetAliveSurvivorBots())
									survivor.SetOrigin(Target2.GetOrigin());
								
								PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, "bots", Target2.GetPlayerName());
							}
							else if (length == 2)
							{
								foreach(survivor in HelperLib.GetAliveSurvivorBots())
									Player.SetOrigin(survivor.GetOrigin());
								
								PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), "bots");
							}
							else
							{
								PrintLib.TPrintToChatEx(0.1, Player, TeleportCmd.Phrases.NotFound, args[2]);
							}
						}
						break;
					}
					case "me":
					{
						if(IsFilter2)
						{
							switch(Target2)
							{
								case "all":
								{
									foreach(survivor in HelperLib.GetAliveSurvivors())
										Player.SetOrigin(survivor.GetOrigin());
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), "all");
									break;
								}
								case "l4d1":
								{
									foreach(survivor in HelperLib.GetL4D1Survivors())
										Player.SetOrigin(survivor.GetOrigin());
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), "l4d1");
									break;
								}
								case "bots":
								{
									foreach(survivor in HelperLib.GetAliveSurvivorBots())
										Player.SetOrigin(survivor.GetOrigin());
										
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), "bots");
									break;
								}
								case "me":
								{
									Player.SetOrigin(Player.GetOrigin());
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), Player.GetPlayerName());
									break;
								}
							}
						}
						else if (IsPosFilter2)
						{
							switch(Target2)
							{
								case "look":
								{
									local NewPos = GetLookingPosition(Player);
									Player.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
								case "start":
								{
									local NewPos = TeleportCmd.GetLocationOfStartCheckpoint();
									if(typeof(NewPos) != "Vector")
									{
										local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
										local Text;
										if (UserLan in TeleportCmd.Phrases.PosNotFound)
											Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.StartArea ? TeleportCmd.Phrases.StartArea[UserLan] : TeleportCmd.Phrases.StartArea.english);
										else 
											Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.StartArea ? TeleportCmd.Phrases.StartArea[UserLan] : TeleportCmd.Phrases.StartArea.english);
										
										PrintLib.PrintToChatEx(0.1, Player, Text);
										return;
									}
									
									Player.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
								case "end":
								{
									local NewPos = TeleportCmd.GetLocationOfEndCheckpoint();
									if(typeof(NewPos) != "Vector")
									{
										local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
										local Text;
										if (UserLan in TeleportCmd.Phrases.PosNotFound)
											Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.EndArea ? TeleportCmd.Phrases.EndArea[UserLan] : TeleportCmd.Phrases.EndArea.english);
										else 
											Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.EndArea ? TeleportCmd.Phrases.EndArea[UserLan] : TeleportCmd.Phrases.EndArea.english);
										
										PrintLib.PrintToChatEx(0.1, Player, Text);
										return;
									}
									
									Player.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
								case "finale":
								{
									local NewPos = TeleportCmd.GetLocationOfFinale();
									if(typeof(NewPos) != "Vector")
									{
										local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
										local Text;
										if (UserLan in TeleportCmd.Phrases.PosNotFound)
											Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.FinalArea ? TeleportCmd.Phrases.FinalArea[UserLan] : TeleportCmd.Phrases.FinalArea.english);
										else 
											Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.FinalArea ? TeleportCmd.Phrases.FinalArea[UserLan] : TeleportCmd.Phrases.FinalArea.english);
										
										PrintLib.PrintToChatEx(0.1, Player, Text);
										return;
									}
									
									Player.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
							}
						}
						else
						{
							if(Target2)
							{
								Player.SetOrigin(Target2.GetOrigin());
								
								PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), Target2.GetPlayerName());
							}
							else if (length == 2)
							{
								Player.SetOrigin(Player.GetOrigin());
								
								PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), Player.GetPlayerName());
							}
							else
							{
								PrintLib.TPrintToChatEx(0.1, Player, TeleportCmd.Phrases.NotFound, args[2]);
							}
						}
						break;
					}
				}
			}
			else //Target1 is not a filter
			{
				if (length == 2)
				{
					if (IsPosFilter1)
					{
						switch(Target1)
						{
							case "look":
							{
								local NewPos = GetLookingPosition(Player);
								Player.SetOrigin(NewPos);
								
								PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
								break;
							}
							case "start":
							{
								local NewPos = TeleportCmd.GetLocationOfStartCheckpoint();
								if(typeof(NewPos) != "Vector")
								{
									local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
									local Text;
									if (UserLan in TeleportCmd.Phrases.PosNotFound)
										Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.StartArea ? TeleportCmd.Phrases.StartArea[UserLan] : TeleportCmd.Phrases.StartArea.english);
									else 
										Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.StartArea ? TeleportCmd.Phrases.StartArea[UserLan] : TeleportCmd.Phrases.StartArea.english);
									
									PrintLib.PrintToChatEx(0.1, Player, Text);
									return;
								}
								
								Player.SetOrigin(NewPos);
								
								PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
								break;
							}
							case "end":
							{
								local NewPos = TeleportCmd.GetLocationOfEndCheckpoint();
								if(typeof(NewPos) != "Vector")
								{
									local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
									local Text;
									if (UserLan in TeleportCmd.Phrases.PosNotFound)
										Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.EndArea ? TeleportCmd.Phrases.EndArea[UserLan] : TeleportCmd.Phrases.EndArea.english);
									else 
										Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.EndArea ? TeleportCmd.Phrases.EndArea[UserLan] : TeleportCmd.Phrases.EndArea.english);
									
									PrintLib.PrintToChatEx(0.1, Player, Text);
									return;
								}
								
								Player.SetOrigin(NewPos);
								
								PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
								break;
							}
							case "finale":
							{
								local NewPos = TeleportCmd.GetLocationOfFinale();
								if(typeof(NewPos) != "Vector")
								{
									local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
									local Text;
									if (UserLan in TeleportCmd.Phrases.PosNotFound)
										Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.FinalArea ? TeleportCmd.Phrases.FinalArea[UserLan] : TeleportCmd.Phrases.FinalArea.english);
									else 
										Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.FinalArea ? TeleportCmd.Phrases.FinalArea[UserLan] : TeleportCmd.Phrases.FinalArea.english);
									
									PrintLib.PrintToChatEx(0.1, Player, Text);
									return;
								}
								
								Player.SetOrigin(NewPos);
								
								PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
								break;
							}
						}
					}
					else if(Target1)
					{
						Player.SetOrigin(Target1.GetOrigin());
						
						PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Player.GetPlayerName(), Target1.GetPlayerName());
					}
					else
					{
						PrintLib.TPrintToChatEx(0.1, Player, TeleportCmd.Phrases.NotFound, args[1]);
					}
				}
				else
				{
					if(Target1 && !IsPosFilter1)
					{
						if(IsFilter2)
						{
							switch(Target2)
							{
								case "all":
								{
									foreach(survivor in HelperLib.GetAliveSurvivors())
										Target1.SetOrigin(survivor.GetOrigin());
										
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Target1.GetPlayerName(), "all");
									break;
								}
								case "l4d1":
								{
									foreach(survivor in HelperLib.GetL4D1Survivors())
										Target1.SetOrigin(survivor.GetOrigin());
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Target1.GetPlayerName(), "l4d1");
									break;
								}
								case "bots":
								{
									foreach(survivor in HelperLib.GetAliveSurvivorBots())
										Target1.SetOrigin(survivor.GetOrigin());
										
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Target1.GetPlayerName(), "bots");
									break;
								}
								case "me":
								{
									Target1.SetOrigin(Player.GetOrigin());
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Target1.GetPlayerName(), Player.GetPlayerName());
									break;
								}
							}
						}
						else if (IsPosFilter2)
						{
							switch(Target2)
							{
								case "look":
								{
									local NewPos = GetLookingPosition(Player);
									Target1.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Target1.GetPlayerName(), format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
								case "start":
								{
									local NewPos = TeleportCmd.GetLocationOfStartCheckpoint();
									if(typeof(NewPos) != "Vector")
									{
										local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
										local Text;
										if (UserLan in TeleportCmd.Phrases.PosNotFound)
											Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.StartArea ? TeleportCmd.Phrases.StartArea[UserLan] : TeleportCmd.Phrases.StartArea.english);
										else 
											Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.StartArea ? TeleportCmd.Phrases.StartArea[UserLan] : TeleportCmd.Phrases.StartArea.english);
										
										PrintLib.PrintToChatEx(0.1, Player, Text);
										return;
									}
									
									Target1.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Target1.GetPlayerName(), format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
								case "end":
								{
									local NewPos = TeleportCmd.GetLocationOfEndCheckpoint();
									if(typeof(NewPos) != "Vector")
									{
										local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
										local Text;
										if (UserLan in TeleportCmd.Phrases.PosNotFound)
											Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.EndArea ? TeleportCmd.Phrases.EndArea[UserLan] : TeleportCmd.Phrases.EndArea.english);
										else 
											Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.EndArea ? TeleportCmd.Phrases.EndArea[UserLan] : TeleportCmd.Phrases.EndArea.english);
										
										PrintLib.PrintToChatEx(0.1, Player, Text);
										return;
									}
									
									Target1.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Target1.GetPlayerName(), format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
								case "finale":
								{
									local NewPos = TeleportCmd.GetLocationOfFinale();
									if(typeof(NewPos) != "Vector")
									{
										local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
										local Text;
										if (UserLan in TeleportCmd.Phrases.PosNotFound)
											Text = format(TeleportCmd.Phrases.PosNotFound[UserLan], UserLan in TeleportCmd.Phrases.FinalArea ? TeleportCmd.Phrases.FinalArea[UserLan] : TeleportCmd.Phrases.FinalArea.english);
										else 
											Text = format(TeleportCmd.Phrases.PosNotFound.english, UserLan in TeleportCmd.Phrases.FinalArea ? TeleportCmd.Phrases.FinalArea[UserLan] : TeleportCmd.Phrases.FinalArea.english);
										
										PrintLib.PrintToChatEx(0.1, Player, Text);
										return;
									}
									
									Target1.SetOrigin(NewPos);
									
									PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Target1.GetPlayerName(), format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z));
									break;
								}
							}
						}
						else if(Target2)
						{
							Target1.SetOrigin(Target2.GetOrigin());
							
							PrintLib.TPrintToChatAllEx(0.1, TeleportCmd.Phrases.Teleport, Target1.GetPlayerName(), Target2.GetPlayerName());
						}
						else
						{
							PrintLib.TPrintToChatEx(0.1, Player, TeleportCmd.Phrases.NotFound, args[2]);
						}
					}
					else
					{
						PrintLib.TPrintToChatEx(0.1, Player, TeleportCmd.Phrases.NotFound, args[1]);
					}
				}
			}
		}
		else
		{
			PrintLib.TPrintToChatEx(0.1, Player, TeleportCmd.Phrases.NotFound, args[1]);
		}
	}
}