/*
	Minigun Heat Display by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");

::MinigunHeatDisplay <-
{
	Phrases =
	{
		Heat = 
		{
			english  = "Heat: {1}%"
			tchinese = "熱度: {1}%"
			schinese = "热度: {1}%"
		}
		Overheated = 
		{
			english  = "Overheated! ({1}%)"
			tchinese = "過熱中! ({1}%)"
			schinese = "过热中! ({1}%)"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/MinigunHeatDisplay");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/MinigunHeatDisplay", Phrases);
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
	
	/*
	Settings = 
	{
		
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("MinigunHeatDisplay/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				
			]
			//HelperLib.SaveTable("MinigunHeatDisplay/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in MinigunHeatDisplay.Settings)
				{
					MinigunHeatDisplay.Settings[name] = val;
				}
			}
		}
		
		delete LoadSettings;
	}
	*/
	
	Survivors = {}
	
	UpdateSurvivors = function()
	{
		this.Survivors.clear();
		
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsSurvivor() && !IsPlayerABot(player))
			{
				this.Survivors[player.GetPlayerUserId()] <- false;
			}
		}
	}
	
	CheckMinigun = function(world)
	{
		DoEntFire("!self", "RunScriptCode", "::MinigunHeatDisplay.CheckMinigun(self)", 0.1, null, world);
		
		local Survivor, Minigun, heat;
		local lan, text;
		foreach(userid, isusing in this.Survivors)
		{
			Survivor = GetPlayerFromUserID(userid);
			if(!Survivor)
				continue;
			if(!Survivor.IsSurvivor() || Survivor.IsDead() || Survivor.IsDying())
				continue;
			
			Minigun = NetProps.GetPropEntity(Survivor, "m_hUseEntity");
			if(Minigun && NetProps.HasProp(Minigun, "m_heat"))
			{
				if(!isusing)
				{
					this.Survivors[userid] = true;
				}
				
				lan = Convars.GetClientConvarValue("cl_language", Survivor.GetEntityIndex());
				
				heat = NetProps.GetPropFloat(Minigun, "m_heat") * 100.0;
				
				if(heat != 0.0 && heat.tointeger().tofloat() == heat)
				{
					heat = format("%.1f.0", heat);
				}
				else
				{
					heat = format("%.1f", heat);
				}
				
				if(NetProps.GetPropInt(Minigun, "m_overheated"))
				{
					text = ::PrintLib.FormatPhraseEx(lan, this.Phrases.Overheated, heat);
				}
				else
				{
					text = ::PrintLib.FormatPhraseEx(lan, this.Phrases.Heat, heat);
				}
				
				if(text)
				{
					ClientPrint(Survivor, HUD_PRINTCENTER, text);
				}
			}
			else
			{
				if(isusing)
				{
					ClientPrint(Survivor, HUD_PRINTCENTER, " ");
					this.Survivors[userid] = false;
				}
			}
			
		}
	}
}

::MinigunHeatDisplayEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		//MinigunHeatDisplay.LoadSettings();
		MinigunHeatDisplay.LoadPhrases();
		
		DoEntFire("!self", "RunScriptCode", "::MinigunHeatDisplay.UpdateSurvivors()", 0.1, null, Entities.First());
		DoEntFire("!self", "RunScriptCode", "::MinigunHeatDisplay.CheckMinigun(self)", 0.1, null, Entities.First());
		
		MinigunHeatDisplayEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_team = function (params)
    {
		if(params.team == 2)
		{
			DoEntFire("!self", "RunScriptCode", "::MinigunHeatDisplay.UpdateSurvivors()", 0.01, null, Entities.First());
		}
    }
}

__CollectEventCallbacks(::MinigunHeatDisplayEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);