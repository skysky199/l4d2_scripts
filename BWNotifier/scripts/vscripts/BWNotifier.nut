/*
	Black and White Notifier by skysky199 (STEAM_1:0:56199937)
*/

//IncludeScript("HelperLib/HelperLib");
//IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");

::BWNotifier <-
{
	Phrases = 
	{
		Notify =
		{
			english = "{orange}Hint{default}: {lightgreen}{1}{default} ({lightgreen}{2}{default}) is black and white."
			tchinese = "{orange}提示{default}: {lightgreen}{1}{default} ({lightgreen}{2}{default}) 為黑白狀態"
			schinese = "{orange}提示{default}: {lightgreen}{1}{default} ({lightgreen}{2}{default}) 为黑白状态"
		}
		Notify_Bot =
		{
			english = "{orange}Hint{default}: {lightgreen}{1}{default} is black and white."
			tchinese = "{orange}提示{default}: {lightgreen}{1}{default} 為黑白狀態"
			schinese = "{orange}提示{default}: {lightgreen}{1}{default} 为黑白状态"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/BWNotifier");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/BWNotifier", Phrases);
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

::BWNotifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		BWNotifier.LoadPhrases();
		
		BWNotifierEvents.OnGameEvent_round_start_post_nav = function (params){}
	}
	
	OnGameEvent_revive_success = function (params)
	{
		if(params.ledge_hang || !params.lastlife)
			return;
		
		local Player = GetPlayerFromUserID(params.subject);
		if(!Player)
			return;
		
		local CharName = GetCharacterDisplayName(Player);
		local PlayerName = Player.GetPlayerName();
		
		if(IsPlayerABot(Player))
		{
			foreach(human in HelperLib.GetHumans())
			{
				local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
				local text = PrintLib.FormatPhraseEx(UserLan, BWNotifier.Phrases.Notify_Bot, PlayerName, CharName);
				ClientPrint(human, HUD_PRINTTALK, text);
			}
		}
		else
		{
			foreach(human in HelperLib.GetHumans())
			{
				local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
				local text = PrintLib.FormatPhraseEx(UserLan, BWNotifier.Phrases.Notify, PlayerName, CharName);
				ClientPrint(human, HUD_PRINTTALK, text);
			}
		}
	}
}

__CollectEventCallbacks(::BWNotifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);