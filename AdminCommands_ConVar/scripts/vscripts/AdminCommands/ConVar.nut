/*
	Admin Commands - ConVar by skysky199 (STEAM_1:0:56199937)
*/

local table = ::HelperLib.LoadTable("AdminCommands/ConVars");

if (table == null)
{
	::HelperLib.SaveTable("AdminCommands/ConVars", {sv_consistency = 0});
	Convars.SetValue("sv_consistency", 0);
	printl("Admin Commands: Changed cvar \"sv_consistency\" to \"0\".");
}
else 
{
	foreach(name, value in table)
	{
		name = name.tostring();
		value = value.tostring();
		local ConVarValue = Convars.GetStr(name);
		
		if (ConVarValue == null)
			printl("Admin Commands: " + format("Unable to find cvar: \"%s\".", name));
		else
		{
			Convars.SetValue(name, value);
			printl("Admin Commands: " + format("Changed cvar \"%s\" to \"%s\".", name, value));
		}
	}
}

if ("ConVar" in AdminCommands.Phrases)
	return;

::AdminCommands.Phrases.ConVar <-
{
	NotFound = 
	{
		english = "{orange}Admin Commands{default}: Unable to find cvar: \"%s\"."
		tchinese = "{orange}Admin Commands{default}: 無法找到 cvar: \"%s\""
		schinese = "{orange}Admin Commands{default}: 无法找到 cvar: \"%s\""
		koreana = "{orange}Admin Commands{default}: 설정변수 \"%s\" 을 찾을 수 없습니다"
		japanese = "{orange}Admin Commands{default}: cvar \"%s\" が見つかりません"
		russian = "{orange}Admin Commands{default}: Не удалось найти переменную \"%s\""
		vietnamese = "{orange}Admin Commands{default}: Không tìm được cvar: \"%s\""
	}
	CvarValue = 
	{
		english = "{orange}Admin Commands{default}: Value of cvar \"%s\": \"%s\"."
		tchinese = "{orange}Admin Commands{default}: cvar \"%s\" 的值為 \"%s\""
		schinese = "{orange}Admin Commands{default}: cvar \"%s\" 的值为 \"%s\""
		koreana = "{orange}Admin Commands{default}: 설정변수 \"%s\" 의 값은 \"%s\" 입니다"
		japanese = "{orange}Admin Commands{default}: cvar \"%s\" の値は \"%s\""
		russian = "{orange}Admin Commands{default}: Значение переменной \"%s\": \"%s\""
		vietnamese = "{orange}Admin Commands{default}: Giá trị của cvar \"%s\": \"%s\""
	}
	ChangeCvar =
	{
		english = "{orange}Admin Commands{default}: Changed cvar \"%s\" to \"%s\"."
		tchinese = "{orange}Admin Commands{default}: cvar \"%s\" 已更改為 \"%s\""
		schinese = "{orange}Admin Commands{default}: cvar \"%s\" 已更改为 \"%s\""
		koreana = "{orange}Admin Commands{default}: 설정변수 \"%s\" 을 \"%s\" 로 설정합니다"
		japanese = "{orange}Admin Commands{default}: cvar \"%s\" を \"%s\" に変更しました"
		russian = "{orange}Admin Commands{default}: Значение переменной \"%s\" изменено на \"%s\""
		vietnamese = "{orange}Admin Commands{default}: Đã thay đổi cvar \"%s\" sang \"%s\""
	}
}

::AdminCommands.LoadPhrases_ConVar <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_ConVar");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_ConVar", AdminCommands.Phrases.ConVar);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.ConVar)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.ConVar[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.ConVar[name][lang];
					}
					else
						AdminCommands.Phrases.ConVar[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.ConVar)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.ConVar[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_ConVar;
}

::AdminCommands.LoadPhrases_ConVar();

::AdminCommands.Functions.ModifyConVar <- function(player, name, value = null)
{
	if(value == null)
	{
		if(AdminCommands.Settings.PrintMessage & 32)
		{
			if (Convars.GetStr(name) == null)
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.ConVar.NotFound, name);
			else
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.ConVar.CvarValue, name, Convars.GetStr(name));
		}
		else
		{
			if (Convars.GetStr(name) == null)
				PrintLib.TPrintToChatEx(0.1, player, AdminCommands.Phrases.ConVar.NotFound, name);
			else
				PrintLib.TPrintToChatEx(0.1, player, AdminCommands.Phrases.ConVar.CvarValue, name, Convars.GetStr(name));
		}
	}
	else
	{
		if(AdminCommands.Settings.PrintMessage & 32)
		{
			if (Convars.GetStr(name) == null)
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.ConVar.NotFound, name);
			else
			{
				Convars.SetValue(name, value);
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.ConVar.ChangeCvar, name, value);
			}
		}
		else
		{
			if (Convars.GetStr(name) == null)
				PrintLib.TPrintToChatEx(0.1, player, AdminCommands.Phrases.ConVar.NotFound, name);
			else
			{
				Convars.SetValue(name, value);
				PrintLib.TPrintToChatEx(0.1, player, AdminCommands.Phrases.ConVar.ChangeCvar, name, value);
			}
		}
	}
}

::EventLib.OnChatTriggers.Player.AdminCommands_ConVar <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "cvar")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bhz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: cvar <convar name> [value]");
				break;
			}
			case 2:
			{
				AdminCommands.Functions.ModifyConVar(Player, args[1]);
				break;
			}
			default:
			{
				AdminCommands.Functions.ModifyConVar(Player, args[1], args[2]);
				break;
			}
		}
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_ConVar <- function(Player, PlayerID, args, length, text)
{
	EventLib.OnChatTriggers.Player.AdminCommands_ConVar(Player, PlayerID, args, length, text);
}