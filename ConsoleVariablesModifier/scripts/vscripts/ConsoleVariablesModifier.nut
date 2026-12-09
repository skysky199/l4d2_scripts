/*
	Console Variables Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnChatTriggers");
IncludeScript("EventLib/OnJoined");

::ConVarModifier <-
{
	Phrases = //All copy from SourceMod
	{
		AdminsOnly = 
		{
			english = "{orange}Cvar{default}: Only Admins have access to this command."
			tchinese = "{orange}Cvar{default}: 你無權使用該指令"
			schinese = "{orange}Cvar{default}: 你无权使用该指令"
			koreana = "{orange}Cvar{default}: 당신은 이 명령을 사용할 권한이 없습니다"
			japanese = "{orange}Cvar{default}: このコマンドにアクセスする権限がありません"
			russian = "{orange}Cvar{default}: У вас нет доступа к этой команде"
			vietnamese = "{orange}Cvar{default}: Bạn không có quyền sử dụng lệnh này"
		}
		NotFound = 
		{
			english = "{orange}Cvar{default}: Unable to find cvar: \"%s\"."
			tchinese = "{orange}Cvar{default}: 無法找到 cvar: \"%s\""
			schinese = "{orange}Cvar{default}: 无法找到 cvar: \"%s\""
			koreana = "{orange}Cvar{default}: 설정변수 \"%s\" 을 찾을 수 없습니다"
			japanese = "{orange}Cvar{default}: cvar \"%s\" が見つかりません"
			russian = "{orange}Cvar{default}: Не удалось найти переменную \"%s\""
			vietnamese = "{orange}Cvar{default}: Không tìm được cvar: \"%s\""
		}
		CvarValue = 
		{
			english = "{orange}Cvar{default}: Value of cvar \"%s\": \"%s\"."
			tchinese = "{orange}Cvar{default}: cvar \"%s\" 的值為 \"%s\""
			schinese = "{orange}Cvar{default}: cvar \"%s\" 的值为 \"%s\""
			koreana = "{orange}Cvar{default}: 설정변수 \"%s\" 의 값은 \"%s\" 입니다"
			japanese = "{orange}Cvar{default}: cvar \"%s\" の値は \"%s\""
			russian = "{orange}Cvar{default}: Значение переменной \"%s\": \"%s\""
			vietnamese = "{orange}Cvar{default}: Giá trị của cvar \"%s\": \"%s\""
		}
		ChangeCvar =
		{
			english = "{orange}Cvar{default}: Changed cvar \"%s\" to \"%s\"."
			tchinese = "{orange}Cvar{default}: cvar \"%s\" 已更改為 \"%s\""
			schinese = "{orange}Cvar{default}: cvar \"%s\" 已更改为 \"%s\""
			koreana = "{orange}Cvar{default}: 설정변수 \"%s\" 을 \"%s\" 로 설정합니다"
			japanese = "{orange}Cvar{default}: cvar \"%s\" を \"%s\" に変更しました"
			russian = "{orange}Cvar{default}: Значение переменной \"%s\" изменено на \"%s\""
			vietnamese = "{orange}Cvar{default}: Đã thay đổi cvar \"%s\" sang \"%s\""
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/ConVar Modifier");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/ConVar Modifier", Phrases);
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
				Phrases[name][lang] = "\x01" + phrase;
			}
		}
		
		delete LoadPhrases;
	}
	
	AdminList = {}
	
	LoadAdmins = function ()
	{
		local table = HelperLib.LoadList("ConVar Modifier/admins.txt");
		
		if (table == null)
		{
			table = {};
			if(IsDedicatedServer())
			{
				StringToFile("ConVar Modifier/admins.txt", "\n");
			}
			else
			{
				EventLib.OnJoined.Player.ConVarModifier <- function (Player, PlayerID, IP, xuid)
				{
					if(IsPlayerABot(Player))
						return;
					
					foreach(player in HelperLib.GetHumans())
					{
						if(player == GetListenServerHost() || Director.IsSinglePlayerGame())
						{
							StringToFile("ConVar Modifier/admins.txt", player.GetNetworkIDString() + " //" + player.GetPlayerName());
							ConVarModifier.LoadAdmins();
							delete EventLib.OnJoined.Player.ConVarModifier;
							break;
						}
					}
				}
				
				return;
			}
		}
		
		ConVarModifier.AdminList <- table;
		
		delete LoadAdmins;
	}
	
	LoadAutoExec = function ()
	{
		local Table = HelperLib.LoadTable("ConVar Modifier/AutoExec");
		
		if (Table == null)
		{
			HelperLib.SaveTable("ConVar Modifier/AutoExec", {sv_consistency = 0});
		}
		else 
		{
			foreach(name, value in Table)
			{
				name = name.tostring();
				value = value.tostring();
				local ConVarValue = Convars.GetStr(name);
				
				if (ConVarValue == null)
					printl("ConVar Modifier: " + format("Unable to find cvar: \"%s\".", name));
				else
				{
					Convars.SetValue(name, value);
					printl("ConVar Modifier: " + format("Changed cvar \"%s\" to \"%s\".", name, value));
				}
			}
		}
		
		delete LoadAutoExec;
	}
	
	Command = 
	{
		LookUp = function (player, name)
		{
			if (Convars.GetStr(name) == null)
				PrintLib.TPrintToChatEx(0.1, player, ConVarModifier.Phrases.NotFound, name);
			else
				PrintLib.TPrintToChatEx(0.1, player, ConVarModifier.Phrases.CvarValue, name, Convars.GetStr(name));
		}
		
		Modify = function (player, name, value)
		{
			if (Convars.GetStr(name) == null)
				PrintLib.TPrintToChatEx(0.1, player, ConVarModifier.Phrases.NotFound, name);
			else
			{
				Convars.SetValue(name, value);
				PrintLib.TPrintToChatEx(0.1, player, ConVarModifier.Phrases.ChangeCvar, name, Convars.GetStr(name));
			}
		}
	}
}

::ConVarModifierEvents <-
{
    OnGameEvent_round_start_post_nav = function (params)
    {
		ConVarModifier.LoadAdmins();
		ConVarModifier.LoadPhrases();
		
		if ("AdminSystem" in getroottable())
			AdminSystem.CvarCmd <- function (player, args){}
		
		ConVarModifierEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::ConVarModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnChatTriggers::Player::ConVarModifier (Player, PlayerID, args, length, text)
{
	if (args[0].tolower() == "cvar")
	{
		if (!HelperLib.IsIDInList(Player, ConVarModifier.AdminList))
		{
			PrintLib.TPrintToChatEx(0.1, Player, ConVarModifier.Phrases.AdminsOnly);
			return;
		}
			
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Cvar" + "\x01" + ": Usage: cvar <cvar name> [value]");
				break;
			}
			case 2:
			{
				ConVarModifier.Command.LookUp(Player, args[1]);
				break;
			}
			default:
			{
				ConVarModifier.Command.Modify(Player, args[1], args[2]);
				break;
			}
		}
	}
}