/*
	Custom Headshot Mode by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnChatTriggers");
IncludeScript("EventLib/OnJoined");

::CustomHeadshot <-
{
	Phrases = 
	{
		AdminsOnly = //Copy from SourceMod
		{
			english = "{orange}Headshot{default}: Only Admins have access to this command."
			tchinese = "{orange}Headshot{default}: 你無權使用該指令"
			schinese = "{orange}Headshot{default}: 你无权使用该指令"
			koreana = "{orange}Headshot{default}: 당신은 이 명령을 사용할 권한이 없습니다"
			japanese = "{orange}Headshot{default}: このコマンドにアクセスする権限がありません"
			russian = "{orange}Headshot{default}: У вас нет доступа к этой команде"
			vietnamese = "{orange}Headshot{default}: Bạn không có quyền sử dụng lệnh này"
		}
		Modify =
		{
			english = "{orange}Headshot{default}: Modified \"%s\" to \"%s\"."
			tchinese = "{orange}Headshot{default}: \"%s\" 已變更為 \"%s\""
			schinese = "{orange}Headshot{default}: \"%s\" 已变更为 \"%s\""
		}
		NotFound =
		{
			english = "{orange}Headshot{default}: Failed! Unable to find \"%s\" in settings."
			tchinese = "{orange}Headshot{default}: 失敗! 在設定中找不到 \"%s\""
			schinese = "{orange}Headshot{default}: 失败! 在设定中找不到 \"%s\""
		}
		LookUp =
		{
			english = "{orange}Headshot{default}: Current setting value of \"%s\" is \"%s\"."
			tchinese = "{orange}Headshot{default}: 目前 \"%s\" 的值為 \"%s\""
			schinese = "{orange}Headshot{default}: 目前 \"%s\" 的值为 \"%s\""
		}
		List = 
		{
			english = "{orange}List of Headshot settings{default}:"
			tchinese = "{orange}Headshot 設定列表{default}:"
			schinese = "{orange}Headshot 设定列表{default}:"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/CustomHeadshot");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/CustomHeadshot", Phrases);
		}
		else 
		{
			foreach(name, lan in Table)
			{
				if (name in Phrases)
				{
					foreach(lang, phrase in lan)
					{
						if(phrase == "")
						{
							Phrases[name][lang] <- "(o゜▽゜)o☆";
							delete Phrases[name][lang];
						}
						else
							Phrases[name][lang] <- phrase;
					}
				}
			}
		}
		
		foreach(name, lan in Phrases)
		{
			foreach(lang, phrase in lan)
			{
				phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
				phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
				phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
				phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
				Phrases[name][lang] = phrase;
			}
		}
		
		delete LoadPhrases;
	}
	
	AdminList = {}
	
	LoadAdmins = function ()
	{
		local table = HelperLib.LoadList("CustomHeadshot/admins.txt");
		
		if (table == null)
		{
			table = {};
			if(IsDedicatedServer())
			{
				StringToFile("CustomHeadshot/admins.txt", "\n");
			}
			else
			{
				EventLib.OnJoined.Player.CustomHeadshot <- function (Player, PlayerID, IP, xuid)
				{
					if(IsPlayerABot(Player))
						return;
					
					foreach(player in HelperLib.GetHumans())
					{
						if(player == GetListenServerHost() || Director.IsSinglePlayerGame())
						{
							StringToFile("CustomHeadshot/admins.txt", player.GetNetworkIDString() + " //" + player.GetPlayerName());
							CustomHeadshot.LoadAdmins();
							delete EventLib.OnJoined.Player.CustomHeadshot;
							break;
						}
					}
				}
				
				return;
			}
		}
		
		CustomHeadshot.AdminList <- table;
		
		delete LoadAdmins;
	}
	
	Settings =
	{
		Enable = true
		HeadshotCI = 0.0
		HeadshotSI = 0.0
		HeadshotTank = 1.0
		HeadshotWitch = 0.0
		ShotgunTank = 1.0
		ShotgunSI = 0.3
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("CustomHeadshot/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Enable = true"
				"HeadshotCI = 0.0"
				"HeadshotSI = 0.0"
				"HeadshotTank = 1.0"
				"HeadshotWitch = 0.0"
				"ShotgunTank = 1.0"
				"ShotgunSI = 0.3"
			]
			
			HelperLib.SaveTable("CustomHeadshot/Settings", {}, Array);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					if (typeof(value) == "float" || typeof(value) == "integer")
					{
						Settings[name] = value.tofloat();
						if (Settings[name] > 1.0)
							Settings[name] = 1.0;
						else if (Settings[name] < 0.0)
							Settings[name] = 0.0;
					}
					else
						Settings[name] = value;
				}
			}
		}
		
		if (Settings.Enable)
		{
			if(Settings.HeadshotCI != 1.0)
				EventLib.OnTakeDamage.Common.CustomHeadshot <- CloneFuncs.Common;
			if(Settings.HeadshotWitch != 1.0)
				EventLib.OnTakeDamage.Witch.CustomHeadshot <- CloneFuncs.Witch;
			if(Settings.HeadshotTank != 1.0 || Settings.ShotgunTank != 1.0)
				EventLib.OnTakeDamage.Tank.CustomHeadshot <- CloneFuncs.Tank;
			if(Settings.HeadshotSI != 1.0 || Settings.ShotgunSI != 1.0)
			{
				EventLib.OnTakeDamage.Smoker.CustomHeadshot <- CloneFuncs.Specials;
				EventLib.OnTakeDamage.Boomer.CustomHeadshot <- CloneFuncs.Specials;
				EventLib.OnTakeDamage.Hunter.CustomHeadshot <- CloneFuncs.Specials;
				EventLib.OnTakeDamage.Spitter.CustomHeadshot <- CloneFuncs.Specials;
				EventLib.OnTakeDamage.Jockey.CustomHeadshot <- CloneFuncs.Specials;
				EventLib.OnTakeDamage.Charger.CustomHeadshot <- CloneFuncs.Charger;
			}
		}
		
		delete LoadSettings;
	}
	
	Command = 
	{
		List = function (player)
		{
			PrintLib.TPrintToChatEx(0.1, player, CustomHeadshot.Phrases.List);
			
			foreach (n, val in CustomHeadshot.Settings)
				PrintLib.PrintToChatEx(0.2, player, format("\"%s\" = \"%s\"", n, val.tostring()));
		}
		
		LookUp = function (player, name)
		{
			foreach (n, val in CustomHeadshot.Settings)
			{
				if (name.tolower() == n.tolower())
				{
					PrintLib.TPrintToChatEx(0.1, player, CustomHeadshot.Phrases.LookUp, n, val.tostring());
					return;
				}
			}
			
			PrintLib.TPrintToChatEx(0.1, player, CustomHeadshot.Phrases.NotFound, name);
		}
		
		Modify = function (player, name, value)
		{
			foreach (n, val in CustomHeadshot.Settings)
			{
				if (name.tolower() == n.tolower())
				{
					local temp = value;
					
					if (temp == "true")
						temp = true;
					else if (temp == "false")
						temp = false;
					else
					{
						temp = temp.tofloat();
						if(temp > 1.0)
						{
							temp = 1.0;
							value = "1.0";
						}
						else if(temp < 0.0)
						{
							temp = 0.0;
							value = "0.0";
						}
					}
						
					CustomHeadshot.Settings[n] = temp;
					
					local FileText = FileToString("CustomHeadshot/Settings.tbl");
					local NewText = FileText.slice(0, FileText.find(n)) + n + " = " + value + FileText.slice(FileText.find("\n", FileText.find(n)), FileText.len());
					StringToFile("CustomHeadshot/Settings.tbl", NewText);
					
					PrintLib.TPrintToChatEx(0.1, player, CustomHeadshot.Phrases.Modify, n, value);
					
					if (CustomHeadshot.Settings.Enable)
					{
						if(CustomHeadshot.Settings.HeadshotCI != 1.0)
							EventLib.OnTakeDamage.Common.CustomHeadshot <- CustomHeadshot.CloneFuncs.Common;
						else
						{
							EventLib.OnTakeDamage.Common.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
							delete EventLib.OnTakeDamage.Common.CustomHeadshot;
						}
						if(CustomHeadshot.Settings.HeadshotWitch != 1.0)
							EventLib.OnTakeDamage.Witch.CustomHeadshot <- CustomHeadshot.CloneFuncs.Witch;
						else
						{
							EventLib.OnTakeDamage.Witch.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
							delete EventLib.OnTakeDamage.Witch.CustomHeadshot;
						}
						if(CustomHeadshot.Settings.HeadshotTank != 1.0 || CustomHeadshot.Settings.ShotgunTank != 1.0)
							EventLib.OnTakeDamage.Tank.CustomHeadshot <- CustomHeadshot.CloneFuncs.Tank;
						else
						{
							EventLib.OnTakeDamage.Tank.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
							delete EventLib.OnTakeDamage.Tank.CustomHeadshot;
						}
						if(CustomHeadshot.Settings.HeadshotSI != 1.0 || CustomHeadshot.Settings.ShotgunSI != 1.0)
						{
							EventLib.OnTakeDamage.Smoker.CustomHeadshot <- CustomHeadshot.CloneFuncs.Specials;
							EventLib.OnTakeDamage.Boomer.CustomHeadshot <- CustomHeadshot.CloneFuncs.Specials;
							EventLib.OnTakeDamage.Hunter.CustomHeadshot <- CustomHeadshot.CloneFuncs.Specials;
							EventLib.OnTakeDamage.Spitter.CustomHeadshot <- CustomHeadshot.CloneFuncs.Specials;
							EventLib.OnTakeDamage.Jockey.CustomHeadshot <- CustomHeadshot.CloneFuncs.Specials;
							EventLib.OnTakeDamage.Charger.CustomHeadshot <- CustomHeadshot.CloneFuncs.Charger;
						}
						else
						{
							EventLib.OnTakeDamage.Smoker.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
							EventLib.OnTakeDamage.Boomer.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
							EventLib.OnTakeDamage.Hunter.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
							EventLib.OnTakeDamage.Spitter.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
							EventLib.OnTakeDamage.Jockey.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
							EventLib.OnTakeDamage.Charger.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
							delete EventLib.OnTakeDamage.Smoker.CustomHeadshot;
							delete EventLib.OnTakeDamage.Boomer.CustomHeadshot;
							delete EventLib.OnTakeDamage.Hunter.CustomHeadshot;
							delete EventLib.OnTakeDamage.Spitter.CustomHeadshot;
							delete EventLib.OnTakeDamage.Jockey.CustomHeadshot;
							delete EventLib.OnTakeDamage.Charger.CustomHeadshot;
						}
					}
					else
					{
						EventLib.OnTakeDamage.Smoker.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
						EventLib.OnTakeDamage.Boomer.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
						EventLib.OnTakeDamage.Hunter.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
						EventLib.OnTakeDamage.Spitter.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
						EventLib.OnTakeDamage.Jockey.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
						EventLib.OnTakeDamage.Charger.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
						EventLib.OnTakeDamage.Tank.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
						EventLib.OnTakeDamage.Witch.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
						EventLib.OnTakeDamage.Common.CustomHeadshot <- function(a,b,c,d,e,f,g,h,i,j,k) {};
						delete EventLib.OnTakeDamage.Smoker.CustomHeadshot;
						delete EventLib.OnTakeDamage.Boomer.CustomHeadshot;
						delete EventLib.OnTakeDamage.Hunter.CustomHeadshot;
						delete EventLib.OnTakeDamage.Spitter.CustomHeadshot;
						delete EventLib.OnTakeDamage.Jockey.CustomHeadshot;
						delete EventLib.OnTakeDamage.Charger.CustomHeadshot;
						delete EventLib.OnTakeDamage.Tank.CustomHeadshot;
						delete EventLib.OnTakeDamage.Witch.CustomHeadshot;
						delete EventLib.OnTakeDamage.Common.CustomHeadshot;
					}
					
					return;
				}
			}
			
			PrintLib.TPrintToChatEx(0.1, player, CustomHeadshot.Phrases.NotFound, name);
		}
	}
	
	CloneFuncs = 
	{
		Specials = function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			Damage = damagetable.DamageDone;
			
			if (!Damage)
				return;
			if (DamageType & (DMG_HEADSHOT | DMG_BLAST | DMG_BURN))
				return;
			if (!AttackerPlayer)
				return;
			if (!AttackerPlayer.IsSurvivor())
				return;
				
			if (DamageType & DMG_BUCKSHOT)
				Damage *= CustomHeadshot.Settings.ShotgunSI;
			else
			{
				if (DamageType & (DMG_BULLET | DMG_CLUB))
					Damage *= CustomHeadshot.Settings.HeadshotSI;
				else if (DamageType & DMG_SLOWBURN)
				{
					Damage *= CustomHeadshot.Settings.HeadshotSI;
					
					local minimum = Victim.GetMaxHealth() * CustomHeadshot.Settings.HeadshotSI;
					
					if (Damage < minimum)
						Damage = minimum;
				}
			}
			
			damagetable.DamageDone = ceil(Damage);
		}
		Charger = function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			Damage = damagetable.DamageDone;
			
			if (!Damage)
				return;
			if (DamageType & (DMG_HEADSHOT | DMG_BLAST | DMG_BURN))
				return;
			if (!AttackerPlayer)
				return;
			if (!AttackerPlayer.IsSurvivor())
				return;
				
			if (DamageType & DMG_BUCKSHOT)
				Damage *= CustomHeadshot.Settings.ShotgunSI;
			else if (DamageType & (DMG_BULLET | DMG_SLOWBURN | DMG_CLUB))
				Damage *= CustomHeadshot.Settings.HeadshotSI;
			
			damagetable.DamageDone = ceil(Damage);
		}
		Tank = function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			Damage = damagetable.DamageDone;
			
			if (!Damage)
				return;
			if (DamageType & (DMG_HEADSHOT | DMG_BLAST | DMG_BURN))
				return;
			if (!AttackerPlayer)
				return;
			if (!AttackerPlayer.IsSurvivor())
				return;
				
			if (DamageType & DMG_BUCKSHOT)
				Damage *= CustomHeadshot.Settings.ShotgunTank;
			else if (DamageType & (DMG_BULLET | DMG_SLOWBURN | DMG_CLUB))
				Damage *= CustomHeadshot.Settings.HeadshotTank;
			
			damagetable.DamageDone = ceil(Damage);
		}
		Witch = function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			Damage = damagetable.DamageDone;
			
			if (!Damage)
				return;
			if (DamageType & (DMG_HEADSHOT | DMG_BLAST | DMG_BURN))
				return;
			if (!AttackerPlayer)
				return;
			if (!AttackerPlayer.IsSurvivor())
				return;
				
			if (DamageType & (DMG_BULLET | DMG_SLOWBURN | DMG_CLUB))
			{
				Damage *= CustomHeadshot.Settings.HeadshotWitch;
				Damage = ceil(Damage);
			}
			
			damagetable.DamageDone = ceil(Damage);
		}
		Common = function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			Damage = damagetable.DamageDone;
			
			if (!Damage)
				return;
			if (DamageType & (DMG_HEADSHOT | DMG_BLAST | DMG_BURN))
				return;
			if (!AttackerPlayer)
				return;
			if (!AttackerPlayer.IsSurvivor())
				return;
				
			if (DamageType & (DMG_BULLET | DMG_CLUB))
			{
				Damage *= CustomHeadshot.Settings.HeadshotCI;
			}
			else if (DamageType & DMG_SLOWBURN)
			{
				Damage *= CustomHeadshot.Settings.HeadshotCI;
				
				local minimum = Victim.GetMaxHealth() * CustomHeadshot.Settings.HeadshotCI;
				
				if (Damage < minimum)
					Damage = minimum;
			}
			
			damagetable.DamageDone = ceil(Damage);
		}
	}
}

::CustomHeadshotEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		CustomHeadshot.LoadSettings();
		CustomHeadshot.LoadAdmins();
		CustomHeadshot.LoadPhrases();
		
		CustomHeadshotEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::CustomHeadshotEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnChatTriggers::Player::CustomHeadshot (Player, PlayerID, args, length, text)
{
	if (args[0].tolower() == "hs")
	{
		if (!HelperLib.IsIDInList(Player, CustomHeadshot.AdminList))
		{
			PrintLib.TPrintToChatEx(0.1, Player, CustomHeadshot.Phrases.AdminsOnly);
			return;
		}
			
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Headshot" + "\x01" + ": Usage: hs <setting's name> <new value>");
				break;
			}
			case 2:
			{
				if (args[1].tolower() == "list")
					CustomHeadshot.Command.List(Player);
				else
					CustomHeadshot.Command.LookUp(Player, args[1]);
				break;
			}
			default:
			{
				CustomHeadshot.Command.Modify(Player, args[1], args[2]);
				break;
			}
		}
	}
}