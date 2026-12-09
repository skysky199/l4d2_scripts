/*
	Upgrade Deployed Notifier by skysky199 (STEAM_1:0:56199937)
*/

//IncludeScript("HelperLib/HelperLib");
//IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");

::UpgradeDeployedNotifier <-
{
	Phrases = 
	{
		Notify =
		{
			english = "{orange}Hint{default}: {lightgreen}{1}{default} ({lightgreen}{2}{default}) deployed {3}."
			tchinese = "{orange}提示{default}: {lightgreen}{1}{default} ({lightgreen}{2}{default}) 部署了 {3}"
			schinese = "{orange}提示{default}: {lightgreen}{1}{default} ({lightgreen}{2}{default}) 部署了 {3}"
		}
		Notify_Bot =
		{
			english = "{orange}Hint{default}: {lightgreen}{1}{default} deployed {3}."
			tchinese = "{orange}提示{default}: {lightgreen}{1}{default} 部署了 {3}"
			schinese = "{orange}提示{default}: {lightgreen}{1}{default} 部署了 {3}"
		}
		
		upgrade_ammo_explosive = 
		{
			english = "{orange}an explosive ammo pack{default}"
			tchinese = "{orange}爆炸彈藥包{default}"
			schinese = "{orange}爆炸弹药包{default}"
		}
		upgrade_ammo_incendiary = 
		{
			english = "{orange}an incendiary ammo pack{default}"
			tchinese = "{orange}燃燒彈藥包{default}"
			schinese = "{orange}燃烧弹药包{default}"
		}
		upgrade_ammo =
		{
			english = "{orange}an upgrade ammo pack{default}"
			tchinese = "{orange}升級彈藥包{default}"
			schinese = "{orange}升级弹药包{default}"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/UpgradeDeployedNotifier");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/UpgradeDeployedNotifier", Phrases);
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
				Phrases[name][lang] = phrase;
			}
		}
		
		delete LoadPhrases;
	}
}

::UpgradeDeployedNotifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		UpgradeDeployedNotifier.LoadPhrases();
		
		UpgradeDeployedNotifierEvents.OnGameEvent_round_start_post_nav = function (params){}
	}
	
	OnGameEvent_upgrade_pack_used = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		local Pack = EntIndexToHScript(params.upgradeid);
		if(!Pack)
			return;
		
		local CharName = GetCharacterDisplayName(Player);
		local PlayerName = Player.GetPlayerName();
		local UpgradeName = Pack.GetClassname();
		
		if(IsPlayerABot(Player))
		{
			foreach(human in HelperLib.GetHumans())
			{
				local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
				local upgrade_indi = PrintLib.FormatPhraseEx(UserLan, UpgradeDeployedNotifier.Phrases[UpgradeName]);
				local upgrade = PrintLib.FormatPhraseEx(UserLan, UpgradeDeployedNotifier.Phrases["upgrade_ammo"]);
				local text = PrintLib.FormatPhraseEx(UserLan, UpgradeDeployedNotifier.Phrases.Notify_Bot, PlayerName, CharName, upgrade_indi, upgrade);
				ClientPrint(human, HUD_PRINTTALK, text);
			}
		}
		else
		{
			foreach(human in HelperLib.GetHumans())
			{
				local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
				local upgrade_indi = PrintLib.FormatPhraseEx(UserLan, UpgradeDeployedNotifier.Phrases[UpgradeName]);
				local upgrade = PrintLib.FormatPhraseEx(UserLan, UpgradeDeployedNotifier.Phrases["upgrade_ammo"]);
				local text = PrintLib.FormatPhraseEx(UserLan, UpgradeDeployedNotifier.Phrases.Notify, PlayerName, CharName, upgrade_indi, upgrade);
				ClientPrint(human, HUD_PRINTTALK, text);
			}
		}
	}
}

__CollectEventCallbacks(::UpgradeDeployedNotifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);