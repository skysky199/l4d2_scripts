/*
	Admin Commands - Remove by skysky199 (STEAM_1:0:56199937)
*/

if("Remove" in AdminCommands.Phrases)
	return;

IncludeScript("AdminCommands/WeaponPhrases");

::AdminCommands.Phrases.Remove <-
{
	RemoveTarget = 
	{
		english = "{orange}Admin Commands{default}: Removed {1}'s {2}."
		tchinese = "{orange}Admin Commands{default}: 已移除 {1} 的 {2}"
		schinese = "{orange}Admin Commands{default}: 已移除 {1} 的 {2}"
	}
	RemoveAll = 
	{
		english = "{orange}Admin Commands{default}: Removed all of %s's items."
		tchinese = "{orange}Admin Commands{default}: 已移除 %s 的 所有物品"
		schinese = "{orange}Admin Commands{default}: 已移除 %s 的 所有物品"
	}
}

::AdminCommands.LoadPhrases_Remove <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_Remove");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_Remove", AdminCommands.Phrases.Remove);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.Remove)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.Remove[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.Remove[name][lang];
					}
					else
						AdminCommands.Phrases.Remove[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.Remove)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.Remove[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_Remove;
}

::AdminCommands.LoadPhrases_Remove();

::AdminCommands.Functions.RemovePlayer <- function(player, slot = -1, remove_all = false)
{
	if(NetProps.GetPropInt(player, "m_iTeamNum") != L4D_TEAM_SURVIVOR || player.IsDead() || player.IsDying())
	{
		if(AdminCommands.Settings.PrintMessage & 131072)
		{
			if(NetProps.GetPropInt(player, "m_iTeamNum") == L4D_TEAM_INFECTED)
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
			else
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.TargetMustBeAlive);
		}
		return;
	}
	
	if(remove_all)
	{
		local inv = {};
		GetInvTable(player, inv);
		
		foreach(s, w in inv)
		{
			w.Kill();
		}
		
		if(AdminCommands.Settings.PrintMessage & 131072)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Remove.RemoveAll, player.GetPlayerName());
		}
		return;
	}
	
	local weapon;
	
	if(slot == -1)
		weapon = player.GetActiveWeapon();
	else 
		weapon = HelperLib.GetPlayerWeaponSlot(player, slot);
	
	if(!weapon)
		return;
	
	local classname = weapon.GetClassname();
	
	if(AdminCommands.Settings.PrintMessage & 131072)
	{
		local itemname = classname;
		if(itemname == "weapon_melee")
			itemname = WeaponLib.GetMeleeName(weapon);
		
		if(itemname == null)
			itemname = "weapon_melee";
		
		foreach(human in HelperLib.GetHumans())
		{
			if(itemname in AdminCommands.Phrases.Weapon)
				itemname = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Weapon[itemname]);
				
			PrintLib.PrintToChatEx(0.1, human, PrintLib.FormatPhraseEx(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Remove.RemoveTarget, player.GetPlayerName(), itemname));
		}
	}
	
	weapon.Kill();
}

::EventLib.OnChatTriggers.Player.AdminCommands_Remove <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "remove")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bsz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: remove <name/slot> [slot]");
				break;
			}
			case 2:
			{
				local slot = 0;
				try
				{
					slot = args[1].tointeger();
				}
				catch(a)
				{
					local clients = [];
					local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
					
					if(!clients.len())
					{
						if (!IsFilter && (AdminCommands.Settings.PrintMessage & 131072))
							PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
						break;
					}
					
					foreach(idx, client in clients)
					{
						if(client.GetClassname() == "player")
							AdminCommands.Functions.RemovePlayer(client);
					}
					break;
				}
				
				if(slot < 0 || slot >= 6)
				{
					local clients = [];
					local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
					
					if(!clients.len())
					{
						if (!IsFilter && (AdminCommands.Settings.PrintMessage & 131072))
							PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
						break;
					}
					
					foreach(idx, client in clients)
					{
						if(client.GetClassname() == "player")
							AdminCommands.Functions.RemovePlayer(client);
					}
					break;
				}
				
				AdminCommands.Functions.RemovePlayer(Player, slot);
				
				break;
			}
			default:
			{
				local slot = 0;
				try
				{
					slot = args[2].tointeger();
				}
				catch(a)
				{
					break;
				}
				
				if(slot < 0 || slot >= 6)
					break;
				
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 131072))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.GetClassname() == "player")
						AdminCommands.Functions.RemovePlayer(client, slot);
				}
				break;
			}
		}
	}
	else if (cmd == "remove_all" || cmd ==  "removeall")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bsz", "remove_all"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: remove_all <name>");
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 131072))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.GetClassname() == "player")
					{
						AdminCommands.Functions.RemovePlayer(client, 0, true);
					}
				}
				
				break;
			}
		}
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Remove <- function(Player, PlayerID, args, length, text)
{
	::EventLib.OnChatTriggers.Player.AdminCommands_Remove(Player, PlayerID, args, length, text);
}