/*
	Admin Commands - Kill by skysky199 (STEAM_1:0:56199937)
*/

if ("Kill" in AdminCommands.Phrases)
	return;

::AdminCommands.Phrases.Kill <-
{
	KillTarget = 
	{
		english = "{orange}Admin Commands{default}: Killed player %s."
		tchinese = "{orange}Admin Commands{default}: 已處死玩家 %s"
		schinese = "{orange}Admin Commands{default}: 已处死玩家 %s"
		koreana = "{orange}Admin Commands{default}: 플레이어 %s 을 죽였습니다"
		japanese = "{orange}Admin Commands{default}: プレイヤー %s を殺害しました"
		russian = "{orange}Admin Commands{default}: Игрок %s убит"
		vietnamese = "{orange}Admin Commands{default}: Đã giết người chơi %s"
	}
	
	KillInfected = 
	{
		english = "{orange}Admin Commands{default}: Killed %s."
		tchinese = "{orange}Admin Commands{default}: 已處死 %s"
		schinese = "{orange}Admin Commands{default}: 已处死 %s"
	}
	
	KillEntity = 
	{
		english = "{orange}Admin Commands{default}: Cleared %s."
		tchinese = "{orange}Admin Commands{default}: 已清除 %s"
		schinese = "{orange}Admin Commands{default}: 已清除 %s"
	}
	
	IncapTarget = 
	{
		english = "{orange}Admin Commands{default}: Incapacitated player %s."
		tchinese = "{orange}Admin Commands{default}: 已使玩家 %s 倒地"
		schinese = "{orange}Admin Commands{default}: 已使玩家 %s 倒地"
	}
}

::AdminCommands.LoadPhrases_Kill <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_Kill");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_Kill", AdminCommands.Phrases.Kill);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.Kill)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.Kill[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.Kill[name][lang];
					}
					else
						AdminCommands.Phrases.Kill[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.Kill)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.Kill[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_Kill;
}

::AdminCommands.LoadPhrases_Kill();

::AdminCommands.Functions.KillPlayer <- function(player)
{
	if(NetProps.GetPropInt(player, "m_iTeamNum") <= L4D_TEAM_SPECTATOR || player.IsDead() || player.IsDying())
	{
		if((AdminCommands.Settings.PrintMessage & 64))
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.TargetMustBeAlive);
		}
		return;
	}
	
	local god = false;
	local Index = player.GetEntityIndex();
	local IsTank = player.GetZombieType() == 8;
	
	if("IsGod" in AdminCommands.Cache)
	{
		if (Index in AdminCommands.Cache.IsGod)
		{
			god = true;
			delete AdminCommands.Cache.IsGod[Index];
		}
	}
	
	HelperLib.KillPlayer(player);
	
	if(!(player.IsDead() || player.IsDying()))
	{
		if(player.IsSurvivor() && Convars.GetFloat("god") == 0.0)
		{
			HelperLib.KillSurvivor(player);
			
			if(!(player.IsDead() || player.IsDying()))
			{
				NetProps.SetPropInt(player, "m_isIncapacitated", 1);
				player.SetHealth(1);
			}
		}
		else if(IsTank)
		{
			NetProps.SetPropInt(player, "m_isIncapacitated", 1);
			player.SetHealth(1);
		}
	}
	
	if(god)
	{
		if(IsTank)
		{
			TimerLib.AddTimer(0.1, function()
			{
				AdminCommands.Cache.IsGod[Index] <- true;
				return false;
			});
		}
		else
		{
			AdminCommands.Cache.IsGod[Index] <- true;
		}
	}
	
	if((AdminCommands.Settings.PrintMessage & 64))
	{
		if (player.IsDead() || player.IsDying() || (IsTank && player.IsIncapacitated()))
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Kill.KillTarget, player.GetPlayerName());
		}
	}
}

::AdminCommands.Functions.KillInfected <- function(infected)
{
	local Index = infected.GetEntityIndex();
	
	if("IsGod" in AdminCommands.Cache)
	{
		if (Index in AdminCommands.Cache.IsGod)
			delete AdminCommands.Cache.IsGod[Index];
	}
	
	HelperLib.KillInfected(infected);
}

::AdminCommands.Functions.KillEntity <- function(entity)
{
	if (entity.GetClassname() == "player" && !IsPlayerABot(entity))
		AdminCommands.Functions.KillPlayer(entity);
	else
		entity.Kill();
}

