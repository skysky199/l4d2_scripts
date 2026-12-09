/*
	Force Survivor Bot Crouch by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::ForceSurvivorBotCrouch <-
{
	Settings = 
	{
		Delay = 0.0
		FireWeapon = 0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("ForceSurvivorBotCrouch/Settings", ForceSurvivorBotCrouch.Settings.len());
		if (Table == null)
		{
			local Array = 
			[
				"Delay = 0.0"
				"FireWeapon = 0"
			]
			
			HelperLib.SaveTable("ForceSurvivorBotCrouch/Settings", {}, Array);
		}
		else
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					ForceSurvivorBotCrouch.Settings[name] = value;
				}
			}
		}
		
		ForceSurvivorBotCrouch.Settings.Delay = ForceSurvivorBotCrouch.Settings.Delay.tofloat();
		
		ForceSurvivorBotCrouch.Settings.FireWeapon = !!ForceSurvivorBotCrouch.Settings.FireWeapon;
		
		delete LoadSettings;
	}
	
	BotTable = {}
	LockTime = {}
	
	UpdateBotTable = function()
	{
		this.BotTable.clear();
		this.LockTime.clear();
		
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsSurvivor() && IsPlayerABot(player))
				this.BotTable[player.GetPlayerUserId()] <- !!(NetProps.GetPropInt(player, "m_afButtonForced") & 4);//IN_DUCK
		}
	}
	
	ForceCrouch = function(world)
	{
		local bot;
		local time = Time();
		foreach(id, iscrouching in this.BotTable)
		{
			if(id in this.LockTime)
			{
				if((this.LockTime[id] - time) > 0.0)
					continue;
			}
			
			bot = GetPlayerFromUserID(id);
			if(!bot)
				continue;
			
			if(bot.GetButtonMask() & 1560) //(IN_FORWARD|IN_BACK|IN_MOVELEFT|IN_MOVERIGHT)
			{
				if(iscrouching)
				{
					if(this.Settings.Delay > 0.0)
					{
						NetProps.SetPropInt(bot, "m_afButtonForced", NetProps.GetPropInt(bot, "m_afButtonForced") & (~4));//IN_DUCK
						this.BotTable[id] = false;
						::TimerLib.RemoveTimer("FSBC_ForceCrouch" + id.tostring());
					}
					else
					{
						NetProps.SetPropInt(bot, "m_afButtonForced", NetProps.GetPropInt(bot, "m_afButtonForced") & (~4));//IN_DUCK
						this.BotTable[id] = false;
					}
				}
			}
			else
			{
				if(!iscrouching)
				{
					if(this.Settings.Delay > 0.0)
					{
						::TimerLib.AddTimerByName("FSBC_ForceCrouch" + id.tostring(), this.Settings.Delay, function(args)
						{
							if(args.bot.IsValid())
							{
								NetProps.SetPropInt(args.bot, "m_afButtonForced", NetProps.GetPropInt(args.bot, "m_afButtonForced") | 4);//IN_DUCK
								this.BotTable[args.id] <- true;
							}
							return false;
						}.bindenv(this), {bot = bot, id = id});
						
						this.BotTable[id] = true;
					}
					else
					{
						NetProps.SetPropInt(bot, "m_afButtonForced", NetProps.GetPropInt(bot, "m_afButtonForced") | 4);//IN_DUCK
						this.BotTable[id] = true;
					}
				}
			}
		}
		
		DoEntFire("!self", "RunScriptCode", "::ForceSurvivorBotCrouch.ForceCrouch(self)", 0.1, null, world);
	}
}


::ForceSurvivorBotCrouchEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ForceSurvivorBotCrouch.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", "::ForceSurvivorBotCrouch.UpdateBotTable()", 0.1, null, Entities.First());
		DoEntFire("!self", "RunScriptCode", "::ForceSurvivorBotCrouch.ForceCrouch(self)", 0.1, null, Entities.First());
		
		ForceSurvivorBotCrouchEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(params.team == 2 || params.team == 4)
		{
			DoEntFire("!self", "RunScriptCode", "::ForceSurvivorBotCrouch.UpdateBotTable()", 0.01, null, Entities.First());
		}
	}
	
	OnGameEvent_weapon_fire = function (params)
	{
		if(!this.Settings.FireWeapon)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(!Player.IsSurvivor())
			return;
		if(IsPlayerABot(Player))
			return;
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		if(!NetProps.HasProp(Weapon, "m_isDualWielding"))
			return;
		
		local pos = Player.GetOrigin();
		local bot;
		foreach(id, iscrouching in this.BotTable)
		{
			bot = GetPlayerFromUserID(id);
			if(!bot)
				continue;
			
			if((pos - bot.GetOrigin()).LengthSqr() <= 40000.0)
			{
				this.LockTime[id] <- Time() + 2.0;
				
				if(!iscrouching)
				{
					NetProps.SetPropInt(bot, "m_afButtonForced", NetProps.GetPropInt(bot, "m_afButtonForced") | 4);//IN_DUCK
					this.BotTable[id] = true;
				}
				else if(this.Settings.Delay > 0.0)
				{
					::TimerLib.TriggerTimer("FSBC_ForceCrouch" + id.tostring());
				}
			}
		}
	}.bindenv(::ForceSurvivorBotCrouch)
}

__CollectEventCallbacks(::ForceSurvivorBotCrouchEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);