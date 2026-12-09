/*
	Admin Commands - Others by skysky199 (STEAM_1:0:56199937)
*/

if("Others" in AdminCommands.Phrases)
	return;

::AdminCommands.Phrases.Others <-
{
	DropFire = 
	{
		english = "{orange}Admin Commands{default}: Dropped a molotov."
		tchinese = "{orange}Admin Commands{default}: 已丟下一瓶火"
		schinese = "{orange}Admin Commands{default}: 已丢下一瓶火"
	}
	DropSpit = 
	{
		english = "{orange}Admin Commands{default}: Dropped a spitter goo."
		tchinese = "{orange}Admin Commands{default}: 已丟下一團酸液"
		schinese = "{orange}Admin Commands{default}: 已丢下一团酸液"
	}
	ScriptSuccess = 
	{
		english = "{orange}Admin Commands{default}: The script ran successfully!"
		tchinese = "{orange}Admin Commands{default}: 腳本執行成功!"
		schinese = "{orange}Admin Commands{default}: 脚本执行成功!"
	}
	ScriptFailed = 
	{
		english = "{orange}Admin Commands{default}: The script failed to run!"
		tchinese = "{orange}Admin Commands{default}: 腳本執行失敗!"
		schinese = "{orange}Admin Commands{default}: 脚本执行失败!"
	}
	Vomit = 
	{
		english = "{orange}Admin Commands{default}: Hit %s with vomit."
		tchinese = "{orange}Admin Commands{default}: 已將膽汁效果賦予 %s"
		schinese = "{orange}Admin Commands{default}: 已将胆汁效果赋予 %s"
	}
	Ignite = 
	{
		english = "{orange}Admin Commands{default}: Ignited %s."
		tchinese = "{orange}Admin Commands{default}: 已點燃 %s"
		schinese = "{orange}Admin Commands{default}: 已点燃 %s"
	}
	Extinguish = 
	{
		english = "{orange}Admin Commands{default}: Extinguished %s."
		tchinese = "{orange}Admin Commands{default}: 已撲滅 %s 的火"
		schinese = "{orange}Admin Commands{default}: 已扑灭 %s 的火"
	}
	MapName = 
	{
		english = "{orange}Admin Commands{default}: Current map is: \"%s\"."
		tchinese = "{orange}Admin Commands{default}: 目前地圖為: \"%s\""
		schinese = "{orange}Admin Commands{default}: 目前地图为: \"%s\""
	}
	ResetAllInfinitAmmo = 
	{
		english = "{orange}Admin Commands{default}: Reset all infinite ammo modes."
		tchinese = "{orange}Admin Commands{default}: 重置所有無限彈藥模式"
		schinese = "{orange}Admin Commands{default}: 重置所有无限弹药模式"
	}
	InfiniteAmmoTarget = 
	{
		english = "{orange}Admin Commands{default}: Set %s to infinite ammo mode."
		tchinese = "{orange}Admin Commands{default}: 設置 %s 為無限彈藥模式"
		schinese = "{orange}Admin Commands{default}: 设置 %s 为无限弹药模式"
	}
	UnInfiniteAmmoTarget = 
	{
		english = "{orange}Admin Commands{default}: Revert %s from infinite ammo mode."
		tchinese = "{orange}Admin Commands{default}: 關閉 %s 的無限彈藥模式"
		schinese = "{orange}Admin Commands{default}: 关闭 %s 的无限弹药模式"
	}
	InfiniteUpgradeTarget = 
	{
		english = "{orange}Admin Commands{default}: Set %s to infinite upgrade ammo mode."
		tchinese = "{orange}Admin Commands{default}: 設置 %s 為無限升級彈藥模式"
		schinese = "{orange}Admin Commands{default}: 设置 %s 为无限升级弹药模式"
	}
	UnInfiniteUpgradeTarget = 
	{
		english = "{orange}Admin Commands{default}: Revert %s from infinite upgrade ammo mode."
		tchinese = "{orange}Admin Commands{default}: 關閉 %s 的無限升級彈藥模式"
		schinese = "{orange}Admin Commands{default}: 关闭 %s 的无限升级弹药模式"
	}
	UnlimitedAmmoTarget = 
	{
		english = "{orange}Admin Commands{default}: Set %s to infinite reserve ammo mode."
		tchinese = "{orange}Admin Commands{default}: 設置 %s 為無限備用彈藥模式"
		schinese = "{orange}Admin Commands{default}: 设置 %s 为无限备用弹药模式"
	}
	EntFire = 
	{
		english = "{orange}Admin Commands{default}: ent_fire executed."
		tchinese = "{orange}Admin Commands{default}: ent_fire 已執行"
		schinese = "{orange}Admin Commands{default}: ent_fire 已执行"
	}
	Freeze = 
	{
		english = "{orange}Admin Commands{default}: Frozen %s."
		tchinese = "{orange}Admin Commands{default}: 已凍結 %s"
		schinese = "{orange}Admin Commands{default}: 已冻结 %s"
	}
	UnFreeze = 
	{
		english = "{orange}Admin Commands{default}: Unfrozen %s."
		tchinese = "{orange}Admin Commands{default}: 已解凍 %s"
		schinese = "{orange}Admin Commands{default}: 已解冻 %s"
	}
}

