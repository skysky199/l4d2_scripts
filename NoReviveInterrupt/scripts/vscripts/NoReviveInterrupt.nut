/*
	No Revive Interrupt by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnTakeDamage");

::NoReviveInterrupt <-
{
	Settings = 
	{
		TrapOnly = false
	}
	
	function LoadSettings()
	{
		local table = HelperLib.LoadTable("NoReviveInterrupt/Settings");
		
		if(table == null)
		{
			HelperLib.SaveTable("NoReviveInterrupt/Settings", NoReviveInterrupt.Settings);
		}
		else
		{
			foreach(name, value in table)
			{
				if (name in Settings)
				{
					NoReviveInterrupt.Settings[name] = value;
				}
			}
		}
		
		if(NoReviveInterrupt.Settings.TrapOnly)
		{
			EventLib.OnTakeDamage.Survivor.NoReviveInterrupt <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
			{
				if(!Victim.IsIncapacitated())
					return;
				
				local Reviver = HelperLib.GetReviveOwner(Victim);
				if(!Reviver)
					return;
				if(IsPlayerABot(Reviver))
					return;
				
				if(AttackerPlayer)
					return;
				else if(AttackerEntity)
				{
					if(AttackerEntity.GetClassname() == "infected")
						return;
				}
				
				NoReviveInterrupt.ReDirect(Reviver, Victim, VictimID, NetProps.GetPropFloat(Victim, "m_flProgressBarStartTime"), NetProps.GetPropFloat(Victim, "m_flProgressBarDuration"));
			}
		}
		
		delete LoadSettings;
	}
	
	ReDirect = function(Reviver, Victim, VictimID, StartTime, Duration)
	{
		TimerLib.AddTimer(0.0, function()//Timer 1
		{
			if(!Reviver.IsValid() || !Victim.IsValid())
				return false;
			if(!(Reviver.GetButtonMask() & IN_USE))
				return false;
			
			if(Reviver != HelperLib.GetReviveOwner(Victim))
			{
				DoEntFire("!self", "Use", "", 0.0, Reviver, Victim);
				
				TimerLib.AddTimer(0.0, function()//Timer 2
				{
					if(!Reviver.IsValid() || !Victim.IsValid())
						return false;
					if(!(Reviver.GetButtonMask() & IN_USE))
						return false;
					if(Reviver != HelperLib.GetReviveOwner(Victim))
						return false;
					
					NetProps.SetPropFloat(Reviver, "m_flProgressBarStartTime", StartTime);
					NetProps.SetPropFloat(Reviver, "m_flProgressBarDuration", Duration);
					NetProps.SetPropFloat(Victim, "m_flProgressBarStartTime", StartTime);
					NetProps.SetPropFloat(Victim, "m_flProgressBarDuration", Duration);
						
					local delay = StartTime + Duration - Time();
					if(delay < 0.01)
						Victim.ReviveFromIncap();
					else
					{
						TimerLib.AddTimerByName("NRI" + VictimID.tostring(), delay, function()//Timer 3
						{
							if(!Reviver.IsValid() || !Victim.IsValid())
								return false;
							if(!(Reviver.GetButtonMask() & IN_USE))
								return false;
							if(Reviver != HelperLib.GetReviveOwner(Victim))
								return false;
							
							if(NetProps.GetPropFloat(Reviver, "m_flProgressBarStartTime") == StartTime)
								Victim.ReviveFromIncap();
							
							return false;
						});
					}
					
					return false;
				});
			}
			else
			{
				if(NetProps.GetPropFloat(Reviver, "m_flProgressBarStartTime") != StartTime)
				{
					NetProps.SetPropFloat(Reviver, "m_flProgressBarStartTime", StartTime);
					NetProps.SetPropFloat(Reviver, "m_flProgressBarDuration", Duration);
					NetProps.SetPropFloat(Victim, "m_flProgressBarStartTime", StartTime);
					NetProps.SetPropFloat(Victim, "m_flProgressBarDuration", Duration);
						
					local delay = StartTime + Duration - Time();
					if(delay < 0.01)
						Victim.ReviveFromIncap();
					else
					{
						TimerLib.AddTimerByName("NRI" + VictimID.tostring(), delay, function()//Timer 3
						{
							if(!Reviver.IsValid() || !Victim.IsValid())
								return false;
							if(!(Reviver.GetButtonMask() & IN_USE))
								return false;
							if(Reviver != HelperLib.GetReviveOwner(Victim))
								return false;
							
							if(NetProps.GetPropFloat(Reviver, "m_flProgressBarStartTime") == StartTime)
								Victim.ReviveFromIncap();
							
							return false;
						});
					}
				}
			}
			
			return false;
		});
	}
}

::NoReviveInterruptEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		NoReviveInterrupt.LoadSettings();
		
		NoReviveInterruptEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::NoReviveInterruptEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnTakeDamage::Survivor::NoReviveInterrupt (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!Victim.IsIncapacitated())
		return;
	
	local Reviver = HelperLib.GetReviveOwner(Victim);
	if(!Reviver)
		return;
	if(IsPlayerABot(Reviver))
		return;
	
	NoReviveInterrupt.ReDirect(Reviver, Victim, VictimID, NetProps.GetPropFloat(Victim, "m_flProgressBarStartTime"), NetProps.GetPropFloat(Victim, "m_flProgressBarDuration"));
}