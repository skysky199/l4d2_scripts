/*
	Freely Reviving by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");

::FreelyReviving <-
{
	Phrases = 
	{
		ReviveOwner = 
		{
			english = "{orange}Freely Reviving{default}: You are reviving {lightgreen}%s{default}."
			tchinese = "{orange}Freely Reviving{default}: 你正在拉起 {lightgreen}%s"
			schinese = "{orange}Freely Reviving{default}: 你正在拉起 {lightgreen}%s"
		}
		ReviveTarget = 
		{
			english = "{orange}Freely Reviving{default}: {lightgreen}%s{default} is reviving you."
			tchinese = "{orange}Freely Reviving{default}: {lightgreen}%s{default} 正在拉起你"
			schinese = "{orange}Freely Reviving{default}: {lightgreen}%s{default} 正在拉起你"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/FreelyReviving");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/FreelyReviving", Phrases);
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
	
	IsReviving = {}
}

::FreelyRevivingEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		FreelyReviving.LoadPhrases();
		
		FreelyRevivingEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_map_transition = function (params)
	{
		foreach(PlayerID, TargetID in FreelyReviving.IsReviving)
		{
			local Player = GetPlayerFromUserID(PlayerID);
			if(!Player)
				continue;
			local Target = GetPlayerFromUserID(TargetID);
			if(!Target)
				continue;
			
			FreelyReviving.IsReviving[PlayerID] <- 0;
			delete FreelyReviving.IsReviving[PlayerID];
			
			NetProps.SetPropEntity(Player, "m_reviveOwner", Player);
			NetProps.SetPropEntity(Target, "m_reviveOwner", Player);
			NetProps.SetPropEntity(Player, "m_reviveTarget", Target);
			NetProps.SetPropEntity(Target, "m_reviveTarget", Target);
			Target.ReviveFromIncap();
			NetProps.SetPropEntity(Player, "m_reviveOwner", null);
			NetProps.SetPropEntity(Target, "m_reviveOwner", null);
			NetProps.SetPropEntity(Player, "m_reviveTarget", null);
			NetProps.SetPropEntity(Target, "m_reviveTarget", null);
			
			HelperLib.StopReviving(Player);
			NetProps.SetPropInt(Player, "m_afButtonDisabled", NetProps.GetPropInt(Player, "m_afButtonDisabled") & (~IN_USE));
		}
	}
	
	OnGameEvent_revive_begin = function (params)
    {
		local Delay = function()
		{
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			
			local Target = GetPlayerFromUserID(params.subject);
			if(!Target)
				return;
			
			local PlayerID = params.userid;
			local TargetID = params.subject;
			
			local IsBot = IsPlayerABot(Player);
			
			if (HelperLib.GetCurrentUseActionTarget(Player))
				return;
			if (!IsBot && !(Player.GetButtonMask() & IN_USE))
				return;
			
			foreach(id1, id2 in FreelyReviving.IsReviving)
			{
				if(PlayerID == id1 || PlayerID == id2 || TargetID == id1 || TargetID == id2)
				{
					HelperLib.StopReviving(Player);
					HelperLib.StopReviving(Target);
					
					HelperLib.PlayAnimation(Player, "CLEAR");
					
					if(IsBot)
					{
						CommandABot({bot = Player, cmd = BOT_CMD_RESET});
						Player.SetSequence(0);
						DoEntFire("!self", "CancelCurrentScene", "", 0.0, null, Player);
					}
					return;
				}
			}
			
			local StartTime = NetProps.GetPropFloat(Player, "m_flProgressBarStartTime");
			local Duration = NetProps.GetPropFloat(Player, "m_flProgressBarDuration");
			local EndTime = StartTime + Duration;
			local Distance = Convars.GetFloat("sb_revive_friend_distance");
			Distance *= Distance;
			
			local Reviving = function()
			{
				if(!(PlayerID in FreelyReviving.IsReviving))
				{
					if(Player.IsValid())
						HelperLib.PlayAnimation(Player, "CLEAR");
					
					if(Target.IsValid())
						HelperLib.PlayAnimation(Target, "CLEAR");
					
					return false;
				}
				if(!Player.IsValid())
				{
					FreelyReviving.IsReviving[PlayerID] <- 0;
					delete FreelyReviving.IsReviving[PlayerID];
					
					HelperLib.PlayAnimation(Player, "CLEAR");
					
					if(Target.IsValid())
						HelperLib.PlayAnimation(Target, "CLEAR");
					
					return false;
				}
				if(!Target.IsValid())
				{
					HelperLib.StopReviving(Player);
					
					FreelyReviving.IsReviving[PlayerID] <- 0;
					delete FreelyReviving.IsReviving[PlayerID];
					
					HelperLib.PlayAnimation(Player, "CLEAR");
					
					return false;
				}
				
				if(IsBot)
				{
					if(Player.IsDominatedBySpecialInfected() || HelperLib.GetCurrentUseActionTarget(Player) || Player.IsStaggering()
					|| HelperLib.GetMoveType(Player) != MOVETYPE_WALK || Player.GetButtonMask() & (IN_ATTACK|IN_ATTACK2)
					|| !Target.IsSurvivor() || Target.IsDominatedBySpecialInfected() || Target.IsDead() || Target.IsDying()
					|| (Player.GetOrigin() - Target.GetOrigin()).LengthSqr() > Distance)
					{
						FreelyReviving.IsReviving[PlayerID] <- 0;
						delete FreelyReviving.IsReviving[PlayerID];
						
						HelperLib.StopReviving(Player);
						NetProps.SetPropInt(Player, "m_afButtonDisabled", NetProps.GetPropInt(Player, "m_afButtonDisabled") & (~IN_USE));
						
						HelperLib.PlayAnimation(Player, "CLEAR");
						if(Target.IsHangingFromLedge())
							HelperLib.PlayAnimation(Target, "CLEAR");
						else
							HelperLib.PlayAnimation(Target, "ACT_DIESIMPLE", true, false, true, true, true, false, false, false, false, -1, 0.0);
						
						return false;
					}
				}
				else if (!Player.IsSurvivor() || Player.IsDominatedBySpecialInfected() || Player.IsImmobilized() || Player.IsStaggering()
				|| HelperLib.GetMoveType(Player) != MOVETYPE_WALK || Player.GetButtonMask() & (IN_ATTACK|IN_ATTACK2)
				|| !Target.IsSurvivor() || Target.IsDominatedBySpecialInfected() || Target.IsDead() || Target.IsDying()
				|| (Player.GetOrigin() - Target.GetOrigin()).LengthSqr() > Distance)
				{
					FreelyReviving.IsReviving[PlayerID] <- 0;
					delete FreelyReviving.IsReviving[PlayerID];
					
					HelperLib.StopReviving(Player);
					NetProps.SetPropInt(Player, "m_afButtonDisabled", NetProps.GetPropInt(Player, "m_afButtonDisabled") & (~IN_USE));
					
					HelperLib.PlayAnimation(Player, "CLEAR");
					if(Target.IsHangingFromLedge())
						HelperLib.PlayAnimation(Target, "CLEAR");
					else
						HelperLib.PlayAnimation(Target, "ACT_DIESIMPLE", true, false, true, true, true, false, false, false, false, -1, 0.0);
					
					return false;
				}
				
				if(Time() >= EndTime)
				{
					local EnableButton = function ()
					{
						FreelyReviving.IsReviving[PlayerID] <- 0;
						delete FreelyReviving.IsReviving[PlayerID];
						
						if(Player.IsValid() && Target.IsValid())
						{
							NetProps.SetPropInt(Player, "m_afButtonDisabled", NetProps.GetPropInt(Player, "m_afButtonDisabled") & (~IN_USE));
						}
					}
						
					HelperLib.RequestFrame(EnableButton);
					
					NetProps.SetPropEntity(Player, "m_reviveOwner", Player);
					NetProps.SetPropEntity(Target, "m_reviveOwner", Player);
					NetProps.SetPropEntity(Player, "m_reviveTarget", Target);
					NetProps.SetPropEntity(Target, "m_reviveTarget", Target);
					Target.ReviveFromIncap();
					NetProps.SetPropEntity(Player, "m_reviveOwner", null);
					NetProps.SetPropEntity(Target, "m_reviveOwner", null);
					NetProps.SetPropEntity(Player, "m_reviveTarget", null);
					NetProps.SetPropEntity(Target, "m_reviveTarget", null);
					
					HelperLib.PlayAnimation(Player, "CLEAR");
					HelperLib.PlayAnimation(Target, "CLEAR");
					
					return false;
				}
				
				return true;
			}
			
			if(TimerLib.CreateTimer(0.01, Reviving, null, TIMER_REPEAT))
			{
				if(Target.IsHangingFromLedge())
				{
					HelperLib.PlayAnimation(Player, "ACT_TERROR_HEAL_INCAPACITATED", false, false, true, true, true, false, false, false, true, -1, 0.0);
					HelperLib.PlayAnimation(Target, "ACT_TERROR_LEDGE_CLIMB", false, false, true, true, true, false, false, false, true, -1, 0.0);
				}
				else
				{
					HelperLib.PlayAnimation(Player, "ACT_TERROR_HEAL_INCAPACITATED", false, false, true, true, true, false, false, false, true, -1, 0.0);
					HelperLib.PlayAnimation(Target, "ACT_TERROR_INCAP_TO_STAND", Target.GetSequenceActivityName(HelperLib.GetSequencePlaying(Target)) == "ACT_DIESIMPLE", false, true, true, true, false, false, false, false, -1, 0.0);
				}
				FreelyReviving.IsReviving[PlayerID] <- TargetID;
				
				HelperLib.StopReviving(Player);
				
				NetProps.SetPropInt(Player, "m_afButtonDisabled", NetProps.GetPropInt(Player, "m_afButtonDisabled") | IN_USE);
				NetProps.SetPropFloat(Player, "m_flProgressBarDuration", Duration);
				NetProps.SetPropFloat(Target, "m_flProgressBarDuration", Duration);
				
				if(!IsPlayerABot(Player))
				{
					if(FreelyReviving.Phrases.ReviveOwner.len())
					{
						PrintLib.TPrintToChat(Player, FreelyReviving.Phrases.ReviveOwner, Target.GetPlayerName());
					}
				}
				
				if(!IsPlayerABot(Target))
				{
					if(FreelyReviving.Phrases.ReviveTarget.len())
					{
						PrintLib.TPrintToChat(Target, FreelyReviving.Phrases.ReviveTarget, Player.GetPlayerName());
					}
				}
			}
		}
		
		HelperLib.RequestFrame(Delay);
    }
	
	OnGameEvent_player_hurt = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		if(Player.IsHangingFromLedge())
			return;
		if(!("type" in params))
			return;
		
		foreach(id1, id2 in FreelyReviving.IsReviving)
		{
			if(params.userid == id2)
			{
				if(params.type == DMG_POISON)
				{
					Player.SetHealth(params.health + params.dmg_health);
					return;
				}
				else if (params.type == DMG_CLUB)
				{
					HelperLib.StopReviving(Player);
					HelperLib.PlayAnimation(Player, "ACT_DIESIMPLE", true, false, true, true, true, false, false, false, false, -1, 0.0);
					
					local Owner = GetPlayerFromUserID(id1);
					if(Owner)
					{
						HelperLib.StopReviving(Owner);
						NetProps.SetPropInt(Owner, "m_afButtonDisabled", NetProps.GetPropInt(Owner, "m_afButtonDisabled") & (~IN_USE));
						
						if(IsPlayerABot(Owner))
							CommandABot({bot = Owner, cmd = BOT_CMD_RESET});
						
						HelperLib.PlayAnimation(Owner, "CLEAR");
					}
					
					delete FreelyReviving.IsReviving[id1];
				}
				return;
			}
		}
	}
}

__CollectEventCallbacks(::FreelyRevivingEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);