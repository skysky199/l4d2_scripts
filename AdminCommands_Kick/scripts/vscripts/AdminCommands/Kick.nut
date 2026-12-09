/*
	Admin Commands - Kick by skysky199 (STEAM_1:0:56199937)
*/

if("Kick" in AdminCommands.Phrases)
	return;

::AdminCommands.Phrases.Kick <-
{
	KickTarget = 
	{
		english = "{orange}Admin Commands{default}: Kicked %s"
		tchinese = "{orange}Admin Commands{default}: 已踢出 %s"
		schinese = "{orange}Admin Commands{default}: 已踢出 %s"
		koreana = "{orange}Admin Commands{default}: %s 님을 추방했습니다"
		japanese = "{orange}Admin Commands{default}: %s をキックしました"
		russian = "{orange}Admin Commands{default}: Игрок %s кикнут"
		vietnamese = "{orange}Admin Commands{default}: Đã đuổi %s"
	}
	KickTargetReason = 
	{
		english = "{orange}Admin Commands{default}: Kicked %s (Reason: %s)"
		tchinese = "{orange}Admin Commands{default}: 已踢出 %s (原因: %s)"
		schinese = "{orange}Admin Commands{default}: 已踢出 %s (原因: %s)"
		koreana = "{orange}Admin Commands{default}: %s 님을 추방했습니다 (이유 : %s)"
		japanese = "{orange}Admin Commands{default}: %s をキックしました (理由: %s)"
		russian = "{orange}Admin Commands{default}: Игрок %s кикнут (Причина: %s)"
		vietnamese = "{orange}Admin Commands{default}: Đã đuổi %s (Lý do: %s)"
	}
}

::AdminCommands.LoadPhrases_Kick <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_Kick");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_Kick", AdminCommands.Phrases.Kick);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.Kick)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.Kick[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.Kick[name][lang];
					}
					else
						AdminCommands.Phrases.Kick[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.Kick)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.Kick[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_Kick;
}

::AdminCommands.LoadPhrases_Kick();

::AdminCommands.Functions.KickPlayer <- function(player, reason = null)
{
	local spec = NetProps.GetPropInt(player, "m_humanSpectatorUserID");
	if (spec > 1)
	{
		spec = GetPlayerFromUserID(spec);
		if(spec)
			player = spec;
	}
	
	if(AdminCommands.HasAdminFlags(player, "z") || player == GetListenServerHost())
	{
		if (AdminCommands.Settings.PrintMessage & 2)
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
		return;
	}
	
	local name = player.GetPlayerName();
	
	if(reason && !IsPlayerABot(player))
		SendToServerConsole("kickid " + player.GetNetworkIDString() + " " + reason);
	else
		SendToServerConsole("kick " + name);
	
	if(AdminCommands.Settings.PrintMessage & 2)
	{
		if(reason)
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Kick.KickTargetReason, name, reason);
		else
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Kick.KickTarget, name);
	}
}

::EventLib.OnChatTriggers.Player.AdminCommands_Kick <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "kick")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bcz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: kick <name> [reason]");
				break;
			}
			case 2:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 2))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.IsPlayer())
						AdminCommands.Functions.KickPlayer(client);
				}
				
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 2))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					return;
				}
				
				foreach(idx, client in clients)
				{
					if(client.IsPlayer())
						AdminCommands.Functions.KickPlayer(client, args[2]);
				}
				break;
			}
		}
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Kick <- function(Player, PlayerID, args, length, text)
{
	::EventLib.OnChatTriggers.Player.AdminCommands_Kick(Player, PlayerID, args, length, text);
}