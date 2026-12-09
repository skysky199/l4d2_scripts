/*
	Grenade Throwing Notifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::GrenadeThrowingNotifier <-
{
	Phrases = 
	{
		Notify =
		{
			english = "{orange}Hint{default}: {lightgreen}{1}{default} ({lightgreen}{2}{default}) threw a {3}."
			tchinese = "{orange}提示{default}: {lightgreen}{1}{default} ({lightgreen}{2}{default}) 丟出了 {3}"
			schinese = "{orange}提示{default}: {lightgreen}{1}{default} ({lightgreen}{2}{default}) 丢出了 {3}"
		}
		Notify_Bot  =
		{
			english = "{orange}Hint{default}: {lightgreen}{1}{default} threw a {3}."
			tchinese = "{orange}提示{default}: {lightgreen}{1}{default} 丟出了 {3}"
			schinese = "{orange}提示{default}: {lightgreen}{1}{default} 丢出了 {3}"
		}
		
		weapon_molotov = 
		{
			english = "{orange}molotov{default}"
			tchinese = "{orange}燃燒瓶{default}"
			schinese = "{orange}燃烧瓶{default}"
		}
		weapon_pipe_bomb = 
		{
			english = "pipe bomb"
			tchinese = "土制炸彈"
			schinese = "土质炸弹"
		}
		weapon_vomitjar = 
		{
			english = "{olive}vomit jar{default}"
			tchinese = "{olive}膽汁罐{default}"
			schinese = "{olive}胆汁罐{default}"
		}
		weapon_grenade = 
		{
			english = "grenade"
			tchinese = "投擲物"
			schinese = "投掷物"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/GrenadeThrowingNotifier");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/GrenadeThrowingNotifier", Phrases);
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

::GrenadeThrowingNotifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		GrenadeThrowingNotifier.LoadPhrases();
		
		GrenadeThrowingNotifierEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_weapon_fire = function (params)
	{
		switch(params.weaponid)
		{
			/*case 13://molotov
			{
				local Player = GetPlayerFromUserID(params.userid);
				if(!Player)
					return;
				
				local Weapon = Player.GetActiveWeapon();
				if(!Weapon)
					return;
				
				TimerLib.AddTimer(0.01, function()
				{
					if(!Player.IsValid() || !Weapon.IsValid())
						return false;
					if(Player.GetActiveWeapon() != Weapon)
						return false;
					
					if(NetProps.GetPropInt(Weapon, "m_bRedraw") > 0)
					{
						local CharName = GetCharacterDisplayName(Player);
						local PlayerName = Player.GetPlayerName();
						
						if(IsPlayerABot(Player))
						{
							foreach(human in HelperLib.GetHumans())
							{
								local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
								local grenade_indi = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases["weapon_molotov"]);
								local grenade = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases["weapon_grenade"]);
								local text = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases.Notify_Bot, PlayerName, CharName, grenade_indi, grenade);
								ClientPrint(human, HUD_PRINTTALK, text);
							}
						}
						else
						{
							foreach(human in HelperLib.GetHumans())
							{
								local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
								local grenade_indi = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases["weapon_molotov"]);
								local grenade = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases["weapon_grenade"]);
								local text = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases.Notify, PlayerName, CharName, grenade_indi, grenade);
								ClientPrint(human, HUD_PRINTTALK, text);
							}
						}
						
						return false;
					}
					
					return true;
				}, null, TIMER_REPEAT);
				
				break;
			}*/
			case 14://pipebomb
			{
				local Player = GetPlayerFromUserID(params.userid);
				if(!Player)
					return;
				
				local Weapon = Player.GetActiveWeapon();
				if(!Weapon)
					return;
				
				TimerLib.AddTimer(0.01, function()
				{
					if(!Player.IsValid() || !Weapon.IsValid())
						return false;
					if(Player.GetActiveWeapon() != Weapon)
						return false;
					
					if(NetProps.GetPropInt(Weapon, "m_bRedraw") > 0)
					{
						local CharName = GetCharacterDisplayName(Player);
						local PlayerName = Player.GetPlayerName();
						
						if(IsPlayerABot(Player))
						{
							foreach(human in HelperLib.GetHumans())
							{
								local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
								local grenade_indi = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases["weapon_pipe_bomb"]);
								local grenade = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases["weapon_grenade"]);
								local text = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases.Notify_Bot, PlayerName, CharName, grenade_indi, grenade);
								ClientPrint(human, HUD_PRINTTALK, text);
							}
						}
						else
						{
							foreach(human in HelperLib.GetHumans())
							{
								local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
								local grenade_indi = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases["weapon_pipe_bomb"]);
								local grenade = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases["weapon_grenade"]);
								local text = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases.Notify, PlayerName, CharName, grenade_indi, grenade);
								ClientPrint(human, HUD_PRINTTALK, text);
							}
						}
						
						return false;
					}
					
					return true;
				}, null, TIMER_REPEAT);
				
				break;
			}
			case 25://green juice
			{
				local Player = GetPlayerFromUserID(params.userid);
				if(!Player)
					return;
				
				local Weapon = Player.GetActiveWeapon();
				if(!Weapon)
					return;
				
				TimerLib.AddTimer(0.01, function()
				{
					if(!Player.IsValid() || !Weapon.IsValid())
						return false;
					if(Player.GetActiveWeapon() != Weapon)
						return false;
					
					if(NetProps.GetPropInt(Weapon, "m_bRedraw") > 0)
					{
						local CharName = GetCharacterDisplayName(Player);
						local PlayerName = Player.GetPlayerName();
						
						if(IsPlayerABot(Player))
						{
							foreach(human in HelperLib.GetHumans())
							{
								local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
								local grenade_indi = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases["weapon_vomitjar"]);
								local grenade = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases["weapon_grenade"]);
								local text = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases.Notify_Bot, PlayerName, CharName, grenade_indi, grenade);
								ClientPrint(human, HUD_PRINTTALK, text);
							}
						}
						else
						{
							foreach(human in HelperLib.GetHumans())
							{
								local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
								local grenade_indi = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases["weapon_vomitjar"]);
								local grenade = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases["weapon_grenade"]);
								local text = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases.Notify, PlayerName, CharName, grenade_indi, grenade);
								ClientPrint(human, HUD_PRINTTALK, text);
							}
						}
						
						return false;
					}
					
					return true;
				}, null, TIMER_REPEAT);
				
				break;
			}
		}
	}
	
	OnGameEvent_molotov_thrown = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local CharName = GetCharacterDisplayName(Player);
		local PlayerName = Player.GetPlayerName();
		
		if(IsPlayerABot(Player))
		{
			foreach(human in HelperLib.GetHumans())
			{
				local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
				local grenade_indi = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases["weapon_molotov"]);
				local grenade = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases["weapon_grenade"]);
				local text = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases.Notify_Bot, PlayerName, CharName, grenade_indi, grenade);
				ClientPrint(human, HUD_PRINTTALK, text);
			}
		}
		else
		{
			foreach(human in HelperLib.GetHumans())
			{
				local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
				local grenade_indi = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases["weapon_molotov"]);
				local grenade = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases["weapon_grenade"]);
				local text = PrintLib.FormatPhraseEx(UserLan, GrenadeThrowingNotifier.Phrases.Notify, PlayerName, CharName, grenade_indi, grenade);
				ClientPrint(human, HUD_PRINTTALK, text);
			}
		}
	}
}

__CollectEventCallbacks(::GrenadeThrowingNotifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);