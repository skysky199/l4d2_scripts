/*
	Survivor Self-Revival by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("WeaponLib/WeaponLib");
IncludeScript("EventLib/OnPlayerRunCmd");

::SurvivorSelfRevival <-
{
	Phrases =
	{
		Allow = 
		{
			english = "{orange}Survivor Self-Revival{default}: You are allowed to self-revive by pressing buttons."
			tchinese = "{orange}Survivor Self-Revival{default}: 你可以使用按鍵進行自救"
			schinese = "{orange}Survivor Self-Revival{default}: 你可以使用按键进行自救"
		}
		NoRequiredItem = 
		{
			english = "{orange}Survivor Self-Revival{default}: Unable to self-revive due to {olive}no required item{default}."
			tchinese = "{orange}Survivor Self-Revival{default}: {olive}缺少指定物品{default}, 無法自救"
			schinese = "{orange}Survivor Self-Revival{default}: {olive}缺少指定物品{default}, 无法自救"
		}
		InCooldown = 
		{
			english = "{orange}Survivor Self-Revival{default}: Unable to self-revive due to {olive}cooldown{default}."
			tchinese = "{orange}Survivor Self-Revival{default}: {olive}冷卻期間{default}, 無法自救"
			schinese = "{orange}Survivor Self-Revival{default}: {olive}冷却期间{default}, 无法自救"
		}
		NoRemainingCount = 
		{
			english = "{orange}Survivor Self-Revival{default}: Unable to self-revive due to {olive}no remaining count{default}."
			tchinese = "{orange}Survivor Self-Revival{default}: {olive}次數用盡{default}, 無法自救"
			schinese = "{orange}Survivor Self-Revival{default}: {olive}次数用尽{default}, 无法自救"
		}
		NotEnoughHealth = 
		{
			english = "{orange}Survivor Self-Revival{default}: Unable to self-revive due to {olive}not enough health{default}."
			tchinese = "{orange}Survivor Self-Revival{default}: {olive}血量不足{default}, 無法自救"
			schinese = "{orange}Survivor Self-Revival{default}: {olive}血量不足{default}, 无法自救"
		}
		TooManyIncapTimes = 
		{
			english = "{orange}Survivor Self-Revival{default}: Unable to self-revive due to {olive}too many incap times{default}."
			tchinese = "{orange}Survivor Self-Revival{default}: {olive}倒地次數過多{default}, 無法自救"
			schinese = "{orange}Survivor Self-Revival{default}: {olive}倒地次数过多{default}, 无法自救"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/SurvivorSelfRevival");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/SurvivorSelfRevival", Phrases);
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
				if(SurvivorSelfRevival.Settings.Hint.Method == 1)
				{
					phrase = HelperLib.StringReplace(phrase, "{default}", "");
					phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "");
					phrase = HelperLib.StringReplace(phrase, "{orange}", "");
					phrase = HelperLib.StringReplace(phrase, "{olive}", "");
					phrase = HelperLib.StringReplace2(phrase, "\x01", "");
					phrase = HelperLib.StringReplace2(phrase, "\x03", "");
					phrase = HelperLib.StringReplace2(phrase, "\x04", "");
					phrase = HelperLib.StringReplace2(phrase, "\x05", "");
					Phrases[name][lang] = phrase;
				}
				else
				{
					phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
					phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
					phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
					phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
					Phrases[name][lang] = "\x01" + phrase;
				}
			}
		}
		
		delete LoadPhrases;
	}
	
	Settings =
	{
		Times = 
		{
			Total = -1
			Attack = -1
			Ledge = -1
			Ground = -1
		}
		ReviveDuration = 
		{
			Total = 
			{
				Attack = 30.0
				Ledge = 30.0
				Ground = 30.0
			}
			Hold = 
			{
				Attack = 0.1
				Ledge = 0.1
				Ground = 0.1
			}
			Tap = 
			{
				Attack = 1.5
				Ledge = 1.5
				Ground = 1.5
			}
			Loss = 
			{
				Attack = 0.2
				Ledge = 0.2
				Ground = 0.2
			}
			HurtLoss = 
			{
				Attack = 0.0
				Ledge = 0.0
				Ground = 0.0
			}
		}
		StaggerDuration = 
		{
			Hunter = 3.0
			Smoker = 1.2
			Charger = 3.5
			Jockey = 1.2
		}
		Requires =
		[
			//{item = "weapon_pain_pills", temp = 80, remove = true}
			//{item = "weapon_adrenaline", temp = 55, remove = true}
			//{item = "weapon_first_aid_kit", raw = 80, temp = 0, reset = true}
			//{item = "weapon_defibrillator", raw = 50, temp = 0, reset = true}
		]
		Hint = 
		{
			Type = 65535
			Method = 0
			Color = "255 255 255"
			Duration = 5
		}
		Button = 6
		HoldButton = 0
		Cooldown = 10.0
		ReviveCount = 2
		MinHealth = 0
		KillChance = 0
		StayDown = 0
		HealthLoss = 1
		StartTongueStruggle = 0
		StartChargeStruggle = 0
		DisableDeathCheck = 0
		LockView = 0
		CameraPos = [0.0, 0.0, 100.0]
		CameraAng = [90.0, 0.0, 0.0]
		Animation = 1
		ThirdPerson = 0
		CheckCrawl = 0
		BlockAttack = 0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("SurvivorSelfRevival/Settings", SurvivorSelfRevival.Settings.len());
		
		if (Table == null)
		{
			local Array =
			[
				"Times ="
				"{"
				"	Total = -1"
				"	Attack = -1"
				"	Ledge = -1"
				"	Ground = -1"
				"}"
				"ReviveDuration ="
				"{"
				"	Total ="
				"	{"
				"		Attack = 30.0"
				"		Ledge = 30.0"
				"		Ground = 30.0"
				"	}"
				"	Hold ="
				"	{"
				"		Attack = 0.1"
				"		Ledge = 0.1"
				"		Ground = 0.1"
				"	}"
				"	Tap ="
				"	{"
				"		Attack = 1.5"
				"		Ledge = 1.5"
				"		Ground = 1.5"
				"	}"
				"	Loss ="
				"	{"
				"		Attack = 0.2"
				"		Ledge = 0.2"
				"		Ground = 0.2"
				"	}"
				"	HurtLoss ="
				"	{"
				"		Attack = 0.0"
				"		Ledge = 0.0"
				"		Ground = 0.0"
				"	}"
				"}"
				"StaggerDuration =" 
				"{"
				"	Hunter = 3.0"
				"	Smoker = 1.2"
				"	Charger = 3.5"
				"	Jockey = 1.2"
				"}"
				"Requires ="
				"["
				"	//{item = \"weapon_pain_pills\", temp = 80, remove = true}"
				"	//{item = \"weapon_adrenaline\", temp = 55, remove = true}"
				"	//{item = \"weapon_first_aid_kit\", raw = 80, temp = 0, reset = true}"
				"	//{item = \"weapon_defibrillator\", raw = 50, temp = 0, reset = true}"
				"]"
				"Hint ="
				"{"
				"	Type = 65535"
				"	Method = 0"
				"	Color = \"255 255 255\""
				"	Duration = 5"
				"}"
				"Button = 6"
				"HoldButton = 0"
				"Cooldown = 10.0"
				"ReviveCount = 2"
				"MinHealth = 0"
				"KillChance = 0"
				"StayDown = 0"
				"HealthLoss = 1"
				"StartTongueStruggle = 0"
				"StartChargeStruggle = 0"
				"DisableDeathCheck = 0"
				"LockView = 0"
				"CameraPos = [0.0, 0.0, 100.0]"
				"CameraAng = [90.0, 0.0, 0.0]"
				"Animation = 1"
				"ThirdPerson = 0"
				"CheckCrawl = 0"
				"BlockAttack = 0"
			]
			
			HelperLib.SaveTable("SurvivorSelfRevival/Settings", {}, Array);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in SurvivorSelfRevival.Settings)
				{
					if(typeof(value) == "table")
					{
						foreach(n, v in value)
						{
							if(n in SurvivorSelfRevival.Settings[name])
							{
								SurvivorSelfRevival.Settings[name][n] = v;
							}
						}
					}
					else
					{
						SurvivorSelfRevival.Settings[name] = value;
					}
				}
				else if(name == "HurtLoss" && !("HurtLoss" in Table.ReviveDuration))
				{
					SurvivorSelfRevival.Settings.ReviveDuration.HurtLoss.Attack <- value;
					SurvivorSelfRevival.Settings.ReviveDuration.HurtLoss.Ledge <- value;
					SurvivorSelfRevival.Settings.ReviveDuration.HurtLoss.Ground <- value;
				}
			}
		}
		
		SurvivorSelfRevival.Settings.Times.Total = SurvivorSelfRevival.Settings.Times.Total.tointeger();
		SurvivorSelfRevival.Settings.Times.Attack = SurvivorSelfRevival.Settings.Times.Attack.tointeger();
		SurvivorSelfRevival.Settings.Times.Ledge = SurvivorSelfRevival.Settings.Times.Ledge.tointeger();
		SurvivorSelfRevival.Settings.Times.Ground = SurvivorSelfRevival.Settings.Times.Ground.tointeger();
		
		if(typeof(SurvivorSelfRevival.Settings.ReviveDuration.Total) == "table")
		{
			SurvivorSelfRevival.Settings.ReviveDuration.Total.Attack = SurvivorSelfRevival.Settings.ReviveDuration.Total.Attack.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.Total.Ledge = SurvivorSelfRevival.Settings.ReviveDuration.Total.Ledge.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.Total.Ground = SurvivorSelfRevival.Settings.ReviveDuration.Total.Ground.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.Hold.Attack = SurvivorSelfRevival.Settings.ReviveDuration.Hold.Attack.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.Hold.Ledge = SurvivorSelfRevival.Settings.ReviveDuration.Hold.Ledge.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.Hold.Ground = SurvivorSelfRevival.Settings.ReviveDuration.Hold.Ground.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.Tap.Attack = SurvivorSelfRevival.Settings.ReviveDuration.Tap.Attack.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.Tap.Ledge = SurvivorSelfRevival.Settings.ReviveDuration.Tap.Ledge.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.Tap.Ground = SurvivorSelfRevival.Settings.ReviveDuration.Tap.Ground.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.Loss.Attack = SurvivorSelfRevival.Settings.ReviveDuration.Loss.Attack.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.Loss.Ledge = SurvivorSelfRevival.Settings.ReviveDuration.Loss.Ledge.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.Loss.Ground = SurvivorSelfRevival.Settings.ReviveDuration.Loss.Ground.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.HurtLoss.Attack = SurvivorSelfRevival.Settings.ReviveDuration.HurtLoss.Attack.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.HurtLoss.Ledge = SurvivorSelfRevival.Settings.ReviveDuration.HurtLoss.Ledge.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.HurtLoss.Ground = SurvivorSelfRevival.Settings.ReviveDuration.HurtLoss.Ground.tofloat();
		}
		else
		{
			SurvivorSelfRevival.Settings.ReviveDuration.Total = SurvivorSelfRevival.Settings.ReviveDuration.Total.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.Hold = SurvivorSelfRevival.Settings.ReviveDuration.Hold.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.Tap = SurvivorSelfRevival.Settings.ReviveDuration.Tap.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.Loss = SurvivorSelfRevival.Settings.ReviveDuration.Loss.tofloat();
			SurvivorSelfRevival.Settings.ReviveDuration.HurtLoss = SurvivorSelfRevival.Settings.ReviveDuration.HurtLoss.tofloat();
			
			local temp1 = SurvivorSelfRevival.Settings.ReviveDuration.Total;
			local temp2 = SurvivorSelfRevival.Settings.ReviveDuration.Hold;
			local temp3 = SurvivorSelfRevival.Settings.ReviveDuration.Tap;
			local temp4 = SurvivorSelfRevival.Settings.ReviveDuration.Loss;
			local temp5 = SurvivorSelfRevival.Settings.ReviveDuration.HurtLoss;
			
			SurvivorSelfRevival.Settings.ReviveDuration = 
			{
				Total = 
				{
					Attack = temp1
					Ledge = temp1
					Ground = temp1
				}
				Hold = 
				{
					Attack = temp2
					Ledge = temp2
					Ground = temp2
				}
				Tap = 
				{
					Attack = temp3
					Ledge = temp3
					Ground = temp3
				}
				Loss = 
				{
					Attack = temp4
					Ledge = temp4
					Ground = temp4
				}
				HurtLoss = 
				{
					Attack = temp5
					Ledge = temp5
					Ground = temp5
				}
			}
		}
		
		SurvivorSelfRevival.Settings.StaggerDuration.Hunter = SurvivorSelfRevival.Settings.StaggerDuration.Hunter.tofloat();
		SurvivorSelfRevival.Settings.StaggerDuration.Smoker = SurvivorSelfRevival.Settings.StaggerDuration.Smoker.tofloat();
		SurvivorSelfRevival.Settings.StaggerDuration.Charger = SurvivorSelfRevival.Settings.StaggerDuration.Charger.tofloat();
		SurvivorSelfRevival.Settings.StaggerDuration.Jockey = SurvivorSelfRevival.Settings.StaggerDuration.Jockey.tofloat();
		
		SurvivorSelfRevival.Settings.Hint.Type = SurvivorSelfRevival.Settings.Hint.Type.tointeger();
		SurvivorSelfRevival.Settings.Hint.Method = SurvivorSelfRevival.Settings.Hint.Method.tointeger();
		SurvivorSelfRevival.Settings.Hint.Color = SurvivorSelfRevival.Settings.Hint.Color.tostring();
		SurvivorSelfRevival.Settings.Hint.Duration = SurvivorSelfRevival.Settings.Hint.Duration.tointeger();
		
		SurvivorSelfRevival.Settings.Button = SurvivorSelfRevival.Settings.Button.tointeger();
		SurvivorSelfRevival.Settings.HoldButton = SurvivorSelfRevival.Settings.HoldButton.tointeger();
		
		SurvivorSelfRevival.Settings.Cooldown = SurvivorSelfRevival.Settings.Cooldown.tofloat();
		if(SurvivorSelfRevival.Settings.Cooldown < 0.1)
			SurvivorSelfRevival.Settings.Cooldown = 0.1;
		
		SurvivorSelfRevival.Settings.ReviveCount = SurvivorSelfRevival.Settings.ReviveCount.tointeger();
		SurvivorSelfRevival.Settings.MinHealth = SurvivorSelfRevival.Settings.MinHealth.tointeger();
		
		SurvivorSelfRevival.Settings.KillChance = SurvivorSelfRevival.Settings.KillChance.tointeger();
		if(SurvivorSelfRevival.Settings.KillChance < 0)
			SurvivorSelfRevival.Settings.KillChance = 0;
		else if (SurvivorSelfRevival.Settings.KillChance > 100)
			SurvivorSelfRevival.Settings.KillChance = 100;
		
		SurvivorSelfRevival.Settings.StayDown = SurvivorSelfRevival.Settings.StayDown.tointeger();
		SurvivorSelfRevival.Settings.HealthLoss = SurvivorSelfRevival.Settings.HealthLoss.tointeger();
			
		SurvivorSelfRevival.Settings.StartTongueStruggle = SurvivorSelfRevival.Settings.StartTongueStruggle.tointeger();
		if(!SurvivorSelfRevival.Settings.StartTongueStruggle)
			SurvivorSelfRevivalEvents.OnGameEvent_tongue_grab = function (params) {}
		
		SurvivorSelfRevival.Settings.StartChargeStruggle = SurvivorSelfRevival.Settings.StartChargeStruggle.tointeger();
		if(!SurvivorSelfRevival.Settings.StartChargeStruggle)
			SurvivorSelfRevivalEvents.OnGameEvent_charger_carry_start = function (params) {}
		
		SurvivorSelfRevival.Settings.DisableDeathCheck = SurvivorSelfRevival.Settings.DisableDeathCheck.tointeger();
		if(SurvivorSelfRevival.Settings.DisableDeathCheck)
		{
			local func = SurvivorSelfRevivalEvents.OnGameEvent_player_incapacitated;
			
			SurvivorSelfRevivalEvents.OnGameEvent_player_incapacitated = function (params) 
			{
				func(params);
				
				local Player = GetPlayerFromUserID(params.userid);
				if(!Player)
					return;
				if(!Player.IsSurvivor())
					return;
				if(IsPlayerABot(Player))
					return;
				
				SurvivorSelfRevival.DeathCheck();
			}
		}
		
		SurvivorSelfRevival.Settings.LockView = SurvivorSelfRevival.Settings.LockView.tointeger();
		
		SurvivorSelfRevival.Settings.CameraPos[0] = SurvivorSelfRevival.Settings.CameraPos[0].tofloat();
		SurvivorSelfRevival.Settings.CameraPos[1] = SurvivorSelfRevival.Settings.CameraPos[1].tofloat();
		SurvivorSelfRevival.Settings.CameraPos[2] = SurvivorSelfRevival.Settings.CameraPos[2].tofloat();
		
		SurvivorSelfRevival.Settings.CameraAng[0] = SurvivorSelfRevival.Settings.CameraAng[0].tofloat();
		SurvivorSelfRevival.Settings.CameraAng[1] = SurvivorSelfRevival.Settings.CameraAng[1].tofloat();
		SurvivorSelfRevival.Settings.CameraAng[2] = SurvivorSelfRevival.Settings.CameraAng[2].tofloat();
		
		SurvivorSelfRevival.Settings.Animation = SurvivorSelfRevival.Settings.Animation.tointeger();
		
		SurvivorSelfRevival.Settings.ThirdPerson = SurvivorSelfRevival.Settings.ThirdPerson.tointeger();
		
		SurvivorSelfRevival.Settings.CheckCrawl = !!SurvivorSelfRevival.Settings.CheckCrawl;
		
		SurvivorSelfRevival.Settings.BlockAttack = !!SurvivorSelfRevival.Settings.BlockAttack;
		
		delete LoadSettings;
	}
	
	Duration = {}
	Remain = {}
	InCooldown = {}
	ReviveWithItem = {}
	HangingStartTime = {}
	BlockPrint = {}
	BlockingAttack = {}
	ThinkData = {}
	ThinkCounts = 0
	
	OnThink = function(Player, PlayerID, name)
	{
		if(Player.IsValid() && this.Duration.rawin(PlayerID))
		{
			if(this.Settings.CheckCrawl)
			{
				if(Player.GetButtonMask() & IN_FORWARD)
				{
					local Total = 0.0;
					local rev_total = this.Settings.ReviveDuration.Total;
					if(Player.IsDominatedBySpecialInfected())
					{
						Total = rev_total.Attack;
					}
					else if (Player.IsHangingFromLedge())
					{
						Total = rev_total.Ledge;
					}
					else
					{
						Total = rev_total.Ground;
					}
					
					this.Duration[PlayerID] = Total;
					
					delete this.ThinkData[name];
					this.ThinkCounts--;
					
					if(this.Settings.Animation)
					{
						if(Player.IsDominatedBySpecialInfected() || Player.IsHangingFromLedge())
							HelperLib.PlayAnimation(Player, "CLEAR");
						else
							HelperLib.PlayAnimation(Player, "ACT_DIESIMPLE", true, false, true, true, true, false, false, false, false, -1, 0.0);
					}
					
					NetProps.SetPropFloat(Player, "m_flProgressBarStartTime", 0.0);
					NetProps.SetPropFloat(Player, "m_flProgressBarDuration", 0.0);
					
					if(this.Settings.DisableDeathCheck)
						this.DeathCheck();
					
					if(this.Settings.LockView)
					{
						local viewcontrol = NetProps.GetPropEntity(Player, "m_hViewEntity");
						if(viewcontrol)
						{
							if(viewcontrol.GetName() == "SurvivorSelfRevival_LockView")
							{
								DoEntFire("!self", "Disable", "", 0.0, Player, viewcontrol);
								DoEntFire("!self", "Kill", "", 0.0, null, viewcontrol);
							}
							else
							{
								local ent = null;
								while(ent = Entities.FindByName(ent, "SurvivorSelfRevival_LockView"))
								{
									if(ent.ValidateScriptScope())
									{
										local scope = ent.GetScriptScope();
										if("_who" in scope)
										{
											if(!scope._who.IsValid())
												DoEntFire("!self", "Kill", "", 0.0, null, ent);
											else if(ent != NetProps.GetPropEntity(scope._who, "m_hViewEntity"))
												DoEntFire("!self", "Kill", "", 0.0, null, ent);
										}
									}
								}
							}
						}
					}
					
					if(this.Settings.ThirdPerson)
					{
						NetProps.SetPropFloat(Player, "m_TimeForceExternalView", Time() + 1.0);
					}
					
					if(this.Settings.BlockAttack)
					{
						this.BlockingAttack[PlayerID] <- true;
						delete this.BlockingAttack[PlayerID];
					}
					return;
				}
			}
			
			
			if((Player.GetHealth() + Player.GetHealthBuffer()) < this.Settings.MinHealth)
			{
				delete this.Duration[PlayerID];
				
				delete this.ThinkData[name];
				this.ThinkCounts--;
				
				if(this.Settings.Animation)
				{
					if(Player.IsDominatedBySpecialInfected() || Player.IsHangingFromLedge())
						HelperLib.PlayAnimation(Player, "CLEAR");
					else
						HelperLib.PlayAnimation(Player, "ACT_DIESIMPLE", true, false, true, true, true, false, false, false, false, -1, 0.0);
				}
				
				NetProps.SetPropFloat(Player, "m_flProgressBarStartTime", 0.0);
				NetProps.SetPropFloat(Player, "m_flProgressBarDuration", 0.0);
				
				if(this.Settings.DisableDeathCheck)
					this.DeathCheck();
				
				if(this.Settings.LockView)
				{
					local viewcontrol = NetProps.GetPropEntity(Player, "m_hViewEntity");
					if(viewcontrol)
					{
						if(viewcontrol.GetName() == "SurvivorSelfRevival_LockView")
						{
							DoEntFire("!self", "Disable", "", 0.0, Player, viewcontrol);
							DoEntFire("!self", "Kill", "", 0.0, null, viewcontrol);
						}
						else
						{
							local ent = null;
							while(ent = Entities.FindByName(ent, "SurvivorSelfRevival_LockView"))
							{
								if(ent.ValidateScriptScope())
								{
									local scope = ent.GetScriptScope();
									if("_who" in scope)
									{
										if(!scope._who.IsValid())
											DoEntFire("!self", "Kill", "", 0.0, null, ent);
										else if(ent != NetProps.GetPropEntity(scope._who, "m_hViewEntity"))
											DoEntFire("!self", "Kill", "", 0.0, null, ent);
									}
								}
							}
						}
					}
				}
				
				if(this.Settings.ThirdPerson)
				{
					NetProps.SetPropFloat(Player, "m_TimeForceExternalView", Time() + 1.0);
				}
				
				if(this.Settings.BlockAttack)
				{
					this.BlockingAttack[PlayerID] <- true;
					delete this.BlockingAttack[PlayerID];
				}
				
				if(this.Settings.Hint.Type & 16)
				{
					if(this.BlockPrint.rawin(PlayerID))
					{
						if(this.BlockPrint[PlayerID] == 5)
							return;
					}
					
					this.BlockPrint[PlayerID] <- 5;
					
					if(this.Settings.Hint.Method == 1)
					{
						local ent = SpawnEntityFromTable("env_instructor_hint", 
						{
							pos = Vector(0,0,0)
							targetname = UniqueString()
							hint_static = 1
							hint_forcecaption = 1
							hint_nooffscreen = 0
							hint_target = ""
							hint_timeout = this.Settings.Hint.Duration
							hint_range = 0
							hint_icon_onscreen = "icon_no"
							hint_icon_offscreen = "icon_no"
							hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.NotEnoughHealth)
							hint_color = this.Settings.Hint.Color
						});
						
						if(ent)
						{
							DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
							DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
						}
					}
					else
						PrintLib.TPrintToChat(Player, this.Phrases.NotEnoughHealth);
				}
				return;
			}
			
			if(this.Duration[PlayerID] <= 0.0)
			{
				delete this.Duration[PlayerID];
				
				delete this.ThinkData[name];
				this.ThinkCounts--;
				
				NetProps.SetPropFloat(Player, "m_flProgressBarStartTime", 0.0);
				NetProps.SetPropFloat(Player, "m_flProgressBarDuration", 0.0);
				this.InCooldown[PlayerID] <- true;
				
				if(!(PlayerID in this.Remain))
				{
					this.Remain[PlayerID] <- 
					{
						Total = this.Settings.Times.Total
						Attack = this.Settings.Times.Attack
						Ledge = this.Settings.Times.Ledge
						Ground = this.Settings.Times.Ground
					}
				}
				
				local Special = Player.GetSpecialInfectedDominatingMe();
				if(Special)
				{
					if(this.Remain[PlayerID].Total != -1)
						this.Remain[PlayerID].Total--;
					if(this.Remain[PlayerID].Attack != -1)
						this.Remain[PlayerID].Attack--;
					
					local ischarging = 0;
					local ability = null;
					if(Special.GetZombieType() == 6)
					{
						ability = NetProps.GetPropEntity(Special, "m_customAbility");
						if(ability)
						{
							ischarging = NetProps.GetPropInt(ability, "m_isCharging");
							if(ischarging)
								NetProps.SetPropInt(ability, "m_isCharging", 0);
						}
					}
					
					if(ischarging || RandomInt(1, 100) <= this.Settings.KillChance)
					{
						Special.Stagger(Vector(0,0,0));//In case it somehow isn’t killed.
						
						this.SetHealthByItem(Player, PlayerID, 2);
						if(!this.Settings.StayDown)
							DoEntFire("!self", "RunScriptCode", "self.ReviveFromIncap()", 0.01, null, Player);
						
						HelperLib.KillPlayer(Special);
						
						if(!(Special.IsDead() || Special.IsDying()))
						{
							NetProps.SetPropInt(Special, "m_afButtonDisabled", NetProps.GetPropInt(Special, "m_afButtonDisabled") | IN_ATTACK2);
							
							TimerLib.AddTimer(0.1, function()
							{
								if(Special.IsValid())
								{
									HelperLib.KillPlayer(Special);
									if(Special.IsDead() || Special.IsDying())
									{
										NetProps.SetPropInt(Special, "m_afButtonDisabled", NetProps.GetPropInt(Special, "m_afButtonDisabled") & ~IN_ATTACK2);
										return false;
									}
									else
										return true;
								}
								else
									return false;
							}, null, TIMER_REPEAT);
						}
					}
					else
					{
						NetProps.SetPropInt(Special, "m_afButtonDisabled", NetProps.GetPropInt(Special, "m_afButtonDisabled") | IN_ATTACK2);
						Special.Stagger(Vector(0,0,0));
						
						this.SetHealthByItem(Player, PlayerID, 2);
						if(!this.Settings.StayDown)
							DoEntFire("!self", "RunScriptCode", "self.ReviveFromIncap()", 0.01, null, Player);
						
						local stagger = this.Settings.StaggerDuration;
						local ZClass = Special.GetZombieType();
						local ZClassToDuration = 
						{
							[1] = stagger.Smoker,
							[2] = 0,
							[3] = stagger.Hunter,
							[4] = 0,
							[5] = stagger.Jockey,
							[6] = stagger.Charger
						}
						
						local Retain = Time() + ZClassToDuration[ZClass];
						
						NetProps.SetPropFloat(Special, "m_staggerTimer.m_timestamp", Retain + 0.01);
						
						TimerLib.AddTimer(0.1, function()
						{
							if(Special.IsValid())
							{
								if(Special.IsDead() || Special.IsDying())
									return false;
								else
								{
									if(Time() >= Retain)
									{
										NetProps.SetPropFloat(Special, "m_flCycle", 1.0);
										NetProps.SetPropInt(Special, "m_afButtonDisabled", NetProps.GetPropInt(Special, "m_afButtonDisabled") & ~IN_ATTACK2);
										return false;
									}
									else
									{
										if(NetProps.GetPropInt(Special, "m_fFlags") & FL_ONGROUND && !Special.IsStaggering())
										{
											Special.Stagger(Vector(0,0,0));
										}
										return true;
									}
								}
							}
							else
								return false;
						}, null, TIMER_REPEAT);
					}
				}
				else
				{
					local remain = this.Remain[PlayerID];
					
					if(this.HangingStartTime.rawin(PlayerID) && Player.IsHangingFromLedge())//Double check
					{	
						if(remain.Total != -1)
							remain.Total--;
						if(remain.Ledge != -1)
							remain.Ledge--;
						
						local Damage = ((Time() - this.HangingStartTime[PlayerID]) * this.Settings.HealthLoss).tointeger();
						
						Player.ReviveFromIncap();
						
						local Health = Player.GetHealth();
						local NewHealth = Health - Damage;
						
						if(NewHealth <= 0)
						{
							Damage = abs(NewHealth);
							NetProps.SetPropInt(Player, "m_isGoingToDie", 1);
							
							Health = Player.GetHealthBuffer();
							NewHealth = Health - Damage;
							if(NewHealth < 0.0)
								NewHealth = 0.0;
							
							Player.SetHealth(1);
							Player.SetHealthBuffer(NewHealth);
						}
						else
						{
							Player.SetHealth(NewHealth);
						}
						
						this.SetHealthByItem(Player, PlayerID, 1);
					}
					else
					{
						Player.ReviveFromIncap();
						
						if(remain.Total != -1)
							remain.Total--;
						if(remain.Ground != -1)
							remain.Ground--;
						
						this.SetHealthByItem(Player, PlayerID, 0);
					}
				}
				
				TimerLib.AddTimer(this.Settings.Cooldown, function(scope)
				{
					if(scope.InCooldown.rawin(PlayerID))
						delete scope.InCooldown[PlayerID];
					
					if(scope.Settings.Hint.Type & 1)
					{
						if(scope.BlockPrint.rawin(PlayerID))
						{
							if(scope.BlockPrint[PlayerID] == 5)
								return;
						}
						
						scope.BlockPrint[PlayerID] <- 5;
						
						if(scope.Duration.rawin(PlayerID))
						{
							if(scope.Settings.Hint.Method == 1)
							{
								local ent = SpawnEntityFromTable("env_instructor_hint", 
								{
									pos = Vector(0,0,0)
									targetname = UniqueString()
									hint_static = 1
									hint_forcecaption = 1
									hint_nooffscreen = 0
									hint_target = ""
									hint_timeout = scope.Settings.Hint.Duration
									hint_range = 0
									hint_icon_onscreen = "icon_tip"
									hint_icon_offscreen = "icon_tip"
									hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), scope.Phrases.Allow)
									hint_color = scope.Settings.Hint.Color
								});
								
								if(ent)
								{
									DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
									DoEntFire("!self", "Kill", "", scope.Settings.Hint.Duration, null, ent);
								}
							}
							else
								PrintLib.TPrintToChat(Player, scope.Phrases.Allow);
						}
					}
					
					return false;
				}, this);
				
				if(this.Settings.Animation)
				{
					HelperLib.PlayAnimation(Player, "CLEAR");
				}
				
				if(this.Settings.LockView)
				{
					local viewcontrol = NetProps.GetPropEntity(Player, "m_hViewEntity");
					if(viewcontrol)
					{
						if(viewcontrol.GetName() == "SurvivorSelfRevival_LockView")
						{
							DoEntFire("!self", "Disable", "", 0.0, Player, viewcontrol);
							DoEntFire("!self", "Kill", "", 0.0, null, viewcontrol);
						}
						else
						{
							local ent = null;
							while(ent = Entities.FindByName(ent, "SurvivorSelfRevival_LockView"))
							{
								if(ent.ValidateScriptScope())
								{
									local scope = ent.GetScriptScope();
									if("_who" in scope)
									{
										if(!scope._who.IsValid())
											DoEntFire("!self", "Kill", "", 0.0, null, ent);
										else if(ent != NetProps.GetPropEntity(scope._who, "m_hViewEntity"))
											DoEntFire("!self", "Kill", "", 0.0, null, ent);
									}
								}
							}
						}
					}
				}
				
				if(this.Settings.ThirdPerson)
				{
					NetProps.SetPropFloat(Player, "m_TimeForceExternalView", 0.0);
				}
				
				if(this.Settings.BlockAttack)
				{
					this.BlockingAttack[PlayerID] <- true;
					delete this.BlockingAttack[PlayerID];
				}
				
				return;
			}
			
			local CurButton = Player.GetButtonMask();
			
			local Total = 0.0;
			local Hold = 0.0;
			local Loss = 0.0;
		
			local rev_duration = this.Settings.ReviveDuration;
			
			if(Player.IsDominatedBySpecialInfected())
			{
				Total = rev_duration.Total.Attack;
				Hold = rev_duration.Hold.Attack;
				Loss = rev_duration.Loss.Attack;
				
				if(this.Settings.Animation)
				{
					HelperLib.PlayAnimation(Player, "CLEAR");
				}
				
				if(this.Settings.LockView)
				{
					if(this.Duration[PlayerID] < Total)
					{
						local pos = Player.GetOrigin();
						local ang;
						
						if(this.Settings.LockView == 2)
						{
							pos += Vector(this.Settings.CameraPos[0], this.Settings.CameraPos[1], this.Settings.CameraPos[2]);
							ang = Vector(this.Settings.CameraAng[0], this.Settings.CameraAng[1], this.Settings.CameraAng[2]);
						}
						else
						{
							pos.z += 100.0;
							ang = Vector(90.0, Player.GetAngles().y, 0.0);
						}
						
						local viewcontrol = NetProps.GetPropEntity(Player, "m_hViewEntity");
						if(!viewcontrol)
						{
							viewcontrol = SpawnEntityFromTable("point_viewcontrol_survivor", {targetname = "SurvivorSelfRevival_LockView", angles = ang, origin = pos});
							DoEntFire("!self", "Enable", "", 0.0, Player, viewcontrol);
							
							if(viewcontrol.ValidateScriptScope())
							{
								viewcontrol.GetScriptScope()._who <- Player;
							}
							
						}
						else if(viewcontrol.GetName() == "SurvivorSelfRevival_LockView")
						{
							viewcontrol.SetOrigin(pos);
						}
						else
						{
							local ent = null;
							while(ent = Entities.FindByName(ent, "SurvivorSelfRevival_LockView"))
							{
								if(ent.ValidateScriptScope())
								{
									local scope = ent.GetScriptScope();
									if("_who" in scope)
									{
										if(!scope._who.IsValid())
											DoEntFire("!self", "Kill", "", 0.0, null, ent);
										else if(ent != NetProps.GetPropEntity(scope._who, "m_hViewEntity"))
											DoEntFire("!self", "Kill", "", 0.0, null, ent);
									}
								}
							}
						}
					}
					else
					{
						local viewcontrol = NetProps.GetPropEntity(Player, "m_hViewEntity");
						if(viewcontrol)
						{
							if(viewcontrol.GetName() == "SurvivorSelfRevival_LockView")
							{
								DoEntFire("!self", "Disable", "", 0.0, Player, viewcontrol);
								DoEntFire("!self", "Kill", "", 0.0, null, viewcontrol);
							}
							else
							{
								local ent = null;
								while(ent = Entities.FindByName(ent, "SurvivorSelfRevival_LockView"))
								{
									if(ent.ValidateScriptScope())
									{
										local scope = ent.GetScriptScope();
										if("_who" in scope)
										{
											if(!scope._who.IsValid())
												DoEntFire("!self", "Kill", "", 0.0, null, ent);
											else if(ent != NetProps.GetPropEntity(scope._who, "m_hViewEntity"))
												DoEntFire("!self", "Kill", "", 0.0, null, ent);
										}
									}
								}
							}
						}
					}
				}
				
				if(this.Settings.ThirdPerson)
				{
					NetProps.SetPropFloat(Player, "m_TimeForceExternalView", 0.0);
				}
				
				if(this.Settings.BlockAttack)
				{
					this.BlockingAttack[PlayerID] <- true;
					delete this.BlockingAttack[PlayerID];
				}
			}
			else if (Player.IsHangingFromLedge())
			{
				Total = rev_duration.Total.Ledge;
				Hold = rev_duration.Hold.Ledge;
				Loss = rev_duration.Loss.Ledge;
				
				if(this.Duration[PlayerID] < Total)
				{
					if(this.Settings.Animation)
					{
						HelperLib.PlayAnimation(Player, "ACT_TERROR_LEDGE_CLIMB", false, false, true, true, true, false, false, false, true, -1, 0.0);
					}
					
					if(this.Settings.LockView)
					{
						local pos = Player.GetOrigin();
						local ang;
						
						if(this.Settings.LockView == 2)
						{
							pos += Vector(this.Settings.CameraPos[0], this.Settings.CameraPos[1], this.Settings.CameraPos[2]);
							ang = Vector(this.Settings.CameraAng[0], this.Settings.CameraAng[1], this.Settings.CameraAng[2]);
						}
						else
						{
							pos.z += 100.0;
							ang = Vector(90.0, Player.GetAngles().y, 0.0);
						}
						
						local viewcontrol = NetProps.GetPropEntity(Player, "m_hViewEntity");
						if(!viewcontrol)
						{
							viewcontrol = SpawnEntityFromTable("point_viewcontrol_survivor", {targetname = "SurvivorSelfRevival_LockView", angles = ang, origin = pos});
							DoEntFire("!self", "Enable", "", 0.0, Player, viewcontrol);
						}
						else if(viewcontrol.GetName() == "SurvivorSelfRevival_LockView")
						{
							viewcontrol.SetOrigin(pos);
						}
						else
						{
							local ent = null;
							while(ent = Entities.FindByName(ent, "SurvivorSelfRevival_LockView"))
							{
								if(ent.ValidateScriptScope())
								{
									local scope = ent.GetScriptScope();
									if("_who" in scope)
									{
										if(!scope._who.IsValid())
											DoEntFire("!self", "Kill", "", 0.0, null, ent);
										else if(ent != NetProps.GetPropEntity(scope._who, "m_hViewEntity"))
											DoEntFire("!self", "Kill", "", 0.0, null, ent);
									}
								}
							}
						}
					}
					
					if(this.Settings.ThirdPerson)
					{
						NetProps.SetPropFloat(Player, "m_TimeForceExternalView", Time() + 1.0);
					}
				}
				else
				{
					if(this.Settings.Animation)
					{
						HelperLib.PlayAnimation(Player, "CLEAR");
					}
					
					if(this.Settings.LockView)
					{
						local viewcontrol = NetProps.GetPropEntity(Player, "m_hViewEntity");
						if(viewcontrol)
						{
							if(viewcontrol.GetName() == "SurvivorSelfRevival_LockView")
							{
								DoEntFire("!self", "Disable", "", 0.0, Player, viewcontrol);
								DoEntFire("!self", "Kill", "", 0.0, null, viewcontrol);
							}
							else
							{
								local ent = null;
								while(ent = Entities.FindByName(ent, "SurvivorSelfRevival_LockView"))
								{
									if(ent.ValidateScriptScope())
									{
										local scope = ent.GetScriptScope();
										if("_who" in scope)
										{
											if(!scope._who.IsValid())
												DoEntFire("!self", "Kill", "", 0.0, null, ent);
											else if(ent != NetProps.GetPropEntity(scope._who, "m_hViewEntity"))
												DoEntFire("!self", "Kill", "", 0.0, null, ent);
										}
									}
								}
							}
						}
					}
					
					if(this.Settings.ThirdPerson)
					{
						NetProps.SetPropFloat(Player, "m_TimeForceExternalView", 0.0);
					}
					
					if(this.Settings.BlockAttack)
					{
						this.BlockingAttack[PlayerID] <- true;
						delete this.BlockingAttack[PlayerID];
					}
				}
			}
			else
			{
				Total = rev_duration.Total.Ground;
				Hold = rev_duration.Hold.Ground;
				Loss = rev_duration.Loss.Ground;
				
				if(this.Duration[PlayerID] < Total)
				{
					if(this.Settings.Animation)
					{
						HelperLib.PlayAnimation(Player, "ACT_TERROR_INCAP_TO_STAND", false, false, true, true, true, false, false, false, false, -1, 0.0);
					}
					
					if(this.Settings.LockView)
					{
						local pos = Player.GetOrigin();
						local ang;
						
						if(this.Settings.LockView == 2)
						{
							pos += Vector(this.Settings.CameraPos[0], this.Settings.CameraPos[1], this.Settings.CameraPos[2]);
							ang = Vector(this.Settings.CameraAng[0], this.Settings.CameraAng[1], this.Settings.CameraAng[2]);
						}
						else
						{
							pos.z += 100.0;
							ang = Vector(90.0, Player.GetAngles().y, 0.0);
						}
						
						local viewcontrol = NetProps.GetPropEntity(Player, "m_hViewEntity");
						if(!viewcontrol)
						{
							viewcontrol = SpawnEntityFromTable("point_viewcontrol_survivor", {targetname = "SurvivorSelfRevival_LockView", angles = ang, origin = pos});
							DoEntFire("!self", "Enable", "", 0.0, Player, viewcontrol);
						}
						else if(viewcontrol.GetName() == "SurvivorSelfRevival_LockView")
						{
							viewcontrol.SetOrigin(pos);
						}
						else
						{
							local ent = null;
							while(ent = Entities.FindByName(ent, "SurvivorSelfRevival_LockView"))
							{
								if(ent.ValidateScriptScope())
								{
									local scope = ent.GetScriptScope();
									if("_who" in scope)
									{
										if(!scope._who.IsValid())
											DoEntFire("!self", "Kill", "", 0.0, null, ent);
										else if(ent != NetProps.GetPropEntity(scope._who, "m_hViewEntity"))
											DoEntFire("!self", "Kill", "", 0.0, null, ent);
									}
								}
							}
						}
					}
					
					if(this.Settings.ThirdPerson)
					{
						NetProps.SetPropFloat(Player, "m_TimeForceExternalView", Time() + 1.0);
					}
				}
				else
				{
					if(this.Settings.Animation)
					{
						HelperLib.PlayAnimation(Player, "CLEAR");
					}
					
					if(this.Settings.LockView)
					{
						local viewcontrol = NetProps.GetPropEntity(Player, "m_hViewEntity");
						if(viewcontrol)
						{
							if(viewcontrol.GetName() == "SurvivorSelfRevival_LockView")
							{
								DoEntFire("!self", "Disable", "", 0.0, Player, viewcontrol);
								DoEntFire("!self", "Kill", "", 0.0, null, viewcontrol);
							}
							else
							{
								local ent = null;
								while(ent = Entities.FindByName(ent, "SurvivorSelfRevival_LockView"))
								{
									if(ent.ValidateScriptScope())
									{
										local scope = ent.GetScriptScope();
										if("_who" in scope)
										{
											if(!scope._who.IsValid())
												DoEntFire("!self", "Kill", "", 0.0, null, ent);
											else if(ent != NetProps.GetPropEntity(scope._who, "m_hViewEntity"))
												DoEntFire("!self", "Kill", "", 0.0, null, ent);
										}
									}
								}
							}
						}
					}
					
					if(this.Settings.ThirdPerson)
					{
						NetProps.SetPropFloat(Player, "m_TimeForceExternalView", 0.0);
					}
					
					if(this.Settings.BlockAttack)
					{
						this.BlockingAttack[PlayerID] <- true;
						delete this.BlockingAttack[PlayerID];
					}
				}
			}
			
			if((!this.Settings.HoldButton || CurButton & this.Settings.HoldButton) && (CurButton & this.Settings.Button))
			{
				this.Duration[PlayerID] -= Hold;
			}
			else
			{
				this.Duration[PlayerID] += Loss;
				
				if(this.Duration[PlayerID] > Total)
					this.Duration[PlayerID] = Total;
			}
			
			NetProps.SetPropFloat(Player, "m_flProgressBarStartTime", Time() - Total + this.Duration[PlayerID]);
			NetProps.SetPropFloat(Player, "m_flProgressBarDuration", Total);
		}
		else
		{
			if(Player.IsValid())
			{
				if(this.Settings.Animation)
				{
					HelperLib.PlayAnimation(Player, "CLEAR");
				}
				
				if(this.Settings.LockView)
				{
					local viewcontrol = NetProps.GetPropEntity(Player, "m_hViewEntity");
					if(viewcontrol)
					{
						if(viewcontrol.GetName() == "SurvivorSelfRevival_LockView")
						{
							DoEntFire("!self", "Disable", "", 0.0, Player, viewcontrol);
							DoEntFire("!self", "Kill", "", 0.0, null, viewcontrol);
						}
						else
						{
							local ent = null;
							while(ent = Entities.FindByName(ent, "SurvivorSelfRevival_LockView"))
							{
								if(ent.ValidateScriptScope())
								{
									local scope = ent.GetScriptScope();
									if("_who" in scope)
									{
										if(!scope._who.IsValid())
											DoEntFire("!self", "Kill", "", 0.0, null, ent);
										else if(ent != NetProps.GetPropEntity(scope._who, "m_hViewEntity"))
											DoEntFire("!self", "Kill", "", 0.0, null, ent);
									}
								}
							}
						}
					}
				}
				
				if(this.Settings.ThirdPerson)
				{
					NetProps.SetPropFloat(Player, "m_TimeForceExternalView", 0.0);
				}
				
				if(this.Settings.BlockAttack)
				{
					this.BlockingAttack[PlayerID] <- true;
					delete this.BlockingAttack[PlayerID];
				}
			}
			
			delete this.ThinkData[name];
			this.ThinkCounts--;
		}
	}
	
	DoesPlayerHaveReqItem = function(Player, PlayerID)
	{
		local reqs = this.Settings.Requires;
		if(0 in reqs)
		{
			local Inv = {};
			GetInvTable(Player, Inv);
			
			foreach(slot, weapon in Inv)
			{
				local name = weapon.GetClassname();
				local melee = null;
				if(name == "weapon_melee")
				{
					melee = WeaponLib.GetMeleeName(weapon);
					if(melee)
					{
						foreach(idx, tbl in reqs)
						{
							if(melee == tbl.item)
							{
								this.ReviveWithItem[PlayerID] <- 
								{
									index = idx
									item = weapon
									slot = slot
									name = name
								}
								return true;
							}
						}
					}
				}
				
				foreach(idx, tbl in reqs)
				{
					if(name == tbl.item)
					{
						this.ReviveWithItem[PlayerID] <- 
						{
							index = idx
							item = weapon
							slot = slot
							name = name
						}
						return true;
					}
				}
			}
			return false;
		}
		
		return true;
	}
	
	/*
		0 = incapped, 1 = hanging, 2 = specials
	*/
	SetHealthByItem = function(Player, PlayerID, ReviveType = 0)
	{
		if(this.ReviveWithItem.rawin(PlayerID))
		{
			local table = this.ReviveWithItem[PlayerID];
			local Item = table.item;
			if(Item && Item.IsValid() && Item.GetOwnerEntity() == Player)
			{
				local settings = this.Settings.Requires[table.index];
				
				if(ReviveType == 0)
				{
					local Health = settings.rawin("raw") ? settings.raw : -1;
					local TempHealth = settings.rawin("temp") ? settings.temp+0.1 : -1.0;
					local Reset = settings.rawin("reset") ? settings.reset : false;
					
					if(Health > 0)
					{
						NetProps.SetPropInt(Player, "m_isGoingToDie", 0);
						Player.SetHealth(Health);
					}
					
					if(Reset)
						Player.SetReviveCount(0);
					
					if(TempHealth >= 0.0)
					{
						Player.SetHealthBuffer(TempHealth);
					}
				}
				
				if(!settings.rawin("remove") || settings.remove)
				{
					HelperLib.DropItemNoFireEvents(Player, Item.GetClassname());
					Item.Kill();
				}
			}
			else
			{
				local Slot = table.slot;
				local Name = table.name;
				local Inv = {};
				GetInvTable(Player, Inv);
				
				if(Slot in Inv)
				{
					if(Inv[Slot].GetClassname() == Name)
					{
						Item = Inv[Slot];
						
						local settings = this.Settings.Requires[table.index];
						
						if(ReviveType == 0)
						{
							local Health = settings.rawin("raw") ? settings.raw : -1;
							local TempHealth = settings.rawin("temp") ? settings.temp+0.1 : -1.0;
							local Reset = settings.rawin("reset") ? settings.reset : false;
							
							if(Health > 0)
							{
								NetProps.SetPropInt(Player, "m_isGoingToDie", 0);
								Player.SetHealth(Health);
							}
							
							if(Reset)
								Player.SetReviveCount(0);
							
							if(TempHealth >= 0.0)
							{
								Player.SetHealthBuffer(TempHealth);
							}
						}
						
						if(!settings.rawin("remove") || settings.remove)
						{
							HelperLib.DropItemNoFireEvents(Player, Item.GetClassname());
							Item.Kill();
						}
					}
				}
			}
			delete this.ReviveWithItem[PlayerID];
		}
	}
	
	DeathCheck = function(secondary = false)
	{
		local Survivors = ::HelperLib.GetHumanSurvivors();
		local value = 0;
		
		foreach(surv in Survivors)
		{
			local id = surv.GetPlayerUserId();
			if(this.Duration.rawin(id))
			{
				if(!(surv.IsDead() || surv.IsDying()) && (surv.IsDominatedBySpecialInfected() || surv.IsIncapacitated()))
				{
					value = 1;
					break;
				}
			}
		}
		
		if(secondary)
		{
			if(value == 0)
			{
				local DOTable = DirectorScript.GetDirectorOptions();
				DOTable.A_CustomFinale_StageCount <- 1;
				DOTable.A_CustomFinale1 <- 8;
				DOTable.A_CustomFinaleValue1 <- 0;
				
				local ent = null;
				if (ent = Entities.FindByClassname(ent, "info_director"))
				{
					DoEntFire("!self", "ScriptedPanicEvent", "", 0.0, null, ent);
				}
				else
				{
					ent = SpawnEntityFromTable("info_director", {pos = Vector(0,0,0)});
					DoEntFire("!self", "ScriptedPanicEvent", "", 0.0, null, ent);
					DoEntFire("!self", "Kill", "", 0.01, null, ent);
				}
			}
		}
		else
		{
			if(value == 1)
			{
				::TimerLib.AddTimer(1.0, this.DeathCheck, true);
			}
		}
		
		Convars.SetValue("director_no_death_check", value);
		
		return false;
	}
}

