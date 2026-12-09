/*
	Allow Door Locking by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");

::AllowDoorLocking <-
{
	Phrases =
	{
		Lock = 
		{
			english 	= "{lightgreen}{1}{default} locked a door."
			tchinese 	= "{lightgreen}{1}{default} 鎖了一個門"
			schinese 	= "{lightgreen}{1}{default} 锁了一个门"
		}
		Unlock = 
		{
			english 	= "{lightgreen}{1}{default} unlocked a door."
			tchinese 	= "{lightgreen}{1}{default} 解鎖了一個門"
			schinese 	= "{lightgreen}{1}{default} 解锁了一个门"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/AllowDoorLocking");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/AllowDoorLocking", Phrases);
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
	
	Settings = 
	{
		Button = 131076
		LockedSound = "doors/latchlocked2.wav"
		Hint = 0
		Glow = 0
		GlowColor = [255, 255, 0]
	}
	
	function LoadSettings()
	{
		local table = HelperLib.LoadTable("AllowDoorLocking/Settings", AllowDoorLocking.Settings.len());
		
		if(table == null)
		{
			local Array = 
			[
				"Button = 131076"
				"LockedSound = \"doors/latchlocked2.wav\""
				"Hint = 0"
				"Glow = 0"
				"GlowColor = [255, 255, 0]"
			]
			
			HelperLib.SaveTable("AllowDoorLocking/Settings", {}, Array);
		}
		else
		{
			foreach(setting, val in table)
			{
				if (setting in AllowDoorLocking.Settings)
					AllowDoorLocking.Settings[setting] = val;
			}
		}
		
		AllowDoorLocking.Settings.LockedSound = AllowDoorLocking.Settings.LockedSound.tostring();
		if(AllowDoorLocking.Settings.LockedSound != "")
		{
			if(!IsSoundPrecached(AllowDoorLocking.Settings.LockedSound))
				PrecacheSound(AllowDoorLocking.Settings.LockedSound);
				
			foreach(player in HelperLib.GetHumans())
			{
				player.PrecacheScriptSound(AllowDoorLocking.Settings.LockedSound);
			}
		}
		
		AllowDoorLocking.Settings.Glow = !!AllowDoorLocking.Settings.Glow;
		
		try
		{
			AllowDoorLocking.Settings.GlowColor[0] = AllowDoorLocking.Settings.GlowColor[0].tointeger() & 255;
			AllowDoorLocking.Settings.GlowColor[1] = AllowDoorLocking.Settings.GlowColor[1].tointeger() & 255;
			AllowDoorLocking.Settings.GlowColor[2] = AllowDoorLocking.Settings.GlowColor[2].tointeger() & 255;
		}
		catch(x)
		{
			AllowDoorLocking.Settings.GlowColor = [255, 255, 0];
		}
		
		delete LoadSettings;
	}
}

::AllowDoorLockingEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		AllowDoorLocking.LoadSettings();
		
		if(AllowDoorLocking.Settings.Hint)
			AllowDoorLocking.LoadPhrases();
		else
		{
			delete AllowDoorLocking.Phrases;
			delete AllowDoorLocking.LoadPhrases;
		}
	}
	OnGameEvent_player_use = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(IsPlayerABot(Player))
			return;
			
		local Door = EntIndexToHScript(params.targetid);
		if(!Door)
			return;
		if(Door.GetClassname() != "prop_door_rotating")
			return;
		
		local MasterDoor = NetProps.GetPropEntity(Door, "m_hMaster")
		if(MasterDoor)
			Door = MasterDoor;
		
		local IsLocked = NetProps.GetPropInt(Door, "m_bLocked");
		
		if(Player.GetButtonMask() & this.Settings.Button)
		{
			if(IsLocked)
			{
				if(Door.ValidateScriptScope())
				{
					local Scope = Door.GetScriptScope();
					if("ADL_HasUsed" in Scope)
					{
						//NetProps.SetPropInt(Door, "m_bLocked", 0);
						
						DoEntFire("!self", "Unlock", "", 0.01, null, Door);
						DoEntFire("!self", "OpenAwayFrom", "!activator", 0.01, Player, Door);
						
						if(this.Settings.Hint)
						{
							local CharName = GetCharacterDisplayName(Player);
							local PlayerName = Player.GetPlayerName();
							
							local UserLan;
							local text;
							local FormatPhraseEx = ::PrintLib.FormatPhraseEx.bindenv(::PrintLib);
							
							foreach(human in HelperLib.GetHumans())
							{
								UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
								text = FormatPhraseEx(UserLan, this.Phrases.Unlock, PlayerName, CharName);
								ClientPrint(human, HUD_PRINTTALK, text);
							}
						}
						
						if(this.Settings.Glow)
						{
							HelperLib.SetEntityGlow(Door);
						}
					}
				}
			}
			else
			{
				if(Door.ValidateScriptScope())
				{
					local Scope = Door.GetScriptScope();
					Scope.ADL_HasUsed <- true;
				}
				
				if(NetProps.GetPropInt(Door, "m_eDoorState") == DOOR_STATE_CLOSED)
				{
					NetProps.SetPropInt(Door, "m_bLocked", 1);
					
					DoEntFire("!self", "Unlock", "", 0.01, null, Door);
					DoEntFire("!self", "Close", "", 0.01, null, Door);
					DoEntFire("!self", "Lock", "", 0.01, null, Door);
					
					Player.PrecacheScriptSound(this.Settings.LockedSound);
					EmitSoundOn(this.Settings.LockedSound, Player);
					
					if(this.Settings.Hint)
					{
						local CharName = GetCharacterDisplayName(Player);
						local PlayerName = Player.GetPlayerName();
						
						local UserLan;
						local text;
						local FormatPhraseEx = ::PrintLib.FormatPhraseEx.bindenv(::PrintLib);
						
						foreach(human in HelperLib.GetHumans())
						{
							UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
							text = FormatPhraseEx(UserLan, this.Phrases.Lock, PlayerName, CharName);
							ClientPrint(human, HUD_PRINTTALK, text);
						}
					}
					
					if(this.Settings.Glow)
					{
						local color = this.Settings.GlowColor[0] | (this.Settings.GlowColor[1] << 8) | (this.Settings.GlowColor[2] << 16)
						HelperLib.SetEntityGlow(Door, 3, 1000, 0, color);
					}
				}
				else
				{
					DoEntFire("!self", "Close", "", 0.0, null, Door);
					
					TimerLib.AddTimerByName("ADL_WaitClose" + params.targetid.tostring(), 0.1, function(scope)
					{
						if(Door.IsValid() && Player.IsValid())
						{
							if(NetProps.GetPropInt(Door, "m_eDoorState") == DOOR_STATE_CLOSED)
							{
								NetProps.SetPropInt(Door, "m_bLocked", 1);
								
								DoEntFire("!self", "Unlock", "", 0.01, null, Door);
								DoEntFire("!self", "Close", "", 0.01, null, Door);
								DoEntFire("!self", "Lock", "", 0.01, null, Door);
								
								Player.PrecacheScriptSound(scope.Settings.LockedSound);
								EmitSoundOn(scope.Settings.LockedSound, Player);
								
								if(scope.Settings.Hint)
								{
									local CharName = GetCharacterDisplayName(Player);
									local PlayerName = Player.GetPlayerName();
									
									local UserLan;
									local text;
									local FormatPhraseEx = ::PrintLib.FormatPhraseEx.bindenv(::PrintLib);
									
									foreach(human in HelperLib.GetHumans())
									{
										UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
										text = FormatPhraseEx(UserLan, scope.Phrases.Lock, PlayerName, CharName);
										ClientPrint(human, HUD_PRINTTALK, text);
									}
								}
								
								if(scope.Settings.Glow)
								{
									local color = scope.Settings.GlowColor[0] | (scope.Settings.GlowColor[1] << 8) | (scope.Settings.GlowColor[2] << 16)
									HelperLib.SetEntityGlow(Door, 3, 1000, 0, color);
								}
								
								return false;
							}
							else
							{
								DoEntFire("!self", "Close", "", 0.0, null, Door);
							}
							
							return true;
						}
						
						return false;
					}, this, TIMER_REPEAT);
				}
			}
		}
		else if (IsLocked)
		{
			if(Door.ValidateScriptScope())
			{
				local Scope = Door.GetScriptScope();
				if("ADL_HasUsed" in Scope)
				{
					Player.PrecacheScriptSound(this.Settings.LockedSound);
					EmitSoundOn(this.Settings.LockedSound, Player);
				}
			}
		}
	}.bindenv(::AllowDoorLocking)
}

__CollectEventCallbacks(::AllowDoorLockingEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);