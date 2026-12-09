/*
	Admin Commands - Ban by skysky199 (STEAM_1:0:56199937)
*/

if ("Ban" in AdminCommands.Phrases)
	return;

::AdminCommands.Phrases.Ban <-
{
	BanTarget = 
	{
		english = "{orange}Admin Commands{default}: Permanently banned player %s."
		tchinese = "{orange}Admin Commands{default}: 已永久封鎖玩家 %s"
		schinese = "{orange}Admin Commands{default}: 已永久封禁玩家 %s"
		koreana = "{orange}Admin Commands{default}: 플레이어 %s 님을 영구히 차단했습니다"
		japanese = "{orange}Admin Commands{default}: プレイヤー %s を永久BANしました"
		russian = "{orange}Admin Commands{default}: Игрок %s забанен навсегда"
		vietnamese = "{orange}Admin Commands{default}: Đã cấm vĩnh viễn người chơi %s"
	}
	BanTargetReason = 
	{
		english = "{orange}Admin Commands{default}: Permanently banned player %s (Reason: %s)"
		tchinese = "{orange}Admin Commands{default}: 已永久封鎖玩家 %s (原因: %s)"
		schinese = "{orange}Admin Commands{default}: 已永久封禁玩家 %s (原因: %s)"
		koreana = "{orange}Admin Commands{default}: 플레이어 %s 님을 영구히 차단했습니다 (이유 : %s)"
		japanese = "{orange}Admin Commands{default}: プレイヤー %s を永久BANしました (理由: %s)"
		russian = "{orange}Admin Commands{default}: Игрок %s забанен навсегда (Причина: %s)"
		vietnamese = "{orange}Admin Commands{default}: Đã cấm vĩnh viễn người chơi %s (Lý do: %s)"
	}
}
::AdminCommands.LoadPhrases_Ban <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_Ban");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_Ban", AdminCommands.Phrases.Ban);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.Ban)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.Ban[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.Ban[name][lang];
					}
					else
						AdminCommands.Phrases.Ban[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.Ban)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.Ban[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_Ban;
}

::AdminCommands.Banned <- {}

::AdminCommands.LoadBanned <- function()
{
	local Table = HelperLib.LoadTable("AdminCommands/banned");
	
	if(Table == null)
	{
		StringToFile("AdminCommands/banned.tbl", "{\n//[\"STEAM_x:x:xxxxxxx\"] = 0,\n}\n");
		return;
	}
	
	foreach(id, time in Table)
	{
		SendToServerConsole("banid " + time.tostring() + " " + id);
		if(time.tofloat() == 0.0)
		{
			printl("Baned " + id + ".");
			AdminCommands.Banned[id] <- time;
		}
		else
			printl("Baned " + id + " for " + time.tostring() + " seconds.");
	}
	
	delete AdminCommands.LoadBanned;
}

::AdminCommands.LoadPhrases_Ban();
::AdminCommands.LoadBanned();

::AdminCommands.Functions.BanPlayer <- function(time, player, reason = null)
{
	local spec = NetProps.GetPropInt(player, "m_humanSpectatorUserID");
	if (spec > 1)
	{
		spec = GetPlayerFromUserID(spec);
		if(spec)
			player = spec;
	}
	
	if(IsPlayerABot(player))
	{
		PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTargetBot);
		return;
	}
	
	if(AdminCommands.HasAdminFlags(player, "z") || player == GetListenServerHost())
	{
		PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
		return;
	}
	
	local name = player.GetPlayerName();
	local steamid = player.GetNetworkIDString();
	
	if(time == 0.0)
		SendToServerConsole("banid 0 " + steamid);
	else
		SendToServerConsole("banid " + time + " " + steamid);
	
	if(reason)
		SendToServerConsole("kickid " + steamid + " " + reason);
	else
		SendToServerConsole("kick " + name);
	
	if(!(steamid in AdminCommands.Banned))
	{
		AdminCommands.Banned[steamid] <- 0;
		local FileText = FileToString("AdminCommands/banned.tbl");
		local LastCharIndex = -1;
		local CharIndex = -1;
		while (CharIndex = FileText.find("}", CharIndex+1))
			LastCharIndex = CharIndex;
		
		local NewText = FileText.slice(0, LastCharIndex) + "[\"" + steamid + "\"]" + " = 0, //" + name + "\n}\n";
		StringToFile("AdminCommands/banned.tbl", NewText);
	}
	
	if(AdminCommands.Settings.PrintMessage & 4)
	{
		if(reason)
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Ban.BanTargetReason, name, reason);
		else
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Ban.BanTarget, name);
	}
}

::EventLib.OnChatTriggers.Player.AdminCommands_Ban <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "ban")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bdz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: ban <name> [reason]");
				break;
			}
			case 2:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 4))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.IsPlayer())
						AdminCommands.Functions.BanPlayer(0.0, client);
				}
				
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 4))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.IsPlayer())
						AdminCommands.Functions.BanPlayer(0.0, client, args[2]);
				}
			}
		}
	}
	else if (cmd == "addban")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bdz", "ban"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1: case 2:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: addban <time> <name> [reason]");
				break;
			}
			case 3:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[2], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 4))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.IsPlayer())
						AdminCommands.Functions.BanPlayer(args[1].tofloat(), client);
				}
				
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[2], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 4))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.IsPlayer())
						AdminCommands.Functions.BanPlayer(args[1].tofloat(), client, args[3]);
				}
				break;
			}
		}
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Ban <- function(Player, PlayerID, args, length, text)
{
	::EventLib.OnChatTriggers.Player.AdminCommands_Ban(Player, PlayerID, args, length, text);
}

//In case banid is not working.
::EventLib.OnJoined.Player.AdminCommands_Ban <- function(Player, PlayerID, IP, xuid)
{
	if(IsPlayerABot(Player))
		return;
	if(Player == GetListenServerHost())
		return;
	
	local steamid = Player.GetNetworkIDString();
	if (steamid in AdminCommands.Banned)
	{		
		SendToServerConsole("kickid " + steamid + " You're banned from this server!");
	}
}