/*
	Admin Commands - Teleport by skysky199 (STEAM_1:0:56199937)
*/

if("Teleport" in AdminCommands.Phrases)
	return;

::AdminCommands.Phrases.Teleport <-
{
	Teleport = 
	{
		english = "{orange}Admin Commands{default}: Teleported %s to %s."
		tchinese = "{orange}Admin Commands{default}: 已傳送 %s 到 %s"
		schinese = "{orange}Admin Commands{default}: 已传送 %s 到 %s"
	}
	NotFound =
	{
		english = "{orange}Admin Commands{default}: Error! Unable to find the target %s."
		tchinese = "{orange}Admin Commands{default}: 錯誤! 找不到目標 %s"
		schinese = "{orange}Admin Commands{default}: 错误! 找不到目标 %s"
	}
	PosNotFound =
	{
		english = "{orange}Admin Commands{default}: Error! Unable to find the location of %s."
		tchinese = "{orange}Admin Commands{default}: 錯誤! 找不到 %s 的位置"
		schinese = "{orange}Admin Commands{default}: 错误! 找不到 %s 的位置"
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
	RescueVehicle = 
	{
		english = "Rescue Vehicle"
		tchinese = "救援載具"
		schinese = "救援载具"
	}
	BattleArea = 
	{
		english = "Crescendo Event Area"
		tchinese = "事件區域"
		schinese = "事件区域"
	}
	LookingPos =
	{
		english = "Looking Position"
		tchinese = "看的位置"
		schinese = "看的位置"
	}
}

::AdminCommands.LoadPhrases_Teleport <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_Teleport");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_Teleport", AdminCommands.Phrases.Teleport);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.Teleport)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.Teleport[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.Teleport[name][lang];
					}
					else
						AdminCommands.Phrases.Teleport[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.Teleport)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.Teleport[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_Teleport;
}

::AdminCommands.LoadPhrases_Teleport();

::AdminCommands.GetLocationOfStartCheckpoint <- function(ret)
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
	
	ret.append(Pos);
	
	return Nums == 0 ? false : true;
}

::AdminCommands.GetLocationOfEndCheckpoint <- function(ret)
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
	
	ret.append(Pos);
	
	return Nums == 0 ? false : true;
}

::AdminCommands.GetLocationOfFinale <- function(ret)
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
	
	ret.append(Pos);
	
	return Nums == 0 ? false : true;
}

