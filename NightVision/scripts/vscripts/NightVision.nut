/*
	Night Vision by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D & L4D2] Night Vision
*	Author	:	panxiaohai
*	Descrp	:	Suvvivors and Infected can turn on night vision by double press F.
*	Link	:	https://forums.alliedmods.net/showthread.php?p=1534293
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=panxiaohai
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnConsoleCommand");

::NightVision <-
{
	Phrases = 
	{
		NightVisionOn = 
		{
			english = "Night vision on."
			tchinese = "夜視開啟"
			schinese = "夜视开启"
		}
		NightVisionOff = 
		{
			english = "Night vision off."
			tchinese = "夜視關閉"
			schinese = "夜视关闭"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/NightVision");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/NightVision", Phrases);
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
	
	Settings = 
	{
		AllowedTeams = 3
		Hint = 1
		DurationMax = 0
		Loss = 1
		Recharge = 1
		
		DoubleF = 1
		
		Button = 0
		HoldButton = 0
		
		ChatCmd = ""
		
		ConsoleCmd = ""
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("NightVision/Settings", NightVision.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"AllowedTeams = 3"
				"Hint = 1"
				"DurationMax = 0"
				"Loss = 1"
				"Recharge = 1"
				""
				"DoubleF = 1"
				""
				"Button = 0"
				"HoldButton = 0"
				""
				"ChatCmd = \"\""
				""
				"ConsoleCmd = \"\""
			]
			HelperLib.SaveTable("NightVision/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in NightVision.Settings)
				{
					NightVision.Settings[name] = val;
				}
			}
		}
		
		NightVision.Settings.AllowedTeams = NightVision.Settings.AllowedTeams.tointeger();
		
		NightVision.Settings.Hint = NightVision.Settings.Hint.tointeger();
		
		NightVision.Settings.DurationMax = NightVision.Settings.DurationMax.tointeger();
		if(NightVision.Settings.DurationMax < 0)
			NightVision.Settings.DurationMax = 0;
		
		NightVision.Settings.Loss = NightVision.Settings.Loss.tointeger();
		if(NightVision.Settings.Loss < 0)
			NightVision.Settings.Loss = 0;
		
		NightVision.Settings.Recharge = NightVision.Settings.Recharge.tointeger();
		if(NightVision.Settings.Recharge < 0)
			NightVision.Settings.Recharge = 0;
		
		NightVision.Settings.DoubleF = !!NightVision.Settings.DoubleF;
		
		NightVision.Settings.Button = NightVision.Settings.Button.tointeger();
		NightVision.Settings.HoldButton = NightVision.Settings.HoldButton.tointeger();
		
		if(NightVision.Settings.ChatCmd != null)
			NightVision.Settings.ChatCmd = NightVision.Settings.ChatCmd.tostring();
		else
			NightVision.Settings.ChatCmd = "";
		
		if(NightVision.Settings.ConsoleCmd != null)
			NightVision.Settings.ConsoleCmd = NightVision.Settings.ConsoleCmd.tostring();
		else
			NightVision.Settings.ConsoleCmd = "";
		
		delete LoadSettings;
	}
	
	ToggleNightVision = function(Player)
	{
		local Team = NetProps.GetPropInt(Player, "m_iTeamNum");
		if((this.Settings.AllowedTeams & 3) == 3)
		{
			if(Team != 2 && Team != 3)
				return;
		}
		else if(this.Settings.AllowedTeams & 1)
		{
			if(Team != 2)
				return;
		}
		else if(this.Settings.AllowedTeams & 2)
		{
			if(Team != 3)
				return;
		}
		else
			return;
		
		local Status = NetProps.GetPropInt(Player, "m_bNightVisionOn");
		if(Status)
		{
			NetProps.SetPropInt(Player, "m_bNightVisionOn", 0);
			
			if(this.Settings.Hint)
			{
				local text = "";
				local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
				
				if (UserLan in this.Phrases.NightVisionOff)
					text = this.Phrases.NightVisionOff[UserLan];
				else 
				{
					try
					{
						text = this.Phrases.NightVisionOff.english;
					}
					catch(exception)
					{
						foreach(lan, pha in this.Phrases.NightVisionOff)
						{
							text = pha;
							break;
						}
					}
				}
				if(text != "")
				{
					switch(this.Settings.Hint)
					{
						case 1:
						{
							ClientPrint(Player, HUD_PRINTCENTER, text);
							
							break;
						}
						case 2:
						{
							ClientPrint(Player, HUD_PRINTTALK, "\x01" + text);
							
							break;
						}
					}
				}
			}
		}
		else
		{
			NetProps.SetPropInt(Player, "m_bNightVisionOn", 1);
			
			if(this.Settings.Hint)
			{
				local text = "";
				local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
				
				if (UserLan in this.Phrases.NightVisionOn)
					text = this.Phrases.NightVisionOn[UserLan];
				else 
				{
					try
					{
						text = this.Phrases.NightVisionOn.english;
					}
					catch(exception)
					{
						foreach(lan, pha in this.Phrases.NightVisionOn)
						{
							text = pha;
							break;
						}
					}
				}
				if(text != "")
				{
					switch(this.Settings.Hint)
					{
						case 1:
						{
							ClientPrint(Player, HUD_PRINTCENTER, text);
							
							break;
						}
						case 2:
						{
							ClientPrint(Player, HUD_PRINTTALK, "\x01" + text);
							
							break;
						}
					}
				}
			}
		}
	}
	
	WaitDouble = {}
	DurationRemains = {}
}

::NightVisionEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		NightVision.LoadSettings();
		
		DoEntFire("player", "RunScriptCode", "NetProps.SetPropInt(self, \"m_bNightVisionOn\", 0)", 0.0, null, null);
		NightVision.WaitDouble.clear();
		NightVision.DurationRemains.clear();
		
		if(NightVision.Settings.DurationMax > 0)
		{
			TimerLib.AddTimerByName("NightVision", 1.0, function(args)
			{
				local player, status;
				foreach(userid, time in args.remains)
				{
					player = GetPlayerFromUserID(userid);
					if(!player)
						continue;
					
					status = NetProps.GetPropInt(player, "m_bNightVisionOn");
					if(status)
						time = time - args.loss;
					else
						time = time + args.recharge;
					
					if(time > args.max)
						time = args.max;
					else if(time < 0)
						time = 0;
					
					if(status && time == 0)
						args.toggle(player);
					
					args.remains[userid] = time;
				}
				
				return true;
			},
			{
				remains = NightVision.DurationRemains
				max = NightVision.Settings.DurationMax
				loss = NightVision.Settings.Loss
				recharge = NightVision.Settings.Recharge
				toggle = ::NightVision.ToggleNightVision.bindenv(::NightVision)
			}, TIMER_REPEAT);
		}
		
		if(NightVision.Settings.Hint)
			NightVision.LoadPhrases();
		else
		{
			delete ::NightVision.Phrases;
			delete ::NightVision.LoadPhrases;
		}
		
		if(NightVision.Settings.DoubleF)
		{
			IncludeScript("EventLib/OnFlashlight");
			
			::EventLib.OnFlashlight.Scanner.NightVision <- function(Player, PlayerID, State)
			{
				if(PlayerID in this.WaitDouble)
				{
					if(this.Settings.DurationMax > 0)
					{
						if(!(PlayerID in this.DurationRemains))
							this.DurationRemains[PlayerID] <- this.Settings.DurationMax;
						
						if(this.DurationRemains[PlayerID] > 0)
							this.ToggleNightVision(Player);
					}
					else
					{
						this.ToggleNightVision(Player);
					}
					
					delete this.WaitDouble[PlayerID];
				}
				else
				{
					this.WaitDouble[PlayerID] <- true;
					
					TimerLib.AddTimer(0.2, function(scope)
					{
						if(PlayerID in scope.WaitDouble)
							delete scope.WaitDouble[PlayerID];
						
						return false;
					}, this);
				}
			}.bindenv(::NightVision)
		}
		else
		{
			try
			{
				delete ::EventLib.OnFlashlight.Scanner.NightVision;
			}
			catch(aaaa)
			{
			}
		}
		
		if(NightVision.Settings.Button || NightVision.Settings.HoldButton)
		{
			IncludeScript("EventLib/OnPlayerRunCmd");
			
			::EventLib.OnPlayerRunCmd.Scanner.NightVision <- function (Player, PlayerID, Button)
			{
				if(this.Settings.HoldButton == 0)
				{
					if(Button & this.Settings.Button)
					{
						if(this.Settings.DurationMax > 0)
						{
							if(!(PlayerID in this.DurationRemains))
								this.DurationRemains[PlayerID] <- this.Settings.DurationMax;
							
							if(this.DurationRemains[PlayerID] > 0)
								this.ToggleNightVision(Player);
						}
						else
						{
							this.ToggleNightVision(Player);
						}
					}
				}
				else if(Button & this.Settings.Button && this.Settings.HoldButton & Player.GetButtonMask())
				{
					if(this.Settings.DurationMax > 0)
					{
						if(!(PlayerID in this.DurationRemains))
							this.DurationRemains[PlayerID] <- this.Settings.DurationMax;
						
						if(this.DurationRemains[PlayerID] > 0)
							this.ToggleNightVision(Player);
					}
					else
					{
						this.ToggleNightVision(Player);
					}
				}
			}.bindenv(::NightVision)
		}
		else
		{
			try
			{
				delete ::EventLib.OnPlayerRunCmd.Scanner.NightVision;
			}
			catch(aaaa)
			{
			}
		}
		
		if(NightVision.Settings.ChatCmd != "")
		{
			IncludeScript("EventLib/OnChatTriggers");
			
			::EventLib.OnChatTriggers.Player.NightVision <- function (Player, PlayerID, args, length, text)
			{
				if(args[0].tolower() == this.Settings.ChatCmd)
				{
					if(this.Settings.DurationMax > 0)
					{
						if(!(PlayerID in this.DurationRemains))
							this.DurationRemains[PlayerID] <- this.Settings.DurationMax;
						
						if(this.DurationRemains[PlayerID] > 0)
							this.ToggleNightVision(Player);
					}
					else
					{
						this.ToggleNightVision(Player);
					}
				}
			}.bindenv(::NightVision)
		}
		else
		{
			try
			{
				delete ::EventLib.OnChatTriggers.Player.NightVision;
			}
			catch(aaaa)
			{
			}
		}
		
		if(NightVision.Settings.ConsoleCmd != "")
		{
			::EventLib.OnConsoleCommand.Player.NightVision <- function(Player, PlayerID, args, length, arg)
			{
				if(args[0].tolower() == this.Settings.ConsoleCmd)
				{
					if(PlayerID in this.WaitDouble)
						return;
					
					if(this.Settings.DurationMax > 0)
					{
						if(!(PlayerID in this.DurationRemains))
							this.DurationRemains[PlayerID] <- this.Settings.DurationMax;
						
						if(this.DurationRemains[PlayerID] > 0)
							this.ToggleNightVision(Player);
					}
					else
					{
						this.ToggleNightVision(Player);
					}
					
					this.WaitDouble[PlayerID] <- true;
					TimerLib.AddTimer(0.2, function(scope)
					{
						if(PlayerID in scope.WaitDouble)
							delete scope.WaitDouble[PlayerID];
						
						return false;
					}, this);
				}
			}.bindenv(::NightVision)
		}
		else
		{
			try
			{
				delete EventLib.OnConsoleCommand.Player.NightVision;
			}
			catch(a)
			{
				
			}
		}
		
		//NightVisionEvents.OnGameEvent_round_start_post_nav = function (params){}
		delete ::NightVisionEvents;
    }
}

__CollectEventCallbacks(::NightVisionEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);