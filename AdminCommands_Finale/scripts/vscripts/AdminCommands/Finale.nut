/*
	Admin Commands - Finale by skysky199 (STEAM_1:0:56199937)
*/

if("Finale" in AdminCommands.Phrases)
	return;

::AdminCommands.Phrases.Finale <-
{
	ForceTrigger = 
	{
		english = "{orange}Admin Commands{default}: Force-start the finale."
		tchinese = "{orange}Admin Commands{default}: 強制救援開始"
		schinese = "{orange}Admin Commands{default}: 强制救援开始"
	}
	ForceRescue = 
	{
		english = "{orange}Admin Commands{default}: Force the rescue to arrive."
		tchinese = "{orange}Admin Commands{default}: 強制救援到達"
		schinese = "{orange}Admin Commands{default}: 强制救援到达"
	}
	ForceEnd = 
	{
		english = "{orange}Admin Commands{default}: Force the game to end."
		tchinese = "{orange}Admin Commands{default}: 強制遊戲結束"
		schinese = "{orange}Admin Commands{default}: 强制游戏结束"
	}
	ForceNext = 
	{
		english = "{orange}Admin Commands{default}: Force the rescue to next stage."
		tchinese = "{orange}Admin Commands{default}: 強制救援到下一階段"
		schinese = "{orange}Admin Commands{default}: 强制救援到下一阶段"
	}
	ForceEndRound = 
	{
		english = "{orange}Admin Commands{default}: Force the round to end."
		tchinese = "{orange}Admin Commands{default}: 強制回合結束"
		schinese = "{orange}Admin Commands{default}: 强制回合结束"
	}
}

::AdminCommands.LoadPhrases_Finale <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_Finale");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_Finale", AdminCommands.Phrases.Finale);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.Finale)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.Finale[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.Finale[name][lang];
					}
					else
						AdminCommands.Phrases.Finale[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.Finale)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.Finale[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_Finale;
}

::AdminCommands.LoadPhrases_Finale();

::AdminCommands.Functions.ForceTrigger <- function()
{
	local ent = null;
	if (ent = Entities.FindByClassname(ent, "trigger_finale"))
	{
		if (Director.GetMapName() == "c2m5_concert")
		{
			local button = null;
			while (button = Entities.FindByClassname(button, "func_button"))
				DoEntFire("!self", "Press", "", 0.0, null, button);
			
			if(!Director.AreAllSurvivorsInFinaleArea())
				EntFire("stadium_entrance_door_relay", "Disable");
		}
			
		foreach(player in HelperLib.GetAliveSurvivors())
		{
			local nav = NavMesh.GetNearestNavArea(player.GetOrigin(), 100.0, false, false);
			if(nav)
			{
				local original = nav.GetSpawnAttributes();
				nav.SetSpawnAttributes(NAV_SPAWN_FINALE);
				
				local reset = function(args)
				{
					if(args.nav.IsValid())
						nav.SetSpawnAttributes(args.original);
				}
				
				HelperLib.RequestFrame(reset, {nav = nav, original = original});
			}
		}
		
		//local finale_nav = SpawnEntityFromTable("point_nav_attribute_region", {origin = Director.GetRandomSurvivor().GetOrigin(), maxs = "999999 999999 999999", mins = "-999999 -999999 -999999", spawnflags = "64"});
		//DoEntFire("!self", "Kill", "", 0.0, null, finale_nav);
		
		EntFire("info_game_event_proxy", "Kill");
		DoEntFire("!self", "ForceFinaleStart", "", 0.0, null, ent);
	}
}

::AdminCommands.Functions.ForceRescue <- function()
{
	AdminCommands.Functions.ForceTrigger();
	local ent = null;
	if (ent = Entities.FindByClassname(ent, "trigger_finale"))
	{
		DoEntFire("!self", "FinaleEscapeStarted", "", 0.0, null, ent);
		EntFire("relay_car_ready", "Trigger");
		NavMesh.UnblockRescueVehicleNav();
	}
}

