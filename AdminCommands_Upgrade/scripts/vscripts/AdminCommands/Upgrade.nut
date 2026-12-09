/*
	Admin Commands - Upgrade by skysky199 (STEAM_1:0:56199937)
*/

if("Upgrade" in AdminCommands.Phrases)
	return;

IncludeScript("AdminCommands/WeaponPhrases");

::AdminCommands.Phrases.Upgrade <-
{
	UpgradeAdded = 
	{
		english = "{orange}Admin Commands{default}: Gave {3} to {1}'s {2}."
		tchinese = "{orange}Admin Commands{default}: 已給予 {1} 的 {2} {3}"
		schinese = "{orange}Admin Commands{default}: 已给予 {1} 的 {2} {3}"
	}
	UpgradeRemoved = 
	{
		english = "{orange}Admin Commands{default}: Removed {3} from {1}'s {2}."
		tchinese = "{orange}Admin Commands{default}: 已從 {1} 的 {2} 中 移除 {3}"
		schinese = "{orange}Admin Commands{default}: 已从 {1} 的 {2} 中 移除 {3}"
	}
	
	laser_sight =
	{
		english = "laser sight"
		tchinese = "雷射瞄准器"
		schinese = "激光瞄准器"
	}
	explosive_ammo =
	{
		english = "explosive ammo"
		tchinese = "爆炸彈藥"
		schinese = "爆炸弹药"
	}
	incendiary_ammo =
	{
		english = "incendiary ammo"
		tchinese = "燃燒彈藥"
		schinese = "燃烧弹药"
	}
}

::AdminCommands.LoadPhrases_Upgrade <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_Upgrade");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_Upgrade", AdminCommands.Phrases.Upgrade);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.Upgrade)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.Upgrade[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.Upgrade[name][lang];
					}
					else
						AdminCommands.Phrases.Upgrade[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.Upgrade)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.Upgrade[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_Upgrade;
}

::AdminCommands.LoadPhrases_Upgrade();

