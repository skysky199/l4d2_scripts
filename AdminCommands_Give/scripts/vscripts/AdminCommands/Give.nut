/*
	Admin Commands - Give by skysky199 (STEAM_1:0:56199937)
*/

if("Give" in AdminCommands.Phrases)
	return;

IncludeScript("AdminCommands/WeaponPhrases");

::AdminCommands.Phrases.Give <-
{
	GiveTarget = 
	{
		english = "{orange}Admin Commands{default}: Given {1} {2}."
		tchinese = "{orange}Admin Commands{default}: 已給予 {1} {2}"
		schinese = "{orange}Admin Commands{default}: 已给予 {1} {2}"
	}
	
	health =
	{
		english = "health"
		tchinese = "血量"
		schinese = "血量"
	}
	ammo =
	{
		english = "ammo"
		tchinese = "彈藥"
		schinese = "弹药"
	}
}

::AdminCommands.LoadPhrases_Give <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_Give");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_Give", AdminCommands.Phrases.Give);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.Give)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.Give[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.Give[name][lang];
					}
					else
						AdminCommands.Phrases.Give[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.Give)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.Give[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_Give;
}

::AdminCommands.LoadPhrases_Give();

::AdminCommands.Functions.GivePlayerItem <- function(player, itemname, skin = 0)
{
	if(NetProps.GetPropInt(player, "m_iTeamNum") != L4D_TEAM_SURVIVOR || player.IsDead() || player.IsDying())
	{
		if(AdminCommands.Settings.PrintMessage & 128)
		{
			if(NetProps.GetPropInt(player, "m_iTeamNum") == L4D_TEAM_INFECTED)
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
			else
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.TargetMustBeAlive);
		}
		return;
	}
	
	if(itemname == "health")
	{
		player.ReviveFromIncap();
		player.GiveItemWithSkin(itemname, skin);
		NetProps.SetPropInt(player, "m_isGoingToDie", 0);
		
		if(AdminCommands.Settings.PrintMessage & 128)
		{
			foreach(human in HelperLib.GetHumans())
			{
				if(itemname in AdminCommands.Phrases.Weapon)
					itemname = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Weapon[itemname]);
					
				PrintLib.PrintToChatEx(0.1, human, PrintLib.FormatPhraseEx(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Give.GiveTarget, player.GetPlayerName(), itemname));
			}
		}
	}
	else if(itemname == "ammo")
	{
		player.GiveItemWithSkin(itemname, skin);
		
		if(AdminCommands.Settings.PrintMessage & 128)
		{
			foreach(human in HelperLib.GetHumans())
			{
				if(itemname in AdminCommands.Phrases.Weapon)
					itemname = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Weapon[itemname]);
					
				PrintLib.PrintToChatEx(0.1, human, PrintLib.FormatPhraseEx(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Give.GiveTarget, player.GetPlayerName(), itemname));
			}
		}
	}
	else
	{
		player.SwitchToItem(itemname);
		player.SwitchToItem("weapon_" + itemname);
		
		local olditem = player.GetActiveWeapon();
		local IsSingle = true;
		
		if(itemname == "weapon_pistol" || itemname == "pistol")
		{
			local invtable = {};
			GetInvTable(player, invtable);
			if("slot1" in invtable)
			{
				if(invtable.slot1.GetClassname() == "weapon_pistol")
				{
					if(NetProps.GetPropInt(invtable.slot1, "m_isDualWielding") >= 1)
					{
						local n = invtable.slot1.GetClassname();
						player.DropItem(n);
						
					}
					else
					{
						IsSingle = false;
					}
				}
			}
		}
		else 
		{
			if(olditem)
			{
				local olditemname = olditem.GetClassname();
				if(olditemname == itemname || olditemname == "weapon_" + itemname)
				{
					local ammotype = NetProps.GetPropInt(olditem, "m_iPrimaryAmmoType");
					local ammo = NetProps.GetPropIntArray(player, "m_iAmmo", ammotype);
					
					player.DropItem("weapon_" + itemname);
					player.DropItem(itemname);
					
					NetProps.SetPropIntArray(player, "m_iAmmo", 0, ammotype);
					NetProps.SetPropInt(olditem, "m_iExtraPrimaryAmmo", ammo);
					
					if(olditemname == "weapon_defibrillator")
						NetProps.SetPropInt(olditem, "m_iWorldModelIndex", NetProps.GetPropInt(olditem, "m_nModelIndex"));
				}
				else
				{
					player.DropItem("weapon_" + itemname);
					player.DropItem(itemname);
				}
			}
			else
			{
				player.DropItem("weapon_" + itemname);
				player.DropItem(itemname);
			}
		}
		
		player.GiveItemWithSkin(itemname, skin);
		
		player.SwitchToItem(itemname);
		player.SwitchToItem("weapon_" + itemname);
		
		local newitem = player.GetActiveWeapon();
		
		if(IsSingle)
		{
			if(olditem == newitem)
			{
				return;
			}
			
			if(olditem && newitem)
			{
				if(olditem.GetClassname() == newitem.GetClassname())
				{
					HelperLib.SetOwner(olditem, null);
				}
			}
		}
		
		if(AdminCommands.Settings.PrintMessage & 128)
		{
			if(newitem)
			{
				local classname = newitem.GetClassname();
				if(classname == "weapon_melee")
					classname = WeaponLib.GetMeleeName(newitem);
				
				if(classname == null)
					classname = "weapon_melee";
					
				foreach(human in HelperLib.GetHumans())
				{
					if(classname in AdminCommands.Phrases.Weapon)
						classname = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Weapon[classname]);
					
					PrintLib.PrintToChatEx(0.1, human, PrintLib.FormatPhraseEx(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Give.GiveTarget, player.GetPlayerName(), classname));
				}
			}
		}
	}
}

::EventLib.OnChatTriggers.Player.AdminCommands_Give <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "give")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bqz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: give <name/weapon> <weapon/skin> [skin]");
				break;
			}
			case 2:
			{
				AdminCommands.Functions.GivePlayerItem(Player, args[1].tolower());
				
				break;
			}
			case 3:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if(IsFilter)
						break;
					
					local skin = args[2];
					try
					{
						skin = skin.tointeger();
					}
					catch(a)
					{
						skin = 0;
					}
					
					AdminCommands.Functions.GivePlayerItem(Player, args[1].tolower(), skin);
					break;
				}
				else
				{
					foreach(idx, client in clients)
					{
						if(client.GetClassname() == "player")
							AdminCommands.Functions.GivePlayerItem(client, args[2].tolower());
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
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 128))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				local skin = args[3];
				try
				{
					skin = skin.tointeger();
				}
				catch(a)
				{
					skin = 0;
				}
				
				foreach(idx, client in clients)
				{
					if(client.GetClassname() == "player")
						AdminCommands.Functions.GivePlayerItem(client, args[2].tolower(), skin);
				}
				break;
			}
		}
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Give <- function(Player, PlayerID, args, length, text)
{
	::EventLib.OnChatTriggers.Player.AdminCommands_Give(Player, PlayerID, args, length, text);
}