::SurvivorSelfRevival.DeathCheck = ::SurvivorSelfRevival.DeathCheck.bindenv(::SurvivorSelfRevival);

::SurvivorSelfRevivalEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		SurvivorSelfRevival.LoadSettings();
		SurvivorSelfRevival.LoadPhrases();
		
		SurvivorSelfRevivalEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_lunge_pounce = function (params)
	{
		local victimid = params.victim
		local Player = GetPlayerFromUserID(victimid);
		if(!Player)
			return;
		if(this.Duration.rawin(victimid))
			return;
		
		if(this.Settings.ReviveCount >= 0 && HelperLib.GetReviveCount(Player) > this.Settings.ReviveCount)
		{
			/*if(this.Duration.rawin(victimid))
			{
				delete this.Duration[victimid];
				
				NetProps.SetPropFloat(Player, "m_flProgressBarStartTime", 0.0);
				NetProps.SetPropFloat(Player, "m_flProgressBarDuration", 0.0);
			}*/
			
			if(this.Settings.Hint.Type & 32)
			{
				if(this.BlockPrint.rawin(victimid))
				{
					if(this.BlockPrint[victimid] == 6)
						return;
				}
				
				this.BlockPrint[victimid] <- 6;
				
				if(this.Settings.Hint.Method == 1)
				{
					local ent = SpawnEntityFromTable("env_instructor_hint", 
					{
						pos = Vector(0,0,0)
						targetname = UniqueString()
						hint_static = 1
						hint_forcecaption = 1
						hint_nooffscreen = 0
						hint_target = ""
						hint_timeout = this.Settings.Hint.Duration
						hint_range = 0
						hint_icon_onscreen = "icon_no"
						hint_icon_offscreen = "icon_no"
						hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.TooManyIncapTimes)
						hint_color = this.Settings.Hint.Color
					});
					
					if(ent)
					{
						DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
						DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
					}
				}
				else
				{
					PrintLib.TPrintToChat(Player, this.Phrases.TooManyIncapTimes);
				}
			}
			return;
		}
		
		if(!this.Remain.rawin(victimid))
		{
			this.Remain[victimid] <- 
			{
				Total = this.Settings.Times.Total
				Attack = this.Settings.Times.Attack
				Ledge = this.Settings.Times.Ledge
				Ground = this.Settings.Times.Ground
			}
		}
		
		local remain = this.Remain[victimid];
		
		if((remain.Total != -1 && remain.Total <= 0) || (remain.Attack != -1 && remain.Attack <= 0))
		{
			if(this.Settings.Hint.Type & 8)
			{
				if(this.BlockPrint.rawin(victimid))
				{
					if(this.BlockPrint[victimid] == 4)
						return;
				}
				
				this.BlockPrint[victimid] <- 4;
				
				if(this.Settings.Hint.Method == 1)
				{
					local ent = SpawnEntityFromTable("env_instructor_hint", 
					{
						pos = Vector(0,0,0)
						targetname = UniqueString()
						hint_static = 1
						hint_forcecaption = 1
						hint_nooffscreen = 0
						hint_target = ""
						hint_timeout = this.Settings.Hint.Duration
						hint_range = 0
						hint_icon_onscreen = "icon_no"
						hint_icon_offscreen = "icon_no"
						hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.NoRemainingCount)
						hint_color = this.Settings.Hint.Color
					});
					
					if(ent)
					{
						DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
						DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
					}
				}
				else
					PrintLib.TPrintToChat(Player, this.Phrases.NoRemainingCount);
			}
			return;
		}
		
		if(Player.GetHealth() + Player.GetHealthBuffer() < this.Settings.MinHealth)
		{
			if(this.Settings.Hint.Type & 16)
			{
				if(this.BlockPrint.rawin(victimid))
				{
					if(this.BlockPrint[victimid] == 5)
						return;
				}
				
				this.BlockPrint[victimid] <- 5;
				
				if(this.Settings.Hint.Method == 1)
				{
					local ent = SpawnEntityFromTable("env_instructor_hint", 
					{
						pos = Vector(0,0,0)
						targetname = UniqueString()
						hint_static = 1
						hint_forcecaption = 1
						hint_nooffscreen = 0
						hint_target = ""
						hint_timeout = this.Settings.Hint.Duration
						hint_range = 0
						hint_icon_onscreen = "icon_no"
						hint_icon_offscreen = "icon_no"
						hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.NotEnoughHealth)
						hint_color = this.Settings.Hint.Color
					});
					
					if(ent)
					{
						DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
						DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
					}
				}
				else
					PrintLib.TPrintToChat(Player, this.Phrases.NotEnoughHealth);
			}
			return;
		}
		
		if(!(this.DoesPlayerHaveReqItem(Player, victimid)))
		{
			if(this.Settings.Hint.Type & 2)
			{
				if(this.BlockPrint.rawin(victimid))
				{
					if(this.BlockPrint[victimid] == 2)
						return;
				}
				
				this.BlockPrint[victimid] <- 2;
				
				if(this.Settings.Hint.Method == 1)
				{
					local ent = SpawnEntityFromTable("env_instructor_hint", 
					{
						pos = Vector(0,0,0)
						targetname = UniqueString()
						hint_static = 1
						hint_forcecaption = 1
						hint_nooffscreen = 0
						hint_target = ""
						hint_timeout = this.Settings.Hint.Duration
						hint_range = 0
						hint_icon_onscreen = "icon_no"
						hint_icon_offscreen = "icon_no"
						hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.NoRequiredItem)
						hint_color = this.Settings.Hint.Color
					});
					
					if(ent)
					{
						DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
						DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
					}
				}
				else
					PrintLib.TPrintToChat(Player, this.Phrases.NoRequiredItem);
			}
			return;
		}
		
		this.Duration[victimid] <- this.Settings.ReviveDuration.Total.Attack;
		
		if(this.InCooldown.rawin(victimid))
		{
			if(this.Settings.Hint.Type & 4)
			{
				if(this.BlockPrint.rawin(victimid))
				{
					if(this.BlockPrint[victimid] == 3)
						return;
				}
				
				this.BlockPrint[victimid] <- 3;
				
				if(this.Settings.Hint.Method == 1)
				{
					local ent = SpawnEntityFromTable("env_instructor_hint", 
					{
						pos = Vector(0,0,0)
						targetname = UniqueString()
						hint_static = 1
						hint_forcecaption = 1
						hint_nooffscreen = 0
						hint_target = ""
						hint_timeout = this.Settings.Hint.Duration
						hint_range = 0
						hint_icon_onscreen = "icon_no"
						hint_icon_offscreen = "icon_no"
						hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.InCooldown)
						hint_color = this.Settings.Hint.Color
					});
					
					if(ent)
					{
						DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
						DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
					}
				}
				else
					PrintLib.TPrintToChat(Player, this.Phrases.InCooldown);
			}
		}
		else if(this.Settings.Hint.Type & 1)
		{
			if(this.BlockPrint.rawin(victimid))
			{
				if(this.BlockPrint[victimid] == 1)
					return;
			}
			
			this.BlockPrint[victimid] <- 1;
				
			if(this.Settings.Hint.Method == 1)
			{
				local ent = SpawnEntityFromTable("env_instructor_hint", 
				{
					pos = Vector(0,0,0)
					targetname = UniqueString()
					hint_static = 1
					hint_forcecaption = 1
					hint_nooffscreen = 0
					hint_target = ""
					hint_timeout = this.Settings.Hint.Duration
					hint_range = 0
					hint_icon_onscreen = "icon_tip"
					hint_icon_offscreen = "icon_tip"
					hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.Allow)
					hint_color = this.Settings.Hint.Color
				});
				
				if(ent)
				{
					DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
					DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
				}
			}
			else
				PrintLib.TPrintToChat(Player, this.Phrases.Allow);
		}
	}.bindenv(::SurvivorSelfRevival)
	OnGameEvent_jockey_ride = function (params)
	{
		this.OnGameEvent_lunge_pounce({victim = params.victim});
	}
	OnGameEvent_tongue_grab = function (params)
	{
		this.OnGameEvent_lunge_pounce({victim = params.victim});
	}
	OnGameEvent_choke_start = function (params)
	{
		this.OnGameEvent_lunge_pounce({victim = params.victim});
	}
	OnGameEvent_charger_carry_start = function (params)
	{
		this.OnGameEvent_lunge_pounce({victim = params.victim});
	}
	OnGameEvent_charger_pummel_start = function (params)
	{
		this.OnGameEvent_lunge_pounce({victim = params.victim});
	}
	
	OnGameEvent_player_ledge_grab = function (params)
	{
		local playerid = params.userid;
		local Player = GetPlayerFromUserID(playerid);
		if(!Player)
			return;
		
		if(this.Settings.ReviveCount >= 0 && HelperLib.GetReviveCount(Player) > this.Settings.ReviveCount)
		{
			if(this.Duration.rawin(playerid))
			{
				delete this.Duration[playerid];
				
				NetProps.SetPropFloat(Player, "m_flProgressBarStartTime", 0.0);
				NetProps.SetPropFloat(Player, "m_flProgressBarDuration", 0.0);
			}
			
			if(this.Settings.Hint.Type & 32)
			{
				if(this.BlockPrint.rawin(playerid))
				{
					if(this.BlockPrint[playerid] == 6)
						return;
				}
				
				this.BlockPrint[playerid] <- 6;
				
				if(this.Settings.Hint.Method == 1)
				{
					local ent = SpawnEntityFromTable("env_instructor_hint", 
					{
						pos = Vector(0,0,0)
						targetname = UniqueString()
						hint_static = 1
						hint_forcecaption = 1
						hint_nooffscreen = 0
						hint_target = ""
						hint_timeout = this.Settings.Hint.Duration
						hint_range = 0
						hint_icon_onscreen = "icon_no"
						hint_icon_offscreen = "icon_no"
						hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.TooManyIncapTimes)
						hint_color = this.Settings.Hint.Color
					});
					
					if(ent)
					{
						DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
						DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
					}
				}
				else
					PrintLib.TPrintToChat(Player, this.Phrases.TooManyIncapTimes);
			}
			return;
		}
		
		if(!this.Remain.rawin(playerid))
		{
			this.Remain[playerid] <- 
			{
				Total = this.Settings.Times.Total
				Attack = this.Settings.Times.Attack
				Ledge = this.Settings.Times.Ledge
				Ground = this.Settings.Times.Ground
			}
		}
		
		local remain = this.Remain[playerid];
		if((remain.Total != -1 && remain.Total <= 0) || (remain.Ledge != -1 && remain.Ledge <= 0))
		{
			if(this.Settings.Hint.Type & 8)
			{
				if(this.BlockPrint.rawin(playerid))
				{
					if(this.BlockPrint[playerid] == 4)
						return;
				}
				
				this.BlockPrint[playerid] <- 4;
				
				if(this.Settings.Hint.Method == 1)
				{
					local ent = SpawnEntityFromTable("env_instructor_hint", 
					{
						pos = Vector(0,0,0)
						targetname = UniqueString()
						hint_static = 1
						hint_forcecaption = 1
						hint_nooffscreen = 0
						hint_target = ""
						hint_timeout = this.Settings.Hint.Duration
						hint_range = 0
						hint_icon_onscreen = "icon_no"
						hint_icon_offscreen = "icon_no"
						hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.NoRemainingCount)
						hint_color = this.Settings.Hint.Color
					});
					
					if(ent)
					{
						DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
						DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
					}
				}
				else
					PrintLib.TPrintToChat(Player, this.Phrases.NoRemainingCount);
			}
			return;
		}
		
		if(Player.GetHealth() + Player.GetHealthBuffer() < this.Settings.MinHealth)
		{
			if(this.Settings.Hint.Type & 16)
			{
				if(this.BlockPrint.rawin(playerid))
				{
					if(this.BlockPrint[playerid] == 5)
						return;
				}
				
				this.BlockPrint[playerid] <- 5;
				
				if(this.Settings.Hint.Method == 1)
				{
					local ent = SpawnEntityFromTable("env_instructor_hint", 
					{
						pos = Vector(0,0,0)
						targetname = UniqueString()
						hint_static = 1
						hint_forcecaption = 1
						hint_nooffscreen = 0
						hint_target = ""
						hint_timeout = this.Settings.Hint.Duration
						hint_range = 0
						hint_icon_onscreen = "icon_no"
						hint_icon_offscreen = "icon_no"
						hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.NotEnoughHealth)
						hint_color = this.Settings.Hint.Color
					});
					
					if(ent)
					{
						DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
						DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
					}
				}
				else
					PrintLib.TPrintToChat(Player, this.Phrases.NotEnoughHealth);
			}
			return;
		}
		
		if(!(this.DoesPlayerHaveReqItem(Player, playerid)))
		{
			if(this.Settings.Hint.Type & 2)
			{
				if(playerid in this.BlockPrint.rawin(playerid))
				{
					if(this.BlockPrint[playerid] == 2)
						return;
				}
				
				this.BlockPrint[playerid] <- 2;
				
				if(this.Settings.Hint.Method == 1)
				{
					local ent = SpawnEntityFromTable("env_instructor_hint", 
					{
						pos = Vector(0,0,0)
						targetname = UniqueString()
						hint_static = 1
						hint_forcecaption = 1
						hint_nooffscreen = 0
						hint_target = ""
						hint_timeout = this.Settings.Hint.Duration
						hint_range = 0
						hint_icon_onscreen = "icon_no"
						hint_icon_offscreen = "icon_no"
						hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.NoRequiredItem)
						hint_color = this.Settings.Hint.Color
					});
					
					if(ent)
					{
						DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
						DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
					}
				}
				else
					PrintLib.TPrintToChat(Player, this.Phrases.NoRequiredItem);
			}
			return;
		}
		
		this.HangingStartTime[playerid] <- Time();
		this.Duration[playerid] <- this.Settings.ReviveDuration.Total.Ledge;
		
		if(this.InCooldown.rawin(playerid))
		{
			if(this.Settings.Hint.Type & 4)
			{
				if(playerid in this.BlockPrint.rawin(playerid))
				{
					if(this.BlockPrint[playerid] == 3)
						return;
				}
				
				this.BlockPrint[playerid] <- 3;
				
				if(this.Settings.Hint.Method == 1)
				{
					local ent = SpawnEntityFromTable("env_instructor_hint", 
					{
						pos = Vector(0,0,0)
						targetname = UniqueString()
						hint_static = 1
						hint_forcecaption = 1
						hint_nooffscreen = 0
						hint_target = ""
						hint_timeout = this.Settings.Hint.Duration
						hint_range = 0
						hint_icon_onscreen = "icon_no"
						hint_icon_offscreen = "icon_no"
						hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.InCooldown)
						hint_color = this.Settings.Hint.Color
					});
					
					if(ent)
					{
						DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
						DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
					}
				}
				else
					PrintLib.TPrintToChat(Player, this.Phrases.InCooldown);
			}
		}
		else if(this.Settings.Hint.Type & 1)
		{
			if(playerid in this.BlockPrint.rawin(playerid))
			{
				if(this.BlockPrint[playerid] == 1)
					return;
			}
			
			this.BlockPrint[playerid] <- 1;
				
			if(this.Settings.Hint.Method == 1)
			{
				local ent = SpawnEntityFromTable("env_instructor_hint", 
				{
					pos = Vector(0,0,0)
					targetname = UniqueString()
					hint_static = 1
					hint_forcecaption = 1
					hint_nooffscreen = 0
					hint_target = ""
					hint_timeout = this.Settings.Hint.Duration
					hint_range = 0
					hint_icon_onscreen = "icon_tip"
					hint_icon_offscreen = "icon_tip"
					hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.Allow)
					hint_color = this.Settings.Hint.Color
				});
				
				if(ent)
				{
					DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
					DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
				}
			}
			else
				PrintLib.TPrintToChat(Player, this.Phrases.Allow);
		}
	}.bindenv(::SurvivorSelfRevival)
	
	OnGameEvent_player_incapacitated = function (params)
	{
		local playerid = params.userid;
		local Player = GetPlayerFromUserID(playerid);
		if(!Player)
			return;
		if(!Player.IsSurvivor())
			return;
		if(playerid in this.Duration)
			return;
		if(Player.IsDominatedBySpecialInfected())
		{
			::SurvivorSelfRevivalEvents.OnGameEvent_lunge_pounce({victim = playerid});
			return;
		}
		
		if(this.Settings.ReviveCount >= 0 && HelperLib.GetReviveCount(Player) > this.Settings.ReviveCount)
		{
			if(this.Duration.rawin(playerid))
			{
				delete this.Duration[playerid];
				
				NetProps.SetPropFloat(Player, "m_flProgressBarStartTime", 0.0);
				NetProps.SetPropFloat(Player, "m_flProgressBarDuration", 0.0);
			}
			
			if(this.Settings.Hint.Type & 32)
			{
				if(this.BlockPrint.rawin(playerid))
				{
					if(this.BlockPrint[playerid] == 6)
						return;
				}
				
				this.BlockPrint[playerid] <- 6;
				
				if(this.Settings.Hint.Method == 1)
				{
					local ent = SpawnEntityFromTable("env_instructor_hint", 
					{
						pos = Vector(0,0,0)
						targetname = UniqueString()
						hint_static = 1
						hint_forcecaption = 1
						hint_nooffscreen = 0
						hint_target = ""
						hint_timeout = this.Settings.Hint.Duration
						hint_range = 0
						hint_icon_onscreen = "icon_no"
						hint_icon_offscreen = "icon_no"
						hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.TooManyIncapTimes)
						hint_color = this.Settings.Hint.Color
					});
					
					if(ent)
					{
						DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
						DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
					}
				}
				else
					PrintLib.TPrintToChat(Player, this.Phrases.TooManyIncapTimes);
			}
			return;
		}
		
		if(!this.Remain.rawin(playerid))
		{
			this.Remain[playerid] <- 
			{
				Total = this.Settings.Times.Total
				Attack = this.Settings.Times.Attack
				Ledge = this.Settings.Times.Ledge
				Ground = this.Settings.Times.Ground
			}
		}
		
		local remain = this.Remain[playerid];
		if((remain.Total != -1 && remain.Total <= 0) || (remain.Ground != -1 && remain.Ground <= 0))
		{
			if(this.Settings.Hint.Type & 8)
			{
				if(this.BlockPrint.rawin(playerid))
				{
					if(this.BlockPrint[playerid] == 4)
						return;
				}
				
				this.BlockPrint[playerid] <- 4;
				
				if(this.Settings.Hint.Method == 1)
				{
					local ent = SpawnEntityFromTable("env_instructor_hint", 
					{
						pos = Vector(0,0,0)
						targetname = UniqueString()
						hint_static = 1
						hint_forcecaption = 1
						hint_nooffscreen = 0
						hint_target = ""
						hint_timeout = this.Settings.Hint.Duration
						hint_range = 0
						hint_icon_onscreen = "icon_no"
						hint_icon_offscreen = "icon_no"
						hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.NoRemainingCount)
						hint_color = this.Settings.Hint.Color
					});
					
					if(ent)
					{
						DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
						DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
					}
				}
				else
					PrintLib.TPrintToChat(Player, this.Phrases.NoRemainingCount);
			}
			return;
		}
		
		if(Player.GetHealth() + Player.GetHealthBuffer() < this.Settings.MinHealth)
		{
			if(this.Settings.Hint.Type & 16)
			{
				if(playerid in this.BlockPrint.rawin(playerid))
				{
					if(this.BlockPrint[playerid] == 5)
						return;
				}
				
				this.BlockPrint[playerid] <- 5;
				
				if(this.Settings.Hint.Method == 1)
				{
					local ent = SpawnEntityFromTable("env_instructor_hint", 
					{
						pos = Vector(0,0,0)
						targetname = UniqueString()
						hint_static = 1
						hint_forcecaption = 1
						hint_nooffscreen = 0
						hint_target = ""
						hint_timeout = this.Settings.Hint.Duration
						hint_range = 0
						hint_icon_onscreen = "icon_no"
						hint_icon_offscreen = "icon_no"
						hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.NotEnoughHealth)
						hint_color = this.Settings.Hint.Color
					});
					
					if(ent)
					{
						DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
						DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
					}
				}
				else
					PrintLib.TPrintToChat(Player, this.Phrases.NotEnoughHealth);
			}
			return;
		}
			
		if(!(this.DoesPlayerHaveReqItem(Player, playerid)))
		{
			if(this.Settings.Hint.Type & 2)
			{
				if(this.BlockPrint.rawin(playerid))
				{
					if(this.BlockPrint[playerid] == 2)
						return;
				}
				
				this.BlockPrint[playerid] <- 2;
				
				if(this.Settings.Hint.Method == 1)
				{
					local ent = SpawnEntityFromTable("env_instructor_hint", 
					{
						pos = Vector(0,0,0)
						targetname = UniqueString()
						hint_static = 1
						hint_forcecaption = 1
						hint_nooffscreen = 0
						hint_target = ""
						hint_timeout = this.Settings.Hint.Duration
						hint_range = 0
						hint_icon_onscreen = "icon_no"
						hint_icon_offscreen = "icon_no"
						hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.NoRequiredItem)
						hint_color = this.Settings.Hint.Color
					});
					
					if(ent)
					{
						DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
						DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
					}
				}
				else
					PrintLib.TPrintToChat(Player, this.Phrases.NoRequiredItem);
			}
			return;
		}
		
		this.Duration[playerid] <- this.Settings.ReviveDuration.Total.Ground;
		
		if(this.InCooldown.rawin(playerid))
		{
			if(this.Settings.Hint.Type & 4)
			{
				if(this.BlockPrint.rawin(playerid))
				{
					if(this.BlockPrint[playerid] == 3)
						return;
				}
				
				this.BlockPrint[playerid] <- 3;
				
				if(this.Settings.Hint.Method == 1)
				{
					local ent = SpawnEntityFromTable("env_instructor_hint", 
					{
						pos = Vector(0,0,0)
						targetname = UniqueString()
						hint_static = 1
						hint_forcecaption = 1
						hint_nooffscreen = 0
						hint_target = ""
						hint_timeout = this.Settings.Hint.Duration
						hint_range = 0
						hint_icon_onscreen = "icon_no"
						hint_icon_offscreen = "icon_no"
						hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.InCooldown)
						hint_color = this.Settings.Hint.Color
					});
					
					if(ent)
					{
						DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
						DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
					}
				}
				else
					PrintLib.TPrintToChat(Player, this.Phrases.InCooldown);
			}
		}
		else if(this.Settings.Hint.Type & 1)
		{
			if(this.BlockPrint.rawin(playerid))
			{
				if(this.BlockPrint[playerid] == 1)
					return;
			}
			
			this.BlockPrint[playerid] <- 1;
			
			if(this.Settings.Hint.Method == 1)
			{
				local ent = SpawnEntityFromTable("env_instructor_hint", 
				{
					pos = Vector(0,0,0)
					targetname = UniqueString()
					hint_static = 1
					hint_forcecaption = 1
					hint_nooffscreen = 0
					hint_target = ""
					hint_timeout = this.Settings.Hint.Duration
					hint_range = 0
					hint_icon_onscreen = "icon_tip"
					hint_icon_offscreen = "icon_tip"
					hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.Allow)
					hint_color = this.Settings.Hint.Color
				});
				
				if(ent)
				{
					DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
					DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
				}
			}
			else
				PrintLib.TPrintToChat(Player, this.Phrases.Allow);
		}
	}.bindenv(::SurvivorSelfRevival)
	
	OnGameEvent_revive_success = function (params)
	{
		local subject = params.subject;
		if(subject in this.Duration)
		{
			delete this.Duration[subject];
			
			local Player = GetPlayerFromUserID(subject);
			if(Player)
			{
				NetProps.SetPropFloat(Player, "m_flProgressBarStartTime", 0.0);
				NetProps.SetPropFloat(Player, "m_flProgressBarDuration", 0.0);
			}
		}
		
		if(this.HangingStartTime.rawin(subject))
			delete this.HangingStartTime[subject];
		
		if(this.BlockPrint.rawin(subject))
			delete this.BlockPrint[subject];
	}.bindenv(::SurvivorSelfRevival)
	
	OnGameEvent_player_ledge_release = function (params)
	{
		this.OnGameEvent_revive_success({subject = params.userid});
	}
	
	OnGameEvent_player_death = function (params)
	{
		if(params.rawin("userid"))
		{
			local playerid = params.userid;
			::SurvivorSelfRevivalEvents.OnGameEvent_revive_success({subject = playerid});
			
			local Player = null;
			
			if(this.Settings.DisableDeathCheck)
			{
				Player = GetPlayerFromUserID(playerid);
				if(!Player)
					return;
				if(!Player.IsSurvivor())
					return;
				
				this.DeathCheck();
			}
			
			if(this.Settings.LockView)
			{
				if(!Player)
				{
					Player = GetPlayerFromUserID(playerid);
					if(!Player)
						return;
				}
				if(!Player.IsSurvivor())
					return;
					
				local viewcontrol = NetProps.GetPropEntity(Player, "m_hViewEntity");
				if(viewcontrol)
				{
					if(viewcontrol.GetName() == "SurvivorSelfRevival_LockView")
					{
						DoEntFire("!self", "Disable", "", 0.0, Player, viewcontrol);
						DoEntFire("!self", "Kill", "", 0.0, null, viewcontrol);
					}
					else
					{
						local ent = null;
						while(ent = Entities.FindByName(ent, "SurvivorSelfRevival_LockView"))
						{
							if(ent.ValidateScriptScope())
							{
								local scope = ent.GetScriptScope();
								if("_who" in scope)
								{
									if(!scope._who.IsValid())
										DoEntFire("!self", "Kill", "", 0.0, null, ent);
									else if(ent != NetProps.GetPropEntity(scope._who, "m_hViewEntity"))
										DoEntFire("!self", "Kill", "", 0.0, null, ent);
								}
							}
						}
					}
				}
			}
			
			if(this.Settings.ThirdPerson)
			{
				NetProps.SetPropFloat(Player, "m_TimeForceExternalView", 0.0);
			}
			
			if(this.Settings.BlockAttack)
			{
				this.BlockingAttack[playerid] <- true;
				delete this.BlockingAttack[playerid];
			}
		}
	}.bindenv(::SurvivorSelfRevival)
	
	OnGameEvent_pounce_end = function (params)
	{
		if(params.rawin("victim"))
		{
			local victimid = params.victim;
			local Victim = GetPlayerFromUserID(victimid);
			if(Victim)
			{
				if(Victim.GetHealth() <= 0)
					return;
				else if (Victim.IsHangingFromLedge())
				{
					::SurvivorSelfRevivalEvents.OnGameEvent_player_ledge_grab({userid = victimid});
				}
				else if(Victim.IsIncapacitated())
				{
					if(this.Settings.StayDown)
					{
						HelperLib.RequestFrame(function()
						{
							::SurvivorSelfRevivalEvents.OnGameEvent_player_incapacitated({userid = victimid});
						});
					}
					else if (!this.InCooldown.rawin(victimid))
					{
						::SurvivorSelfRevivalEvents.OnGameEvent_player_incapacitated({userid = victimid});
					}
				}
				else
				{
					::SurvivorSelfRevivalEvents.OnGameEvent_revive_success({subject = victimid});
				}
			}
		}
	}.bindenv(::SurvivorSelfRevival)
	
	OnGameEvent_jockey_ride_end = function (params)
	{
		this.OnGameEvent_pounce_end(params);
	}
	OnGameEvent_tongue_release = function (params)
	{
		this.OnGameEvent_pounce_end(params);
	}
	OnGameEvent_charger_pummel_end = function (params)
	{
		this.OnGameEvent_pounce_end(params);
	}
	OnGameEvent_charger_carry_end = function (params)
	{
		local Charger = GetPlayerFromUserID(params.userid);
		if(Charger)
		{
			if(Charger.GetHealth() <= 0)
				this.OnGameEvent_pounce_end(params);
		}
	}
	
	OnGameEvent_player_hurt = function (params)
	{
		local playerid = params.userid;
		if(this.Duration.rawin(playerid) && params.rawin("type"))
		{
			if(params.type & DMG_POISON)//incap health decay
				return;
			
			local Player = GetPlayerFromUserID(playerid);
			if(!Player)
				return;
			
			local Total = 0.0;
			
			local rev_duration = this.Settings.ReviveDuration;
			if(Player.IsDominatedBySpecialInfected())
			{
				Total = rev_duration.Total.Attack;
				this.Duration[playerid] += rev_duration.HurtLoss.Attack;
			}
			else if (Player.IsHangingFromLedge())
			{
				Total = rev_duration.Total.Ledge;
				this.Duration[playerid] += rev_duration.HurtLoss.Ledge;
			}
			else
			{
				Total = rev_duration.Total.Ground;
				this.Duration[playerid] += rev_duration.HurtLoss.Ground;
			}
			
			if(this.Duration[playerid] >= Total)
				this.Duration[playerid] = Total;
		}
	}.bindenv(::SurvivorSelfRevival)
}

