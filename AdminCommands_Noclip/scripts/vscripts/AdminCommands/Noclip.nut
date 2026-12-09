/*
	Admin Commands - Noclip by skysky199 (STEAM_1:0:56199937)
*/

if("Noclip" in AdminCommands.Phrases)
	return;

::AdminCommands.Phrases.Noclip <-
{
	NoclipTarget = 
	{
		english = "{orange}Admin Commands{default}: NoClip %s."
		tchinese = "{orange}Admin Commands{default}: 設置 %s 為穿牆模式"
		schinese = "{orange}Admin Commands{default}: 设置 %s 为穿墙模式"
	}
	UnNoclipTarget = 
	{
		english = "{orange}Admin Commands{default}: Un-NoClip %s."
		tchinese = "{orange}Admin Commands{default}: 關閉 %s 的穿牆模式"
		schinese = "{orange}Admin Commands{default}: 关闭 %s 的穿墙模式"
	}
	ResetNoclipMode = 
	{
		english = "{orange}Admin Commands{default}: Reset NoClip mode."
		tchinese = "{orange}Admin Commands{default}: 重置穿牆模式"
		schinese = "{orange}Admin Commands{default}: 重置穿墙模式"
	}
}

::AdminCommands.LoadPhrases_Noclip <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_Noclip");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_Noclip", AdminCommands.Phrases.Noclip);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.Noclip)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.Noclip[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.Noclip[name][lang];
					}
					else
						AdminCommands.Phrases.Noclip[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.Noclip)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.Noclip[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_Noclip;
}

::AdminCommands.LoadPhrases_Noclip();

::AdminCommands.Functions.NoclipPlayer <- function(player)
{
	if(NetProps.GetPropInt(player, "m_iTeamNum") <= L4D_TEAM_SPECTATOR || player.IsDead() || player.IsDying())
	{
		if(AdminCommands.Settings.PrintMessage & 16)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.TargetMustBeAlive);
		}
		return;
	}
	
	local PlayerIndex = player.GetEntityIndex();
	
	if(HelperLib.GetMoveType(player) == MOVETYPE_NOCLIP)
	{
		HelperLib.SetMoveType(player, MOVETYPE_WALK);
		if(PlayerIndex in AdminCommands.Cache.IsNoclip)
			delete AdminCommands.Cache.IsNoclip[PlayerIndex];
		
		if(AdminCommands.Settings.PrintMessage & 16)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Noclip.UnNoclipTarget, player.GetPlayerName());
		}
	}
	else
	{
		HelperLib.SetMoveType(player, MOVETYPE_NOCLIP);
		AdminCommands.Cache.IsNoclip[PlayerIndex] <- true;
		
		if(AdminCommands.Settings.PrintMessage & 16)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Noclip.NoclipTarget, player.GetPlayerName());
		}
	}
}

::AdminCommands.Cache.IsNoclip <- {}

::EventLib.OnChatTriggers.Player.AdminCommands_Noclip <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "noclip")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bpz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				if(AdminCommands.Settings.TargetSelf)
					AdminCommands.Functions.NoclipPlayer(Player);
				else
					PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: noclip <name>");
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 16))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.GetClassname() == "player")
						AdminCommands.Functions.NoclipPlayer(client);
				}
				break;
			}
		}
	}
	else if (cmd == "unnoclip" || cmd == "resetnoclip" || cmd == "rnoclip")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bpz", "unnoclip"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		foreach(idx, a in AdminCommands.Cache.IsNoclip)
		{
			local player = PlayerInstanceFromIndex(idx);
			if(player)
			{
				HelperLib.SetMoveType(player, MOVETYPE_WALK);
			}
		}
		
		AdminCommands.Cache.IsNoclip.clear();
		
		if (AdminCommands.Settings.PrintMessage & 16)
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Noclip.ResetNoclipMode);
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Noclip <- function(Player, PlayerID, args, length, text)
{
	::EventLib.OnChatTriggers.Player.AdminCommands_Noclip(Player, PlayerID, args, length, text);
}