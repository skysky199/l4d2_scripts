/*
	Admin Commands - Core by skysky199 (STEAM_1:0:56199937)
*/

if ("AdminCommands" in getroottable())
{
	__CollectEventCallbacks(::AdminCommands.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
	return;
}

IncludeScript("FilterLib/FilterLib");
IncludeScript("WeaponLib/WeaponLib");
IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnChatTriggers");
IncludeScript("EventLib/OnConsoleCommand");
IncludeScript("EventLib/OnJoined");

::AdminCommands <-
{
	Cache = {}
	
	Settings = 
	{
		PrintMessage = 2147483647
		TargetSelf = true
		ZSpawnNoLimit = false
		CanKillSelf = false
		CanDropSelf = false
	}
	
	Overrides = {}
	
	Admins = {}
	
	Phrases = 
	{
		Common = 
		{
			AdminsOnly = 
			{
				english = "{orange}Admin Commands{default}: Only Admins have access to this command."
				tchinese = "{orange}Admin Commands{default}: 你無權使用該指令"
				schinese = "{orange}Admin Commands{default}: 你无权使用该指令"
				koreana = "{orange}Admin Commands{default}: 당신은 이 명령을 사용할 권한이 없습니다"
				japanese = "{orange}Admin Commands{default}: このコマンドにアクセスする権限がありません"
				russian = "{orange}Admin Commands{default}: У вас нет доступа к этой команде"
				vietnamese = "{orange}Admin Commands{default}: Bạn không có quyền sử dụng lệnh này"
			}
			UpdateAdminFlags =
			{
				english = "{orange}Admin Commands{default}: Updated Admin permissions for %s."
				tchinese = "{orange}Admin Commands{default}: 已更新 %s 擁有的管理員權限"
				schinese = "{orange}Admin Commands{default}: 已更新 %s 拥有的管理员权限"
			}
			RefreshAdmins =
			{
				english = "{orange}Admin Commands{default}: Refreshed the Admin list."
				tchinese = "{orange}Admin Commands{default}: 已更新管理員清單"
				schinese = "{orange}Admin Commands{default}: 已更新管理员清单"
			}
			ClientNotFound = 
			{
				english = "{orange}Admin Commands{default}: No matching client was found."
				tchinese = "{orange}Admin Commands{default}: 未有發現符合條件的客戶端"
				schinese = "{orange}Admin Commands{default}: 未发现匹配的客户端"
				koreana = "{orange}Admin Commands{default}: 일치하는 클라이언트를 찾을 수 없습니다"
				japanese = "{orange}Admin Commands{default}: 条件にマッチするクライアントは見つかりませんでした"
				russian = "{orange}Admin Commands{default}: Не найден подходящий игрок"
				vietnamese = "{orange}Admin Commands{default}: Không tìm thấy người dùng phù hợp"
			}
			CanNotTarget =
			{
				english = "{orange}Admin Commands{default}: You cannot target this player."
				tchinese = "{orange}Admin Commands{default}: 你不可以訂定該玩家"
				schinese = "{orange}Admin Commands{default}: 您无法操作该玩家"
				koreana = "{orange}Admin Commands{default}: 이 플레이어를 목표로 할 수 없습니다"
				japanese = "{orange}Admin Commands{default}: このプレイヤーをターゲット出来ません"
				russian = "{orange}Admin Commands{default}: Вы не можете выбрать этого игрока"
				vietnamese = "{orange}Admin Commands{default}: Bạn không thể chọn người chơi này làm mục tiêu"
			}
			CanNotTargetBot = 
			{
				english = "{orange}Admin Commands{default}: Unable to perform this command on a bot."
				tchinese = "{orange}Admin Commands{default}: 無法對機器人(Bot)發出該指令"
				schinese = "{orange}Admin Commands{default}: 无法对机器人发出该指令"
				koreana = "{orange}Admin Commands{default}: 이 명령은 봇에게는 사용할 수 없습니다"
				japanese = "{orange}Admin Commands{default}: このコマンドはボットには実行出来ません"
				russian = "{orange}Admin Commands{default}: Нельзя применить эту команду к боту"
				vietnamese = "{orange}Admin Commands{default}: Không thể thực hiện lệnh này lên máy"
			}
			TargetMustBeDead = 
			{
				english = "{orange}Admin Commands{default}: This command can only be used on dead players."
				tchinese = "{orange}Admin Commands{default}: 該指令只能用於已死的玩家"
				schinese = "{orange}Admin Commands{default}: 该指令只能用于已死玩家"
				koreana = "{orange}Admin Commands{default}: 이 명령은 오직 죽은 플레이어에게만 쓰일 수 있습니다"
				japanese = "{orange}Admin Commands{default}: このコマンドは死亡しているプレイヤーにのみ使用可能です"
				russian = "{orange}Admin Commands{default}: Эта команда может использоваться только на мертвых игроках"
				vietnamese = "{orange}Admin Commands{default}: Câu lệnh này chỉ có thể dùng lên người chơi đã chết"
			}
			TargetMustBeAlive = 
			{
				english = "{orange}Admin Commands{default}: This command can only be used on alive players."
				tchinese = "{orange}Admin Commands{default}: 該指令只能用於活的玩家"
				schinese = "{orange}Admin Commands{default}: 该指令只能用于活人玩家"
				koreana = "{orange}Admin Commands{default}: 이 명령은 오직 살아있는 플레이어에게만 쓰일 수 있습니다"
				japanese = "{orange}Admin Commands{default}: このコマンドは生存しているプレイヤーにのみ使用可能です"
				russian = "{orange}Admin Commands{default}: Эта команда может использоваться только на живых игроках"
				vietnamese = "{orange}Admin Commands{default}: Câu lệnh này chỉ có thể dùng lên người chơi còn sống"
			}
			SeeConsole = 
			{
				english = "{orange}Admin Commands{default}: See console for output."
				tchinese = "{orange}Admin Commands{default}: 請參看控制台的輸出"
				schinese = "{orange}Admin Commands{default}: 请看控制台输出"
				koreana = "{orange}Admin Commands{default}: 출력을 보려면 콘솔을 보세요"
				japanese = "{orange}Admin Commands{default}: 結果はコンソールを見てください"
				russian = "{orange}Admin Commands{default}: Результат выведен в консоль"
				vietnamese = "{orange}Admin Commands{default}: Xem đầu ra ở bảng điều khiển"
			}
		}
	}
	
	Functions = {}
	
	function LoadSettings()
	{
		local table = HelperLib.LoadTable("AdminCommands/Settings");
		
		if (table == null)
		{
			HelperLib.SaveTable("AdminCommands/Settings", AdminCommands.Settings);
		}
		else 
		{
			foreach(setting, val in table)
			{
				if (setting in AdminCommands.Settings)
				{
					AdminCommands.Settings[setting] = val;
				}
			}
		}
		
		AdminCommands.Settings.PrintMessage = AdminCommands.Settings.PrintMessage.tointeger();
		
		delete LoadSettings;
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/AdminCommands_Common");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/AdminCommands_Common", AdminCommands.Phrases.Common);
		}
		else 
		{
			foreach(name, lan in Table)
			{
				if (name in AdminCommands.Phrases.Common)
				{
					foreach(lang, phrase in lan)
					{
						if(phrase == "")
						{
							AdminCommands.Phrases.Common[name][lang] <- "(o゜▽゜)o☆";
							delete AdminCommands.Phrases.Common[name][lang];
						}
						else
							AdminCommands.Phrases.Common[name][lang] <- phrase;
					}
				}
			}
		}
		
		foreach(name, lan in AdminCommands.Phrases.Common)
		{
			foreach(lang, phrase in lan)
			{
				phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
				phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
				phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
				phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
				AdminCommands.Phrases.Common[name][lang] = "\x01" + phrase;
			}
		}
		
		delete AdminCommands.LoadPhrases;
	}
	
	function LoadAdmins()
	{
		local table = HelperLib.LoadTable("AdminCommands/Admins");
		
		if (table == null)
		{
			table = {};
			if(IsDedicatedServer())
			{
				StringToFile("AdminCommands/Admins.tbl", "{\n//[\"STEAM_x:x:xxxxxxx\"] = \"z\",\n}\n");
			}
			else
			{
				EventLib.OnJoined.Player.AdminCommands <- function (Player, PlayerID, IP, xuid)
				{
					if(IsPlayerABot(Player))
						return;
					
					foreach(player in HelperLib.GetHumans())
					{
						if(player == GetListenServerHost() || Director.IsSinglePlayerGame())
						{
							StringToFile("AdminCommands/Admins.tbl", "{\n[\"" + player.GetNetworkIDString() + "\"] = \"z\", //" + player.GetPlayerName() + "\n}\n");
							AdminCommands.LoadAdmins();
							delete EventLib.OnJoined.Player.AdminCommands;
							break;
						}
					}
				}
				
				return;
			}
		}
		
		foreach(id, flag in table)
		{
			table[id] = table[id].tolower();
		}
		
		AdminCommands.Admins = table;
		
		delete LoadAdmins;
	}
	
	function LoadOverrides()
	{
		local table = HelperLib.LoadTable("AdminCommands/Overrides");
		
		if (table == null)
		{
			local Array = 
			[
				"//Overrides cmd flags, examples:"
				"//console = \"ab\","
				"//noclip = \"acdb\","
				""
				""
			]
			HelperLib.SaveTable("AdminCommands/Overrides", {}, Array);
		}
		else 
		{
			foreach(cmd, flags in table)
			{
				AdminCommands.Overrides[cmd] <- flags.tostring();
			}
		}
		
		delete LoadOverrides;
	}
	
	function LoadCache()
	{
		local table = {};
		RestoreTable("admin_commands_cache", table);
		
		if(table != null && table.len() != 0)
		{
			if("IsGod" in table)
			{
				local temp = table.IsGod;
				table.IsGod = {};
				
				foreach(idx, a in temp)
				{
					table.IsGod[idx.tointeger()] <- true;
				}
				
				if(table.IsAnyoneGod)
				{
					TimerLib.AddTimerByName("AdminCommands_God_BlockDrown", 1.0, function(tbl)
					{
						tbl = ::AdminCommands.Cache.IsGod;
						local p;
						foreach(index, a in tbl)
						{
							p = PlayerInstanceFromIndex(index);
							if(p)
								NetProps.SetPropInt(p , "m_nDrownDmgRate", -100);
						}
						
						return ::AdminCommands.Cache.IsAnyoneGod;
					}, {}, TIMER_REPEAT|TIMER_MAP_CHANGE);
				}
			}
			
			if("IsInfiniteAmmo" in table)
			{
				local temp = table.IsInfiniteAmmo;
				table.IsInfiniteAmmo = {};
				
				foreach(idx, a in temp)
				{
					table.IsInfiniteAmmo[idx.tointeger()] <- true;
				}
				
				TimerLib.AddTimerByName("AdminCommands_InfiniteAmmo", 0.01, function(playertable)
				{
					playertable = ::AdminCommands.Cache.IsInfiniteAmmo;
					local survivor, weapon;
					foreach(index, upgrade in playertable)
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
				}, {}, TIMER_REPEAT|TIMER_MAP_CHANGE);
			}
			
			if("IsInfiniteUpgrade" in table)
			{
				local temp = table.IsInfiniteUpgrade;
				table.IsInfiniteUpgrade = {};
				
				foreach(idx, a in temp)
				{
					table.IsInfiniteUpgrade[idx.tointeger()] <- a;
				}
				
				TimerLib.AddTimerByName("AdminCommands_InfiniteUpgrade", 0.01, function(playertable)
				{
					playertable = ::AdminCommands.Cache.IsInfiniteUpgrade;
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
				}, {}, TIMER_REPEAT|TIMER_MAP_CHANGE);
			}
			
			if("IsUnlimitedAmmo" in table)
			{
				local temp = table.IsUnlimitedAmmo;
				table.IsUnlimitedAmmo = {};
				
				foreach(idx, a in temp)
				{
					table.IsUnlimitedAmmo[idx.tointeger()] <- true;
				}
				
				TimerLib.AddTimerByName("AdminCommands_UnlimitedAmmo", 0.01, function(playertable)
				{
					playertable = ::AdminCommands.Cache.IsUnlimitedAmmo;
					local survivor, weapon, inv, ammotype, maxammo;
					foreach(index, upgrade in playertable)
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
				}, {}, TIMER_REPEAT|TIMER_MAP_CHANGE);
			}
			
			AdminCommands.Cache = table;
		}
		
		delete LoadCache;
	}
	
	GetAdminFlags = function(player)
	{
		if(IsPlayerABot(player))
			return "";
		
		local steamid = player.GetNetworkIDString();
		
		if(steamid in AdminCommands.Admins)
			return AdminCommands.Admins[steamid];
		return "";
	}
	
	HasAdminFlags = function(player, flags = "z", cmd = "")
	{
		if(IsPlayerABot(player))
			return false;
		if(cmd != "")
		{
			if(cmd in AdminCommands.Overrides)
				flags = AdminCommands.Overrides + "z";
		}
		if(flags == "")
			return true;
		
		local steamid = player.GetNetworkIDString();
		flags = flags.tostring();
		
		if(steamid in AdminCommands.Admins)
		{
			for(local i = 0; i < flags.len(); i++)
			{
				if(AdminCommands.Admins[steamid].find(flags[i].tochar().tolower()) != null)
					return true;
			}
		}
		
		return false;
	}
	
	GameEvents = 
	{
		OnGameEvent_map_transition = function (params)
		{
			if("IsGod" in AdminCommands.Cache)
			{
				local table = clone(AdminCommands.Cache.IsGod);
				foreach(idx, a in table)
				{
					if(idx > 32 || idx <= 0)
						delete AdminCommands.Cache.IsGod[idx];
					else if(!PlayerInstanceFromIndex(idx))
						delete AdminCommands.Cache.IsGod[idx];
				}
			}
			
			if("IsNoclip" in AdminCommands.Cache)
			{
				AdminCommands.Cache.IsNoclip = {};
			}
			
			SaveTable("admin_commands_cache", AdminCommands.Cache);
		}
	}
}

