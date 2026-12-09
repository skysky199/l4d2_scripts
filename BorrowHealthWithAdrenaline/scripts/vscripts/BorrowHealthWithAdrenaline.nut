/*
	Borrow Health with Adrenaline by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::BorrowHealthWithAdrenaline <-
{
	CheckAdren = function(Player)
	{
		if(!Player.IsValid())
			return false;
		if(!Player.IsSurvivor())
			return false;
		if(Player.IsDead() || Player.IsDying())
			return false;
		if(Player.IsAdrenalineActive())
			return true;
		
		local health = Player.GetHealth() - 200;
		if(health > 0)
		{
			Player.SetHealth(health);
		}
		else
		{
			local temp = Player.GetHealthBuffer();
			health += temp.tointeger();
			if(health > 0)
			{
				Player.SetHealth(1);
				Player.SetHealthBuffer(health);
				NetProps.SetPropInt(Player, "m_isGoingToDie", 1);
			}
			else
			{
				local incap_health = Convars.GetFloat("survivor_incap_health").tointeger();
				health += incap_health;
				if(health > 0)
				{
					Player.SetHealth(1);
					Player.SetHealthBuffer(0.0);
					Player.TakeDamage(2, 0, Entities.First());
					
					if(!Player.IsDead() && !Player.IsDying())
					{
						if(Player.IsIncapacitated())
						{
							Player.SetHealth(health);
						}
						else
						{
							::TimerLib.AddTimer(0.1, function()
							{
								if(!Player.IsValid())
									return false;
								
								Player.TakeDamage(2, 0, Entities.First());
								
								if(!Player.IsDead() && !Player.IsDying())
								{
									if(Player.IsIncapacitated())
									{
										Player.SetHealth(health);
										
										return false;
									}
								}
								else
								{
									return false;
								}
								
								return true;
							}, null, TIMER_REPEAT);
						}
					}
				}
				else
				{
					Player.SetHealth(1);
					Player.SetHealthBuffer(0.0);
					
					::HelperLib.KillPlayer(Player);
					
					if(!Player.IsDead() && !Player.IsDying())
					{
						::TimerLib.AddTimer(0.1, function()
						{
							if(!Player.IsValid())
								return false;
							
							::HelperLib.KillPlayer(Player);
							
							if(Player.IsDead() || Player.IsDying())
							{
								return false;
							}
							
							return true;
						}, null, TIMER_REPEAT);
					}
				}
			}
		}
		
		return false;
	}
}

::BorrowHealthWithAdrenalineEvents <-
{
	OnGameEvent_player_bot_replace = function (params)
	{
		local timer = "BorrowHealthWithAdrenaline_CheckAdren" + params.player.tostring();
		if(::TimerLib.IsTimerExist(timer))
		{
			::TimerLib.RemoveTimer(timer);
			
			local Bot = GetPlayerFromUserID(params.bot);
			if(Bot)
			{
				::TimerLib.AddTimerByName("BorrowHealthWithAdrenaline_CheckAdren" + params.bot.tostring(), 0.01, this.CheckAdren, Bot, TIMER_REPEAT);
			}
		}
	}.bindenv(::BorrowHealthWithAdrenaline)
	
	OnGameEvent_bot_player_replace = function (params)
	{
		local timer = "BorrowHealthWithAdrenaline_CheckAdren" + params.bot.tostring();
		if(::TimerLib.IsTimerExist(timer))
		{
			::TimerLib.RemoveTimer(timer);
			
			local Player = GetPlayerFromUserID(params.player);
			if(Player)
			{
				::TimerLib.AddTimerByName("BorrowHealthWithAdrenaline_CheckAdren" + params.player.tostring(), 0.01, this.CheckAdren, Player, TIMER_REPEAT);
			}
		}
	}.bindenv(::BorrowHealthWithAdrenaline)
	
	OnGameEvent_adrenaline_used = function (params)
    {
		local timer = "BorrowHealthWithAdrenaline_CheckAdren" + params.userid.tostring();
		if(::TimerLib.IsTimerExist(timer))
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		Player.SetHealth(Player.GetHealth() + 200);
		
		::TimerLib.AddTimerByName(timer, 0.01, this.CheckAdren, Player, TIMER_REPEAT);
    }.bindenv(::BorrowHealthWithAdrenaline)
}

__CollectEventCallbacks(::BorrowHealthWithAdrenalineEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);