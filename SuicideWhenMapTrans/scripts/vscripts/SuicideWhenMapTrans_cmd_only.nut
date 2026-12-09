/*
	Suicide When Map Transitions - Command Only by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("PrintLib/PrintLib");
IncludeScript("WeaponLib/WeaponLib");
IncludeScript("CacheLib/IsFirstRound");
IncludeScript("EventLib/OnChatTriggers");

if (!("SuicideWhenMapTransCache" in getroottable()))
{
	::SuicideWhenMapTransCache <- {Inv = {}}
	RestoreTable("SWMT_InvTable", SuicideWhenMapTransCache.Inv);
	
	if(SuicideWhenMapTransCache.Inv == null)
		SuicideWhenMapTransCache.Inv = {}
}

::SuicideWhenMapTrans <-
{
	Settings = 
	{
		SearchTarget = 1
		SkipHealing = true
		Threshold = 50
		ThresholdTemp = 0
		cmd_suicide = "zs,killme,zsd,zds"
		cmd_incap = ""
		cmd_reg = "autozs,autokill"
	}
	
	RegPlayers = {}
	HasKilled = {}
	IsLoaded = {}
	
	Phrases = 
	{
		Register = 
		{
			english = "{orange}Suicede{default}: Registered on the suicide list successfully!"
			tchinese = "{orange}Suicede{default}: 成功登錄至自殺表!"
			schinese = "{orange}Suicede{default}: 成功登录到自杀表!"
		}
		Remove =
		{
			english = "{orange}Suicede{default}: Removed registration on the suicide list successfully!"
			tchinese = "{orange}Suicede{default}: 成功移除自殺表中的登錄!"
			schinese = "{orange}Suicede{default}: 成功移除自杀表中的登录!"
		}
		Disallow =
		{
			english = "{orange}Suicede{default}: Disallow suicide!"
			tchinese = "{orange}Suicede{default}: 禁止自殺!"
			schinese = "{orange}Suicede{default}: 禁止自殺!"
		}
	}
	
	function LoadSettings()
	{
		local table = HelperLib.LoadTable("SuicideWhenMapTrans/Settings", SuicideWhenMapTrans.Settings.len());
		
		if(table == null)
		{
			local Array = 
			[
				"SearchTarget = 1"
				"SkipHealing = true"
				"Threshold = 50"
				"ThresholdTemp = 0"
				"cmd_suicide = \"zs,killme,zsd,zds\""
				"cmd_incap = \"\""
				"cmd_reg = \"autozs,autokill\""
			]
			
			HelperLib.SaveTable("SuicideWhenMapTrans/Settings", SuicideWhenMapTrans.Settings, Array);
		}
		else
		{
			foreach(setting, val in table)
			{
				if (setting in SuicideWhenMapTrans.Settings)
					SuicideWhenMapTrans.Settings[setting] = val;
			}
		}
		
		SuicideWhenMapTrans.Settings.cmd_suicide = SuicideWhenMapTrans.Settings.cmd_suicide.tolower();
		SuicideWhenMapTrans.Settings.cmd_incap = SuicideWhenMapTrans.Settings.cmd_incap.tolower();
		SuicideWhenMapTrans.Settings.cmd_reg = SuicideWhenMapTrans.Settings.cmd_reg.tolower();
		
		local Commands = split(SuicideWhenMapTrans.Settings.cmd_suicide, ",");
		SuicideWhenMapTrans.Settings.cmd_suicide = [];
		foreach(idx, cmd in Commands)
		{
			if (cmd == null || cmd == "" || cmd == " ")
				continue;
			SuicideWhenMapTrans.Settings.cmd_suicide.append(cmd);
		}
		Commands = split(SuicideWhenMapTrans.Settings.cmd_incap, ",");
		SuicideWhenMapTrans.Settings.cmd_incap = [];
		foreach(idx, cmd in Commands)
		{
			if (cmd == null || cmd == "" || cmd == " ")
				continue;
			SuicideWhenMapTrans.Settings.cmd_incap.append(cmd);
		}
		Commands = split(SuicideWhenMapTrans.Settings.cmd_reg, ",");
		SuicideWhenMapTrans.Settings.cmd_reg = [];
		foreach(idx, cmd in Commands)
		{
			if (cmd == null || cmd == "" || cmd == " ")
				continue;
			SuicideWhenMapTrans.Settings.cmd_reg.append(cmd);
		}
		
		delete LoadSettings;
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/SuicideWhenMapTrans");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/SuicideWhenMapTrans", SuicideWhenMapTrans.Phrases);
		}
		else 
		{
			foreach(name, lan in Table)
			{
				if (name in Phrases)
				{
					Phrases[name] = {};
					
					foreach(lang, phrase in lan)
					{
						if(phrase && phrase != "")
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
				Phrases[name][lang] = "\x01" + phrase;
			}
		}
		
		delete LoadPhrases;
	}
	
	Command =
	{
		Suicide = function (player)
		{
			if (HelperLib.IsSurvivorInEndArea(player) && (HelperLib.GetAliveSurvivorHumans().len() <= 1))
			{
				PrintLib.TPrintToChatEx(0.1, player, SuicideWhenMapTrans.Phrases.Disallow);
				return;
			}
			
			if (SuicideWhenMapTransCache.IsSMPluginEnable)
			{
				Convars.SetValue("swmt_kill", player.GetEntityIndex());
				Convars.SetValue("swmt_kill", 0);
			}
			else
			{
				local IsGod = Convars.GetFloat("god");
				Convars.SetValue("god", 0);
				
				local ReviveCount = HelperLib.GetReviveCount(player);
				
				HelperLib.KillPlayer(player);
				if(HelperLib.IsPlayerAlive(player))
				{
					if(player.IsSurvivor())
					{
						HelperLib.KillSurvivor(player);
						
						if(HelperLib.IsPlayerAlive(player))
							Player.SetReviveCount(ReviveCount);
					}
					else
						Player.SetReviveCount(ReviveCount);
				}
					
				if (IsGod)
					Convars.SetValue("god", 1);
			}
		}
		
		Incap = function (player)
		{
			if(player.IsIncapacitated() || player.IsDead() || player.IsDying() || !player.IsSurvivor() || HelperLib.IsLastStrike(player))
				return;
			
			local Health = player.GetHealth()+1 + player.GetHealthBuffer();
			
			player.TakeDamage(Health, 0, Entities.First());
			if(player.IsIncapacitated())
				return;
			
			Health = Convars.GetFloat("survivor_incap_health").tointeger();
			FireGameEvent("player_incapacitated_start", {userid = player.GetPlayerUserId(), attacker = 0, attackerentid = 0, weapon = " ", type = 0});
			NetProps.SetPropInt(player, "m_isIncapacitated", 1);
			player.SetHealth(Health);
			player.SetHealthBuffer(0.0);
			FireGameEvent("player_incapacitated", {userid = player.GetPlayerUserId(), attacker = 0, attackerentid = 0, weapon = " ", type = 0});
		}
	}
}

::SuicideWhenMapTransEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		if(Director.IsSessionStartMap())
			SuicideWhenMapTransCache.Inv <- {};
		
		SuicideWhenMapTrans.LoadSettings();
		SuicideWhenMapTrans.LoadPhrases();
		
		if(!("IsSMPluginEnable" in SuicideWhenMapTransCache))
		{
			if(Convars.GetStr("swmt_kill") == null)
			{
				SuicideWhenMapTransCache.IsSMPluginEnable <- false;
			}
			else
			{
				SuicideWhenMapTransCache.IsSMPluginEnable <- true;
				Convars.SetValue("swmt_kill", 0);
			}
		}
		
		SuicideWhenMapTransEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::SuicideWhenMapTransEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnChatTriggers::Player::SuicideWhenMapTrans (Player, PlayerID, args, length, Text)
{
	local cmd = args[0].tolower();
	if(SuicideWhenMapTrans.Settings.cmd_suicide.find(cmd) != null)
		SuicideWhenMapTrans.Command.Suicide(Player);
	else if(SuicideWhenMapTrans.Settings.cmd_incap.find(cmd) != null)
		SuicideWhenMapTrans.Command.Incap(Player);
}