::AdminCommands.LoadSettings();
::AdminCommands.LoadPhrases();
::AdminCommands.LoadAdmins();
::AdminCommands.LoadOverrides();
::AdminCommands.LoadCache();

::AdminCommands.Functions.AddAdmin <- function(player, flag = "b")
{
	local steamid = player.GetNetworkIDString();
	local name = player.GetPlayerName();
	local table = HelperLib.LoadTable("AdminCommands/Admins");
	
	if (table == null)
		table = {};
		
	flag = flag.tolower();
	
	if(flag.find("z") != null)
		flag = "z";
		
	if(steamid in table)
	{
		local temp = "";
		for(local i = 0; i < flag.len(); i++)
		{
			if(table[steamid].find(flag[i].tochar().tolower()) == null && temp.find(flag[i].tochar().tolower()) == null)
				temp += flag[i].tochar().tolower();
		}
		
		if(temp == "")
			return;
		
		flag = temp;
		
		if(flag.find("z") != null)
			table[steamid] = "z";
		else
			table[steamid] = table[steamid] + flag;
		
		local FileText = FileToString("AdminCommands/Admins.tbl");
		local Left = FileText.find("=", FileText.find(steamid))+1;
		local Right = FileText.find("\n", Left);
		
		local NewText = FileText.slice(0, Left) + " \"" + table[steamid] + "\"," + " //" + name + "\n" + FileText.slice(Right+1, FileText.len());
		StringToFile("AdminCommands/Admins.tbl", NewText);
	}
	else
	{
		local temp = "";
		for(local i = 0; i < flag.len(); i++)
		{
			if(temp.find(flag[i].tochar().tolower()) == null)
				temp += flag[i].tochar().tolower();
		}
		
		if(temp == "")
			return;
		
		flag = temp;
		
		table[steamid] <- flag;
		local FileText = FileToString("AdminCommands/Admins.tbl");
		local LastCharIndex = -1;
		local CharIndex = -1;
		while (CharIndex = FileText.find("}", CharIndex+1))
			LastCharIndex = CharIndex;
		
		local NewText = FileText.slice(0, LastCharIndex) + "[\"" + steamid + "\"]" + " = \"" + flag + "\", //" + name + "\n}\n";
		StringToFile("AdminCommands/Admins.tbl", NewText);
	}
	
	AdminCommands.Admins = table;
}

