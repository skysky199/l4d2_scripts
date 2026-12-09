/*
	Admin Commands - Drop by skysky199 (STEAM_1:0:56199937)
*/

if ("Drop" in AdminCommands.Phrases)
	return;

IncludeScript("AdminCommands/WeaponPhrases");
	
::AdminCommands.Phrases.Drop <-
{
	DropTarget = 
	{
		english = "{orange}Admin Commands{default}: Dropped {1}'s {2}."
		tchinese = "{orange}Admin Commands{default}: 已丟出 {1} 的 {2}"
		schinese = "{orange}Admin Commands{default}: 已丢出 {1} 的 {2}"
	}
	DropAll = 
	{
		english = "{orange}Admin Commands{default}: Dropped all of %s's items."
		tchinese = "{orange}Admin Commands{default}: 已丟出 %s 的 所有物品"
		schinese = "{orange}Admin Commands{default}: 已丢出 %s 的 所有物品"
	}
}

::AdminCommands.LoadPhrases_Drop <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_Drop");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_Drop", AdminCommands.Phrases.Drop);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.Drop)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.Drop[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.Drop[name][lang];
					}
					else
						AdminCommands.Phrases.Drop[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.Drop)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.Drop[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_Drop;
}

::AdminCommands.LoadPhrases_Drop();

::AdminCommands.Functions.DropPlayer <- function(player, slot = -1, drop_all = false)
{
	if(NetProps.GetPropInt(player, "m_iTeamNum") != L4D_TEAM_SURVIVOR || player.IsDead() || player.IsDying())
	{
		if(AdminCommands.Settings.PrintMessage & 512)
		{
			if(NetProps.GetPropInt(player, "m_iTeamNum") == L4D_TEAM_INFECTED)
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
			else
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.TargetMustBeAlive);
		}
		return;
	}
	
	if(drop_all)
	{
		local inv = {};
		GetInvTable(player, inv);
		
		local ammo, ammotype, name;
		
		foreach(s, w in inv)
		{
			ammotype = NetProps.GetPropInt(w, "m_iPrimaryAmmoType");
			ammo = NetProps.GetPropIntArray(player, "m_iAmmo", ammotype);
			
			if(NetProps.HasProp(w, "m_bRedraw") && ammo == 0)
				continue;
			else if (s == "slot1" && (player.IsIncapacitated() || player.IsHangingFromLedge()))
				continue;
			
			name = w.GetClassname();
			
			player.DropItem(name);
			
			NetProps.SetPropIntArray(player, "m_iAmmo", 0, ammotype);
			NetProps.SetPropInt(w, "m_iExtraPrimaryAmmo", ammo);
			
			if(name == "weapon_defibrillator")
				NetProps.SetPropInt(w, "m_iWorldModelIndex", NetProps.GetPropInt(w, "m_nModelIndex"));
		}
		
		if(AdminCommands.Settings.PrintMessage & 512)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Drop.DropAll, player.GetPlayerName());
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
	
	if (player.IsIncapacitated() || player.IsHangingFromLedge())
	{
		if(slot == 1)
			return;
		else if (slot == -1 && HelperLib.GetPlayerWeaponSlot(player, 1) == weapon)
			return;
	}	
	else
	{
		if(slot == 2)
		{
			if(HelperLib.GetReserveAmmo(weapon, player) == 0)
				return;
		}
		else if (slot == -1 && HelperLib.GetPlayerWeaponSlot(player, 2) == weapon)
		{
			if(HelperLib.GetReserveAmmo(weapon, player) == 0)
				return;
		}
	}
	
	local classname = weapon.GetClassname();
	
	if(slot == -1)
	{
		local ammotype = NetProps.GetPropInt(weapon, "m_iPrimaryAmmoType");
		local ammo = NetProps.GetPropIntArray(player, "m_iAmmo", ammotype);
		
		player.DropItem(classname);
		
		NetProps.SetPropIntArray(player, "m_iAmmo", 0, ammotype);
		NetProps.SetPropInt(weapon, "m_iExtraPrimaryAmmo", ammo);
		
		if(classname == "weapon_defibrillator")
			NetProps.SetPropInt(weapon, "m_iWorldModelIndex", NetProps.GetPropInt(weapon, "m_nModelIndex"));
		
		if(AdminCommands.Settings.PrintMessage & 512)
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
					
				PrintLib.PrintToChatEx(0.1, human, PrintLib.FormatPhraseEx(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Drop.DropTarget, player.GetPlayerName(), itemname));
			}
		}
		
		return;
	}
	
	local ammotype = NetProps.GetPropInt(weapon, "m_iPrimaryAmmoType");
	local ammo = NetProps.GetPropIntArray(player, "m_iAmmo", ammotype);
	
	player.DropItem(classname);
	
	NetProps.SetPropIntArray(player, "m_iAmmo", 0, ammotype);
	NetProps.SetPropInt(weapon, "m_iExtraPrimaryAmmo", ammo);
	
	if(classname == "weapon_defibrillator")
		NetProps.SetPropInt(weapon, "m_iWorldModelIndex", NetProps.GetPropInt(weapon, "m_nModelIndex"));
	
	if(AdminCommands.Settings.PrintMessage & 512)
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
				
			PrintLib.PrintToChatEx(0.1, human, PrintLib.FormatPhraseEx(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Drop.DropTarget, player.GetPlayerName(), itemname));
		}
	}
}

::EventLib.OnChatTriggers.Player.AdminCommands_Drop <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "drop")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bsz", cmd))
		{
			if(length == 1 && AdminCommands.Settings.CanKillSelf)
				AdminCommands.Functions.DropPlayer(Player);
			else
				PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				if(AdminCommands.Settings.TargetSelf)
					AdminCommands.Functions.DropPlayer(Player);
				else
					PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: drop <name/slot> [slot]");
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
						if (!IsFilter && (AdminCommands.Settings.PrintMessage & 512))
							PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
						break;
					}
					
					foreach(idx, client in clients)
					{
						if(client.GetClassname() == "player")
							AdminCommands.Functions.DropPlayer(client);
					}
					break;
				}
				
				if(slot < 0 || slot >= 6)
				{
					local clients = [];
					local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
					
					if(!clients.len())
					{
						if (!IsFilter && (AdminCommands.Settings.PrintMessage & 512))
							PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
						break;
					}
					
					foreach(idx, client in clients)
					{
						if(client.GetClassname() == "player")
							AdminCommands.Functions.DropPlayer(client);
					}
					break;
				}
				
				AdminCommands.Functions.DropPlayer(Player, slot);
				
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
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 512))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.GetClassname() == "player")
						AdminCommands.Functions.DropPlayer(client, slot);
				}
				break;
			}
		}
	}
	else if (cmd == "drop_all" || cmd ==  "dropall")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bsz", "drop_all"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				if(AdminCommands.Settings.TargetSelf)
				{
					AdminCommands.Functions.DropPlayer(Player, 0, true);
				}
				else
					PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: drop_all <name>");
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 512))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.GetClassname() == "player")
					{
						AdminCommands.Functions.DropPlayer(client, 0, true);
					}
				}
				
				break;
			}
		}
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Drop <- function(Player, PlayerID, args, length, text)
{
	::EventLib.OnChatTriggers.Player.AdminCommands_Drop(Player, PlayerID, args, length, text);
}