::AdminCommands.Functions.GiveUpgrade <- function(player, upgrade, slot = "slot0")
{
	if(NetProps.GetPropInt(player, "m_iTeamNum") != L4D_TEAM_SURVIVOR || player.IsDead() || player.IsDying())
	{
		if(AdminCommands.Settings.PrintMessage & 1048576)
		{
			if(NetProps.GetPropInt(player, "m_iTeamNum") == L4D_TEAM_INFECTED)
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
			else
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.TargetMustBeAlive);
		}
		return;
	}
	
	if(upgrade == "laser_sight")
	{
		local Inv = {};
		GetInvTable(player, Inv)
		
		local weapon = slot in Inv ? Inv[slot] : null;
		
		if(weapon && NetProps.HasProp(weapon, "m_upgradeBitVec"))
		{
			NetProps.SetPropInt(weapon, "m_upgradeBitVec", NetProps.GetPropInt(weapon, "m_upgradeBitVec") | 4);
			
			if(!IsSoundPrecached("Player.LaserOn"))
				PrecacheSound("Player.LaserOn");
			if(!IsSoundPrecached("Player.AwardUpgrade"))
				PrecacheSound("Player.AwardUpgrade");
			
			EmitSoundOnClient("Player.LaserOn", player);
			EmitSoundOnClient("Player.AwardUpgrade", player);
		}
		else
			return;
		
		if(AdminCommands.Settings.PrintMessage & 1048576)
		{
			foreach(human in HelperLib.GetHumans())
			{
				local weapon_name = weapon.GetClassname();
				
				if(weapon_name in AdminCommands.Phrases.Weapon)
					weapon_name = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Weapon[weapon_name]);
				
				if("laser_sight" in AdminCommands.Phrases.Upgrade)
					upgrade = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Upgrade["laser_sight"]);
					
				PrintLib.PrintToChatEx(0.1, human, PrintLib.FormatPhraseEx(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Upgrade.UpgradeAdded, player.GetPlayerName(), weapon_name, upgrade));
			}
		}
	}
	else if(upgrade == "incendiary_ammo")
	{
		local Inv = {};
		GetInvTable(player, Inv)
		
		local weapon = slot in Inv ? Inv[slot] : null;
		
		if(weapon && NetProps.HasProp(weapon, "m_upgradeBitVec"))
		{
			local ammotype = NetProps.GetPropInt(weapon, "m_iPrimaryAmmoType");
			local ammo = NetProps.GetPropIntArray(player, "m_iAmmo", ammotype);
			local upgrade_ammo = NetProps.GetPropInt(weapon, "m_nUpgradedPrimaryAmmoLoaded");
			local clip1 = weapon.Clip1();
			local maxclip1 = weapon.GetMaxClip1();
			ammo += clip1 - upgrade_ammo;
			
			weapon.SetClip1(maxclip1);
			
			NetProps.SetPropInt(weapon, "m_upgradeBitVec", (NetProps.GetPropInt(weapon, "m_upgradeBitVec") & (~2)) | 1);
			NetProps.SetPropInt(weapon, "m_nUpgradedPrimaryAmmoLoaded", maxclip1);
			NetProps.SetPropIntArray(player, "m_iAmmo", ammo, ammotype);
			
			if(!IsSoundPrecached("Player.AwardUpgrade"))
				PrecacheSound("Player.AwardUpgrade");
			
			EmitSoundOnClient("Player.AwardUpgrade", player);
		}
		else
			return;
		
		if(AdminCommands.Settings.PrintMessage & 1048576)
		{
			foreach(human in HelperLib.GetHumans())
			{
				local weapon_name = weapon.GetClassname();
				
				if(weapon_name in AdminCommands.Phrases.Weapon)
					weapon_name = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Weapon[weapon_name]);
					
				if("incendiary_ammo" in AdminCommands.Phrases.Upgrade)
					upgrade = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Upgrade["incendiary_ammo"]);
					
				PrintLib.PrintToChatEx(0.1, human, PrintLib.FormatPhraseEx(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Upgrade.UpgradeAdded, player.GetPlayerName(), weapon_name, upgrade));
			}
		}
	}
	else if(upgrade == "explosive_ammo")
	{
		local Inv = {};
		GetInvTable(player, Inv)
		
		local weapon = slot in Inv ? Inv[slot] : null;
		
		if(weapon && NetProps.HasProp(weapon, "m_upgradeBitVec"))
		{
			local ammotype = NetProps.GetPropInt(weapon, "m_iPrimaryAmmoType");
			local ammo = NetProps.GetPropIntArray(player, "m_iAmmo", ammotype);
			local upgrade_ammo = NetProps.GetPropInt(weapon, "m_nUpgradedPrimaryAmmoLoaded");
			local clip1 = weapon.Clip1();
			local maxclip1 = weapon.GetMaxClip1();
			ammo += clip1 - upgrade_ammo;
			
			weapon.SetClip1(maxclip1);
			
			NetProps.SetPropInt(weapon, "m_upgradeBitVec", (NetProps.GetPropInt(weapon, "m_upgradeBitVec") & (~1)) | 2);
			NetProps.SetPropInt(weapon, "m_nUpgradedPrimaryAmmoLoaded", maxclip1);
			NetProps.SetPropIntArray(player, "m_iAmmo", ammo, ammotype);
			
			if(!IsSoundPrecached("Player.AwardUpgrade"))
				PrecacheSound("Player.AwardUpgrade");
			
			EmitSoundOnClient("Player.AwardUpgrade", player);
		}
		else
			return;
		
		if(AdminCommands.Settings.PrintMessage & 1048576)
		{
			foreach(human in HelperLib.GetHumans())
			{
				local weapon_name = weapon.GetClassname();
				
				if(weapon_name in AdminCommands.Phrases.Weapon)
					weapon_name = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Weapon[weapon_name]);
					
				if("explosive_ammo" in AdminCommands.Phrases.Upgrade)
					upgrade = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Upgrade["explosive_ammo"]);
					
				PrintLib.PrintToChatEx(0.1, human, PrintLib.FormatPhraseEx(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Upgrade.UpgradeAdded, player.GetPlayerName(), weapon_name, upgrade));
			}
		}
	}
}

