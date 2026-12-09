/*
	Admin Commands - Revive by skysky199 (STEAM_1:0:56199937)
*/

if ("Revive" in AdminCommands.Phrases)
	return;

::AdminCommands.Phrases.Revive <-
{
	RevivePlayer = 
	{
		english = "{orange}Admin Commands{default}: Revived player %s from incapacitated."
		tchinese = "{orange}Admin Commands{default}: 已救起玩家 %s"
		schinese = "{orange}Admin Commands{default}: 已救起玩家 %s"
	}
	DefibPlayer = 
	{
		english = "{orange}Admin Commands{default}: Revived player %s by a defibrillator."
		tchinese = "{orange}Admin Commands{default}: 已電起玩家 %s"
		schinese = "{orange}Admin Commands{default}: 已电起玩家 %s"
	}
	DefibFailed = 
	{
		english = "{orange}Admin Commands{default}: Failed to revive player %s by a defibrillator!"
		tchinese = "{orange}Admin Commands{default}: 無法電起玩家 %s!"
		schinese = "{orange}Admin Commands{default}: 无法电起玩家 %s!"
	}
	RespawnPlayer = 
	{
		english = "{orange}Admin Commands{default}: Respawned player %s."
		tchinese = "{orange}Admin Commands{default}: 已復活玩家 %s"
		schinese = "{orange}Admin Commands{default}: 已复活玩家 %s"
	}
	RespawnFailed = 
	{
		english = "{orange}Admin Commands{default}: Failed to respawn player %s!"
		tchinese = "{orange}Admin Commands{default}: 無法復活玩家 %s!"
		schinese = "{orange}Admin Commands{default}: 无法复活玩家 %s!"
	}
}

::AdminCommands.LoadPhrases_Revive <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_Revive");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_Revive", AdminCommands.Phrases.Revive);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.Revive)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.Revive[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.Revive[name][lang];
					}
					else
						AdminCommands.Phrases.Revive[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.Revive)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.Revive[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_Revive;
}

::AdminCommands.LoadPhrases_Revive();

::AdminCommands.Functions.RevivePlayer <- function(player)
{
	if(NetProps.GetPropInt(player, "m_iTeamNum") != L4D_TEAM_SURVIVOR)
	{
		if(AdminCommands.Settings.PrintMessage & 8192)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
		}
	}
	else if(player.IsIncapacitated() || player.IsHangingFromLedge())
	{
		local infected = player.GetSpecialInfectedDominatingMe();
		if(infected)
			HelperLib.KillPlayer(infected);
			
		player.ReviveFromIncap();
		
		if(player.IsIncapacitated() || player.IsHangingFromLedge())
			return;
		
		if(AdminCommands.Settings.PrintMessage & 8192)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Revive.RevivePlayer, player.GetPlayerName());
		}
	}
	else
	{
		if(AdminCommands.Settings.PrintMessage & 8192)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
		}
	}
}

::AdminCommands.Functions.DefibPlayer <- function(player)
{
	if(NetProps.GetPropInt(player, "m_iTeamNum") != L4D_TEAM_SURVIVOR)
	{
		if(AdminCommands.Settings.PrintMessage & 8192)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
		}
	}
	else if(player.IsDead() || player.IsDying())
	{
		player.ReviveByDefib();
		
		if(player.IsDead() || player.IsDying())
		{
			if(AdminCommands.Settings.PrintMessage & 8192)
			{
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Revive.DefibFailed, player.GetPlayerName());
			}
			return;
		}
			
		FireGameEvent("defibrillator_used", {userid = 0, subject = player.GetPlayerUserId()});
		
		if(AdminCommands.Settings.PrintMessage & 8192)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Revive.DefibPlayer, player.GetPlayerName());
		}
	}
	else
	{
		if(AdminCommands.Settings.PrintMessage & 8192)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.TargetMustBeDead);
		}
	}
}

::AdminCommands.Functions.RespawnPlayer <- function(client, player)
{
	if(NetProps.GetPropInt(player, "m_iTeamNum") != L4D_TEAM_SURVIVOR)
	{
		if(AdminCommands.Settings.PrintMessage & 8192)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
		}
	}
	else if(player.IsDead() || player.IsDying())
	{
		local look = HelperLib.GetLookingPosition(client);
		
		local modelname = player.GetModelName();
		if(modelname != null)
		{
			if(!IsModelPrecached(modelname))
				PrecacheModel(modelname);
		}
		
		local ent = SpawnEntityFromTable("info_survivor_rescue", {origin = look});
		if(!ent)
			return;
		
		NetProps.SetPropEntity(ent, "m_survivor", player);
		
		DoEntFire("!self", "Rescue", "", 0.0, null, ent);
		DoEntFire("!self", "Kill", "", 0.0, null, ent);
		
		DoEntFire("!self", "RunScriptCode", @"
		if(self.IsDead() || self.IsDying())
		{
			if(::AdminCommands.Settings.PrintMessage & 8192)
			{
				::PrintLib.TPrintToChatAllEx(0.1, ::AdminCommands.Phrases.Revive.RespawnFailed, self.GetPlayerName());
			}
			return;
		}
		
		local inv = {};
		GetInvTable(self, inv);
		foreach(s, w in inv)
		{
			::HelperLib.DropItemNoFireEvents(self, w.GetClassname());
			w.Kill();
		}
		
		self.GiveItem(""weapon_pistol"");
		self.GiveItem(""health"");
		
		if(::AdminCommands.Settings.PrintMessage & 8192)
		{
			::PrintLib.TPrintToChatAllEx(0.1, ::AdminCommands.Phrases.Revive.RespawnPlayer, self.GetPlayerName());
		}
		", 0.01, null, player);
		
		DoEntFire("!self", "CancelCurrentScene", "", 0.01, null, player);
	}
	else
	{
		if(AdminCommands.Settings.PrintMessage & 8192)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.TargetMustBeDead);
		}
	}
}

::EventLib.OnChatTriggers.Player.AdminCommands_Revive <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "revive")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bwz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				if(AdminCommands.Settings.TargetSelf)
					AdminCommands.Functions.RevivePlayer(Player);
				else
					PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: revive <name>");
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 8192))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.IsPlayer())
					{
						AdminCommands.Functions.RevivePlayer(client);
					}
				}
				
				break;
			}
		}
	}
	else if (cmd == "defib")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bwz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				if(AdminCommands.Settings.TargetSelf)
					AdminCommands.Functions.DefibPlayer(Player);
				else
					PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: defib <name>");
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 8192))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.IsPlayer())
					{
						AdminCommands.Functions.DefibPlayer(client);
					}
				}
				
				break;
			}
		}
	}
	else if (cmd == "respawn")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bwz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				if(AdminCommands.Settings.TargetSelf)
					AdminCommands.Functions.RespawnPlayer(Player, Player);
				else
					PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: respawn <name>");
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 8192))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.IsPlayer())
					{
						AdminCommands.Functions.RespawnPlayer(Player, client);
					}
				}
				
				break;
			}
		}
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Revive <- function(Player, PlayerID, args, length, text)
{
	::EventLib.OnChatTriggers.Player.AdminCommands_Revive(Player, PlayerID, args, length, text);
}