::AdminCommands.LoadPhrases_Others <- function()
{
	local Table = HelperLib.LoadTable("Translations/AdminCommands_Others");
	
	if (Table == null)
	{
		HelperLib.SaveTable("Translations/AdminCommands_Others", AdminCommands.Phrases.Others);
	}
	else 
	{
		foreach(name, lan in Table)
		{
			if (name in AdminCommands.Phrases.Others)
			{
				foreach(lang, phrase in lan)
				{
					if(phrase == "")
					{
						AdminCommands.Phrases.Others[name][lang] <- "(o゜▽゜)o☆";
						delete AdminCommands.Phrases.Others[name][lang];
					}
					else
						AdminCommands.Phrases.Others[name][lang] <- phrase;
				}
			}
		}
	}
	
	foreach(name, lan in AdminCommands.Phrases.Others)
	{
		foreach(lang, phrase in lan)
		{
			phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
			phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
			phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
			phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
			AdminCommands.Phrases.Others[name][lang] = "\x01" + phrase;
		}
	}
	
	delete AdminCommands.LoadPhrases_Others;
}

::AdminCommands.LoadPhrases_Others();

::AdminCommands.Functions.InfiniteAmmoPlayer <- function(player)
{
	local PlayerIndex = player.GetEntityIndex();
	
	if(PlayerIndex in AdminCommands.Cache.IsInfiniteAmmo)
	{
		delete AdminCommands.Cache.IsInfiniteAmmo[PlayerIndex];
		
		if(AdminCommands.Settings.PrintMessage & 65536)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.UnInfiniteAmmoTarget, player.GetPlayerName());
		}
	}
	else
	{
		AdminCommands.Cache.IsInfiniteAmmo[PlayerIndex] <- true;
		
		if(AdminCommands.Settings.PrintMessage & 65536)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.InfiniteAmmoTarget, player.GetPlayerName());
		}
		
		TimerLib.AddTimerByName("AdminCommands_InfiniteAmmo", 0.01, function(playertable)
		{
			local survivor, weapon;
			foreach(index, i in playertable)
			{
				survivor = PlayerInstanceFromIndex(index);
				if(!survivor)
					continue;
				
				if(survivor.IsSurvivor())
				{
					weapon = survivor.GetActiveWeapon();
					if(weapon && "SetClip1" in weapon)
						weapon.SetClip1(weapon.GetMaxClip1());
				}
			}
			
			return playertable.len() > 0;
		}, AdminCommands.Cache.IsInfiniteAmmo, TIMER_REPEAT|TIMER_MAP_CHANGE);
	}
}

::AdminCommands.Functions.InfiniteUpgradePlayer <- function(player, upgrade)//0 = incendary, 1 = explosive
{
	local PlayerIndex = player.GetEntityIndex();
	
	if(upgrade == -1)
	{
		if(PlayerIndex in AdminCommands.Cache.IsInfiniteUpgrade)
		{
			delete AdminCommands.Cache.IsInfiniteUpgrade[PlayerIndex];
			
			if(AdminCommands.Settings.PrintMessage & 65536)
			{
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.UnInfiniteUpgradeTarget, player.GetPlayerName());
			}
		}
		else
		{
			PrintLib.PrintToChatEx(0.1, player, "\x04" + "Admin Commands" + "\x01" + ": Usage: infinite_upgrade <name> <upgrade>");
		}
	}
	else if(PlayerIndex in AdminCommands.Cache.IsInfiniteUpgrade && AdminCommands.Cache.IsInfiniteUpgrade[PlayerIndex] == upgrade)
	{
		delete AdminCommands.Cache.IsInfiniteUpgrade[PlayerIndex];
		
		if(AdminCommands.Settings.PrintMessage & 65536)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.UnInfiniteUpgradeTarget, player.GetPlayerName());
		}
	}
	else
	{
		AdminCommands.Cache.IsInfiniteUpgrade[PlayerIndex] <- upgrade;
		
		if(AdminCommands.Settings.PrintMessage & 65536)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.InfiniteUpgradeTarget, player.GetPlayerName());
		}
		
		TimerLib.AddTimerByName("AdminCommands_InfiniteUpgrade", 0.01, function(playertable)
		{
			local survivor, weapon, inv;
			foreach(index, upgrade in playertable)
			{
				survivor = PlayerInstanceFromIndex(index);
				if(!survivor)
					continue;
				
				if(survivor.IsSurvivor())
				{
					weapon = survivor.GetActiveWeapon();
					if(weapon && "SetClip1" in weapon)
					{
						weapon.SetClip1(weapon.GetMaxClip1());
					}
					
					inv = {};
					GetInvTable(survivor, inv);
					if("slot0" in inv)
					{
						weapon = inv.slot0;
						if(NetProps.HasProp(weapon, "m_upgradeBitVec"))
						{
							NetProps.SetPropInt(weapon, "m_nUpgradedPrimaryAmmoLoaded", weapon.GetMaxClip1());
							NetProps.SetPropInt(weapon, "m_upgradeBitVec", 1 << upgrade);
						}
					}
				}
			}
			
			return playertable.len() > 0;
		}, AdminCommands.Cache.IsInfiniteUpgrade, TIMER_REPEAT|TIMER_MAP_CHANGE);
	}
}

