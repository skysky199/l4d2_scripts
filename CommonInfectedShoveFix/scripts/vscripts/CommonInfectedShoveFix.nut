/*
	Common Infected Shove Fix by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnShoved");

::CommonInfectedShoveFix <-
{
	cm_HeadshotOnly = 0
	DummyEnt = Entities.FindByName(null, "DummyEntityForStumble")
}


::CommonInfectedShoveFixEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		if("SessionOptions" in getroottable())
		{
			if("DirectorOptions" in DirectorScript.MapScript.ChallengeScript && "cm_HeadshotOnly" in DirectorScript.MapScript.ChallengeScript.DirectorOptions)
				CommonInfectedShoveFix.cm_HeadshotOnly = DirectorScript.MapScript.ChallengeScript.DirectorOptions.cm_HeadshotOnly;
			else if("DirectorOptions" in DirectorScript.MapScript.LocalScript && "cm_HeadshotOnly" in DirectorScript.MapScript.LocalScript.DirectorOptions)
				CommonInfectedShoveFix.cm_HeadshotOnly = DirectorScript.MapScript.LocalScript.DirectorOptions.cm_HeadshotOnly;
			else if("DirectorOptions" in DirectorScript.MapScript && "cm_HeadshotOnly" in DirectorScript.MapScript.DirectorOptions)
				CommonInfectedShoveFix.cm_HeadshotOnly = DirectorScript.MapScript.DirectorOptions.cm_HeadshotOnly;
			else if("DirectorOptions" in DirectorScript && "cm_HeadshotOnly" in DirectorScript.DirectorOptions)
				CommonInfectedShoveFix.cm_HeadshotOnly = DirectorScript.DirectorOptions.cm_HeadshotOnly;
		}
		
		CommonInfectedShoveFixEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}
__CollectEventCallbacks(::CommonInfectedShoveFixEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnShoved.Common.CommonInfectedShoveFix <- function(Victim, VictimID, Shover, ShoverID)
{
	if(this.cm_HeadshotOnly)
	{
		if((NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND) && HelperLib.DotProduct2D(Victim.GetForwardVector(), Shover.GetForwardVector()) > 0.0)
			return;
	}
	
	local isl4d1female = NetProps.GetPropInt(Victim, "m_Gender") == 22;
	local timeout = 11;
	local shover_pos = Shover.GetOrigin();
	local dummy_ent = this.DummyEnt;
	local ground_last = true;
	
	local name = "CISF_" + VictimID.tostring();
	TimerLib.AddTimerByName(name, 0.1, function()
	{
		if(timeout <= 0)
			return false;
		
		if(!Victim.IsValid())
		{
			timeout = 0;
			return false;
		}
		if(NetProps.GetPropInt(Victim, "m_lifeState") != 0)
		{
			timeout = 0;
			return false;
		}
		if(!(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND))
		{
			ground_last = false;
			return true;
		}
		
		if(ground_last == false)
		{
			ground_last = true;
			return true;
		}
		
		local anim = Victim.GetSequence();
		
		if((isl4d1female && (97 <= anim && anim <= 109)) || (!isl4d1female && (122 <= anim && anim <= 141)))
		{
			if ((Time() - NetProps.GetPropFloat(Victim, "m_sequenceStartTime")) >= 0.2)
			{
				NetProps.SetPropInt(Victim, "m_mobRush", 0);
				CommandABot({bot = Victim, cmd = BOT_CMD_RESET});
				
				TimerLib.AddTimer(0.03, function()
				{
					if(Victim.IsValid())
					{
						if(NetProps.GetPropInt(self, "m_lifeState") == 0)
						{
							if(dummy_ent && dummy_ent.IsValid())
							{
								dummy_ent.SetOrigin(shover_pos);
							}
							else if((dummy_ent = Entities.FindByName(null, "DummyEntityForStumble")) == null)
							{
								dummy_ent = SpawnEntityFromTable("info_target", {targetname = "DummyEntityForStumble", origin = shover_pos});
								::CommonInfectedShoveFix.DummyEnt = dummy_ent;
							}
							
							Victim.TakeDamage(0.0001, DMG_STUMBLE, dummy_ent);
							timeout--;
						}
					}
					return false;
				});
			}
			else
				return false;
		}
		else
		{
			NetProps.SetPropInt(Victim, "m_mobRush", 0);
			CommandABot({bot = Victim, cmd = BOT_CMD_RESET});
			
			TimerLib.AddTimer(0.03, function()
			{
				if(Victim.IsValid())
				{
					if(NetProps.GetPropInt(self, "m_lifeState") == 0)
					{
						if(dummy_ent && dummy_ent.IsValid())
						{
							dummy_ent.SetOrigin(shover_pos);
						}
						else if((dummy_ent = Entities.FindByName(null, "DummyEntityForStumble")) == null)
						{
							dummy_ent = SpawnEntityFromTable("info_target", {targetname = "DummyEntityForStumble", origin = shover_pos});
							::CommonInfectedShoveFix.DummyEnt = dummy_ent;
						}
						
						Victim.TakeDamage(0.0001, DMG_STUMBLE, dummy_ent);
						timeout--;
					}
				}
				return false;
			});
		}
		
		return true;
	}, null, TIMER_REPEAT|TIMER_NO_REPLACE);
}.bindenv(::CommonInfectedShoveFix)

if(!(CommonInfectedShoveFix.DummyEnt && CommonInfectedShoveFix.DummyEnt.IsValid()))
{
	CommonInfectedShoveFix.DummyEnt = SpawnEntityFromTable("info_target", {targetname = "DummyEntityForStumble", origin = Vector(0.0,0.0,0.0)});
}