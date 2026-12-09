/*
	Admin Commands - Zspawn by skysky199 (STEAM_1:0:56199937)
*/

if("Zspawn" in AdminCommands.Phrases)
	return;

::AdminCommands.Phrases.Zspawn <-
{
	SpawnInfected = 
	{
		english = "{orange}Admin Commands{default}: Spawned a %s."
		tchinese = "{orange}Admin Commands{default}: 已生成 %s"
		schinese = "{orange}Admin Commands{default}: 已生成 %s"
	}
	TrySpawnInfected = 
	{
		english = "{orange}Admin Commands{default}: Trying to spawn %s."
		tchinese = "{orange}Admin Commands{default}: 嘗試生成 %s"
		schinese = "{orange}Admin Commands{default}: 尝试生成 %s"
	}
}

::AdminCommands.LoadPhrases_Zspawn <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_Zspawn");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_Zspawn", AdminCommands.Phrases.Zspawn);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.Zspawn)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.Zspawn[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.Zspawn[name][lang];
					}
					else
						AdminCommands.Phrases.Zspawn[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.Zspawn)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.Zspawn[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_Zspawn;
}

::AdminCommands.LoadPhrases_Zspawn();


::AdminCommands.ZombieType <-
{
	common = 0
	infected = 0
	smoker = 1
	boomer = 2
	hunter = 3
	spitter = 4
	jockey = 5
	charger = 6
	witch = 7
	tank = 8
	mob = 10
	witch_bride = 11
}

::AdminCommands.Functions.Zspawn <- function(client, zombie, nolimit = false, isauto = false)
{
	local zombietype = zombie;
	if(zombietype in AdminCommands.ZombieType)
		zombietype = AdminCommands.ZombieType[zombietype];
	else if(zombietype == "random")
		zombietype = RandomInt(0, 8);
	else
		return;
	
	if(zombietype == 11)
	{
		if(!IsModelPrecached("models/infected/witch_bride.mdl"))
			PrecacheModel("models/infected/witch_bride.mdl");
	}
	
	local amount;
	
	if(AdminCommands.Settings.PrintMessage & 256)
		amount = HelperLib.GetAliveInfectedPlayers().len();
	
	local DOTable = DirectorScript.GetDirectorOptions();
	
	if(nolimit)
	{
		local saved = 
		{
			TankLimit = "TankLimit" in DOTable ? DOTable.TankLimit : null
			cm_TankLimit = "cm_TankLimit" in DOTable ? DOTable.cm_TankLimit : null
			WitchLimit = "WitchLimit" in DOTable ? DOTable.WitchLimit : null
			cm_WitchLimit = "cm_WitchLimit" in DOTable ? DOTable.cm_WitchLimit : null
			MaxSpecials = "MaxSpecials" in DOTable ? DOTable.MaxSpecials : null
			cm_MaxSpecials = "cm_MaxSpecials" in DOTable ? DOTable.cm_MaxSpecials : null
		}
		
		DOTable.TankLimit <- 99;
		DOTable.cm_TankLimit <- 99;
		DOTable.WitchLimit <- 99;
		DOTable.cm_WitchLimit <- 99;
		DOTable.MaxSpecials <- 99;
		DOTable.cm_MaxSpecials <- 99;
		
		if(zombietype == 10)
			ZSpawn({type = zombietype, pos = Vector(0,0,0)});
		else if(isauto)
			ZSpawn({type = zombietype});
		else
			ZSpawn({type = zombietype, pos = HelperLib.GetLookingPosition(client)});
		
		foreach(n, v in saved)
		{
			if(n in DOTable && DOTable[n] == 99)
			{
				if(v == null)
					delete DOTable[n];
				else
					DOTable[n] <- v;
			}
		}
	}
	else
	{
		local saved = 
		{
			TankLimit = "TankLimit" in DOTable ? DOTable.TankLimit : null
			cm_TankLimit = "cm_TankLimit" in DOTable ? DOTable.cm_TankLimit : null
			WitchLimit = "WitchLimit" in DOTable ? DOTable.WitchLimit : null
			cm_WitchLimit = "cm_WitchLimit" in DOTable ? DOTable.cm_WitchLimit : null
		}
		
		DOTable.TankLimit <- 99;
		DOTable.cm_TankLimit <- 99;
		DOTable.WitchLimit <- 99;
		DOTable.cm_WitchLimit <- 99;
		
		if(zombietype == 10)
			ZSpawn({type = zombietype, pos = Vector(0,0,0)});
		else if(isauto)
			ZSpawn({type = zombietype});
		else
			ZSpawn({type = zombietype, pos = HelperLib.GetLookingPosition(client)});
		
		foreach(n, v in saved)
		{
			if(n in DOTable && DOTable[n] == 99)
			{
				if(v == null)
					delete DOTable[n];
				else
					DOTable[n] <- v;
			}
		}
	}
	
	if(AdminCommands.Settings.PrintMessage & 256)
	{
		if(zombietype == 0 || zombietype == 7 || zombietype == 10 || zombietype == 11 || amount < HelperLib.GetAliveInfectedPlayers().len())
		{
			foreach(human in HelperLib.GetHumans())
			{
				PrintLib.TPrintToChatEx(0.1, human,  AdminCommands.Phrases.Zspawn.SpawnInfected, zombie);
			}
		}
	}
}