::AdminCommands.Functions.UnlimitedAmmoPlayer <- function(player)
{
	local PlayerIndex = player.GetEntityIndex();
	
	if(PlayerIndex in AdminCommands.Cache.IsUnlimitedAmmo)
	{
		delete AdminCommands.Cache.IsUnlimitedAmmo[PlayerIndex];
		
		if(AdminCommands.Settings.PrintMessage & 65536)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.UnUnlimitedAmmoTarget, player.GetPlayerName());
		}
	}
	else
	{
		AdminCommands.Cache.IsUnlimitedAmmo[PlayerIndex] <- true;
		
		if(AdminCommands.Settings.PrintMessage & 65536)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.UnlimitedAmmoTarget, player.GetPlayerName());
		}
		
		TimerLib.AddTimerByName("AdminCommands_UnlimitedAmmo", 0.01, function(playertable)
		{
			local survivor, weapon, inv, ammotype, maxammo;
			foreach(index, i in playertable)
			{
				survivor = PlayerInstanceFromIndex(index);
				if(!survivor)
					continue;
				
				if(survivor.IsSurvivor())
				{
					inv = {};
					GetInvTable(survivor, inv);
					if("slot0" in inv)
					{
						weapon = inv.slot0;
						ammotype = NetProps.GetPropInt(weapon, "m_iPrimaryAmmoType");
						maxammo = ::HelperLib.GetMaxAmmo(weapon, ammotype);
						if(::HelperLib.GetReserveAmmo(weapon, survivor, ammotype) < maxammo)
							::HelperLib.SetReserveAmmo(weapon, maxammo, survivor, ammotype);
					}
				}
			}
			
			return playertable.len() > 0;
		}, AdminCommands.Cache.IsUnlimitedAmmo, TIMER_REPEAT|TIMER_MAP_CHANGE);
	}
}

::AdminCommands.Functions.Freeze <- function(entity)
{
	NetProps.SetPropInt(entity, "m_fFlags", NetProps.GetPropInt(entity, "m_fFlags") | FL_FROZEN);
	
	if(AdminCommands.Settings.PrintMessage & 65536)
	{
		if(entity.IsPlayer())
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.Freeze, entity.GetPlayerName());
	}
}

::AdminCommands.Functions.UnFreeze <- function(entity)
{
	NetProps.SetPropInt(entity, "m_fFlags", NetProps.GetPropInt(entity, "m_fFlags") & (~FL_FROZEN));
	
	if(AdminCommands.Settings.PrintMessage & 65536)
	{
		if(entity.IsPlayer())
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.UnFreeze, entity.GetPlayerName());
	}
}

if (!("IsInfiniteAmmo" in ::AdminCommands.Cache))
	::AdminCommands.Cache.IsInfiniteAmmo <- {}

if (!("IsInfiniteUpgrade" in ::AdminCommands.Cache))
	::AdminCommands.Cache.IsInfiniteUpgrade <- {}

if (!("IsUnlimitedAmmo" in ::AdminCommands.Cache))
	::AdminCommands.Cache.IsUnlimitedAmmo <- {}

