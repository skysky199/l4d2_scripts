/*
	Allow Survivor Swim by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnThink");

::AllowSurvivorSwim <-
{
	Settings = 
	{
		AllowDive = 0
		
		SinkWhenCaught = 1
		SinkWhenIncapped = 1
		
		Air = 300
		AirLossRate = 1
		PrintAir = 1
		
		DrowningDamage = 5.0
		DamageCooldown = 1.0
		
		UpSpeed = 15.0
		DownSpeed = -30.0
		DuckDownSpeed = -30.0
		JumpSpeed = 400.0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("AllowSurvivorSwim/Settings", AllowSurvivorSwim.Settings.len());
		if (Table == null)
		{
			local Array = 
			[
				"AllowDive = 0"
				""
				"SinkWhenCaught = 1"
				"SinkWhenIncapped = 1"
				""
				"Air = 300"
				"AirLossRate = 1"
				"PrintAir = 1"
				""
				"DrowningDamage = 5.0"
				"DamageCooldown = 1.0"
				""
				"UpSpeed = 15.0"
				"DownSpeed = -30.0"
				"DuckDownSpeed = -30.0"
				"JumpSpeed = 400.0"
			]
			
			HelperLib.SaveTable("AllowSurvivorSwim/Settings", {}, Array);
		}
		else
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					AllowSurvivorSwim.Settings[name] = value;
				}
			}
		}
		
		AllowSurvivorSwim.Settings.AllowDive = AllowSurvivorSwim.Settings.AllowDive.tointeger();
		AllowSurvivorSwim.Settings.SinkWhenCaught = AllowSurvivorSwim.Settings.SinkWhenCaught.tointeger();
		AllowSurvivorSwim.Settings.SinkWhenIncapped = AllowSurvivorSwim.Settings.SinkWhenIncapped.tointeger();
		AllowSurvivorSwim.Settings.Air = AllowSurvivorSwim.Settings.Air.tointeger();
		AllowSurvivorSwim.Settings.AirLossRate = AllowSurvivorSwim.Settings.AirLossRate.tointeger();
		AllowSurvivorSwim.Settings.PrintAir = AllowSurvivorSwim.Settings.PrintAir.tointeger();
		AllowSurvivorSwim.Settings.DrowningDamage = AllowSurvivorSwim.Settings.DrowningDamage.tofloat();
		AllowSurvivorSwim.Settings.DamageCooldown = AllowSurvivorSwim.Settings.DamageCooldown.tofloat();
		AllowSurvivorSwim.Settings.UpSpeed = AllowSurvivorSwim.Settings.UpSpeed.tofloat();
		AllowSurvivorSwim.Settings.DownSpeed = AllowSurvivorSwim.Settings.DownSpeed.tofloat();
		AllowSurvivorSwim.Settings.DuckDownSpeed = AllowSurvivorSwim.Settings.DuckDownSpeed.tofloat();
		AllowSurvivorSwim.Settings.JumpSpeed = AllowSurvivorSwim.Settings.JumpSpeed.tofloat();
		
		if(AllowSurvivorSwim.Settings.Air < 1)
			AllowSurvivorSwim.Settings.Air = 1;
		if(AllowSurvivorSwim.Settings.DamageCooldown < 0.01)
			AllowSurvivorSwim.Settings.DamageCooldown = 0.01;
		
		delete LoadSettings;
	}
	
	UpdateSurvivors = function()
	{
		this.Survivors.clear();
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsSurvivor())
				this.Survivors.append(player.GetPlayerUserId());
		}
	}
	
	Survivors = []
	
	CalculateAir = function(args)
	{
		local PlayerID = args.playerid;
		if(!this.IsSwimming.rawin(PlayerID))
			return false;
		local Player = GetPlayerFromUserID(PlayerID);
		if(!Player)
			return false;
		if(Player.IsDead() || Player.IsDying())
			return false;
		
		local Max = args.max;
		local Current = args.current;
		
		local WaterLevel = NetProps.GetPropInt(Player, "m_nWaterLevel");
		if(WaterLevel >= 3)
			Current -= args.loss;
		else
			Current = Max;
		
		if(Current > Max)
			Current = Max;
		else if(Current < 0)
			Current = 0;
		
		if(Current <= 0)
		{
			if(!args.isincooldown)
			{
				local func = ::EventLib.OnTakeDamage.Survivor.AllowSurvivorSwim;
				delete ::EventLib.OnTakeDamage.Survivor.AllowSurvivorSwim;
				Player.TakeDamage(args.damage, DMG_DROWN, Entities.First());
				::EventLib.OnTakeDamage.Survivor.AllowSurvivorSwim <- func;
				
				args.isincooldown = true;
				TimerLib.AddTimer(args.cooldown, function(){args.isincooldown = false;});
			}
		}
		
		if(this.Settings.PrintAir)
		{
			local result = Current*100/Max;
			if(result < 100 || args.current != Current)
				ClientPrint(Player, HUD_PRINTCENTER, format("%d%%", result));
		}
		
		args.current = Current;
		
		return true;
	}
	
	IsSwimming = {}
}

::AllowSurvivorSwim.UpdateSurvivors = ::AllowSurvivorSwim.UpdateSurvivors.bindenv(::AllowSurvivorSwim);
::AllowSurvivorSwim.CalculateAir = ::AllowSurvivorSwim.CalculateAir.bindenv(::AllowSurvivorSwim);

::AllowSurvivorSwimEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		AllowSurvivorSwim.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", "::AllowSurvivorSwim.UpdateSurvivors()", 1.0, null, Entities.First());
		
		AllowSurvivorSwimEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(params.team == 2 || params.team == 4)
		{
			DoEntFire("!self", "RunScriptCode", "::AllowSurvivorSwim.UpdateSurvivors()", 0.01, null, Entities.First());
		}
	}
}

__CollectEventCallbacks(::AllowSurvivorSwimEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnThink.Scanner.AllowSurvivorSwim <- function()
{
	foreach(idx, playerid in this.Survivors)
	{
		local Player = GetPlayerFromUserID(playerid);
		if(!Player)
			continue;
		if(!Player.IsSurvivor() || Player.IsDead() || Player.IsDying())
		{
			if(this.IsSwimming.rawin(playerid))
			{
				delete this.IsSwimming[playerid];
				DoEntFire("!self", "EnableLedgeHang", "", 0.0, null, Player);
			}
			continue;
		}
		
		local IsBot = IsPlayerABot(Player);
		local WaterLevel = NetProps.GetPropInt(Player, "m_nWaterLevel");
		local IsSwimming = this.IsSwimming.rawin(playerid);
		
		if(!IsSwimming)
		{
			if((IsBot && WaterLevel >= 3) || (!IsBot && WaterLevel >= 2))
			{
				DoEntFire("!self", "DisableLedgeHang", "", 0.0, null, Player);
				this.IsSwimming[playerid] <- true;
				
				if(this.Settings.AirLossRate > 0 && this.Settings.DrowningDamage > 0.0)
				{
					TimerLib.AddTimer(0.01, this.CalculateAir, 
					{
						playerid = playerid,
						max = this.Settings.Air,
						current = this.Settings.Air
						loss = this.Settings.AirLossRate,
						damage = this.Settings.DrowningDamage
						cooldown = this.Settings.DamageCooldown
						isincooldown = false
					}, TIMER_REPEAT);
				}
			}
			else
			{
				continue;
			}
		}
		
		NetProps.SetPropInt(Player , "m_nDrownDmgRate", -100);
			
		switch(WaterLevel)
		{
			case 0: case -1://It shouldn’t result in -1, but just in case.
			{
				delete this.IsSwimming[playerid];
				DoEntFire("!self", "EnableLedgeHang", "", 0.0, null, Player);
				break;
			}
			case 1:
			{
				if(Player.IsDominatedBySpecialInfected())
				{
					local Velocity = Player.GetVelocity();
					if(this.Settings.SinkWhenCaught)
					{
						if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
						{
							break;
						}
						else
						{
							Velocity.z = this.Settings.DownSpeed;
						}
					}
					else
					{
						Velocity.z = this.Settings.UpSpeed;
					}
					
					Player.SetVelocity(Velocity);
				}
				else if(Player.IsIncapacitated())
				{
					local Velocity = Player.GetVelocity();
					if(this.Settings.SinkWhenIncapped)
					{
						if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
						{
							break;
						}
						else
						{
							Velocity.z = this.Settings.DownSpeed;
						}
					}
					else
					{
						Velocity.z = this.Settings.UpSpeed;
					}
					
					Player.SetVelocity(Velocity);
				}
				
				break;
			}
			case 2:
			{
				if(Player.IsDominatedBySpecialInfected())
				{
					local Velocity = Player.GetVelocity();
					if(this.Settings.SinkWhenCaught)
					{
						if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
						{
							break;
						}
						else
						{
							Velocity.z = this.Settings.DownSpeed;
						}
					}
					else
					{
						Velocity.z = this.Settings.UpSpeed;
					}
					
					Player.SetVelocity(Velocity);
				}
				else if(Player.IsIncapacitated())
				{
					local Velocity = Player.GetVelocity();
					if(this.Settings.SinkWhenIncapped)
					{
						if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
						{
							break;
						}
						else
						{
							Velocity.z = this.Settings.DownSpeed;
						}
					}
					else
					{
						Velocity.z = this.Settings.UpSpeed;
					}
					
					Player.SetVelocity(Velocity);
				}
				else
				{
					local Velocity = Player.GetVelocity();
					local buttons = Player.GetButtonMask();
					
					if(IsBot || (buttons & IN_JUMP))
					{
						Velocity.z = this.Settings.JumpSpeed;
					}
					else if(buttons & IN_DUCK)
					{
						if(this.Settings.AllowDive)
						{
							if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
							{
								break;
							}
							else
							{
								Velocity.z = this.Settings.DuckDownSpeed;
							}
						}
						else
						{
							Velocity.z = this.Settings.UpSpeed;
						}
					}
					else
					{
						if(this.Settings.AllowDive)
						{
							if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
							{
								break;
							}
							else
							{
								Velocity.z = this.Settings.DownSpeed;
							}
						}
						else
						{
							Velocity.z = this.Settings.UpSpeed;
						}
					}
					
					Player.SetVelocity(Velocity);
				}
				break;
			}
			default:
			{
				if(Player.IsDominatedBySpecialInfected())
				{
					local Velocity = Player.GetVelocity();
					if(this.Settings.SinkWhenCaught)
					{
						if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
						{
							break;
						}
						else
						{
							Velocity.z = this.Settings.DownSpeed;
						}
					}
					else
					{
						Velocity.z = this.Settings.UpSpeed;
					}
					
					Player.SetVelocity(Velocity);
				}
				else if(Player.IsIncapacitated())
				{
					local Velocity = Player.GetVelocity();
					if(this.Settings.SinkWhenIncapped)
					{
						if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
						{
							break;
						}
						else
						{
							Velocity.z = this.Settings.DownSpeed;
						}
					}
					else
					{
						Velocity.z = this.Settings.UpSpeed;
					}
					
					Player.SetVelocity(Velocity);
				}
				else
				{
					local Velocity = Player.GetVelocity();
					local buttons = Player.GetButtonMask();
					
					if(IsBot || buttons & IN_JUMP)
					{
						Velocity.z = this.Settings.UpSpeed;
					}
					else if(buttons & IN_DUCK)
					{
						if(this.Settings.AllowDive)
						{
							if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
							{
								break;
							}
							else
							{
								Velocity.z = this.Settings.DuckDownSpeed;
							}
						}
						else
						{
							Velocity.z = this.Settings.UpSpeed;
						}
					}
					else
					{
						if(this.Settings.AllowDive)
						{
							if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
							{
								break;
							}
							else
							{
								Velocity.z = this.Settings.DownSpeed;
							}
						}
						else
						{
							Velocity.z = this.Settings.UpSpeed;
						}
					}
					
					Player.SetVelocity(Velocity);
				}
				break;
			}
		}
	}
}.bindenv(::AllowSurvivorSwim)

function EventLib::OnTakeDamage::Survivor::AllowSurvivorSwim (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_DROWN)
	{
		if(!Victim.IsDominatedBySpecialInfected())
			damagetable.DamageDone = 0.0;
	}
	else if(DamageType & DMG_FALL && Damage == 5000.0)
	{
		if(!Victim.IsDominatedBySpecialInfected())
			damagetable.DamageDone = 0.0;
	}
}