::AdminCommands.Functions.RemoveAdmin <- function(player)
{
	local steamid = player.GetNetworkIDString();
	local table = HelperLib.LoadTable("AdminCommands/Admins");
	
	if (table == null)
		table = {};
		
	if(steamid in table)
	{
		delete table[steamid];
		
		local FileText = FileToString("AdminCommands/Admins.tbl");
		local Left = FileText.find(steamid);
		local Right = FileText.find("\n", Left);
		
		Left -= 5;
		if(Left < 0)
			Left = 0;
		
		Left = FileText.find("\n", Left);
		
		local NewText = FileText.slice(0, Left) + FileText.slice(Right, FileText.len());
		StringToFile("AdminCommands/Admins.tbl", NewText);
	}
	
	AdminCommands.Admins = table;
}

::AdminCommands.Functions.RefreshAdmins <- function()
{
	local table = HelperLib.LoadTable("AdminCommands/Admins");
		
	if (table == null)
		table = {};
	
	foreach(id, flag in table)
	{
		table[id] = table[id].tolower();
	}
	
	AdminCommands.Admins = table;
}

::EventLib.OnChatTriggers.Player.AdminCommands_Common <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if (cmd == "add_admin")
	{
		if (!AdminCommands.HasAdminFlags(Player, "z", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: add_admin <name> [flags]");
				break;
			}
			case 2:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 1))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.GetClassname() != "player")
						continue;
					
					if(IsPlayerABot(client))
					{
						if (AdminCommands.Settings.PrintMessage & 1)
							PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTargetBot);
						continue;
					}
					
					AdminCommands.Functions.AddAdmin(client);
					
					if(AdminCommands.Settings.PrintMessage & 1)
					{
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.UpdateAdminFlags, client.GetPlayerName());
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
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 1))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.GetClassname() != "player")
						continue;
						
					if(IsPlayerABot(client))
					{
						if (AdminCommands.Settings.PrintMessage & 1)
							PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTargetBot);
						continue;
					}
					if(AdminCommands.HasAdminFlags(client, "z"))
					{
						if (AdminCommands.Settings.PrintMessage & 1)
							PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
						continue;
					}
					
					AdminCommands.Functions.AddAdmin(client, args[2]);
					
					if(AdminCommands.Settings.PrintMessage & 1)
					{
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.UpdateAdminFlags, client.GetPlayerName());
					}
				}
				
				break;
			}
		}
	}
	else if (cmd == "remove_admin")
	{
		if (!AdminCommands.HasAdminFlags(Player, "z", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: remove_admin <name>");
				break;
			}
			default:
			{
				local clients = [];
				local IsFilter = FilterLib.GetTargetArray(Player, args[1], clients);
				
				if(!clients.len())
				{
					if (!IsFilter && (AdminCommands.Settings.PrintMessage & 1))
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.ClientNotFound);
					break;
				}
				
				foreach(idx, client in clients)
				{
					if(client.GetClassname() != "player")
						continue;
						
					if(IsPlayerABot(client))
					{
						if (AdminCommands.Settings.PrintMessage & 1)
							PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTargetBot);
						continue;
					}
					if(AdminCommands.HasAdminFlags(client, "z"))
					{
						if (AdminCommands.Settings.PrintMessage & 1)
							PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.CanNotTarget);
						continue;
					}
					
					AdminCommands.Functions.RemoveAdmin(client);
					
					if(AdminCommands.Settings.PrintMessage & 1)
					{
						PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.UpdateAdminFlags, client.GetPlayerName());
					}
				}
				break;
			}
		}
	}
	else if (cmd == "refresh_admin" || cmd == "refresh_admins")
	{
		if (!AdminCommands.HasAdminFlags(Player, "bz", "refresh_admin"))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		AdminCommands.Functions.RefreshAdmins();
					
		if(AdminCommands.Settings.PrintMessage & 1)
		{
			PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Common.RefreshAdmins);
		}
	}
	else if (cmd == "console")
	{
		if (!AdminCommands.HasAdminFlags(Player, "z", cmd))
		{
			PrintLib.TPrintToChatEx(0.1, Player, AdminCommands.Phrases.Common.AdminsOnly);
			return;
		}
		
		switch (length)
		{
			case 1: 
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Admin Commands" + "\x01" + ": Usage: console <cmd>");
				break;
			}
			default:
			{
				local Cmd = "";
				foreach(i, s in args)
				{
					if(i > 0)
						Cmd += s + " ";
				}
				Cmd = HelperLib.StringReplace(Cmd, "'", "\"");
				
				SendToServerConsole(Cmd.slice(0, Cmd.len()-1));
				
				break;
			}
		}
	}
}

::EventLib.OnConsoleCommand.Player.AdminCommands_Common <- function(Player, PlayerID, args, length, arg)
{
	::EventLib.OnChatTriggers.Player.AdminCommands_Common(Player, PlayerID, args, length, arg);
}

__CollectEventCallbacks(::AdminCommands.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);