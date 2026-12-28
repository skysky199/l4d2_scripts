/*
	Admin Commands - God by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnTakeDamage");

if("ScriptedModeHooksLoader" in getroottable() && "AllowTakeDamage" in ::AdminCommands)
{
	if(::ScriptedModeHooksLoader.Hooks.AllowTakeDamage.Funcs.find(::AdminCommands.AllowTakeDamage) == null)
		::ScriptedModeHooksLoader.Hooks.AllowTakeDamage.Funcs.append(::AdminCommands.AllowTakeDamage);
}

if("God" in ::AdminCommands.Phrases)
	return;

::AdminCommands.Phrases.God <-
{
	GodTarget = 
	{
		english = "{orange}Admin Commands{default}: God %s."
		tchinese = "{orange}Admin Commands{default}: 設置 %s 為無敵模式"
		schinese = "{orange}Admin Commands{default}: 设置 %s 为无敌模式"
	}
	UnGodTarget = 
	{
		english = "{orange}Admin Commands{default}: Un-god %s."
		tchinese = "{orange}Admin Commands{default}: 關閉 %s 的無敵模式"
		schinese = "{orange}Admin Commands{default}: 关闭 %s 的无敌模式"
	}
	ResetGodMode = 
	{
		english = "{orange}Admin Commands{default}: Reset god mode."
		tchinese = "{orange}Admin Commands{default}: 重置無敵模式"
		schinese = "{orange}Admin Commands{default}: 重置无敌模式"
	}
}

::AdminCommands.LoadPhrases_God <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_God");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_God", AdminCommands.Phrases.God);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.God)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.God[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.God[name][lang];
					}
					else
						AdminCommands.Phrases.God[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.God)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.God[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_God;
}

::AdminCommands.LoadPhrases_God();

::AdminCommands.Functions.God <- function(entity)
{
	local EntityIndex = entity.GetEntityIndex();
	
	if(EntityIndex in AdminCommands.Cache.IsGod)
	{
		delete AdminCommands.Cache.IsGod[EntityIndex];
		if(AdminCommands.Settings.PrintMessage & 8)
		{
			if(entity.IsPlayer())
			{
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.God.UnGodTarget, entity.GetPlayerName());
				NetProps.SetPropInt(entity , "m_nDrownDmgRate", 0);
			}
			else
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.God.UnGodTarget, "\"" + entity.tostring() + "\"");
		}
	}
	else
	{
		AdminCommands.Cache.IsGod[EntityIndex] <- true;
		if(AdminCommands.Settings.PrintMessage & 8)
		{
			if(entity.IsPlayer())
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.God.GodTarget, entity.GetPlayerName());
			else
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.God.UnGodTarget, "\"" + entity.tostring() + "\"");
		}
	}
	
	AdminCommands.Cache.IsAnyoneGod <- ::AdminCommands.Cache.IsGod.len() > 0;
	
	if(AdminCommands.Cache.IsAnyoneGod)
	{
		TimerLib.AddTimerByName("AdminCommands_God_BlockDrown", 1.0, function(tbl)
		{
			local p;
			foreach(index, a in tbl)
			{
				p = PlayerInstanceFromIndex(index);
				if(p)
					NetProps.SetPropInt(p , "m_nDrownDmgRate", -100);
			}
			
			return ::AdminCommands.Cache.IsAnyoneGod;
		}, AdminCommands.Cache.IsGod, TIMER_REPEAT|TIMER_MAP_CHANGE);
	}
}

if (!("IsGod" in ::AdminCommands.Cache))
	::AdminCommands.Cache.IsGod <- {}

if (!("IsAnyoneGod" in ::AdminCommands.Cache))
	::AdminCommands.Cache.IsAnyoneGod <- ::AdminCommands.Cache.IsGod.len() > 0;

::AdminCommands.AllowTakeDamage <- function(damagetable)
{
	if(this.IsAnyoneGod)
	{
		if(damagetable.Victim)
		{
			if(damagetable.Victim.GetEntityIndex() in this.IsGod)
				return false;
		}
	}
}.bindenv(::AdminCommands.Cache)

::EventLib.OnChatTriggers.Player.AdminCommands_God <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "god")
	{
		if (!AdminCommands.HasAdminFlags(Player, "boz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				if(AdminCommands.Settings.TargetSelf)
					AdminCommands.Functions.God(Player);
				else
					PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: god <name>");
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 8))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					AdminCommands.Functions.God(client);
				}
				break;
			}
		}
	}
	else if (cmd == "ungod" || cmd == "resetgod" || cmd == "rgod")
	{
		if (!AdminCommands.HasAdminFlags(Player, "boz", "ungod"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		AdminCommands.Cache.IsGod.clear();
		AdminCommands.Cache.IsAnyoneGod <- false;
		
		if (AdminCommands.Settings.PrintMessage & 8)
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.God.ResetGodMode);
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_God <- function(Player, PlayerID, args, length, text)
{
	::EventLib.OnChatTriggers.Player.AdminCommands_God(Player, PlayerID, args, length, text);
}