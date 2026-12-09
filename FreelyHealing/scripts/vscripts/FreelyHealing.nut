/*
	Freely Healing by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");

::FreelyHealing <-
{
	Phrases = 
	{
		HealSelf = 
		{
			english = "{orange}Freely Healing{default}: You are healing yourself."
			tchinese = "{orange}Freely Healing{default}: 你正在自我治療"
			schinese = "{orange}Freely Healing{default}: 你正在自我治疗"
		}
		HealOwner = 
		{
			english = "{orange}Freely Healing{default}: You are healing {lightgreen}%s{default}."
			tchinese = "{orange}Freely Healing{default}: 你正在治療 {lightgreen}%s"
			schinese = "{orange}Freely Healing{default}: 你正在治療 {lightgreen}%s"
		}
		HealTarget = 
		{
			english = "{orange}Freely Healing{default}: {lightgreen}%s{default} is healing you."
			tchinese = "{orange}Freely Healing{default}: {lightgreen}%s{default} 正在治療你"
			schinese = "{orange}Freely Healing{default}: {lightgreen}%s{default} 正在治療你"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/FreelyHealing");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/FreelyHealing", Phrases);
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
		PlayAnim = 1
		ThirdPerson = 0
		SpeedMod = 0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("FreelyHealing/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"PlayAnim = 1"
				"ThirdPerson = 0"
				"SpeedMod = 0"
			]
			HelperLib.SaveTable("FreelyHealing/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in FreelyHealing.Settings)
				{
					FreelyHealing.Settings[name] = val;
				}
			}
		}
		
		FreelyHealing.Settings.ThirdPerson = !!FreelyHealing.Settings.ThirdPerson;
		
		FreelyHealing.Settings.SpeedMod = FreelyHealing.Settings.SpeedMod.tointeger();
		
		delete LoadSettings;
	}
	
	IsHealing = {}
	
	VocalizeTable =
	{
		Nick = 
		[
			"painrelieftfirstaid01", "painrelieftfirstaid02", "painrelieftfirstaid03", "painrelieftfirstaid04", "painrelieftfirstaid05", 
			"painrelieftfirstaid06", "painrelieftfirstaid07"
		]
		Coach = 
		[
			"painrelieftfirstaid01", "painrelieftfirstaid02", "painrelieftfirstaid03", "painrelieftfirstaid04", "painrelieftfirstaid05", 
			"painrelieftfirstaid06", "painrelieftfirstaid07", "painrelieftfirstaid08", "painrelieftfirstaid09"
		]
		Ellis = 
		[
			"painrelieftfirstaid01", "painrelieftfirstaid02", "painrelieftfirstaid03", "painrelieftfirstaid04", "painrelieftfirstaid05", 
			"painrelieftfirstaid06"
		]
		Rochelle =
		[
			"painrelieftfirstaid01", "painrelieftfirstaid02", "painrelieftfirstaid03", "painrelieftfirstaid04", "painrelieftfirstaid05"
		]
		Bill = 
		[
			"painreliefsigh01", "painreliefsigh02", "painreliefsigh03", "painreliefsigh04"
		]
		Francis = 
		[
			"painreliefsigh01", "painreliefsigh02", "painreliefsigh03", "painreliefsigh04", "painreliefsigh05"
		]
		Louis = 
		[
			"painreliefsigh01", "painreliefsigh02", "painreliefsigh03", "painreliefsigh04", "painreliefsigh05"
		]
		Zoey = 
		[
			"painreliefsigh01", "painreliefsigh02", "painreliefsigh08", "painreliefsigh10", "painreliefsigh11" //wtf
		]
	}
	
	CharNameToModelName =
	{
		Nick = "gambler"
		Rochelle = "producer"
		Coach = "coach"
		Ellis = "mechanic"
		Bill = "NamVet"
		Zoey = "TeenGirl"
		Francis = "Biker"
		Louis = "Manager"
	}
}

::FreelyHealingEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		FreelyHealing.LoadPhrases();
		FreelyHealing.LoadSettings();
		
		FreelyHealingEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_map_transition = function (params)
	{
		local Animation = FreelyHealing.Settings.PlayAnim;
		local ThirdPersonView = FreelyHealing.Settings.ThirdPerson;
		local Friction = FreelyHealing.Settings.SpeedMod;
		
		foreach(PlayerID, TargetID in FreelyHealing.IsHealing)
		{
			local Player = GetPlayerFromUserID(PlayerID);
			if(!Player)
				continue;
			local Target = GetPlayerFromUserID(TargetID);
			if(!Target)
				continue;
			
			FreelyHealing.IsHealing[PlayerID] <- true;
			delete FreelyHealing.IsHealing[PlayerID];
			
			HelperLib.StopUsing(Player);
			NetProps.SetPropInt(Player, "m_afButtonDisabled", NetProps.GetPropInt(Player, "m_afButtonDisabled") & (~IN_ATTACK));
			
			if(Animation)
				HelperLib.PlayAnimation(Player, "CLEAR");
			
			if(ThirdPersonView)
				NetProps.SetPropFloat(Player, "m_TimeForceExternalView", 0.0);
			
			if(Friction)
				Player.SetFriction(GetFriction(Player) / Friction);
			
			local ActiveWeapon = Player.GetActiveWeapon();
			if(!ActiveWeapon)
				return;
			
			Player.DropItem("weapon_first_aid_kit");
			ActiveWeapon.Kill();
			
			local Health = Target.GetHealth();
			local Restored = ((Player.GetMaxHealth() - Health) * Convars.GetFloat("first_aid_heal_percent")).tointeger();
					
			Target.SetHealthBuffer(0.0);
			Target.SetHealth(Health + Restored);
			NetProps.SetPropInt(Target, "m_isGoingToDie", 0);
			Target.SetReviveCount(0);
			
			if(Player != Target)
			{
				Player.PrecacheScriptSound("UI/LittleReward.wav");
				EmitSoundOn("UI/LittleReward.wav", Player);
			}
			Target.PrecacheScriptSound("UI/LittleReward.wav");
			EmitSoundOn("UI/LittleReward.wav", Target);
			
			local CharName = GetCharacterDisplayName(Target);
			if(CharName in FreelyHealing.VocalizeTable)
			{
				local Vocal = FreelyHealing.VocalizeTable[CharName][RandomInt(0, FreelyHealing.VocalizeTable[CharName].len()-1)];
				local Model = FreelyHealing.CharNameToModelName[CharName];
				Target.PlayScene(format("scenes/%s/%s.vcd", Model, Vocal), 0.0);
			}
			
			FireGameEvent("heal_success", {userid = PlayerID, subject = TargetID, health_restored = Restored});
		}
	}
	
	OnGameEvent_heal_begin = function (params)
    {
		local PlayerID = params.userid;
		local TargetID = params.subject;
		
		local Player = GetPlayerFromUserID(PlayerID);
		if(!Player)
			return;
		
		local Target = GetPlayerFromUserID(TargetID);
		if(!Target)
			return;
		
		local StartTime = NetProps.GetPropFloat(Player, "m_flProgressBarStartTime");
		local Duration = NetProps.GetPropFloat(Player, "m_flProgressBarDuration");
		local EndTime = StartTime + Duration;
		local Animation = FreelyHealing.Settings.PlayAnim;
		local ThirdPersonView = FreelyHealing.Settings.ThirdPerson;
		local Friction = FreelyHealing.Settings.SpeedMod;
		
		if (Player == Target)
		{
			if (Player.IsDominatedBySpecialInfected() || Player.IsStaggering() || !(HelperLib.GetFlags(Player) & FL_ONGROUND) || HelperLib.GetReviveTarget(Player))
				return;
			
			foreach(id1, id2 in FreelyHealing.IsHealing)
			{
				if(PlayerID == id1 || PlayerID == id2)
				{
					HelperLib.StopUsing(Player);
					return;
				}
			}
			
			local ActiveWeapon = Player.GetActiveWeapon();
			if(!ActiveWeapon)
				return;
			
			local Healing = function()
			{
				if(!(PlayerID in FreelyHealing.IsHealing))
				{
					if(Player.IsValid())
					{
						if(Animation)
							HelperLib.PlayAnimation(Player, "CLEAR");
						
						if(ThirdPersonView)
							NetProps.SetPropFloat(Player, "m_TimeForceExternalView", 0.0);
						
						if(Friction)
							Player.SetFriction(GetFriction(Player) / Friction);
					}
					
					return false;
				}
				if(!Player.IsValid())
				{
					FreelyHealing.IsHealing[PlayerID] <- true;
					delete FreelyHealing.IsHealing[PlayerID];
					
					if(Animation)
						HelperLib.PlayAnimation(Player, "CLEAR");
					
					return false;
				}
				if(!ActiveWeapon.IsValid())
				{
					FreelyHealing.IsHealing[PlayerID] <- true;
					delete FreelyHealing.IsHealing[PlayerID];
					
					HelperLib.StopUsing(Player);
					
					NetProps.SetPropInt(Player, "m_afButtonDisabled", NetProps.GetPropInt(Player, "m_afButtonDisabled") & (~IN_ATTACK));
					
					if(Animation)
						HelperLib.PlayAnimation(Player, "CLEAR");
					
					if(ThirdPersonView)
						NetProps.SetPropFloat(Player, "m_TimeForceExternalView", 0.0);
					
					if(Friction)
						Player.SetFriction(GetFriction(Player) / Friction);
					
					return false;
				}
				
				if(ActiveWeapon != Player.GetActiveWeapon() || Player.IsDominatedBySpecialInfected() || Player.IsImmobilized() || Player.IsStaggering() 
				|| HelperLib.GetMoveType(Player) != MOVETYPE_WALK || Player.GetButtonMask() & IN_ATTACK2 || !(HelperLib.GetFlags(Player) & FL_ONGROUND))
				{
					FreelyHealing.IsHealing[PlayerID] <- true;
					delete FreelyHealing.IsHealing[PlayerID];
					
					HelperLib.StopUsing(Player);
					NetProps.SetPropInt(Player, "m_afButtonDisabled", NetProps.GetPropInt(Player, "m_afButtonDisabled") & (~IN_ATTACK));
					
					if(Animation)
						HelperLib.PlayAnimation(Player, "CLEAR");
					
					if(ThirdPersonView)
						NetProps.SetPropFloat(Player, "m_TimeForceExternalView", 0.0);
					
					if(Friction)
						Player.SetFriction(GetFriction(Player) / Friction);
					
					return false;
				}
				
				if(Time() >= EndTime)
				{
					FreelyHealing.IsHealing[PlayerID] <- true;
					delete FreelyHealing.IsHealing[PlayerID];
					
					local EnableButton = function (player)
					{
						if(player.IsValid())
						{
							NetProps.SetPropInt(player, "m_afButtonDisabled", NetProps.GetPropInt(player, "m_afButtonDisabled") & (~IN_ATTACK));
							HelperLib.StopUsing(player);
						}
					}
						
					HelperLib.RequestFrame(EnableButton, Player);
					
					Player.DropItem("weapon_first_aid_kit");
					ActiveWeapon.Kill();
					
					local Health = Player.GetHealth();
					local Restored = ((Player.GetMaxHealth() - Health) * Convars.GetFloat("first_aid_heal_percent")).tointeger();
					
					Player.SetHealthBuffer(0.0);
					Player.SetHealth(Health + Restored);
					NetProps.SetPropInt(Player, "m_isGoingToDie", 0);
					Player.SetReviveCount(0);
					
					Player.PrecacheScriptSound("UI/LittleReward.wav");
					EmitSoundOn("UI/LittleReward.wav", Player);
					
					local CharName = GetCharacterDisplayName(Player);
					if(CharName in FreelyHealing.VocalizeTable)
					{
						local Vocal = FreelyHealing.VocalizeTable[CharName][RandomInt(0, FreelyHealing.VocalizeTable[CharName].len()-1)];
						local Model = FreelyHealing.CharNameToModelName[CharName];
						Player.PlayScene(format("scenes/%s/%s.vcd", Model, Vocal), 0.0);
					}
					
					FireGameEvent("heal_success", {userid = PlayerID, subject = TargetID, health_restored = Restored});
					
					if(Animation)
						HelperLib.PlayAnimation(Player, "CLEAR");
					
					if(ThirdPersonView)
						NetProps.SetPropFloat(Player, "m_TimeForceExternalView", 0.0);
					
					if(Friction)
						Player.SetFriction(GetFriction(Player) / Friction);
					
					return false;
				}
				
				return true;
			}
			
			TimerLib.CreateTimer(0.01, Healing, null, TIMER_REPEAT)
				
			if(Animation)
				HelperLib.PlayAnimation(Player, "ACT_TERROR_HEAL_SELF", false, false, true, true, true, false, false, false, true, -1, 0.0);
			
			if(ThirdPersonView)
				NetProps.SetPropFloat(Player, "m_TimeForceExternalView", EndTime);
			
			if(Friction)
				Player.SetFriction(GetFriction(Player) * Friction);
			
			FreelyHealing.IsHealing[PlayerID] <- PlayerID;
			
			HelperLib.StopUsing(Player);
			
			NetProps.SetPropInt(Player, "m_afButtonDisabled", NetProps.GetPropInt(Player, "m_afButtonDisabled") | IN_ATTACK);
			
			HelperLib.RequestFrame(function()
			{
				if(ActiveWeapon != self.GetActiveWeapon())
					return;
					
				NetProps.SetPropFloat(self, "m_flProgressBarDuration", Duration);
				
				if(!IsPlayerABot(self))
				{
					if(FreelyHealing.Phrases.HealSelf.len())
					{
						PrintLib.TPrintToChat(self, FreelyHealing.Phrases.HealSelf);
					}
				}
			}, null, Player);
		}
		else
		{
			if (Player.IsDominatedBySpecialInfected() || Player.IsStaggering() || !(HelperLib.GetFlags(Player) & FL_ONGROUND) || HelperLib.GetReviveTarget(Player))
				return;
			if (Target.IsDominatedBySpecialInfected() || Target.IsStaggering() || !(HelperLib.GetFlags(Target) & FL_ONGROUND) || HelperLib.GetReviveTarget(Target))
				return;
			
			foreach(id1, id2 in FreelyHealing.IsHealing)
			{
				if(PlayerID == id1 || PlayerID == id2 || TargetID == id1 || TargetID == id2)
				{
					HelperLib.StopUsing(Player);
					HelperLib.StopUsing(Target);
					return;
				}
			}
			
			local ActiveWeapon = Player.GetActiveWeapon();
			if(!ActiveWeapon)
				return;
			
			local Healing = function()
			{
				if(!(PlayerID in FreelyHealing.IsHealing))
				{
					if(Player.IsValid())
					{
						if(Animation)
							HelperLib.PlayAnimation(Player, "CLEAR");
						
						if(ThirdPersonView)
							NetProps.SetPropFloat(Player, "m_TimeForceExternalView", 0.0);
						
						if(Friction)
							Player.SetFriction(GetFriction(Player) / Friction);
					}
					return false;
				}
				if(!Player.IsValid())
				{
					FreelyHealing.IsHealing[PlayerID] <- true;
					delete FreelyHealing.IsHealing[PlayerID];
					return false;
				}
				if(!ActiveWeapon.IsValid() || !Target.IsValid())
				{
					FreelyHealing.IsHealing[PlayerID] <- true;
					delete FreelyHealing.IsHealing[PlayerID];
					
					HelperLib.StopUsing(Player);
					if(Target.IsValid())
						HelperLib.StopUsing(Target);
					NetProps.SetPropInt(Player, "m_afButtonDisabled", NetProps.GetPropInt(Player, "m_afButtonDisabled") & (~IN_ATTACK2));
					
					if(Animation)
						HelperLib.PlayAnimation(Player, "CLEAR");
					
					if(ThirdPersonView)
						NetProps.SetPropFloat(Player, "m_TimeForceExternalView", 0.0);
					
					if(Friction)
						Player.SetFriction(GetFriction(Player) / Friction);
					
					return false;
				}
				
				if(ActiveWeapon != Player.GetActiveWeapon() || Player.IsDominatedBySpecialInfected() || Player.IsImmobilized() || Player.IsStaggering() 
				|| HelperLib.GetMoveType(Player) != MOVETYPE_WALK || Player.GetButtonMask() & IN_ATTACK || !(HelperLib.GetFlags(Player) & FL_ONGROUND)
				|| Target.IsDominatedBySpecialInfected() || Target.IsImmobilized() || Target.IsStaggering() || HelperLib.GetMoveType(Target) != MOVETYPE_WALK || !(HelperLib.GetFlags(Target) & FL_ONGROUND)
				|| (Player.GetOrigin() - Target.GetOrigin()).LengthSqr() > 14400.0)
				{
					FreelyHealing.IsHealing[PlayerID] <- true;
					delete FreelyHealing.IsHealing[PlayerID];
					
					HelperLib.StopUsing(Player);
					HelperLib.StopUsing(Target);
					NetProps.SetPropInt(Player, "m_afButtonDisabled", NetProps.GetPropInt(Player, "m_afButtonDisabled") & (~IN_ATTACK2));
					
					if(Animation)
						HelperLib.PlayAnimation(Player, "CLEAR");
					
					if(ThirdPersonView)
						NetProps.SetPropFloat(Player, "m_TimeForceExternalView", 0.0);
					
					if(Friction)
						Player.SetFriction(GetFriction(Player) / Friction);
					
					return false;
				}
				
				if(Time() >= EndTime)
				{
					FreelyHealing.IsHealing[PlayerID] <- true;
					delete FreelyHealing.IsHealing[PlayerID];
					
					local EnableButton = function (args)
					{
						if(args.player.IsValid())
						{
							NetProps.SetPropInt(args.player, "m_afButtonDisabled", NetProps.GetPropInt(args.player, "m_afButtonDisabled") & (~IN_ATTACK2));
							HelperLib.StopUsing(args.player);
							HelperLib.StopUsing(args.target);
						}
					}
					
					HelperLib.RequestFrame(EnableButton, {player = Player, target = Target});
					
					Player.DropItem("weapon_first_aid_kit");
					ActiveWeapon.Kill();
					
					local Health = Target.GetHealth();
					local Restored = ((Target.GetMaxHealth() - Health) * Convars.GetFloat("first_aid_heal_percent")).tointeger();
					
					Target.SetHealthBuffer(0.0);
					Target.SetHealth(Health + Restored);
					NetProps.SetPropInt(Target, "m_isGoingToDie", 0);
					Target.SetReviveCount(0);
					
					Player.PrecacheScriptSound("UI/LittleReward.wav");
					EmitSoundOn("UI/LittleReward.wav", Player);
					Target.PrecacheScriptSound("UI/LittleReward.wav");
					EmitSoundOn("UI/LittleReward.wav", Target);
					
					local CharName = GetCharacterDisplayName(Target);
					if(CharName in FreelyHealing.VocalizeTable)
					{
						local Vocal = FreelyHealing.VocalizeTable[CharName][RandomInt(0, FreelyHealing.VocalizeTable[CharName].len()-1)];
						local Model = FreelyHealing.CharNameToModelName[CharName];
						Target.PlayScene(format("scenes/%s/%s.vcd", Model, Vocal), 0.0);
					}
					
					FireGameEvent("heal_success", {userid = PlayerID, subject = TargetID, health_restored = Restored});
					
					if(Animation)
						HelperLib.PlayAnimation(Player, "CLEAR");
					
					if(ThirdPersonView)
						NetProps.SetPropFloat(Player, "m_TimeForceExternalView", 0.0);
					
					if(Friction)
						Player.SetFriction(GetFriction(Player) / Friction);
					
					return false;
				}
				
				return true;
			}
			
			TimerLib.CreateTimer(0.01, Healing, null, TIMER_REPEAT);
			
			if(Animation)
				HelperLib.PlayAnimation(Player, "ACT_TERROR_HEAL_FRIEND", false, false, true, true, true, false, false, false, true, -1, 0.0);
			
			if(ThirdPersonView)
				NetProps.SetPropFloat(Player, "m_TimeForceExternalView", EndTime);
			
			if(Friction)
				Player.SetFriction(GetFriction(Player) * Friction);
			
			FreelyHealing.IsHealing[PlayerID] <- TargetID;
			
			HelperLib.StopUsing(Player);
			
			NetProps.SetPropInt(Player, "m_afButtonDisabled", NetProps.GetPropInt(Player, "m_afButtonDisabled") | IN_ATTACK2);
			
			HelperLib.RequestFrame(function()
			{
				if(!Target.IsValid())
					return;
				if(ActiveWeapon != self.GetActiveWeapon())
					return;
				
				NetProps.SetPropFloat(self, "m_flProgressBarDuration", Duration);
				NetProps.SetPropFloat(Target, "m_flProgressBarDuration", Duration);
				
				if(!IsPlayerABot(self))
				{
					if(FreelyHealing.Phrases.HealOwner.len())
					{
						PrintLib.TPrintToChat(self, FreelyHealing.Phrases.HealOwner, Target.GetPlayerName());
					}
				}
				
				if(!IsPlayerABot(Target))
				{
					if(FreelyHealing.Phrases.HealTarget.len())
					{
						PrintLib.TPrintToChat(Target, FreelyHealing.Phrases.HealTarget, self.GetPlayerName());
					}
				}
			}, null, Player);
		}
    }
}

__CollectEventCallbacks(::FreelyHealingEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);