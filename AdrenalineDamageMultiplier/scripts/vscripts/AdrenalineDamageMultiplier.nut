/*
	Adrenaline Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnTakeDamage");

::AdrenalineDamageMultiplier <-
{
	Multiplier = 
	{
		Bot = 1.0
		Human = 1.0
		
		AddUp = 0.0
		AddUpTimes = 0
	}
	
	LoadMultiplier = function()
	{
		local Table = HelperLib.LoadTable("AdrenalineDamageMultiplier/Multiplier");
		
		if (Table == null)
		{
			local Array = 
			[
				"Bot = 1.0"
				"Human = 1.0"
				""
				"AddUp = 0.0"
				"AddUpTimes = 0"
			]
			HelperLib.SaveTable("AdrenalineDamageMultiplier/Multiplier", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in AdrenalineDamageMultiplier.Multiplier)
				{
					AdrenalineDamageMultiplier.Multiplier[name] = val;
				}
			}
		}
		
		AdrenalineDamageMultiplier.Multiplier.Bot = AdrenalineDamageMultiplier.Multiplier.Bot.tofloat();
		if(AdrenalineDamageMultiplier.Multiplier.Bot < 0.0)
			AdrenalineDamageMultiplier.Multiplier.Bot = 0.0;
		
		AdrenalineDamageMultiplier.Multiplier.Human = AdrenalineDamageMultiplier.Multiplier.Human.tofloat();
		if(AdrenalineDamageMultiplier.Multiplier.Human < 0.0)
			AdrenalineDamageMultiplier.Multiplier.Human = 0.0;
		
		AdrenalineDamageMultiplier.Multiplier.AddUp = AdrenalineDamageMultiplier.Multiplier.AddUp.tofloat();
		
		AdrenalineDamageMultiplier.Multiplier.AddUpTimes = AdrenalineDamageMultiplier.Multiplier.AddUpTimes.tointeger();
		
		delete LoadMultiplier;
	}
	
	Times = {}
}

::AdrenalineDamageMultiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		AdrenalineDamageMultiplier.LoadMultiplier();
		
		AdrenalineDamageMultiplierEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_adrenaline_used = function (params)
	{
		if(this.Multiplier.AddUp == 0.0)
			return;
		
		local userid = params.userid;
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		if(!(userid in Times))
			this.Times[userid] <- 0;
		
		if(this.Times[userid] < this.Multiplier.AddUpTimes)
			this.Times[userid]++;
		
		::TimerLib.AddTimerByName("AdrenalineDamageMultiplier_AddUp" + userid.tostring(), 0.01, function(scope)
		{
			if(Player.IsValid())
			{
				if(Player.IsAdrenalineActive())
					return true;
			}
			
			scope[userid] <- 0;
			delete scope[userid];
			
			return false;
		}, this.Times, TIMER_REPEAT|TIMER_NO_REPLACE);
		
	}.bindenv(::AdrenalineDamageMultiplier)
}

__CollectEventCallbacks(::AdrenalineDamageMultiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Survivor.AdrenalineDamageMultiplier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	local mul = IsPlayerABot(Victim) ? this.Multiplier.Bot : this.Multiplier.Human;
	if(this.Multiplier.AddUp != 0.0)
	{
		if(VictimID in this.Times)
		{
			local times = this.Times[VictimID]-1;
			if(times < 0)
				times = 0;
			
			mul += this.Multiplier.AddUp * times;
			if(mul < 0.0)
				mul = 0.0;
		}
	}
	
	if(mul == 1.0)
		return;
	
	if(!Victim.IsAdrenalineActive())
		return;
	
	damagetable.DamageDone *= mul;
}.bindenv(::AdrenalineDamageMultiplier)