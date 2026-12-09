/*
	Admin Commands - Health by skysky199 (STEAM_1:0:56199937)
*/

if("Health" in AdminCommands.Phrases)
	return;

::AdminCommands.Phrases.Health <-
{
	SetMax = 
	{
		english = "{orange}Admin Commands{default}: Set max health of {1} to {2}."
		tchinese = "{orange}Admin Commands{default}: 已設置玩家 {1} 的最大血量為 {2}"
		schinese = "{orange}Admin Commands{default}: 已设置玩家 {1} 的最大血量为 {2}"
	}
	SetRaw = 
	{
		english = "{orange}Admin Commands{default}: Set health of {1} to {2}."
		tchinese = "{orange}Admin Commands{default}: 已設置玩家 {1} 的血量為 {2}"
		schinese = "{orange}Admin Commands{default}: 已设置玩家 {1} 的血量为 {2}"
	}
	SetTemp = 
	{
		english = "{orange}Admin Commands{default}: Set temp health of {1} to {2}."
		tchinese = "{orange}Admin Commands{default}: 已設置玩家 {1} 的虛血量為 {2}"
		schinese = "{orange}Admin Commands{default}: 已设置玩家 {1} 的虚血量为 {2}"
	}
}

::AdminCommands.LoadPhrases_Health <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_Health");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_Health", AdminCommands.Phrases.Health);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.Health)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.Health[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.Health[name][lang];
					}
					else
						AdminCommands.Phrases.Health[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.Health)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.Health[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_Health;
}

::AdminCommands.LoadPhrases_Health();

::AdminCommands.Functions.SetPlayerHealth <- function(player, health)
{
	if(NetProps.GetPropInt(player, "m_iTeamNum") <= L4D_TEAM_SPECTATOR)
	{
		if(AdminCommands.Settings.PrintMessage & 16384)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
		}
		return;
	}
	else if(player.IsDead() || player.IsDying())
	{
		if(AdminCommands.Settings.PrintMessage & 16384)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.TargetMustBeAlive);
		}
		return;
	}
	
	player.SetHealth(health);
	
	if((AdminCommands.Settings.PrintMessage & 16384))
	{
		foreach(human in HelperLib.GetHumans())
		{
			PrintLib.PrintToChatEx(0.1, human, PrintLib.FormatPhraseEx(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Health.SetRaw, player.GetPlayerName(), health.tostring()));
		}
	}
}

::AdminCommands.Functions.SetPlayerTempHealth <- function(player, health)
{
	if(!player.IsSurvivor())
	{
		if(AdminCommands.Settings.PrintMessage & 16384)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
		}
		return;
	}
	else if(player.IsDead() || player.IsDying())
	{
		if(AdminCommands.Settings.PrintMessage & 16384)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.TargetMustBeAlive);
		}
		return;
	}
	
	if(health < 200.0)
	{
		player.SetHealthBuffer(health+0.5);
	}
	else
	{
		local rate = Convars.GetFloat("pain_pills_decay_rate");
		if(rate == 0.0)
		{
			player.SetHealthBuffer(200.0);
			health = 200.0;
		}
		else
		{
			NetProps.SetPropFloat(player, "m_healthBuffer", health);
			NetProps.SetPropFloat(player, "m_healthBufferTime", Time() + ((health-200.0)/rate + 1/rate));
		}
	}
	
	if((AdminCommands.Settings.PrintMessage & 16384))
	{
		foreach(human in HelperLib.GetHumans())
		{
			PrintLib.PrintToChatEx(0.1, human, PrintLib.FormatPhraseEx(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Health.SetTemp, player.GetPlayerName(), health.tostring()));
		}
	}
}

::AdminCommands.Functions.SetPlayerMaxHealth <- function(player, health)
{
	if(NetProps.GetPropInt(player, "m_iTeamNum") <= L4D_TEAM_SPECTATOR)
	{
		if(AdminCommands.Settings.PrintMessage & 16384)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
		}
		return;
	}
	else if(player.IsDead() || player.IsDying())
	{
		if(AdminCommands.Settings.PrintMessage & 16384)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.TargetMustBeAlive);
		}
		return;
	}
	
	player.SetMaxHealth(health);
	
	if((AdminCommands.Settings.PrintMessage & 16384))
	{
		foreach(human in HelperLib.GetHumans())
		{
			PrintLib.PrintToChatEx(0.1, human, PrintLib.FormatPhraseEx(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Health.SetMax, player.GetPlayerName(), health.tostring()));
		}
	}
}

::EventLib.OnChatTriggers.Player.AdminCommands_Health <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "sethealth" || cmd == "setrawhealth")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bfz", "setrawhealth"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1: 
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: sethealth <name> <value>");
				break;
			}
			case 2:
			{
				if(AdminCommands.Settings.TargetSelf)
				{
					try
					{
						local health = args[1].tointeger();
						AdminCommands.Functions.SetPlayerHealth(Player, health);
					}
					catch(a)
					{
						PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: sethealth <name> <value>");
					}
				}
				else
					PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: sethealth <name> <value>");
				
				break;
			}
			default:
			{
				local health;
				try
				{
					health = args[2].tointeger();
				}
				catch(a)
				{
					break;
				}
				
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 16384))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					local classname = client.GetClassname();
					if(classname == "player" || classname == "witch" || classname == "infected")
					{
						AdminCommands.Functions.SetPlayerHealth(client, health);
					}
				}
				
				break;
			}
		}
	}
	else if (cmd == "settemp" || cmd == "settemphealth")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bfz", "settemphealth"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1: 
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: settemp <name> <value>");
				break;
			}
			case 2:
			{
				if(AdminCommands.Settings.TargetSelf)
				{
					try
					{
						local health = args[1].tofloat();
						AdminCommands.Functions.SetPlayerTempHealth(Player, health);
					}
					catch(a)
					{
						PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: settemp <name> <value>");
					}
				}
				else
					PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: settemp <name> <value>");
				
				break;
			}
			default:
			{
				local health;
				try
				{
					health = args[2].tofloat();
				}
				catch(a)
				{
					break;
				}
				
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 16384))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.GetClassname() == "player")
					{
						AdminCommands.Functions.SetPlayerTempHealth(client, health);
					}
				}
				
				break;
			}
		}
	}
	else if (cmd == "setmax" || cmd == "setmaxhealth")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bfz", "setmaxhealth"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1: 
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: setmax <name> <value>");
				break;
			}
			case 2:
			{
				if(AdminCommands.Settings.TargetSelf)
				{
					try
					{
						local health = args[1].tointeger();
						AdminCommands.Functions.SetPlayerMaxHealth(Player, health);
					}
					catch(a)
					{
						PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: setmax <name> <value>");
					}
				}
				else
					PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: setmax <name> <value>");
				
				break;
			}
			default:
			{
				local health;
				try
				{
					health = args[2].tointeger();
				}
				catch(a)
				{
					break;
				}
				
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 16384))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					local classname = client.GetClassname();
					if(classname == "player" || classname == "witch" || classname == "infected")
					{
						AdminCommands.Functions.SetPlayerMaxHealth(client, health);
					}
				}
				
				break;
			}
		}
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Health <- function(Player, PlayerID, args, length, text)
{
	::EventLib.OnChatTriggers.Player.AdminCommands_Health(Player, PlayerID, args, length, text);
}