::AdminCommands.GetLocationOfBattlefield <- function(ret)
{
	local Areas = {};
	local Pos = Vector(0,0,0);
	local Center = Vector(0,0,0);
	local Nums = 0;
	
	NavMesh.GetAllAreas(Areas);
	
	foreach(area in Areas)
	{
		if(area.HasSpawnAttributes(TERROR_NAV_BATTLEFIELD))
		{
			Pos += area.GetCenter();
			Nums++;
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
	
	ret.append(Pos);
	
	return Nums == 0 ? false : true;
}

::AdminCommands.GetLocationOfRescueVehicle <- function(ret)
{
	if(!(IsMissionFinalMap() || Entities.FindByClassname(null, "env_outtro_stats") || Entities.FindByClassname(null, "trigger_finale")))
	{
		ret.append(Vector(0,0,0));
		return false;
	}
	
	local entity = null;
	local entity_pos = Vector(0,0,0);
	local navtbl = {};
	local Pos = Vector(0,0,0);
	local Nums = 0;
	local Areas = {};
	
	NavMesh.GetAllAreas(Areas);
	
	foreach(area in Areas)
	{
		if(area.HasSpawnAttributes(TERROR_NAV_RESCUE_VEHICLE))
		{
			Pos += area.GetCenter();
			Nums++;
		}
	}
	
	if (!Nums)
	{
		while ((entity = Entities.FindByClassname(entity, "trigger_escape")))
		{
			entity_pos = entity.GetOrigin();
			entity_pos.z += 50.0;
			NavMesh.GetNavAreasInRadius(entity_pos, 250.0, navtbl);
			
			foreach(navArea in navtbl)
			{
				Pos += navArea.GetCenter();
				Nums++;
			}
			
			if(Nums)
				break;
		}
	}
	
	if (!Nums)
	{
		while (entity = Entities.FindByClassname(entity, "trigger_multiple"))
		{
			if(NetProps.GetPropInt(entity, "m_iEntireTeam") != 2)
				continue;
			
			entity_pos = entity.GetOrigin();
			entity_pos.z += 50.0;
			NavMesh.GetNavAreasInRadius(entity_pos, 250.0, navtbl);
			foreach(navArea in navtbl)
			{
				Pos += navArea.GetCenter();
				Nums++;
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
	
	ret.append(Pos);
	
	return Nums == 0 ? false : true;
}

::AdminCommands.Functions.Teleport <- function(player, target, location = null)
{
	if(location != null)
	{
		player.SetOrigin(location);
		
		return;
	}
	
	if(player == target)
		return;
	
	player.SetOrigin(target.GetOrigin());
	
	if (AdminCommands.Settings.PrintMessage & 1024)
	{
		local player_name = player.GetClassname() == "player" ? player.GetPlayerName() : "\"" +  player.GetClassname() + "\"";
		local target_name = target.GetClassname() == "player" ? target.GetPlayerName() : "\"" + target.GetClassname() + "\"";
		
		PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Teleport.Teleport, player_name, target_name);
	}
}

::EventLib.OnChatTriggers.Player.AdminCommands_Teleport <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "tp" || cmd == "teleport")
	{
		if (!AdminCommands.HasAdminFlags(Player, "btz", "tp"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: tp <target/position> [target/position]");
				break;
			}
			case 2:
			{
				switch(args[1].tolower())
				{
					case "start":
					{
						local pos = [];
						
						if(AdminCommands.GetLocationOfStartCheckpoint(pos))
						{
							AdminCommands.Functions.Teleport(Player, 0, pos.pop());
							
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.Teleport, Player.GetPlayerName(), PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.StartArea));
							}
						}
						else
						{
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.PosNotFound, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.StartArea));
							}
						}
						
						break;
					}
					case "end":
					{
						local pos = [];
						
						if(AdminCommands.GetLocationOfEndCheckpoint(pos))
						{
							AdminCommands.Functions.Teleport(Player, 0, pos.pop());
							
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.Teleport, Player.GetPlayerName(), PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.EndArea));
							}
						}
						else
						{
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.PosNotFound, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.EndArea));
							}
						}
						
						break;
					}
					case "final": case "finale":
					{
						local pos = [];
						
						if(AdminCommands.GetLocationOfFinale(pos))
						{
							AdminCommands.Functions.Teleport(Player, 0, pos.pop());
							
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.Teleport, Player.GetPlayerName(), PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.FinalArea));
							}
						}
						else
						{
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.PosNotFound, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.FinalArea));
							}
						}
						break;
					}
					case "rescue":
					{
						local pos = [];
						
						if(AdminCommands.GetLocationOfRescueVehicle(pos))
						{
							AdminCommands.Functions.Teleport(Player, 0, pos.pop());
							
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.Teleport, Player.GetPlayerName(), PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.RescueVehicle));
							}
						}
						else
						{
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.PosNotFound, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.RescueVehicle));
							}
						}
						
						break;
					}
					case "battle": case "crescendo": case "event":
					{
						local pos = [];
						
						if(AdminCommands.GetLocationOfBattlefield(pos))
						{
							AdminCommands.Functions.Teleport(Player, 0, pos.pop());
							
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.Teleport, Player.GetPlayerName(), PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.BattleArea));
							}
						}
						else
						{
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.PosNotFound, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.BattleArea));
							}
						}
						
						break;
					}
					case "look":
					{
						local pos = HelperLib.GetLookingPosition(Player);
						
						if(pos != null)
						{
							AdminCommands.Functions.Teleport(Player, 0, pos);
							
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.Teleport, Player.GetPlayerName(), PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.LookingPos));
							}
						}
						else
						{
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.PosNotFound, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.LookingPos));
							}
						}
						
						break;
					}
					default:
					{
						local clients = [];
						local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
						
						if(!clients.len())
						{
							if (!IsFilter && (AdminCommands.Settings.PrintMessage & 1024))
								PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
							return;
						}
						
						foreach(idx, client in clients)
						{
							AdminCommands.Functions.Teleport(Player, client);
						}
						break;
					}
				}
				
				break;
			}
			case 3:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 1024))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
						
				switch(args[2].tolower())
				{
					case "start":
					{
						local pos = [];
						
						if(AdminCommands.GetLocationOfStartCheckpoint(pos))
						{
							pos = pos.pop();
							foreach(idx, client in clients)
							{
								AdminCommands.Functions.Teleport(client, 0, pos);
									
								if (AdminCommands.Settings.PrintMessage & 1024)
								{
									local client_name = client.GetClassname() == "player" ? client.GetPlayerName() : "\"" + client.GetClassname() + "\"";
									foreach(human in HelperLib.GetHumans())
										PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.Teleport, client_name, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.StartArea));
								}
							}
						}
						else
						{
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.PosNotFound, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.StartArea));
							}
						}
						break;
					}
					case "end":
					{
						local pos = [];
						
						if(AdminCommands.GetLocationOfEndCheckpoint(pos))
						{
							pos = pos.pop();
							foreach(idx, client in clients)
							{
								AdminCommands.Functions.Teleport(client, 0, pos);
									
								if (AdminCommands.Settings.PrintMessage & 1024)
								{
									local client_name = client.GetClassname() == "player" ? client.GetPlayerName() : "\"" + client.GetClassname() + "\"";
									foreach(human in HelperLib.GetHumans())
										PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.Teleport, client_name, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.EndArea));
								}
							}
						}
						else
						{
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.PosNotFound, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.EndArea));
							}
						}
						break;
					}
					case "final": case "finale":
					{
						local pos = [];
						
						if(AdminCommands.GetLocationOfFinale(pos))
						{
							pos = pos.pop();
							foreach(idx, client in clients)
							{
								AdminCommands.Functions.Teleport(client, 0, pos);
									
								if (AdminCommands.Settings.PrintMessage & 1024)
								{
									local client_name = client.GetClassname() == "player" ? client.GetPlayerName() : "\"" + client.GetClassname() + "\"";
									foreach(human in HelperLib.GetHumans())
										PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.Teleport, client_name, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.FinalArea));
								}
							}
						}	
						else
						{
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.PosNotFound, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.FinalArea));
							}
						}
						break;
					}
					case "rescue":
					{
						local pos = [];
						
						if(AdminCommands.GetLocationOfRescueVehicle(pos))
						{
							pos = pos.pop();
							foreach(idx, client in clients)
							{
								AdminCommands.Functions.Teleport(client, 0, pos);
									
								if (AdminCommands.Settings.PrintMessage & 1024)
								{
									local client_name = client.GetClassname() == "player" ? client.GetPlayerName() : "\"" + client.GetClassname() + "\"";
									foreach(human in HelperLib.GetHumans())
										PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.Teleport, client_name, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.RescueVehicle));
								}
							}
						}	
						else
						{
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.PosNotFound, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.RescueVehicle));
							}
						}
						break;
					}
					case "battle": case "crescendo": case "event":
					{
						local pos = [];
						
						if(AdminCommands.GetLocationOfFinale(pos))
						{
							pos = pos.pop();
							
							foreach(idx, client in clients)
							{
								AdminCommands.Functions.Teleport(client, 0, pos);
									
								if (AdminCommands.Settings.PrintMessage & 1024)
								{
									local client_name = client.GetClassname() == "player" ? client.GetPlayerName() : "\"" + client.GetClassname() + "\"";
									foreach(human in HelperLib.GetHumans())
										PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.Teleport, client_name, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.BattleArea));
								}
							}
						}	
						else
						{
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.PosNotFound, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.BattleArea));
							}
						}
						break;
					}
					case "look":
					{
						local pos = HelperLib.GetLookingPosition(Player);
						
						if(pos != null)
						{
							foreach(idx, client in clients)
							{
								AdminCommands.Functions.Teleport(client, 0, pos);
									
								if (AdminCommands.Settings.PrintMessage & 1024)
								{
									local client_name = client.GetClassname() == "player" ? client.GetPlayerName() : "\"" + client.GetClassname() + "\"";
									foreach(human in HelperLib.GetHumans())
										PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.Teleport, client_name, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.LookingPos));
								}
							}
						}	
						else
						{
							if (AdminCommands.Settings.PrintMessage & 1024)
							{
								foreach(human in HelperLib.GetHumans())
									PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.PosNotFound, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.LookingPos));
							}
						}
						
						break;
					}
					default:
					{
						local clients2 = [];
						local IsFilter2 = FilterLib.GetTargetArray(Player, args[2], clients2);
						
						if(!clients2.len())
						{
							if (!IsFilter2 && (AdminCommands.Settings.PrintMessage & 1024))
								PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
							break;
						}
						
						foreach(idx, client in clients)
						{
							foreach(idx2, client2 in clients2)
							{
								AdminCommands.Functions.Teleport(client, client2);
							}
						}
						
						break;
					}
				}
				
				break;
			}
			case 4:
			{
				local Pos = Player.GetOrigin();
				local NewPos = Pos;
				try
				{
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
				}
				catch(a)
				{
					EventLib.OnChatTriggers.Player.AdminCommands_Teleport(Player, PlayerID, args, length-1, text);
					break;
				}
				
				AdminCommands.Functions.Teleport(Player, 0, NewPos);
				
				if (AdminCommands.Settings.PrintMessage & 1024)
				{
					local player_name = Player.GetPlayerName();
					
					PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Teleport.Teleport, player_name, "\"" + format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z) + "\"");
				}
				
				break;
			}
			case 5:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 1024))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					local Pos = client.GetOrigin();
					local NewPos = Pos;
					
					try
					{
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
					}
					catch(a)
					{
						EventLib.OnChatTriggers.Player.AdminCommands_Teleport(Player, PlayerID, args, length-1, text);
						break;
					}
					
					AdminCommands.Functions.Teleport(client, 0, NewPos);
					
					if (AdminCommands.Settings.PrintMessage & 1024)
					{
						local client_name = client.GetClassname() == "player" ? client.GetPlayerName() : "\"" + client.GetClassname() + "\"";
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Teleport.Teleport, client_name, "\"" + format("%.2f %.2f %.2f", NewPos.x, NewPos.y, NewPos.z) + "\"");
					}
				}
				break;
			}
			default:
			{
				EventLib.OnChatTriggers.Player.AdminCommands_Teleport(Player, PlayerID, args, 3, text);
				break;
			}
		}
	}
	else if (cmd == "warp")
	{
		if (!AdminCommands.HasAdminFlags(Player, "btz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				EventLib.OnChatTriggers.Player.AdminCommands_Teleport (Player, PlayerID, ["tp", "@s", "@me"], 3, text);
				break;
			}
			case 2:
			{
				local new = [];
				new.append("tp");
				new.append(args[1]);
				new.append("@me");
				
				EventLib.OnChatTriggers.Player.AdminCommands_Teleport (Player, PlayerID, new, 3, text);
				break;
			}
			default:
			{
				local new = args;
				new[0] = "tp";
				
				EventLib.OnChatTriggers.Player.AdminCommands_Teleport (Player, PlayerID, new, length, text);
				break;
			}
		}
	}
	else if (cmd == "warp_here")
	{
		if (!AdminCommands.HasAdminFlags(Player, "btz", "warp"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				EventLib.OnChatTriggers.Player.AdminCommands_Teleport (Player, PlayerID, ["tp", "@me", "look"], 3, text);
				break;
			}
			default:
			{
				local new = [];
				new.append("tp");
				new.append(args[1]);
				new.append("look");
				
				EventLib.OnChatTriggers.Player.AdminCommands_Teleport (Player, PlayerID, new, 3, text);
				break;
			}
		}
	}
	else if (cmd == "warp_saferoom")
	{
		if (!AdminCommands.HasAdminFlags(Player, "btz", "warp"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		local SafeRoom = null;
		
		local mapname = Director.GetMapName().tolower();
			
		if ( mapname == "c1m1_hotel")
			SafeRoom = Vector(2031.436035, 4465.583984, 1184.031250);
		else if ( mapname == "c3m1_plankcountry")
			SafeRoom = Vector(-2666.985352, 460.419403, 56.031250);
		else if ( mapname == "c4m1_milltown_a")
			SafeRoom = Vector(3911.232422, -1564.834961, 232.281250);
		else if ( mapname == "c4m3_sugarmill_b")
			SafeRoom = Vector(3668.776123, -1693.819092, 232.281250);
		else if ( mapname == "c5m4_quarter")
			SafeRoom = Vector(1476.493408, -3572.280518, 64.031250);
		else if ( mapname == "c8m3_sewers")
			SafeRoom = Vector(12362.519531, 12528.189453, 16.031250);
		else if ( mapname == "c10m2_drainage")
			SafeRoom = Vector(-8597.331055, -5553.929688, -30.968748);
		else if ( mapname == "c10m3_ranchhouse")
			SafeRoom = Vector(-2563.044678, -43.700687, 160.031250);
		else if ( mapname == "c12m1_hilltop")
			SafeRoom = Vector(-6610.457520, -6730.503906, 348.031250);
		else if ( mapname == "c13m3_memorialbridge")
			SafeRoom = Vector(6117.068848, -6170.154785, 386.031250);
		else
		{
			foreach(landmark in HelperLib.GetEntities("info_landmark"))
			{
				if (GetFlowPercentForPosition(landmark.GetOrigin(), false) >= 50.0)
				{
					foreach(saferoomDoor in HelperLib.GetEntities("prop_door_rotating_checkpoint"))
					{
						if ((saferoomDoor.GetOrigin() - landmark.GetOrigin()).Length() < 2000.0)
						{
							SafeRoom = landmark.GetOrigin();
							break;
						}
					}
				}
				
				if(SafeRoom != null)
					break;
			}
		}
		
		if(SafeRoom == null)
		{
			if (AdminCommands.Settings.PrintMessage & 1024)
			{
				foreach(human in HelperLib.GetHumans())
					PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.PosNotFound, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.EndArea));
			}
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				AdminCommands.Functions.Teleport(Player, 0, SafeRoom);
					
				if (AdminCommands.Settings.PrintMessage & 1024)
				{
					foreach(human in HelperLib.GetHumans())
						PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.Teleport, Player.GetPlayerName(), PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.EndArea));
				}
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 1024))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					AdminCommands.Functions.Teleport(client, 0, SafeRoom);
						
					if (AdminCommands.Settings.PrintMessage & 1024)
					{
						local client_name = client.GetClassname() == "player" ? client.GetPlayerName() : "\"" + client.GetClassname() + "\"";
						foreach(human in HelperLib.GetHumans())
							PrintLib.TPrintToChatEx(0.1, human, AdminCommands.Phrases.Teleport.Teleport, client_name, PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Teleport.EndArea));
					}
				}
				break;
			}
		}
	}
	else if (cmd == "warp_finale")
	{
		if (!AdminCommands.HasAdminFlags(Player, "btz", "warp"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		Director.WarpAllSurvivorsToFinale();
	}
	else if (cmd == "warp_checkpoint")
	{
		if (!AdminCommands.HasAdminFlags(Player, "btz", "warp"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		Director.WarpAllSurvivorsToCheckpoint();
	}
	else if (cmd == "warp_battlefield")
	{
		if (!AdminCommands.HasAdminFlags(Player, "btz", "warp"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		Director.WarpAllSurvivorsToBattlefield();
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Teleport <- function(Player, PlayerID, args, length, text)
{
	EventLib.OnChatTriggers.Player.AdminCommands_Teleport(Player, PlayerID, args, length, text);
}