::AdminCommands.Functions.EndGame <- function()
{
	local finaletbl =
	{
		origin = Vector(0,0,0),
		disableshadows = "1",
		model = "models/props/terror/hamradio.mdl",
		skin = "0",
		VersusTravelCompletion = "0.2",
	};
	
	local fadetbl =
	{
		origin = Vector(0,0,0),
		duration = "0",
		holdtime = "0",
		renderamt = "255",
		rendercolor = "0 0 0",
		spawnflags = "8",
	};
	
	local trigger_finale = SpawnEntityFromTable("trigger_finale", finaletbl);
	local env_fade = SpawnEntityFromTable("env_fade", fadetbl);
	local outtro_stats = SpawnEntityFromTable("env_outtro_stats", {});
	
	FireGameEvent("gameinstructor_nodraw", {});
	
	foreach(survivor in HelperLib.GetAliveSurvivors())
		NetProps.SetPropInt(survivor, "m_takedamage", DAMAGE_NO);
	
	DoEntFire("!self", "Alpha", "255", 0.0, null, env_fade);
	DoEntFire("!self", "Fade", "", 0.0, null, env_fade);
	DoEntFire("!self", "FinaleEscapeFinished", "", 0.0, null, trigger_finale);
	DoEntFire("!self", "FinaleEscapeForceSurvivorPositions", "", 0.0, null, trigger_finale);
	DoEntFire("!self", "RollStatsCrawl", "", 0.1, null, outtro_stats);
}

::AdminCommands.Functions.EndRound <- function(method = 0)
{
	if(method == 0)
	{
		local DOTable = DirectorScript.GetDirectorOptions();
		DOTable.A_CustomFinale_StageCount <- 1;
		DOTable.A_CustomFinale1 <- 8;
		DOTable.A_CustomFinaleValue1 <- 0;
		
		local ent = null;
		if (ent = Entities.FindByClassname(ent, "info_director"))
		{
			DoEntFire("!self", "ScriptedPanicEvent", "", 0.0, null, ent);
			return;
		}
		
		ent = SpawnEntityFromTable("info_director", {pos = Vector(0,0,0)});
		DoEntFire("!self", "ScriptedPanicEvent", "", 0.0, null, ent);
		DoEntFire("!self", "Kill", "", 0.01, null, ent);
	}
	else
	{
		foreach(player in HelperLib.GetAliveSurvivors())
		{
			NetProps.SetPropInt(player, "pl.deadflag", 1);
			NetProps.SetPropInt(player, "m_lifeState", 1);
			NetProps.SetPropInt(player, "movetype", 0);
		}
	}
}

::EventLib.OnChatTriggers.Player.AdminCommands_Finale <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "finale")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bvz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		if(!HelperLib.IsFinalMap())
			return;
		
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: finale <choice>");
				break;
			}
			default:
			{
				local choice = args[1].tolower();
				if(choice == "start")
				{
					if(!Director.IsFinale())
					{
						AdminCommands.Functions.ForceTrigger();
						
						local Delay = function()
						{
							if(Director.IsFinale())
							{
								PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Finale.ForceTrigger);
							}
							
							return false;
						}
						if(AdminCommands.Settings.PrintMessage & 4096)
							TimerLib.AddTimer(0.1, Delay);
					}
				}
				else if(choice == "rescue")
				{
					if (!Director.IsFinaleVehicleReady())
					{
						AdminCommands.Functions.ForceRescue();
						if(AdminCommands.Settings.PrintMessage & 4096)
							PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Finale.ForceRescue);
						
						for(local i = 0; i <= 100; i++)
							Director.ForceNextStage();
					}
				}
				else if(choice == "next")
				{
					if(Director.IsFinale() && !Director.IsFinaleVehicleReady())
					{
						Director.ForceNextStage();
						
						if(AdminCommands.Settings.PrintMessage & 4096)
							PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Finale.ForceNext);
					}
				}
				break;
			}
		}
	}
	else if (cmd == "endgame")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bvz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		AdminCommands.Functions.EndGame();
		
		if(AdminCommands.Settings.PrintMessage & 4096)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Finale.ForceEnd);
		}
	}
	else if (cmd == "restart" || cmd == "endround")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bvz", "restart"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		local choice = 0;
		
		if(length >= 2)
		{
			try
			{
				choice = args[1].tointeger();
			}
			catch(a)
			{
				choice = 0;
			}
		}
		
		AdminCommands.Functions.EndRound(choice);
		
		if(AdminCommands.Settings.PrintMessage & 4096)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Finale.ForceEndRound);
		}
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Finale <- function(Player, PlayerID, args, length, text)
{
	::EventLib.OnChatTriggers.Player.AdminCommands_Finale(Player, PlayerID, args, length, text);
}