::EventLib.OnChatTriggers.Player.AdminCommands_Others <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "drop_fire")
	{
		if (!AdminCommands.HasAdminFlags(Player, "byz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		local location = HelperLib.GetLookingPosition(Player);
		location.z += 16.0;
		DropFire(location);
		
		if((AdminCommands.Settings.PrintMessage & 65536))
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.DropFire);
		}
	}
	else if (cmd == "drop_spit")
	{
		if (!AdminCommands.HasAdminFlags(Player, "byz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		local location = HelperLib.GetLookingPosition(Player);
		location.z += 16.0;
		DropSpit(location);
		
		if((AdminCommands.Settings.PrintMessage & 65536))
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.DropSpit);
		}
	}
	else if (cmd == "script")
	{
		if (!AdminCommands.HasAdminFlags(Player, "byz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1: 
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: script <vscript code>");
				break;
			}
			default:
			{
				local Code = text;
				Code = HelperLib.StringReplace(Code, "/script ", "");
				Code = HelperLib.StringReplace(Code, "!script ", "");
				Code = HelperLib.StringReplace(Code, "'", "\"");
				
				try
				{
					local table = 
					{
						self = Player
						compiledscript = compilestring(Code)
					}
					
					table.compiledscript();
					
					if((AdminCommands.Settings.PrintMessage & 65536))
					{
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.ScriptSuccess);
					}
					else
					{
						PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Others.ScriptSuccess);
					}
				}
				catch(a)
				{
					error("\nScript Error: " + a + ".\n");
					
					if((AdminCommands.Settings.PrintMessage & 65536))
					{
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.ScriptFailed);
					}
					else
					{
						PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Others.ScriptFailed);
					}
				}
				break;
			}
		}
	}
	else if (cmd == "vomit")
	{
		if (!AdminCommands.HasAdminFlags(Player, "byz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1: 
			{
				if(AdminCommands.Settings.TargetSelf)
				{
					if(Player.IsIT())
						break;
					
					Player.HitWithVomit();
					if((AdminCommands.Settings.PrintMessage & 65536))
					{
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.Vomit, Player.GetPlayerName());
					}
				}
				else
					PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: vomit <name>");
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 65536))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.IsPlayer())
					{
						if(client.IsIT())
							continue;
							
						client.HitWithVomit();
						
						if((AdminCommands.Settings.PrintMessage & 65536))
						{
							PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.Vomit, client.GetPlayerName());
						}
					}
				}
				
				break;
			}
		}
	}
	else if (cmd == "ignite")
	{
		if (!AdminCommands.HasAdminFlags(Player, "byz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1: 
			{
				if(AdminCommands.Settings.TargetSelf)
				{
					if(!Player.IsOnFire())
					{
						DoEntFire("!self", "IgniteLifeTime", "999999", 0.0, null, Player);
						
						if((AdminCommands.Settings.PrintMessage & 65536))
						{
							PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.Ignite, Player.GetPlayerName());
						}
					}
				}
				else
					PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: ignite <name>");
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 65536))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.IsPlayer())
					{
						if(!client.IsOnFire())
						{
							DoEntFire("!self", "IgniteLifeTime", "999999", 0.0, null, client);
							
							if(AdminCommands.Settings.PrintMessage & 65536)
							{
								PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.Ignite, client.GetPlayerName());
							}
						}
					}
					else if(NetProps.HasProp(client, "m_bIsBurning"))
					{
						if(!NetProps.GetPropInt(client, "m_bIsBurning"))
						{
							DoEntFire("!self", "IgniteLifeTime", "999999", 0.0, null, client);
							NetProps.SetPropInt(client, "m_bIsBurning", 1);
								
							if(AdminCommands.Settings.PrintMessage & 65536)
							{
								PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.Ignite, "\"" + client.tostring() + "\"");
							}
						}
					}
				}
				
				break;
			}
		}
	}
	else if (cmd == "extinguish")
	{
		if (!AdminCommands.HasAdminFlags(Player, "byz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1: 
			{
				if(AdminCommands.Settings.TargetSelf)
				{
					if(Player.IsOnFire())
					{
						Player.Extinguish();
						
						if(AdminCommands.Settings.PrintMessage & 65536)
						{
							PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.Extinguish, Player.GetPlayerName());
						}
					}
				}
				else
					PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: extinguish <name>");
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 65536))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.IsPlayer())
					{
						if(client.IsOnFire())
						{
							client.Extinguish();
							
							if(AdminCommands.Settings.PrintMessage & 65536)
							{
								PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.Extinguish, client.GetPlayerName());
							}
						}
					}
					else if(NetProps.HasProp(client, "m_bIsBurning"))
					{
						if (NetProps.GetPropInt(client, "m_bIsBurning"))
						{
							DoEntFire("!self", "IgniteLifeTime", "0", 0.0, null, client);
							NetProps.SetPropInt(client, "m_bIsBurning", 0);
							
							if(AdminCommands.Settings.PrintMessage & 65536)
							{
								PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.Extinguish, "\"" + client.tostring() + "\"");
							}
						}
					}
				}
				
				break;
			}
		}
	}
	else if (cmd == "mapname")
	{
		if (!AdminCommands.HasAdminFlags(Player, "byz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Others.MapName, Director.GetMapName());
	}
	else if (cmd == "uninfinite_ammo")
	{
		if (!AdminCommands.HasAdminFlags(Player, "byz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		AdminCommands.Cache.IsInfiniteAmmo.clear();
		AdminCommands.Cache.IsInfiniteUpgrade.clear();
		AdminCommands.Cache.IsUnlimitedAmmo.clear();
		
		if (AdminCommands.Settings.PrintMessage & 65536)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.ResetAllInfinitAmmo);
		}
	}
	else if (cmd == "infinite_ammo")
	{
		if (!AdminCommands.HasAdminFlags(Player, "byz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1: 
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: infinite_ammo <name>");
				
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 65536))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.IsPlayer())
					{
						AdminCommands.Functions.InfiniteAmmoPlayer(client);
					}
				}
				
				break;
			}
		}
	}
	else if (cmd == "infinite_upgrade")
	{
		if (!AdminCommands.HasAdminFlags(Player, "byz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1: 
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: infinite_upgrade <name> <upgrade>");
				
				break;
			}
			case 2: 
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 65536))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.IsPlayer())
					{
						AdminCommands.Functions.InfiniteUpgradePlayer(client, -1);
					}
				}
				
				break;
			}
			default:
			{
				local upgrade = args[2];
				if(upgrade == "incendiary_ammo")
					upgrade = 0;
				else if(upgrade == "explosive_ammo")
					upgrade = 1;
				else
				{
					upgrade = upgrade.tointeger();
					if(upgrade < 0 || upgrade > 1)
					{
						PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: infinite_upgrade <name> <upgrade>");
						break;
					}
				}
				
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 65536))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.IsPlayer())
					{
						AdminCommands.Functions.InfiniteUpgradePlayer(client, upgrade);
					}
				}
				
				break;
			}
		}
	}
	else if (cmd == "unlimited_ammo")
	{
		if (!AdminCommands.HasAdminFlags(Player, "byz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1: 
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: unlimited_ammo <name>");
				
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 65536))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.IsPlayer())
					{
						AdminCommands.Functions.UnlimitedAmmoPlayer(client);
					}
				}
				
				break;
			}
		}
	}
	else if(cmd == "ent_fire")
	{
		if (!AdminCommands.HasAdminFlags(Player, "byz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1: case 2: 
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: ent_fire <targetname> <action> [value] [delay]");
				
				break;
			}
			default:
			{
				local target = args[1];
				local action = args[2];
				local value = 3 in args ? args[3] : "";
				local delay = 4 in args ? args[4].tofloat() : 0.0;
				
				if(target == "self" || target == "!self")
				{
					DoEntFire("!self", action, value, delay, null, Player);
				}
				else
				{
					DoEntFire(target, action, value, delay, null, null);
				}
				
				if(AdminCommands.Settings.PrintMessage & 65536)
				{
					PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.EntFire);
				}
				
				break;
			}
		}
	}
	else if(cmd == "freeze")
	{
		if (!AdminCommands.HasAdminFlags(Player, "byz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: freeze <target>");
				
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 65536))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				local ent_name = {};
				
				foreach(idx, client in clients)
				{
					if(!client.IsPlayer())
					{
						ent_name[client.GetClassname()] <- true;
					}
					
					AdminCommands.Functions.Freeze(client);
				}
				
				foreach(n, v in ent_name)
				{
					PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.Freeze, n);
				}
				
				break;
			}
		}
	}
	else if(cmd == "unfreeze")
	{
		if (!AdminCommands.HasAdminFlags(Player, "byz", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: unfreeze <target>");
				
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 65536))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				local ent_name = {};
				
				foreach(idx, client in clients)
				{
					if(!client.IsPlayer())
					{
						ent_name[client.GetClassname()] <- true;
					}
					
					AdminCommands.Functions.UnFreeze(client);
				}
				
				foreach(n, v in ent_name)
				{
					PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Others.UnFreeze, n);
				}
				
				break;
			}
		}
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Others <- function(Player, PlayerID, args, length, text)
{
	::EventLib.OnChatTriggers.Player.AdminCommands_Others(Player, PlayerID, args, length, text);
}