::AdminCommands.Functions.RemoveUpgrade <- function(player, upgrade, slot = "slot0")
{
	if(NetProps.GetPropInt(player, "m_iTeamNum") != L4D_TEAM_SURVIVOR || player.IsDead() || player.IsDying())
	{
		if(AdminCommands.Settings.PrintMessage & 1048576)
		{
			if(NetProps.GetPropInt(player, "m_iTeamNum") == L4D_TEAM_INFECTED)
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
			else
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.TargetMustBeAlive);
		}
		return;
	}
	
	if(upgrade == "laser_sight")
	{
		local Inv = {};
		GetInvTable(player, Inv)
		
		local weapon = slot in Inv ? Inv[slot] : null;
		
		if(weapon && NetProps.HasProp(weapon, "m_upgradeBitVec"))
		{
			local upgrade = NetProps.GetPropInt(weapon, "m_upgradeBitVec");
			if(upgrade & 4)
				NetProps.SetPropInt(weapon, "m_upgradeBitVec", upgrade & (~4));
			else
				return;
		}
		else
			return;
		
		if(AdminCommands.Settings.PrintMessage & 1048576)
		{
			foreach(human in HelperLib.GetHumans())
			{
				local weapon_name = weapon.GetClassname();
				
				if(weapon_name in AdminCommands.Phrases.Weapon)
					weapon_name = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Weapon[weapon_name]);
				
				if("laser_sight" in AdminCommands.Phrases.Upgrade)
					upgrade = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Upgrade["laser_sight"]);
					
				PrintLib.PrintToChatEx(0.1, human, PrintLib.FormatPhraseEx(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Upgrade.UpgradeRemoved, player.GetPlayerName(), weapon_name, upgrade));
			}
		}
	}
	else if(upgrade == "incendiary_ammo")
	{
		local Inv = {};
		GetInvTable(player, Inv)
		
		local weapon = slot in Inv ? Inv[slot] : null;
		
		if(weapon && NetProps.HasProp(weapon, "m_upgradeBitVec"))
		{
			local upgrade = NetProps.GetPropInt(weapon, "m_upgradeBitVec");
			if(upgrade & 1)
			{
				local ammotype = NetProps.GetPropInt(weapon, "m_iPrimaryAmmoType");
				local ammo = NetProps.GetPropIntArray(player, "m_iAmmo", ammotype);
				
				local upgrade_ammo = NetProps.GetPropInt(weapon, "m_nUpgradedPrimaryAmmoLoaded");
				ammo -= upgrade_ammo;
				if(ammo < 0)
					ammo = 0;
					
				NetProps.SetPropInt(weapon, "m_upgradeBitVec", upgrade & (~1));
				NetProps.SetPropInt(weapon, "m_nUpgradedPrimaryAmmoLoaded", 0);
				NetProps.SetPropIntArray(player, "m_iAmmo", ammo, ammotype);
			}
			else
				return;
		}
		else
			return;
		
		if(AdminCommands.Settings.PrintMessage & 1048576)
		{
			foreach(human in HelperLib.GetHumans())
			{
				local weapon_name = weapon.GetClassname();
				
				if(weapon_name in AdminCommands.Phrases.Weapon)
					weapon_name = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Weapon[weapon_name]);
					
				if("incendiary_ammo" in AdminCommands.Phrases.Upgrade)
					upgrade = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Upgrade["incendiary_ammo"]);
					
				PrintLib.PrintToChatEx(0.1, human, PrintLib.FormatPhraseEx(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Upgrade.UpgradeRemoved, player.GetPlayerName(), weapon_name, upgrade));
			}
		}
	}
	else if(upgrade == "explosive_ammo")
	{
		local Inv = {};
		GetInvTable(player, Inv)
		
		local weapon = slot in Inv ? Inv[slot] : null;
		
		if(weapon && NetProps.HasProp(weapon, "m_upgradeBitVec"))
		{
			local upgrade = NetProps.GetPropInt(weapon, "m_upgradeBitVec");
			if(upgrade & 2)
			{
				local ammotype = NetProps.GetPropInt(weapon, "m_iPrimaryAmmoType");
				local ammo = NetProps.GetPropIntArray(player, "m_iAmmo", ammotype);
				
				local upgrade_ammo = NetProps.GetPropInt(weapon, "m_nUpgradedPrimaryAmmoLoaded");
				ammo -= upgrade_ammo;
				if(ammo < 0)
					ammo = 0;
					
				NetProps.SetPropInt(weapon, "m_upgradeBitVec", upgrade & (~2));
				NetProps.SetPropInt(weapon, "m_nUpgradedPrimaryAmmoLoaded", 0);
				NetProps.SetPropIntArray(player, "m_iAmmo", ammo, ammotype);
			}
		}
		else
			return;
		
		if(AdminCommands.Settings.PrintMessage & 1048576)
		{
			foreach(human in HelperLib.GetHumans())
			{
				local weapon_name = weapon.GetClassname();
				
				if(weapon_name in AdminCommands.Phrases.Weapon)
					weapon_name = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Weapon[weapon_name]);
					
				if("explosive_ammo" in AdminCommands.Phrases.Upgrade)
					upgrade = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Upgrade["explosive_ammo"]);
					
				PrintLib.PrintToChatEx(0.1, human, PrintLib.FormatPhraseEx(Convars.GetClientConvarValue("cl_language", human.GetEntityIndex()), AdminCommands.Phrases.Upgrade.UpgradeRemoved, player.GetPlayerName(), weapon_name, upgrade));
			}
		}
	}
}

