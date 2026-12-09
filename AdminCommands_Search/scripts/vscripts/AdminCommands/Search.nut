/*
	Admin Commands - Search by skysky199 (STEAM_1:0:56199937)
*/

if("SearchEnt" in AdminCommands.Functions)
	return;

::AdminCommands.Functions.SearchEnt <- function(client, classname, is_targetname = false)
{
	ClientPrint(client, HUD_PRINTCONSOLE , "\nSearch result for " + classname + ":");

	local name;
	local name2;
	local name3;
	local pos = Vector(0,0,0);
	local e = null;
	local owner;
	local ents = [];
	
	if(is_targetname)
	{
		while ((e = Entities.FindByName(e, classname)))
			ents.append(e);
	}
	else
	{
		while ((e = Entities.FindByClassname(e, classname)))
			ents.append(e);
	}
	
	foreach(idx, ent in ents)
	{
		if(!ent.IsValid())
			continue;
		
		pos = ent.GetOrigin();
		name = ent.GetClassname();
		name2 = ent.GetName();
		name3 = null;
		
		if(name[0] == 'w')
		{
			if (name == "weapon_melee")
				name3 = NetProps.GetPropString(ent, "m_strMapSetScriptName");
			else if(name == "weapon_melee_spawn")
				name3 = NetProps.GetPropString(ent, "m_iszMeleeWeapon");
			else if(name == "weapon_spawn")
				name3 = NetProps.GetPropString(ent, "m_iszWeaponToSpawn");
		}
		else if(name[0] == 'u')
		{
			if(name == "upgrade_spawn")
			{
				if(NetProps.GetPropInt(ent, "m_bLaserSight"))
					name3 = "upgrade_laser_sight";
				else if (NetProps.GetPropInt(ent, "m_bUpgradePackIncendiary"))
					name3 = "upgrade_ammo_incendiary";
				else if (NetProps.GetPropInt(ent, "m_bUpgradePackExplosive"))
					name3 = "upgrade_ammo_explosive";
			}
		}
		
		if(ent.IsPlayer())
		{
			if(name2 && name2.len())
			{
				ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s (%s) (userid: %d) is at (%f %f %f) (%.2f%%).", 
				ent.GetEntityIndex(), name, ent.GetPlayerName(), ent.GetPlayerUserId(), pos.x, pos.y, pos.z, GetFlowPercentForPosition(pos, false)));
			}
			else
			{
				ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s: %s (%s) (userid: %d) is at (%f %f %f) (%.2f%%).", 
				ent.GetEntityIndex(), name, name2, ent.GetPlayerName(), ent.GetPlayerUserId(), pos.x, pos.y, pos.z, GetFlowPercentForPosition(pos, false)));
			}
		}
		else
		{
			owner = HelperLib.GetOwner(ent);
			
			if(name2 && name2.len())
			{
				if(owner)
				{
					if(name3 && name3.len())
					{
						if(owner.IsPlayer())
						{
							ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s: %s (%s) is owned by [%d] %s (%s) (userid: %d).", 
							ent.GetEntityIndex(), name, name2, name3, owner.GetEntityIndex(), owner.GetClassname(), owner.GetPlayerName(), owner.GetPlayerUserId()));
						}
						else
						{
							ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s: %s (%s) is owned by [%d] %s.", 
							ent.GetEntityIndex(), name, name2, name3, owner.GetEntityIndex(), owner.GetClassname()));
						}
					}
					else
					{
						if(owner.IsPlayer())
						{
							ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s: %s is owned by [%d] %s (%s) (userid: %d).", 
							ent.GetEntityIndex(), name, name2, owner.GetEntityIndex(), owner.GetClassname(), owner.GetPlayerName(), owner.GetPlayerUserId()));
						}
						else
						{
							ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s: %s is owned by [%d] %s.", 
							ent.GetEntityIndex(), name, name2, owner.GetEntityIndex(), owner.GetClassname()));
						}
					}
				}
				else 
				{
					if(name3 && name3.len())
					{
						if(pos.LengthSqr() > 0.0)
						{
							ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s: %s (%s) is at (%f %f %f) (%.2f%%).", 
							ent.GetEntityIndex(), name, name2, name3, pos.x, pos.y, pos.z, GetFlowPercentForPosition(pos, false)));
						}
						else
						{
							ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s: %s (%s) is found.", 
							ent.GetEntityIndex(), name, name2, name3));
						}
					}
					else
					{
						if(pos.LengthSqr() > 0.0)
						{
							ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s: %s is at (%f %f %f) (%.2f%%).", 
							ent.GetEntityIndex(), name, name2, pos.x, pos.y, pos.z, GetFlowPercentForPosition(pos, false)));
						}
						else
						{
							ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s: %s is found.", 
							ent.GetEntityIndex(), name, name2));
						}
					}
				}
			}
			else
			{
				if(owner)
				{
					if(name3 && name3.len())
					{
						if(owner.IsPlayer())
						{
							ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s (%s) is owned by [%d] %s (%s) (userid: %d).", 
							ent.GetEntityIndex(), name, name3, owner.GetEntityIndex(), owner.GetClassname(), owner.GetPlayerName(), owner.GetPlayerUserId()));
						}
						else
						{
							ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s (%s) is owned by [%d] %s.", 
							ent.GetEntityIndex(), name, name3, owner.GetEntityIndex(), owner.GetClassname()));
						}
					}
					else
					{
						if(owner.IsPlayer())
						{
							ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s is owned by [%d] %s (%s) (userid: %d).", 
							ent.GetEntityIndex(), name, owner.GetEntityIndex(), owner.GetClassname(), owner.GetPlayerName(), owner.GetPlayerUserId()));
						}
						else
						{
							ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s is owned by [%d] %s.", 
							ent.GetEntityIndex(), name, owner.GetEntityIndex(), owner.GetClassname()));
						}
					}
				}
				else 
				{
					if(name3 && name3.len())
					{
						if(pos.LengthSqr() > 0.0)
						{
							ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s (%s) is at (%f %f %f) (%.2f%%).", 
							ent.GetEntityIndex(), name, name3, pos.x, pos.y, pos.z, GetFlowPercentForPosition(pos, false)));
						}
						else
						{
							ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s (%s) is found.", 
							ent.GetEntityIndex(), name, name3));
						}
					}
					else
					{
						if(pos.LengthSqr() > 0.0)
						{
							ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s is at (%f %f %f) (%.2f%%).", 
							ent.GetEntityIndex(), name, pos.x, pos.y, pos.z, GetFlowPercentForPosition(pos, false)));
						}
						else
						{
							ClientPrint(client, HUD_PRINTCONSOLE, format("Entity [%d] %s is found.", 
							ent.GetEntityIndex(), name));
						}
					}
				}
			}
		}
	}
		
	if(AdminCommands.Settings.PrintMessage & 262144)
	{
		PrintLib.TPrintToChatEx(0.1, client, AdminCommands.Phrases.Common.SeeConsole);
	}
}

::EventLib.OnChatTriggers.Player.AdminCommands_Search <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "search")
	{
		if (!AdminCommands.HasAdminFlags(Player, "baz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1: 
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: search <name> [classname/targetname]");
				break;
			}
			case 2: 
			{
				local name = args[1].tolower();
				
				if(name == "all")
					AdminCommands.Functions.SearchEnt(Player, "*");
				else
					AdminCommands.Functions.SearchEnt(Player, name);
				break;
			}
			default:
			{
				local name = args[1].tolower();
				
				if(args[2].tolower() == "targetname")
				{
					AdminCommands.Functions.SearchEnt(Player, name, true);
				}
				else
				{
					if(name == "all")
						AdminCommands.Functions.SearchEnt(Player, "*");
					else
						AdminCommands.Functions.SearchEnt(Player, name);
				}
				
				break;
			}
		}
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Search <- function(Player, PlayerID, args, length, text)
{
	::EventLib.OnChatTriggers.Player.AdminCommands_Search(Player, PlayerID, args, length, text);
}