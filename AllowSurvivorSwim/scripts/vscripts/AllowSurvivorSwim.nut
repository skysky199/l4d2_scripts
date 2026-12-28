/*
	Allow Survivor Swim by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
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
	
	Survivors = []
	
	UpdateSurvivors = function()
	{
		this.Survivors.clear();
		local player = null;
		for(local i = 1; i <= MaxClients; i++)
		{
			player = PlayerInstanceFromIndex(i);
			if(player && player.IsSurvivor())
			{
				this.Survivors.append(player.GetPlayerUserId());
			}
		}
	}
	
	IsSwimming = {}
	AirRemain = {}
	InCooldown = {}
}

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
	
	OnGameEvent_player_bot_replace = function (params)
	{
		local player = params.player;
		local bot = params.bot;
		
		if(player in this.IsSwimming)
		{
			this.IsSwimming[bot] <- this.IsSwimming[player];
			delete this.IsSwimming[player];
			
			local Player = GetPlayerFromUserID(bot);
			if(Player && Player.IsSurvivor())
				DoEntFire("!self", "DisableLedgeHang", "", 0.0, null, Player);
		}
		if(player in this.AirRemain)
		{
			this.AirRemain[bot] <- this.AirRemain[player];
			delete this.AirRemain[player];
		}
		if(player in this.InCooldown)
		{
			this.InCooldown[bot] <- this.InCooldown[player];
			delete this.InCooldown[player];
		}
	}.bindenv(::AllowSurvivorSwim)
	
	OnGameEvent_bot_player_replace = function (params)
	{
		local player = params.player;
		local bot = params.bot;
		
		if(bot in this.IsSwimming)
		{
			this.IsSwimming[player] <- this.IsSwimming[bot];
			delete this.IsSwimming[bot];
			
			local Player = GetPlayerFromUserID(player);
			if(Player && Player.IsSurvivor())
				DoEntFire("!self", "DisableLedgeHang", "", 0.0, null, Player);
		}
		if(bot in this.AirRemain)
		{
			this.AirRemain[player] <- this.AirRemain[bot];
			delete this.AirRemain[bot];
		}
		if(bot in this.InCooldown)
		{
			this.InCooldown[player] <- this.InCooldown[bot];
			delete this.InCooldown[bot];
		}
	}.bindenv(::AllowSurvivorSwim)
}

__CollectEventCallbacks(::AllowSurvivorSwimEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnThink.Scanner.AllowSurvivorSwim <- function()
{
	local Player, IsBot, WaterLevel
	local CurrentAir, AirPercent, func;
	local Velocity, Buttons;
	local t = Time();
	
	foreach(idx, playerid in this.Survivors)
	{
		Player = GetPlayerFromUserID(playerid);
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
		
		IsBot = IsPlayerABot(Player);
		WaterLevel = NetProps.GetPropInt(Player, "m_nWaterLevel");
		
		if(!this.IsSwimming.rawin(playerid))
		{
			if((IsBot && WaterLevel >= 3) || (!IsBot && WaterLevel >= 2))
			{
				DoEntFire("!self", "DisableLedgeHang", "", 0.0, null, Player);
				this.IsSwimming[playerid] <- true;
				
				if(this.Settings.AirLossRate > 0 && this.Settings.DrowningDamage > 0.0)
					this.AirRemain[playerid] <- this.Settings.Air;
			}
			else
			{
				continue;
			}
		}
		else if(this.AirRemain.rawin(playerid))
		{
			CurrentAir = this.AirRemain[playerid];
			
			if(WaterLevel >= 3)
			{
				CurrentAir -= this.Settings.AirLossRate;
				
				if(CurrentAir > this.Settings.Air)
					CurrentAir = this.Settings.Air;
				else if(CurrentAir < 0)
					CurrentAir = 0;
			}
			else
			{
				CurrentAir = this.Settings.Air;
			}
			
			if(CurrentAir <= 0)
			{
				if(!this.InCooldown.rawin(playerid) || this.InCooldown[playerid] <= t)
				{
					func = ::EventLib.OnTakeDamage.Survivor.AllowSurvivorSwim;
					::EventLib.OnTakeDamage.Survivor.AllowSurvivorSwim = function(a,b,c,d,e,f,g,h,i,j,k){};
					Player.TakeDamage(this.Settings.DrowningDamage, DMG_DROWN, Entities.First());
					::EventLib.OnTakeDamage.Survivor.AllowSurvivorSwim <- func;
					
					this.InCooldown[playerid] <- t + this.Settings.DamageCooldown;
				}
			}
			
			if(this.Settings.PrintAir)
			{
				AirPercent = CurrentAir*100/this.Settings.Air;
				if(AirPercent < 100 || this.AirRemain[playerid] != CurrentAir)
					ClientPrint(Player, HUD_PRINTCENTER, format("%d%%", AirPercent));
			}
			
			this.AirRemain[playerid] = CurrentAir;
		}
		
		NetProps.SetPropInt(Player , "m_nDrownDmgRate", -100);
		
		if(WaterLevel <= 0)
		{
			delete this.IsSwimming[playerid];
			DoEntFire("!self", "EnableLedgeHang", "", 0.0, null, Player);
		}
		else
		{
			if(Player.IsDominatedBySpecialInfected())
			{
				Velocity = Player.GetVelocity();
				if(this.Settings.SinkWhenCaught)
				{
					if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
					{
						continue;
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
				Velocity = Player.GetVelocity();
				if(this.Settings.SinkWhenIncapped)
				{
					if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
					{
						continue;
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
			else if(WaterLevel >= 2)
			{
				Velocity = Player.GetVelocity();
				Buttons = Player.GetButtonMask();
				
				if(IsBot || (Buttons & IN_JUMP))
				{
					Velocity.z = (WaterLevel == 2) ? this.Settings.JumpSpeed : this.Settings.UpSpeed;
				}
				else
				{
					if(this.Settings.AllowDive)
					{
						if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
						{
							continue;
						}
						else
						{
							Velocity.z = (Buttons & IN_DUCK) ? this.Settings.DuckDownSpeed : this.Settings.DownSpeed;
						}
					}
					else
					{
						Velocity.z = this.Settings.UpSpeed;
					}
				}
				
				Player.SetVelocity(Velocity);
			}
		}
	}
}.bindenv(::AllowSurvivorSwim)

::EventLib.OnTakeDamage.Survivor.AllowSurvivorSwim <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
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