::AdminCommands.Functions.IncapPlayer <- function(player)
{
	if (NetProps.GetPropInt(player, "m_iTeamNum") == L4D_TEAM_INFECTED)
	{
		if((AdminCommands.Settings.PrintMessage & 64))
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
		}
		return;
	}
	else if(NetProps.GetPropInt(player, "m_iTeamNum") <= L4D_TEAM_SPECTATOR || player.IsDead() || player.IsDying())
	{
		if((AdminCommands.Settings.PrintMessage & 64))
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.TargetMustBeAlive);
		}
		return;
	}
	else if (player.IsIncapacitated() || player.IsHangingFromLedge())
	{
		if((AdminCommands.Settings.PrintMessage & 64))
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
		}
		return;
	}
	
	HelperLib.IncapPlayer(player);
	
	if((AdminCommands.Settings.PrintMessage & 64))
	{
		if (player.IsIncapacitated())
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Kill.IncapTarget, player.GetPlayerName());
		}
	}
}

local Filter_slot0 = function()
{
	local ret = [];
	
	local Array = 
	[
		"weapon_smg",
		"weapon_smg_silenced",
		"weapon_smg_mp5",
		"weapon_shotgun_chrome",
		"weapon_pumpshotgun",
		"weapon_shotgun_spas",
		"weapon_autoshotgun",
		"weapon_rifle",
		"weapon_rifle_ak47",
		"weapon_rifle_desert",
		"weapon_rifle_sg552",
		"weapon_hunting_rifle",
		"weapon_sniper_military",
		"weapon_sniper_scout",
		"weapon_sniper_awp",
		"weapon_grenade_launcher",
		"weapon_rifle_m60"
	]
	
	foreach(i, name in Array)
	{
		foreach(ent in HelperLib.GetEntities(name))
		{
			if (!HelperLib.GetOwner(ent))
				ret.append(ent);
		}
	}
	
	return ret;
}

local Filter_slot1 = function()
{
	local ret = [];
	
	local Array = 
	[
		"weapon_pistol",
		"weapon_pistol_magnum",
		"weapon_chainsaw",
		"weapon_melee"
	]
	
	foreach(i, name in Array)
	{
		foreach(ent in HelperLib.GetEntities(name))
		{
			if (!HelperLib.GetOwner(ent))
				ret.append(ent);
		}
	}
	
	return ret;
}

local Filter_slot2 = function()
{
	local ret = [];
	
	local Array = 
	[
		"weapon_pipe_bomb",
		"weapon_molotov",
		"weapon_vomitjar"
	]
	
	foreach(i, name in Array)
	{
		foreach(ent in HelperLib.GetEntities(name))
		{
			if (!HelperLib.GetOwner(ent))
				ret.append(ent);
		}
	}
	
	return ret;
}

local Filter_slot3 = function()
{
	local ret = [];
	
	local Array = 
	[
		"weapon_first_aid_kit",
		"weapon_defibrillator",
		"weapon_upgradepack_explosive",
		"weapon_upgradepack_incendiary"
	]
	
	foreach(i, name in Array)
	{
		foreach(ent in HelperLib.GetEntities(name))
		{
			if (!HelperLib.GetOwner(ent))
				ret.append(ent);
		}
	}
	
	return ret;
}

local Filter_slot4 = function()
{
	local ret = [];
	
	local Array = 
	[
		"weapon_pain_pills",
		"weapon_adrenaline"
	]
	
	foreach(i, name in Array)
	{
		foreach(ent in HelperLib.GetEntities(name))
		{
			if (!HelperLib.GetOwner(ent))
				ret.append(ent);
		}
	}
	
	return ret;
}

local Filter_slot5 = function()
{
	local ret = [];
	
	local Array = 
	[
		"weapon_gascan",
		"weapon_fireworkcrate",
		"weapon_propanetank",
		"weapon_oxygentank",
		"weapon_gnome",
		"weapon_cola_bottles"
	]
	
	foreach(i, name in Array)
	{
		foreach(ent in HelperLib.GetEntities(name))
		{
			if (!HelperLib.GetOwner(ent))
				ret.append(ent);
		}
	}
	
	return ret;
}