__CollectEventCallbacks(::SurvivorSelfRevivalEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnPlayerRunCmd.Scanner.SurvivorSelfRevival <- function(Player, PlayerID, Button)
{
	if(this.Duration.rawin(PlayerID))
	{
		if(this.Settings.HoldButton)
		{
			if(!(this.Settings.HoldButton & Player.GetButtonMask()))
				return;
		}
		
		if(!(Button & this.Settings.Button))
			return;
		
		if(this.InCooldown.rawin(PlayerID))
				return;
		
		if(Player.GetHealth() + Player.GetHealthBuffer() < this.Settings.MinHealth)
		{
			if(this.Settings.Hint.Type & 16)
			{
				if(this.BlockPrint.rawin(PlayerID))
				{
					if(this.BlockPrint[PlayerID] == 5)
						return;
				}
				
				this.BlockPrint[PlayerID] <- 5;
			
				if(this.Settings.Hint.Method == 1)
				{
					local ent = SpawnEntityFromTable("env_instructor_hint", 
					{
						pos = Vector(0,0,0)
						targetname = UniqueString()
						hint_static = 1
						hint_forcecaption = 1
						hint_nooffscreen = 0
						hint_target = ""
						hint_timeout = this.Settings.Hint.Duration
						hint_range = 0
						hint_icon_onscreen = "icon_no"
						hint_icon_offscreen = "icon_no"
						hint_caption = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex()), this.Phrases.NotEnoughHealth)
						hint_color = this.Settings.Hint.Color
					});
					
					if(ent)
					{
						DoEntFire("!self", "ShowHint", "", 0.0, Player, ent);
						DoEntFire("!self", "Kill", "", this.Settings.Hint.Duration, null, ent);
					}
				}
				else
					PrintLib.TPrintToChat(Player, this.Phrases.NotEnoughHealth);
			}
			return;
		}
		
		if(this.Settings.CheckCrawl)
		{
			if(Player.GetButtonMask() & IN_FORWARD)
				return;
		}
		
		if(Player.IsDominatedBySpecialInfected())
			this.Duration[PlayerID] -= this.Settings.ReviveDuration.Tap.Attack;
		else if (Player.IsHangingFromLedge())
			this.Duration[PlayerID] -= this.Settings.ReviveDuration.Tap.Ledge;
		else
			this.Duration[PlayerID] -= this.Settings.ReviveDuration.Tap.Ground;
		
		if(this.Settings.BlockAttack && !this.BlockingAttack.rawin(PlayerID))
		{
			this.BlockingAttack[PlayerID] <- true;
			
			local Weapon = Player.GetActiveWeapon();
			
			local time = Time() + 9999.0;
			local restore = NetProps.GetPropFloat(Weapon, "m_flNextPrimaryAttack");
			
			NetProps.SetPropFloat(Weapon, "m_flNextPrimaryAttack", time);
			NetProps.SetPropFloat(Player, "m_flNextAttack", time);
			
			TimerLib.AddTimer(0.1, function(scope)
			{
				if(!Player.IsValid())
					return false;
				
				local wep = Player.GetActiveWeapon();
				
				if(!scope.BlockingAttack.rawin(PlayerID) || !scope.Duration.rawin(PlayerID))
				{
					if(wep == Weapon)
					{
						if(wep)
							NetProps.SetPropFloat(wep, "m_flNextPrimaryAttack", restore);
						NetProps.SetPropFloat(Player, "m_flNextAttack", restore);
					}
					
					return false;
				}
				
				if(wep != Weapon)
				{
					if(wep)
					{
						NetProps.SetPropFloat(wep, "m_flNextPrimaryAttack", time);
						NetProps.SetPropFloat(Player, "m_flNextAttack", time);
					}
					
					Weapon = wep;
				}
				
				return true;
			}, this, TIMER_REPEAT);
		}
		
		local name = "SurvivorSelfRevival" + PlayerID.tostring();
		if(this.ThinkData.rawin(name))
			return;
		
		this.ThinkData[name] <- {player = Player, playerid = PlayerID};
		this.ThinkCounts++;
	}
}.bindenv(::SurvivorSelfRevival)

::EventLib.OnThink.Scanner.SurvivorSelfRevival <- function ()
{
	if(this.ThinkCounts > 0)
	{
		local data = clone(this.ThinkData);
		foreach(name, tbl in data)
		{
			this.OnThink(tbl.player, tbl.playerid, name);
		}
	}
}.bindenv(::SurvivorSelfRevival)