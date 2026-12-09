/*
	Admin Commands - Director by skysky199 (STEAM_1:0:56199937)
*/

local table = ::HelperLib.LoadTable("AdminCommands/Director Option");
local DO = DirectorScript.GetDirectorOptions();

if (table == null)
{
	StringToFile("AdminCommands/Director Option.tbl", "{\n//cm_MaxSpecials = 8,\n//PreferredMobPosition = Vector(0,0,0),\n}\n");
}
else
{
	foreach(name, value in table)
	{
		DO[name] <- value;
		printl("Admin Commands: " + format("Changed director option \"%s\" to \"%s\".", name.tostring(), value.tostring()));
	}
}

if ("DirOpt" in ::AdminCommands.Cache)
{
	foreach(name, value in ::AdminCommands.Cache.DirOpt)
	{
		DO[name] <- value;
		printl("Admin Commands: " + format("Changed director option \"%s\" to \"%s\".", name.tostring(), value.tostring()));
	}
}

if ("Director" in ::AdminCommands.Phrases)
	return;

::AdminCommands.Phrases.Director <-
{
	DirectorOptionValue = 
	{
		english = "{orange}Admin Commands{default}: The value of director option \"%s\": %s."
		tchinese = "{orange}Admin Commands{default}: director option \"%s\" 的值為 %s"
		schinese = "{orange}Admin Commands{default}: director option \"%s\" 的值为 %s"
	}
	ChangeDirectorOption =
	{
		english = "{orange}Admin Commands{default}: Changed director option \"%s\" to %s."
		tchinese = "{orange}Admin Commands{default}: director option \"%s\" 已更改為 %s"
		schinese = "{orange}Admin Commands{default}: director option \"%s\" 已更改为 %s"
	}
	
	DirectorDisabled =
	{
		english = "{orange}Admin Commands{default}: Director disabled."
		tchinese = "{orange}Admin Commands{default}: 已關閉導演"
		schinese = "{orange}Admin Commands{default}: 已关闭导演"
	}
	DirectorEnabled =
	{
		english = "{orange}Admin Commands{default}: Director enabled."
		tchinese = "{orange}Admin Commands{default}: 已開啟導演"
		schinese = "{orange}Admin Commands{default}: 已开启导演"
	}
}

::AdminCommands.LoadPhrases_Director <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_Director");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_Director", AdminCommands.Phrases.Director);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.Director)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.Director[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.Director[name][lang];
					}
					else
						AdminCommands.Phrases.Director[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.Director)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.Director[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_Director;
}

::AdminCommands.LoadPhrases_Director();

if (!("DirectorSaved" in ::AdminCommands.Cache))
	::AdminCommands.Cache.DirectorSaved <- {};

if (!("DirOpt" in ::AdminCommands.Cache))
	::AdminCommands.Cache.DirOpt <- {};

::AdminCommands.Functions.ModifyDirectorOption <- function(player, name, value = null)
{
	if(value == null)
	{
		local val_str = "none";
		try
		{
			if (name in DirectorScript.MapScript.ChallengeScript.DirectorOptions)
				val_str = DirectorScript.MapScript.ChallengeScript.DirectorOptions[name].tostring();
			else if (name in DirectorScript.MapScript.LocalScript.DirectorOptions)
				val_str = DirectorScript.MapScript.LocalScript.DirectorOptions[name].tostring();
			else if (name in DirectorScript.MapScript.DirectorOptions)
				val_str = DirectorScript.MapScript.DirectorOptions[name].tostring();
			else if (name in DirectorScript.DirectorOptions)
				val_str = DirectorScript.DirectorOptions[name].tostring();
		}
		catch(a)
		{
			val_str = "\"error\"";
		}
		
		if(val_str == null)
			val_str = "(null)"
		else if (typeof(val_str) == "string")
			val_str = format("\"%s\"", val_str);
		else
			val_str = val_str.tostring();
		
		if(AdminCommands.Settings.PrintMessage & 2048)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Director.DirectorOptionValue, name, val_str);
		}
		else
		{
			PrintLib.TPrintToChatEx(0.1, player, AdminCommands.Phrases.Director.DirectorOptionValue, name, val_str);
		}
	}
	else if(value.tolower() == "none")
	{
		local DOTable = DirectorScript.GetDirectorOptions();
		DOTable[name] <- 0;
		delete DOTable[name];
		
		AdminCommands.Cache.DirOpt[name] <- 0;
		delete AdminCommands.Cache.DirOpt[name];
		
		if(AdminCommands.Settings.PrintMessage & 2048)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Director.ChangeDirectorOption, name, "\"none\"");
		}
		else
		{
			PrintLib.TPrintToChatEx(0.1, player, AdminCommands.Phrases.Director.ChangeDirectorOption, name, "\"none\"");
		}
	}
	else
	{
		local val = compilestring("return " + value)();
		local DOTable = DirectorScript.GetDirectorOptions();
		
		DOTable[name] <- val;
		AdminCommands.Cache.DirOpt[name] <- val;
		
		if(val == null)
			val = "(null)"
		else if (typeof(val) == "string")
			val = format("\"%s\"", val);
		else
			val = val.tostring();
		
		if(AdminCommands.Settings.PrintMessage & 2048)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Director.ChangeDirectorOption, name, val.tostring());
		}
		else
		{
			PrintLib.TPrintToChatEx(0.1, player, AdminCommands.Phrases.Director.ChangeDirectorOption, name, val.tostring());
		}
	}
}