local Filter_allslot = function()
{
	local ret = [];
	
	local Array = 
	[
		"weapon_smg",
		"weapon_smg_silenced",
		"weapon_smg_mp5",
		"weapon_shotgun_chrome",
		"weapon_pumpshotgun",
		"weapon_shotgun_spas",
		"weapon_autoshotgun",
		"weapon_rifle",
		"weapon_rifle_ak47",
		"weapon_rifle_desert",
		"weapon_rifle_sg552",
		"weapon_hunting_rifle",
		"weapon_sniper_military",
		"weapon_sniper_scout",
		"weapon_sniper_awp",
		"weapon_grenade_launcher",
		"weapon_rifle_m60",
		"weapon_pistol",
		"weapon_pistol_magnum",
		"weapon_chainsaw",
		"weapon_melee",
		"weapon_pipe_bomb",
		"weapon_molotov",
		"weapon_vomitjar",
		"weapon_first_aid_kit",
		"weapon_defibrillator",
		"weapon_upgradepack_explosive",
		"weapon_upgradepack_incendiary",
		"weapon_pain_pills",
		"weapon_adrenaline",
		"weapon_gascan",
		"weapon_fireworkcrate",
		"weapon_propanetank",
		"weapon_oxygentank",
		"weapon_gnome",
		"weapon_cola_bottles"
	]
	
	foreach(i, name in Array)
	{
		foreach(ent in HelperLib.GetEntities(name))
		{
			if (!HelperLib.GetOwner(ent))
				ret.append(ent);
		}
	}
	
	return ret;
}

::FilterLib.AddFilter("slot0", Filter_slot0);
::FilterLib.AddFilter("slot1", Filter_slot1);
::FilterLib.AddFilter("slot2", Filter_slot2);
::FilterLib.AddFilter("slot3", Filter_slot3);
::FilterLib.AddFilter("slot4", Filter_slot4);
::FilterLib.AddFilter("slot5", Filter_slot5);
::FilterLib.AddFilter("allslot", Filter_allslot);

::EventLib.OnChatTriggers.Player.AdminCommands_Kill <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "kill" || cmd == "slay")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bfz", "kill"))
		{
			if(length == 1 && AdminCommands.Settings.CanKillSelf)
				AdminCommands.Functions.KillPlayer(Player);
			else
				PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				if(AdminCommands.Settings.TargetSelf)
					AdminCommands.Functions.KillPlayer(Player);
				else
					PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: kill <name>");
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 64))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				local inf_name = {}
				local ent_name = {};
				local classname = "";
				
				foreach(idx, client in clients)
				{
					classname = client.GetClassname();
					if(classname == "player")
						AdminCommands.Functions.KillPlayer(client);
					else if(classname == "infected" || classname == "witch")
					{
						AdminCommands.Functions.KillInfected(client);
						inf_name[classname] <- true;
					}
					else
					{
						AdminCommands.Functions.KillEntity(client);
						ent_name[classname] <- true;
					}
				}
				
				if(AdminCommands.Settings.PrintMessage & 64)
				{
					foreach(n, a in inf_name)
					{
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Kill.KillInfected, n);
					}
					
					foreach(n, a in ent_name)
					{
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Kill.KillEntity, n);
					}
				}
				break;
			}
		}
	}
	else if (cmd == "killentity" || cmd == "killent")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bfz", "killent"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		if(args[1].tolower() == "look")
		{
			local ent = HelperLib.GetLookingEntity(Player);
			if(!ent)
				return;
				
			AdminCommands.Functions.KillEntity(ent);
			
			if(AdminCommands.Settings.PrintMessage & 64)
			{
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Kill.KillEntity, ent.GetClassname());
			}
		}
		else if(FilterLib.IsFilterName(args[1]))
		{
			local clients = [];
			FilterLib.GetTargetArray(Player, args[1], clients);
			
			if(!clients.len())
				return;
			
			local ent_name = {};
			local classname = "";
			
			foreach(idx, client in clients)
			{
				classname = client.GetClassname();
				AdminCommands.Functions.KillEntity(client);
				ent_name[classname] <- true;
			}
			
			if(AdminCommands.Settings.PrintMessage & 64)
			{
				foreach(n, a in ent_name)
				{
					PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Kill.KillEntity, n);
				}
			}
		}
		else
		{
			local ent_name = {};
			local classname = "";
			
			foreach(ent in HelperLib.GetEntities(args[1].tolower()))
			{
				if(ent.IsValid())
				{
					classname = ent.GetClassname();
					AdminCommands.Functions.KillEntity(ent);
					ent_name[classname] <- true;
				}
			}
			
			if(AdminCommands.Settings.PrintMessage & 64)
			{
				foreach(n, a in ent_name)
				{
					PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Kill.KillEntity, n);
				}
			}
		}
	}
	else if (cmd == "incap")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bfz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				if(AdminCommands.Settings.TargetSelf)
					AdminCommands.Functions.IncapPlayer(Player);
				else
					PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: incap <name>");
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 64))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.GetClassname() == "player")
						AdminCommands.Functions.IncapPlayer(client);
				}
				
				break;
			}
		}
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Kill <- function(Player, PlayerID, args, length, text)
{
	::EventLib.OnChatTriggers.Player.AdminCommands_Kill(Player, PlayerID, args, length, text);
}