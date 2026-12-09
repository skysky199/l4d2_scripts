/*
	Screen Fade On Friendly Fire by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage_Post_Player");

::ScreenFadeOnFF <-
{
	Settings = 
	{
		Colors = 
		[
			[0 0 0 255],
			[255 255 255 255],
		]
		Effect = 0
		Duration =
		{
			FadeIn = 1.0
			FadeHold = 1.0
			FadeOut = 1.0
		}
		Cooldown = 10.0
		HumanOnly = false
		ExcludeMelee = false
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("ScreenFadeOnFF/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Colors ="
				"["
				"	[0 0 0 255],"
				"	[255 255 255 255],"
				"]"
				"Effect = 0"
				"Duration ="
				"{"
				"	FadeIn = 1.0"
				"	FadeHold = 1.0"
				"	FadeOut = 1.0"
				"}"
				"Cooldown = 10.0"
				"HumanOnly = false"
				"ExcludeMelee = false"
			]
			
			HelperLib.SaveTable("ScreenFadeOnFF/Settings", {}, Array);
		}
		else
		{
			foreach(setting, val in Table)
			{
				if (setting in ScreenFadeOnFF.Settings)
				{
					if(typeof(val) == "table")
					{
						foreach(s, v in val)
						{
							if(s in ScreenFadeOnFF.Settings[setting])
								ScreenFadeOnFF.Settings[setting][s] = v;
						}
					}
					else
					{
						ScreenFadeOnFF.Settings[setting] = val;
					}
				}
			}
		}
		
		Table = clone(ScreenFadeOnFF.Settings.Colors);
		ScreenFadeOnFF.Settings.Colors.clear();
		foreach(idx, arr in Table)
		{
			if(typeof(arr) == "array")
			{
				switch(arr.len())
				{
					case 0:
					{
						ScreenFadeOnFF.Settings.Colors.append([0, 0, 0, 255]);
						break;
					}
					case 1:
					{
						ScreenFadeOnFF.Settings.Colors.append([arr[0] & 255, 0, 0, 255]);
						break;
					}
					case 2:
					{
						ScreenFadeOnFF.Settings.Colors.append([arr[0] & 255, arr[1] & 255, 0, 255]);
						break;
					}
					case 3:
					{
						ScreenFadeOnFF.Settings.Colors.append([arr[0] & 255, arr[1] & 255, arr[2] & 255, 255]);
						break;
					}
					default:
					{
						ScreenFadeOnFF.Settings.Colors.append([arr[0] & 255, arr[1] & 255, arr[2] & 255, arr[3] & 255]);
						break;
					}
				}
			}
			else
			{
				arr = arr.tointeger();
				local c = HelperLib.GetColorRGBA(arr);
				ScreenFadeOnFF.Settings.Colors.append([c.r, c.g, c.b, c.a]);
			}
		}
		
		if(ScreenFadeOnFF.Settings.Colors.len() <= 0)
			ScreenFadeOnFF.Settings.Colors.append([0,0,0,0]);
		
		ScreenFadeOnFF.Settings.Effect = ScreenFadeOnFF.Settings.Effect.tointeger();
		
		ScreenFadeOnFF.Settings.Duration.FadeIn = ScreenFadeOnFF.Settings.Duration.FadeIn.tofloat();
		if(ScreenFadeOnFF.Settings.Duration.FadeIn < 0.0)
			ScreenFadeOnFF.Settings.Duration.FadeIn = 0.0;
			
		ScreenFadeOnFF.Settings.Duration.FadeHold = ScreenFadeOnFF.Settings.Duration.FadeHold.tofloat();
		if(ScreenFadeOnFF.Settings.Duration.FadeHold < 0.0)
			ScreenFadeOnFF.Settings.Duration.FadeHold = 0.0;
			
		ScreenFadeOnFF.Settings.Duration.FadeOut = ScreenFadeOnFF.Settings.Duration.FadeOut.tofloat();
		if(ScreenFadeOnFF.Settings.Duration.FadeOut < 0.0)
			ScreenFadeOnFF.Settings.Duration.FadeOut = 0.0;
			
		ScreenFadeOnFF.Settings.Cooldown = ScreenFadeOnFF.Settings.Cooldown.tofloat();
		if(ScreenFadeOnFF.Settings.Cooldown < 0.0)
			ScreenFadeOnFF.Settings.Cooldown = 0.0;
		
		ScreenFadeOnFF.Settings.HumanOnly = !!ScreenFadeOnFF.Settings.HumanOnly;
		
		ScreenFadeOnFF.Settings.ExcludeMelee = !!ScreenFadeOnFF.Settings.ExcludeMelee;
		
		switch(ScreenFadeOnFF.Settings.Effect)
		{
			case 1:
			{
				ScreenFadeOnFF.Settings.Cooldown += ScreenFadeOnFF.Settings.Duration.FadeIn + ScreenFadeOnFF.Settings.Duration.FadeHold;
				break;
			}
			case 2:
			{
				ScreenFadeOnFF.Settings.Cooldown += ScreenFadeOnFF.Settings.Duration.FadeOut + ScreenFadeOnFF.Settings.Duration.FadeHold;
				break;
			}
			case 3:
			{
				ScreenFadeOnFF.Settings.Cooldown += ScreenFadeOnFF.Settings.Duration.FadeIn + ScreenFadeOnFF.Settings.Duration.FadeHold + ScreenFadeOnFF.Settings.Duration.FadeOut;
				break;
			}
			default:
			{
				ScreenFadeOnFF.Settings.Cooldown += ScreenFadeOnFF.Settings.Duration.FadeHold;
				break;
			}
		}
		
		
		delete LoadSettings;
	}
	
	FadeStart = {}
}

::ScreenFadeOnFFEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ScreenFadeOnFF.LoadSettings();
		
		ScreenFadeOnFFEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_bot_player_replace = function (params)
	{
		local PlayerID = params.player;
		if(PlayerID in ScreenFadeOnFF.FadeStart)
		{
			local Player = GetPlayerFromUserID(PlayerID);
			if(!Player)
				return;
			local TimePassed = Time() - ScreenFadeOnFF.FadeStart[PlayerID].time;
			local color = ScreenFadeOnFF.FadeStart[PlayerID].color;
			
			switch(ScreenFadeOnFF.Settings.Effect)
			{
				case 1:
				{
					local New = ScreenFadeOnFF.Settings.Duration.FadeIn + ScreenFadeOnFF.Settings.Duration.FadeHold - TimePassed;
					if(New > 0.0)
						ScreenFade(Player, color[0], color[1], color[2], color[3], New, 0.0, 0);
					break;
				}
				case 2:
				{
					local New = ScreenFadeOnFF.Settings.Duration.FadeHold + ScreenFadeOnFF.Settings.Duration.FadeOut - TimePassed;
					if(New > 0.0)
						ScreenFade(Player, color[0], color[1], color[2], color[3], New, 0.0, 0);
					break;
				}
				case 3:
				{
					local New = ScreenFadeOnFF.Settings.Duration.FadeIn + ScreenFadeOnFF.Settings.Duration.FadeHold + ScreenFadeOnFF.Settings.Duration.FadeOut - TimePassed;
					if(New > 0.0)
						ScreenFade(Player, color[0], color[1], color[2], color[3], New, 0.0, 0);
					break;
				}
				default:
				{
					local New = ScreenFadeOnFF.Settings.Duration.FadeHold - TimePassed;
					if(New > 0.0)
						ScreenFade(Player, color[0], color[1], color[2], color[3], New, 0.0, 0);
					break;
				}
			}
		}
	}
}

__CollectEventCallbacks(::ScreenFadeOnFFEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnTakeDamage_Post::Survivor::ScreenFadeOnFF (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(Damage < 1 || Victim == AttackerPlayer)
		return;
	if(ScreenFadeOnFF.Settings.ExcludeMelee && (DamageType & (DMG_MELEE|DMG_DISSOLVE)))
		return;
	if(ScreenFadeOnFF.Settings.HumanOnly && IsPlayerABot(Victim))
		return;
	if(!AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor() || IsPlayerABot(AttackerPlayer))
		return;
	if(AttackerID in ScreenFadeOnFF.FadeStart)
		return;
		
	local color = ScreenFadeOnFF.Settings.Colors[RandomInt(0, ScreenFadeOnFF.Settings.Colors.len()-1)];
	switch(ScreenFadeOnFF.Settings.Effect)
	{
		case 1:
		{
			ScreenFade(AttackerPlayer, color[0], color[1], color[2], color[3], ScreenFadeOnFF.Settings.Duration.FadeIn, ScreenFadeOnFF.Settings.Duration.FadeHold, 2);
			
			ScreenFadeOnFF.FadeStart[AttackerID] <- {time = Time(), color = color};
			DoEntFire("!self", "RunScriptCode", format("if(%d in ScreenFadeOnFF.FadeStart){delete ScreenFadeOnFF.FadeStart[%d]}", AttackerID, AttackerID), ScreenFadeOnFF.Settings.Cooldown, null, Entities.First());
			break;
		}
		case 2:
		{
			ScreenFade(AttackerPlayer, color[0], color[1], color[2], color[3], ScreenFadeOnFF.Settings.Duration.FadeOut, ScreenFadeOnFF.Settings.Duration.FadeHold, 1);
			
			ScreenFadeOnFF.FadeStart[AttackerID] <- {time = Time(), color = color};
			DoEntFire("!self", "RunScriptCode", format("if(%d in ScreenFadeOnFF.FadeStart){delete ScreenFadeOnFF.FadeStart[%d]}", AttackerID, AttackerID), ScreenFadeOnFF.Settings.Cooldown, null, Entities.First());
			break;
		}
		case 3:
		{
			ScreenFade(AttackerPlayer, color[0], color[1], color[2], color[3], ScreenFadeOnFF.Settings.Duration.FadeIn, 0.1, 2);
			DoEntFire("!self", "RunScriptCode", format("ScreenFade(self, %d, %d, %d, %d, ScreenFadeOnFF.Settings.Duration.FadeOut, ScreenFadeOnFF.Settings.Duration.FadeHold, 1);", color[0], color[1], color[2], color[3]), ScreenFadeOnFF.Settings.Duration.FadeIn, null, AttackerPlayer);
			
			ScreenFadeOnFF.FadeStart[AttackerID] <- {time = Time(), color = color};
			DoEntFire("!self", "RunScriptCode", format("if(%d in ScreenFadeOnFF.FadeStart){delete ScreenFadeOnFF.FadeStart[%d]}", AttackerID, AttackerID), ScreenFadeOnFF.Settings.Cooldown, null, Entities.First());
			break;
		}
		default:
		{
			ScreenFade(AttackerPlayer, color[0], color[1], color[2], color[3], ScreenFadeOnFF.Settings.Duration.FadeHold, 0.0, 0);
			
			ScreenFadeOnFF.FadeStart[AttackerID] <- {time = Time(), color = color};
			DoEntFire("!self", "RunScriptCode", format("if(%d in ScreenFadeOnFF.FadeStart){delete ScreenFadeOnFF.FadeStart[%d]}", AttackerID, AttackerID), ScreenFadeOnFF.Settings.Cooldown, null, Entities.First());
			break;
		}
	}
}