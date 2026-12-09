/*
	Explosive Prop Breaking Notifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("PrintLib/PrintLib");

::ExplosivePropBreakingNotifier <-
{
	Phrases = 
	{
		Notify =
		{
			english = "{orange}Hint{default}: {lightgreen}{1}{default} ({lightgreen}{2}{default}) made {3} explode."
			tchinese = "{orange}提示{default}: {lightgreen}{1}{default} ({lightgreen}{2}{default}) 引爆了 {3}"
			schinese = "{orange}提示{default}: {lightgreen}{1}{default} ({lightgreen}{2}{default}) 引爆了 {3}"
		}
		Notify_Bot  =
		{
			english = "{orange}Hint{default}: {lightgreen}{1}{default} made {3} explode."
			tchinese = "{orange}提示{default}: {lightgreen}{1}{default} 引爆了 {3}"
			schinese = "{orange}提示{default}: {lightgreen}{1}{default} 引爆了 {3}"
		}
		
		propanetank = 
		{
			english = "a propane tank"
			tchinese = "瓦斯罐"
			schinese = "燃气罐"
		}
		oxygentank = 
		{
			english = "an oxygen tank"
			tchinese = "氧氣罐"
			schinese = "氧气罐"
		}
		gascan = 
		{
			english = "a gas can"
			tchinese = "油桶"
			schinese = "油桶"
		}
		fireworkcrate = 
		{
			english = "a firework crate"
			tchinese = "煙火盒"
			schinese = "烟花盒"
		}
		barrel = 
		{
			english = "an explosive barrel"
			tchinese = "爆炸桶"
			schinese = "爆炸桶"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/ExplosivePropBreakingNotifier");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/ExplosivePropBreakingNotifier", Phrases);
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

::ExplosivePropBreakingNotifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		ExplosivePropBreakingNotifier.LoadPhrases();
		
		ExplosivePropBreakingNotifierEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_scavenge_gas_can_destroyed = function (params)
    {
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local CharName = GetCharacterDisplayName(Player);
		local PlayerName = Player.GetPlayerName();
		
		local UserLan, prop, text;
		
		local FormatPhraseEx = ::PrintLib.FormatPhraseEx.bindenv(::PrintLib);
		
		if(IsPlayerABot(Player))
		{
			foreach(human in HelperLib.GetHumans())
			{
				UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
				prop = FormatPhraseEx(UserLan, this.Phrases["gascan"]);
				if(prop == "")
					continue;
				
				text = FormatPhraseEx(UserLan, this.Phrases.Notify_Bot, PlayerName, CharName, prop);
				ClientPrint(human, HUD_PRINTTALK, text);
			}
		}
		else
		{
			foreach(human in HelperLib.GetHumans())
			{
				UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
				prop = FormatPhraseEx(UserLan, this.Phrases["gascan"]);
				if(prop == "")
					continue;
				
				text = FormatPhraseEx(UserLan, this.Phrases.Notify, PlayerName, CharName, prop);
				ClientPrint(human, HUD_PRINTTALK, text);
			}
		}
    }.bindenv(::ExplosivePropBreakingNotifier)
	
	OnGameEvent_break_prop = function (params)
    {
		local ent = EntIndexToHScript(params.entindex);
		local prop_name = null;
		if(ent)
		{
			switch(ent.GetModelName())
			{
				case "models/props_junk/propanecanister001a.mdl": //propane tank
				{
					prop_name = "propanetank";
					break;
				}
				case "models/props_equipment/oxygentank01.mdl": //oxygen tank
				{
					prop_name = "oxygentank";
					break;
				}
				case "models/props_industrial/barrel_fuel.mdl": //barrel
				{
					prop_name = "barrel";
					break;
				}
				case "models/props_junk/gascan001a.mdl": //gascan
				{
					prop_name = "gascan";
					break;
				}
				case "models/props_junk/explosive_box001.mdl": //firework crate
				{
					prop_name = "fireworkcrate";
					break;
				}
			}
		}
		
		if(prop_name == null)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
		{
			Player = NetProps.GetPropEntity(ent, "m_hLastAttacker");
			if(!Player)
				return;
			if(!Player.IsPlayer())
				return;
		}
		
		local CharName = GetCharacterDisplayName(Player);
		local PlayerName = Player.GetPlayerName();
		
		local UserLan, prop, text;
		
		local FormatPhraseEx = ::PrintLib.FormatPhraseEx.bindenv(::PrintLib);
		
		if(IsPlayerABot(Player))
		{
			foreach(human in HelperLib.GetHumans())
			{
				UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
				prop = FormatPhraseEx(UserLan, this.Phrases[prop_name]);
				if(prop == "")
					continue;
				
				text = FormatPhraseEx(UserLan, this.Phrases.Notify_Bot, PlayerName, CharName, prop);
				ClientPrint(human, HUD_PRINTTALK, text);
			}
		}
		else
		{
			foreach(human in HelperLib.GetHumans())
			{
				UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
				prop = FormatPhraseEx(UserLan, this.Phrases[prop_name]);
				if(prop == "")
					continue;
				
				text = FormatPhraseEx(UserLan, this.Phrases.Notify, PlayerName, CharName, prop);
				ClientPrint(human, HUD_PRINTTALK, text);
			}
		}
    }.bindenv(::ExplosivePropBreakingNotifier)
}

__CollectEventCallbacks(::ExplosivePropBreakingNotifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);