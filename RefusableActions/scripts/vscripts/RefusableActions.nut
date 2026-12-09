/*
	Refusable Actions by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnPlayerRunCmd");
IncludeScript("EventLib/OnConsoleCommand");

::RefusableActions <-
{
	Phrases = 
	{
		Refuser = 
		{
			english = "You refused to be {orange}{3}{default} by {lightgreen}{1}{default}."
			tchinese = "你拒絕被 {lightgreen}{1}{default} {orange}{3}{default}"
			schinese = "你拒绝被 {lightgreen}{1}{default} {orange}{3}{default}"
		}
		Refusee = 
		{
			english = "{lightgreen}{1}{default} refused to be {orange}{3}{default} by you."
			tchinese = "{lightgreen}{1}{default}拒絕被你{orange}{3}{default}"
			schinese = "{lightgreen}{1}{default}拒绝被你{orange}{3}{default}"
		}
		Heal =
		{
			english = "healed"
			tchinese = "治療"
			schinese = "治疗"
		}
		ReviveFromHanging =
		{
			english = "revived from hanging"
			tchinese = "從掛邊拉起"
			schinese = "从挂边拉起"
		}
		ReviveFromIncap =
		{
			english = "revived from incapacitated"
			tchinese = "從倒地拉起"
			schinese = "从倒地拉起"
		}
		RespawnByDefib = 
		{
			english = "respawned with a defibrillator"
			tchinese = "用電擊器復活"
			schinese = "用电击器复活"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/RefusableActions");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/RefusableActions", RefusableActions.Phrases);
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
		AllowRefuse = 15
		Button = 65536
		HoldButton = 131072
		PrintHint = 0
		
		ConsoleCmd = ""
		BindWithInput = 0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("RefusableActions/Settings", RefusableActions.Settings.len());
		if (Table == null)
		{
			local Array = 
			[
				"AllowRefuse = 15"
				"Button = 65536"
				"HoldButton = 131072"
				"PrintHint = 0"
				""
				"ConsoleCmd = \"\""
				"BindWithInput = 0"
			]
			
			HelperLib.SaveTable("RefusableActions/Settings", {}, Array);
		}
		else
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					RefusableActions.Settings[name] = value;
				}
			}
		}
		
		RefusableActions.Settings.AllowRefuse = RefusableActions.Settings.AllowRefuse.tointeger();
		RefusableActions.Settings.Button = RefusableActions.Settings.Button.tointeger();
		RefusableActions.Settings.HoldButton = RefusableActions.Settings.HoldButton.tointeger();
		RefusableActions.Settings.PrintHint = RefusableActions.Settings.PrintHint.tointeger();
		
		if(RefusableActions.Settings.ConsoleCmd)
			RefusableActions.Settings.ConsoleCmd = RefusableActions.Settings.ConsoleCmd.tostring();
		else
			RefusableActions.Settings.ConsoleCmd = "";
		
		if(RefusableActions.Settings.ConsoleCmd != "")
		{
			local cmd = RefusableActions.Settings.ConsoleCmd.tolower();
			local func = EventLib.OnPlayerRunCmd.Scanner.RefusableActions;
			
			if(RefusableActions.Settings.BindWithInput)
			{
				EventLib.OnConsoleCommand.Player.RefusableActions <- function(Player, PlayerID, args, length, arg)
				{
					if(args[0].tolower() == cmd)
					{
						if(Player.ValidateScriptScope())
						{
							local scope = Player.GetScriptScope();
							if("AF_Command_Allowed" in scope ? scope.AF_Command_Allowed : true)
							{
								scope.AF_Command_Allowed <- false;
								func(Player, PlayerID, 0, true);
								DoEntFire("!self", "RunScriptCode", "this.AF_Command_Allowed <- true", 0.2, null, Player);
							}
						}
					}
				}
			}
			else
			{
				EventLib.OnConsoleCommand.Player.RefusableActions <- function(Player, PlayerID, args, length, arg)
				{
					if(args[0].tolower() == cmd)
					{
						func(Player, PlayerID, 0, true);
					}
				}
			}
		}
		
		delete LoadSettings;
	}
	
	DefibOwner = {}
}


::RefusableActionsEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		RefusableActions.LoadSettings();
		if(RefusableActions.Settings.PrintHint)
			RefusableActions.LoadPhrases();
		else
		{
			delete RefusableActions.Phrases;
			delete RefusableActions.LoadPhrases;
		}
		
		RefusableActionsEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_defibrillator_begin = function (params)
	{
		RefusableActions.DefibOwner[params.subject] <- params.userid;
	}
	OnGameEvent_defibrillator_used = function (params)
	{
		if(params.subject in RefusableActions.DefibOwner)
			delete RefusableActions.DefibOwner[params.subject];
	}
	OnGameEvent_defibrillator_used_fail = function (params)
	{
		if(params.subject in RefusableActions.DefibOwner)
			delete RefusableActions.DefibOwner[params.subject];
	}
	OnGameEvent_defibrillator_interrupted = function (params)
	{
		if(params.subject in RefusableActions.DefibOwner)
			delete RefusableActions.DefibOwner[params.subject];
	}
	
}

__CollectEventCallbacks(::RefusableActionsEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnPlayerRunCmd::Scanner::RefusableActions (Player, PlayerID, Button, ByCMD = false)
{
	if(ByCMD || ((!RefusableActions.Settings.HoldButton || (Player.GetButtonMask() & RefusableActions.Settings.HoldButton)) && (Button & RefusableActions.Settings.Button)))
	{
		if(RefusableActions.Settings.AllowRefuse & 1)
		{
			if(NetProps.GetPropInt(Player, "m_iCurrentUseAction") == UseAction_Healing)
			{
				local Owner = NetProps.GetPropEntity(Player, "m_useActionOwner");
				if(Owner && Player != Owner && NetProps.GetPropEntity(Owner, "m_useActionTarget") == Player)
				{
					HelperLib.StopUsing(Player);
					
					if(IsPlayerABot(Owner))
					{
						local Weapon = Owner.GetActiveWeapon();
						local NextTime = Time() + 10.0;
						NetProps.SetPropFloat(Weapon, "m_flNextPrimaryAttack", NextTime);
						NetProps.SetPropFloat(Weapon, "m_flNextSecondaryAttack", NextTime);
						
						if(RefusableActions.Settings.PrintHint)
						{
							local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
							PrintLib.PrintToChat(Player, PrintLib.FormatPhraseEx(UserLan, RefusableActions.Phrases.Refuser, Owner.GetPlayerName(), GetCharacterDisplayName(Owner), PrintLib.FormatPhrase(UserLan, RefusableActions.Phrases.Heal)));
						}
					}
					else
					{
						if(RefusableActions.Settings.PrintHint)
						{
							local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
							PrintLib.PrintToChat(Player, PrintLib.FormatPhraseEx(UserLan, RefusableActions.Phrases.Refuser, Owner.GetPlayerName(), GetCharacterDisplayName(Owner), PrintLib.FormatPhrase(UserLan, RefusableActions.Phrases.Heal)));
							
							UserLan = Convars.GetClientConvarValue("cl_language", Owner.GetEntityIndex());
							PrintLib.PrintToChat(Owner, PrintLib.FormatPhraseEx(UserLan, RefusableActions.Phrases.Refusee, Player.GetPlayerName(), GetCharacterDisplayName(Player), PrintLib.FormatPhrase(UserLan, RefusableActions.Phrases.Heal)));
						}
					}
				}
			}
		}
		
		if(RefusableActions.Settings.AllowRefuse & 2)
		{
			if(Player.IsHangingFromLedge())
			{
				local Owner = NetProps.GetPropEntity(Player, "m_reviveOwner");
				if(Owner && Player != Owner)
				{
					HelperLib.StopReviving(Owner);
					Owner.SetModel(Owner.GetModelName());
					
					if(RefusableActions.Settings.PrintHint)
					{
						local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
						PrintLib.PrintToChat(Player, PrintLib.FormatPhraseEx(UserLan, RefusableActions.Phrases.Refuser, Owner.GetPlayerName(), GetCharacterDisplayName(Owner), PrintLib.FormatPhrase(UserLan, RefusableActions.Phrases.ReviveFromHanging)));
						
						if(!IsPlayerABot(Owner))
						{
							UserLan = Convars.GetClientConvarValue("cl_language", Owner.GetEntityIndex());
							PrintLib.PrintToChat(Owner, PrintLib.FormatPhraseEx(UserLan, RefusableActions.Phrases.Refusee, Player.GetPlayerName(), GetCharacterDisplayName(Player), PrintLib.FormatPhrase(UserLan, RefusableActions.Phrases.ReviveFromHanging)));
						}
					}
				}
			}
		}
		
		if(RefusableActions.Settings.AllowRefuse & 4)
		{
			if(Player.IsIncapacitated())
			{
				local Owner = NetProps.GetPropEntity(Player, "m_reviveOwner");
				if(Owner && Player != Owner)
				{
					HelperLib.StopReviving(Owner);
					Owner.SetModel(Owner.GetModelName());
					
					if(RefusableActions.Settings.PrintHint)
					{
						local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
						PrintLib.PrintToChat(Player, PrintLib.FormatPhraseEx(UserLan, RefusableActions.Phrases.Refuser, Owner.GetPlayerName(), GetCharacterDisplayName(Owner), PrintLib.FormatPhrase(UserLan, RefusableActions.Phrases.ReviveFromIncap)));
						
						if(!IsPlayerABot(Owner))
						{
							UserLan = Convars.GetClientConvarValue("cl_language", Owner.GetEntityIndex());
							PrintLib.PrintToChat(Owner, PrintLib.FormatPhraseEx(UserLan, RefusableActions.Phrases.Refusee, Player.GetPlayerName(), GetCharacterDisplayName(Player), PrintLib.FormatPhrase(UserLan, RefusableActions.Phrases.ReviveFromIncap)));
						}
					}
				}
			}
		}
		
		if(RefusableActions.Settings.AllowRefuse & 8)
		{
			if(Player.IsDead() || Player.IsDying())
			{
				local Owner = PlayerID in RefusableActions.DefibOwner ? GetPlayerFromUserID(RefusableActions.DefibOwner[PlayerID]) : null;
				if(Owner)
				{
					local DeathModel = NetProps.GetPropEntity(Owner, "m_useActionTarget");
					if(DeathModel && NetProps.GetPropInt(DeathModel, "m_nCharacterType") == NetProps.GetPropInt(Player, "m_survivorCharacter"))
					{
						delete RefusableActions.DefibOwner[PlayerID];
						
						HelperLib.StopUsing(Owner);
					
						if(IsPlayerABot(Owner))
						{
							local Weapon = Owner.GetActiveWeapon();
							local NextTime = Time() + 10.0;
							NetProps.SetPropFloat(Weapon, "m_flNextPrimaryAttack", NextTime);
							NetProps.SetPropFloat(Weapon, "m_flNextSecondaryAttack", NextTime);
							
							if(RefusableActions.Settings.PrintHint)
							{
								local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
								PrintLib.PrintToChat(Player, PrintLib.FormatPhraseEx(UserLan, RefusableActions.Phrases.Refuser, Owner.GetPlayerName(), GetCharacterDisplayName(Owner), PrintLib.FormatPhrase(UserLan, RefusableActions.Phrases.RespawnByDefib)));
							}
						}
						else
						{
							if(RefusableActions.Settings.PrintHint)
							{
								local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
								PrintLib.PrintToChat(Player, PrintLib.FormatPhraseEx(UserLan, RefusableActions.Phrases.Refuser, Owner.GetPlayerName(), GetCharacterDisplayName(Owner), PrintLib.FormatPhrase(UserLan, RefusableActions.Phrases.RespawnByDefib)));
								
								UserLan = Convars.GetClientConvarValue("cl_language", Owner.GetEntityIndex());
								PrintLib.PrintToChat(Owner, PrintLib.FormatPhraseEx(UserLan, RefusableActions.Phrases.Refusee, Player.GetPlayerName(), GetCharacterDisplayName(Player), PrintLib.FormatPhrase(UserLan, RefusableActions.Phrases.RespawnByDefib)));
							}
						}
					}
				}
			}
		}
	}
}