::EventLib.OnChatTriggers.Player.AdminCommands_Upgrade <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "upgrade_add")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bgz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: upgrade_add <name/upgrade> [upgrade/slot] [slot]");
				break;
			}
			case 2:
			{
				local upgrade = args[1].tolower();
				if(upgrade == "1")
					upgrade = "incendiary_ammo";
				else if(upgrade == "2")
					upgrade = "explosive_ammo";
				else if(upgrade == "3")
					upgrade = "laser_sight";
				
				AdminCommands.Functions.GiveUpgrade(Player, upgrade);
				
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
					
					local upgrade = args[1].tolower();
					if(upgrade == "1")
						upgrade = "incendiary_ammo";
					else if(upgrade == "2")
						upgrade = "explosive_ammo";
					else if(upgrade == "3")
						upgrade = "laser_sight";
					
					local slot;
					if (args[2][0] >= '1' && args[2][0] <= '5')
						slot = "slot" + args[2];
					else
						slot = "slot0";
					
					AdminCommands.Functions.GiveUpgrade(Player, upgrade, slot);
					break;
				}
				else
				{
					local upgrade = args[2].tolower();
					if(upgrade == "1")
						upgrade = "incendiary_ammo";
					else if(upgrade == "2")
						upgrade = "explosive_ammo";
					else if(upgrade == "3")
						upgrade = "laser_sight";
						
					foreach(idx, client in clients)
					{
						if(client.GetClassname() == "player")
							AdminCommands.Functions.GiveUpgrade(client, upgrade);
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
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 1048576))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				local upgrade = args[2].tolower();
				if(upgrade == "1")
					upgrade = "incendiary_ammo";
				else if(upgrade == "2")
					upgrade = "explosive_ammo";
				else if(upgrade == "3")
					upgrade = "laser_sight";
				
				local slot;
				if (args[3][0] >= '1' && args[3][0] <= '5')
					slot = "slot" + args[3];
				else
					slot = "slot0";
				
				foreach(idx, client in clients)
				{
					if(client.GetClassname() == "player")
						AdminCommands.Functions.GiveUpgrade(client, upgrade, slot);
				}
				break;
			}
		}
	}
	else if (cmd == "upgrade_remove")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bgz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: upgrade_remove <name/upgrade> [upgrade/slot] [slot]");
				break;
			}
			case 2:
			{
				local upgrade = args[1].tolower();
				if(upgrade == "1")
					upgrade = "incendiary_ammo";
				else if(upgrade == "2")
					upgrade = "explosive_ammo";
				else if(upgrade == "3")
					upgrade = "laser_sight";
				
				AdminCommands.Functions.RemoveUpgrade(Player, upgrade);
				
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
					
					local upgrade = args[1].tolower();
					if(upgrade == "1")
						upgrade = "incendiary_ammo";
					else if(upgrade == "2")
						upgrade = "explosive_ammo";
					else if(upgrade == "3")
						upgrade = "laser_sight";
					
					local slot;
					if (args[2][0] >= '1' && args[2][0] <= '5')
						slot = "slot" + args[2];
					else
						slot = "slot0";
					
					AdminCommands.Functions.RemoveUpgrade(Player, upgrade, slot);
					break;
				}
				else
				{
					local upgrade = args[2].tolower();
					if(upgrade == "1")
						upgrade = "incendiary_ammo";
					else if(upgrade == "2")
						upgrade = "explosive_ammo";
					else if(upgrade == "3")
						upgrade = "laser_sight";
						
					foreach(idx, client in clients)
					{
						if(client.GetClassname() == "player")
							AdminCommands.Functions.RemoveUpgrade(client, upgrade);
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
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 1048576))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				local upgrade = args[2].tolower();
				if(upgrade == "1")
					upgrade = "incendiary_ammo";
				else if(upgrade == "2")
					upgrade = "explosive_ammo";
				else if(upgrade == "3")
					upgrade = "laser_sight";
				
				local slot;
				if (args[3][0] >= '1' && args[3][0] <= '5')
					slot = "slot" + args[3];
				else
					slot = "slot0";
				
				foreach(idx, client in clients)
				{
					if(client.GetClassname() == "player")
						AdminCommands.Functions.RemoveUpgrade(client, upgrade, slot);
				}
				break;
			}
		}
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Upgrade <- function(Player, PlayerID, args, length, text)
{
	::EventLib.OnChatTriggers.Player.AdminCommands_Upgrade(Player, PlayerID, args, length, text);
}