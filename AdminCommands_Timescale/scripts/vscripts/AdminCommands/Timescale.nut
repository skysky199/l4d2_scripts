/*
	Admin Commands - Timescale by skysky199 (STEAM_1:0:56199937)
*/

if("Timescale" in AdminCommands.Phrases)
	return;

::AdminCommands.Phrases.Timescale <-
{
	ChangeTimescale = 
	{
		english = "{orange}Admin Commands{default}: Timescale changed to %s."
		tchinese = "{orange}Admin Commands{default}: 時間縮放已變更為 %s"
		schinese = "{orange}Admin Commands{default}: 时间缩放已变更为 %s"
	}
}

::AdminCommands.LoadPhrases_Timescale <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_Timescale");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_Timescale", AdminCommands.Phrases.Timescale);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.Timescale)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.Timescale[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.Timescale[name][lang];
					}
					else
						AdminCommands.Phrases.Timescale[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.Timescale)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.Timescale[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_Timescale;
}

::AdminCommands.LoadPhrases_Timescale();

::AdminCommands.Functions.ChangeTimescale <- function(scale, duration = 0.0)
{
	local IsTimescaleValid = function()
	{
		if(!("_func_timescale" in AdminCommands))
			return false;
		if(!AdminCommands._func_timescale)
			return false;
		if(!AdminCommands._func_timescale.IsValid())
			return false;
		return true;
	}
	if(!IsTimescaleValid())
	{
		AdminCommands._func_timescale <- Entities.FindByName(null, "admincommands_timescale");
		
		if(!AdminCommands._func_timescale)
			AdminCommands._func_timescale <- SpawnEntityFromTable("func_timescale", {targetname = "admincommands_timescale"});
		
		if(!AdminCommands._func_timescale)
			return;
	}
	
	local timescale = AdminCommands._func_timescale;
	
	NetProps.SetPropFloat(timescale, "m_flDesiredTimescale", scale);
	NetProps.SetPropFloat(timescale, "m_flAcceleration", 2.0);
	NetProps.SetPropFloat(timescale, "m_flMinBlendRate", 1.0);
	NetProps.SetPropFloat(timescale, "m_flBlendDeltaMultiplier", 2.0);
	
	if(scale == 1.0)
	{
		DoEntFire("!self", "Start", "", 0.0, null, timescale);
		DoEntFire("!self", "Stop", "", 0.01, null, timescale);
	}
	else
	{
		DoEntFire("!self", "Stop", "", 0.0, null, timescale);
		DoEntFire("!self", "Start", "", 0.01, null, timescale);
	}
	
	if(duration > 0.0)
	{
		local real = duration * scale;
		local Reset = function()
		{
			AdminCommands.Functions.ChangeTimescale(1.0);
			if(AdminCommands.Settings.PrintMessage & 524288)
				PrintLib.TPrintToChatAll(AdminCommands.Phrases.Timescale.ChangeTimescale, "1.0");
		}
		
		TimerLib.AddTimer(real, Reset, null, TIMER_MAP_CHANGE);
	}
}

::EventLib.OnChatTriggers.Player.AdminCommands_Timescale <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "timescale")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bez", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: timescale <scale> [duration]");
				break;
			}
			case 2:
			{
				local scale = args[1].tolower();
				if(scale == "slow")
				{
					AdminCommands.Functions.ChangeTimescale(0.5);
					
					if(AdminCommands.Settings.PrintMessage & 524288)
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Timescale.ChangeTimescale, "0.5");
				}
				else if(scale == "fast")
				{
					AdminCommands.Functions.ChangeTimescale(1.5);
					
					if(AdminCommands.Settings.PrintMessage & 524288)
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Timescale.ChangeTimescale, "1.5");
				}
				else if(scale == "normal" || scale == "resume")
				{
					AdminCommands.Functions.ChangeTimescale(1.0);
					
					if(AdminCommands.Settings.PrintMessage & 524288)
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Timescale.ChangeTimescale, "1.0");
				}
				else
				{
					scale = scale.tofloat();
					if(scale < 0.1)
						scale = 0.1
					else if (scale > 30.0)
						scale = 30.0;
					
					AdminCommands.Functions.ChangeTimescale(scale);
					
					if(scale == floor(scale).tofloat())
						scale = scale.tointeger().tostring() + ".0";
					else
						scale = scale.tostring();
					
					if(AdminCommands.Settings.PrintMessage & 524288)
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Timescale.ChangeTimescale, scale.tostring());
				}
				break;
			}
			default:
			{
				local scale = args[1].tolower();
				local duration = args[2].tofloat();
				if(duration <= 0.0)
					break;
				
				if(scale == "slow")
				{
					AdminCommands.Functions.ChangeTimescale(0.5, duration);
					
					if(AdminCommands.Settings.PrintMessage & 524288)
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Timescale.ChangeTimescale, "0.5");
				}
				else if(scale == "fast")
				{
					AdminCommands.Functions.ChangeTimescale(1.5, duration);
					
					if(AdminCommands.Settings.PrintMessage & 524288)
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Timescale.ChangeTimescale, "1.5");
				}
				else if(scale == "normal" || scale == "resume")
				{
					AdminCommands.Functions.ChangeTimescale(1.0, duration);
					
					if(AdminCommands.Settings.PrintMessage & 524288)
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Timescale.ChangeTimescale, "1.0");
				}
				else
				{
					scale = scale.tofloat();
					if(scale < 0.1)
						scale = 0.1
					else if (scale > 30.0)
						scale = 30.0;
					
					AdminCommands.Functions.ChangeTimescale(scale, duration);
					
					if(scale == floor(scale).tofloat())
						scale = scale.tointeger().tostring() + ".0";
					else
						scale = scale.tostring();
					
					if(AdminCommands.Settings.PrintMessage & 524288)
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Timescale.ChangeTimescale, scale);
				}
				break;
			}
		}
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Timescale <- function(Player, PlayerID, args, length, text)
{
	::EventLib.OnChatTriggers.Player.AdminCommands_Timescale(Player, PlayerID, args, length, text);
}