::EventLib.OnChatTriggers.Player.AdminCommands_Director <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	
	if (cmd == "director")
	{
		if (!AdminCommands.HasAdminFlags(Player, "buz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		if(length < 2)
		{
			PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: director <option> [value]");
		}
		else
		{
			switch(args[1].tolower())
			{
				case "on": case "start":
				{
					if (!("DirectorDisabled" in AdminCommands.Cache))
						break;
					delete AdminCommands.Cache.DirectorDisabled;
					
					local tbl = 
					{
						SmokerLimit = 0
						JockeyLimit = 0
						BoomerLimit = 0
						HunterLimit = 0
						SpitterLimit = 0
						ChargerLimit = 0
						cm_WitchLimit = 0
						WitchLimit = 0
						cm_TankLimit = 0
						TankLimit = 0
						cm_CommonLimit = 0
						CommonLimit = 0
						NoMobSpawns = true
					}
					
					local DOTable = DirectorScript.GetDirectorOptions();
					
					foreach(option, value in tbl)
					{
						if(option in AdminCommands.Cache.DirOpt)
							delete AdminCommands.Cache.DirOpt[option];
						if(option in DOTable)
							delete DOTable[option];
							
						if(option in AdminCommands.Cache.DirectorSaved)
						{
							DOTable[option] <- AdminCommands.Cache.DirectorSaved[option];
							delete AdminCommands.Cache.DirectorSaved[option];
						}
					}
					
					if(AdminCommands.Settings.PrintMessage & 2048)
					{
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Director.DirectorEnabled);
					}
					
					break;
				}
				case "off": case "stop":
				{
					if ("DirectorDisabled" in AdminCommands.Cache)
						break;
					AdminCommands.Cache.DirectorDisabled <- true;
					
					local tbl = 
					{
						SmokerLimit = 0
						JockeyLimit = 0
						BoomerLimit = 0
						HunterLimit = 0
						SpitterLimit = 0
						ChargerLimit = 0
						cm_WitchLimit = 0
						WitchLimit = 0
						cm_TankLimit = 0
						TankLimit = 0
						cm_CommonLimit = 0
						CommonLimit = 0
						NoMobSpawns = true
					}
					
					local DOTable = DirectorScript.GetDirectorOptions();
					
					foreach(option, value in tbl)
					{
						if(option in DOTable)
							AdminCommands.Cache.DirectorSaved[option] <- DOTable[option];
						
						DOTable[option] <- value;
						AdminCommands.Cache.DirOpt[option] <- value;
					}
					
					foreach(infected in HelperLib.GetInfectedBots())
						infected.Kill();
					foreach(infected in HelperLib.GetEntities("infected"))
						infected.Kill();
					foreach(infected in HelperLib.GetEntities("witch"))
						infected.Kill();
					
					if(AdminCommands.Settings.PrintMessage & 2048)
					{
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Director.DirectorDisabled);
					}
					
					break;
				}
				case "clear":
				{
					EventLib.OnChatTriggers.Player.AdminCommands_Director(Player, PlayerID, ["director", "on"], 2, text);
					
					local DOTable = DirectorScript.GetDirectorOptions();
					local tbl = clone(DOTable);
					
					foreach(option, value in tbl)
					{
						DOTable[option] <- value;
						delete DOTable[option];
						
						if(AdminCommands.Settings.PrintMessage & 2048)
						{
							PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Director.ChangeDirectorOption, option.tostring(), "\"none\"");
						}
						else
						{
							PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Director.ChangeDirectorOption, option.tostring(), "\"none\"");
						}
					}
					
					AdminCommands.Cache.DirOpt = {};
					
					break;
				}
				case "list":
				{
					PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.SeeConsole);
					
					local table = {};
					local temp;
					
					ClientPrint(Player, HUD_PRINTCONSOLE, "\nList of Director Options in DirectorScript:\n");
					try
					{
						foreach(option, val in DirectorScript.DirectorOptions)
						{
							if(typeof(val) == "array")
							{
								temp = "Array[";
								foreach(i, v in val)
									temp += v.tostring() + " ";
								temp = temp.slice(0, temp.len()-1) + "]";
							}
							else if(typeof(val) == "string")
							{
								temp = format("\"%s\"", val);
							}
							else
							{
								if(val == null)
									temp = "(null)";
								else
									temp = val.tostring();
							}
							
							table[option] <- temp;
							ClientPrint(Player, HUD_PRINTCONSOLE, option.tostring() + " = " + temp);
						}
					}
					catch(a)
					{
						ClientPrint(Player, HUD_PRINTCONSOLE, "(null)");
					}
					
					ClientPrint(Player, HUD_PRINTCONSOLE, "\nList of Director Options in MapScript:\n");
					try
					{
						foreach(option, val in DirectorScript.MapScript.DirectorOptions)
						{
							if(typeof(val) == "array")
							{
								temp = "Array[";
								foreach(i, v in val)
									temp += v.tostring() + " ";
								temp = temp.slice(0, temp.len()-1) + "]";
							}
							else if(typeof(val) == "string")
							{
								temp = format("\"%s\"", val);
							}
							else
							{
								if(val == null)
									temp = "(null)";
								else
									temp = val.tostring();
							}
							
							table[option] <- temp;
							ClientPrint(Player, HUD_PRINTCONSOLE, option.tostring() + " = " + temp);
						}
					}
					catch(a)
					{
						ClientPrint(Player, HUD_PRINTCONSOLE, "(null)");
					}
					
					ClientPrint(Player, HUD_PRINTCONSOLE, "\nList of Director Options in LocalScript:\n");
					try
					{
						foreach(option, val in DirectorScript.MapScript.LocalScript.DirectorOptions)
						{
							if(typeof(val) == "array")
							{
								temp = "Array[";
								foreach(i, v in val)
									temp += v.tostring() + " ";
								temp = temp.slice(0, temp.len()-1) + "]";
							}
							else if(typeof(val) == "string")
							{
								temp = format("\"%s\"", val);
							}
							else
							{
								if(val == null)
									temp = "(null)";
								else
									temp = val.tostring();
							}
							
							table[option] <- temp;
							ClientPrint(Player, HUD_PRINTCONSOLE, option.tostring() + " = " + temp);
						}
					}
					catch(a)
					{
						ClientPrint(Player, HUD_PRINTCONSOLE, "(null)");
					}
					
					ClientPrint(Player, HUD_PRINTCONSOLE, "\nList of Director Options in ChallengeScript:\n");
					try
					{
						foreach(option, val in DirectorScript.MapScript.ChallengeScript.DirectorOptions)
						{
							if(typeof(val) == "array")
							{
								temp = "Array[";
								foreach(i, v in val)
									temp += v.tostring() + " ";
								temp = temp.slice(0, temp.len()-1) + "]";
							}
							else if(typeof(val) == "string")
							{
								temp = format("\"%s\"", val);
							}
							else
							{
								if(val == null)
									temp = "(null)";
								else
									temp = val.tostring();
							}
							
							table[option] <- temp;
							ClientPrint(Player, HUD_PRINTCONSOLE, option.tostring() + " = " + temp);
						}
					}
					catch(a)
					{
						ClientPrint(Player, HUD_PRINTCONSOLE, "(null)");
					}
					
					ClientPrint(Player, HUD_PRINTCONSOLE, "\nList of Director Options:\n");
					
					foreach(option, val in table)
						ClientPrint(Player, HUD_PRINTCONSOLE, option.tostring() + " = " + val);
					
					break;
				}				
				default:
				{
					if(length == 2)
						AdminCommands.Functions.ModifyDirectorOption(Player, args[1]);
					else
						AdminCommands.Functions.ModifyDirectorOption(Player, args[1], args[2]);
					
					break;
				}
			}
		}
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Director <- function(Player, PlayerID, args, length, text)
{
	if(length > 2)
	{
		local arg = "";
		foreach(i, v in args)
		{
			if(i >= 2)
				arg += v;
		}
		args[2] = arg;
		::EventLib.OnChatTriggers.Player.AdminCommands_Director(Player, PlayerID, args, 3, text);
	}
	else
	{
		::EventLib.OnChatTriggers.Player.AdminCommands_Director(Player, PlayerID, args, length, text);
	}
}