::AdminCommands.Functions.Zombie <- function(client, model)
{
	local modelname = "models/infected/" + model + ".mdl";
	if(!IsModelPrecached(modelname))
		PrecacheModel(modelname);
	
	local ent = SpawnEntityFromTable("commentary_zombie_spawner", {origin = HelperLib.GetLookingPosition(client)});
	if(!ent)
		return;
		
	DoEntFire("!self", "SpawnZombie", model, 0.0, null, ent);
	DoEntFire("!self", "Kill", "", 0.0, null, ent);
	
	if(AdminCommands.Settings.PrintMessage & 256)
	{
		foreach(human in HelperLib.GetHumans())
		{
			PrintLib.TPrintToChatEx(0.1, human,  AdminCommands.Phrases.Zspawn.TrySpawnInfected, "\"" + model + "\"");
		}
	}
}

::EventLib.OnChatTriggers.Player.AdminCommands_Zspawn <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "z_spawn" || cmd == "zspawn")
	{
		if (!AdminCommands.HasAdminFlags(Player, "brz", "z_spawn"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: z_spawn <infected> [amount/auto?] [auto?]");
				break;
			}
			case 2:
			{
				AdminCommands.Functions.Zspawn(Player, args[1].tolower(), AdminCommands.Settings.ZSpawnNoLimit);
				
				break;
			}
			case 3:
			{
				local isauto = false;
				local amount;
				if(args[2].tolower() == "auto")
				{
					isauto = true;
					amount = 1;
				}
				else
				{
					try
					{
						amount = args[2].tointeger();
					}
					catch(a)
					{
						amount = 1;
					}
				}
				
				for(local i = 0; i < amount; i++)
					AdminCommands.Functions.Zspawn(Player, args[1].tolower(), AdminCommands.Settings.ZSpawnNoLimit, isauto);
				
				break;
			}
			default:
			{
				local amount;
				
				try
				{
					amount = args[2].tointeger();
				}
				catch(a)
				{
					amount = 1;
				}
				
				for(local i = 0; i < amount; i++)
					AdminCommands.Functions.Zspawn(Player, args[1].tolower(), AdminCommands.Settings.ZSpawnNoLimit, !!args[3]);
				
				break;
			}
		}
	}
	else if (cmd == "zombie")
	{
		if (!AdminCommands.HasAdminFlags(Player, "brz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: zombie <model> [amount]");
				break;
			}
			case 2:
			{
				AdminCommands.Functions.Zombie(Player, args[1].tolower());
				break;
			}
			default:
			{
				local amount;
				
				try
				{
					amount = args[2].tointeger();
					
				}
				catch(a)
				{
					amount = 1;
				}
				
				for(local i = 0; i < amount; i++)
					AdminCommands.Functions.Zombie(Player, args[1].tolower());
				break;
			}
		}
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Zspawn <- function(Player, PlayerID, args, length, text)
{
	::EventLib.OnChatTriggers.Player.AdminCommands_Zspawn(Player, PlayerID, args, length, text);
}