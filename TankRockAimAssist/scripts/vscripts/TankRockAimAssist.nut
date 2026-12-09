/*
	Tank Rock Aim Assist by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnTankRock");

::TankRockAimAssist <-
{
	Settings = 
	{
		VerticalOffset = [0.0]
		CorrectionRatio = [0.0]
		
		VerticalOffsetBot = [100.0 50.0 0.0]
		CorrectionRatioBot = [0.1 1.0 0.0]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("TankRockAimAssist/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"VerticalOffset = [0.0]"
				"CorrectionRatio = [0.0]"
				""
				"VerticalOffsetBot = [100.0 50.0 0.0]"
				"CorrectionRatioBot = [0.1 1.0 0.0]"
			]
			HelperLib.SaveTable("TankRockAimAssist/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in TankRockAimAssist.Settings)
				{
					TankRockAimAssist.Settings[name] = val;
				}
			}
		}
		
		try
		{
			foreach(i, v in TankRockAimAssist.Settings.VerticalOffset)
			{
				TankRockAimAssist.Settings.VerticalOffset[i] = v.tofloat();
			}
			
			if(TankRockAimAssist.Settings.VerticalOffset.len() == 1 && TankRockAimAssist.Settings.VerticalOffset[0] == 0.0)
				TankRockAimAssist.Settings.VerticalOffset.clear();
		}
		catch(a)
		{
			TankRockAimAssist.Settings.VerticalOffset = [];
		}
		
		try
		{
			foreach(i, v in TankRockAimAssist.Settings.VerticalOffsetBot)
			{
				TankRockAimAssist.Settings.VerticalOffsetBot[i] = v.tofloat();
			}
			
			if(TankRockAimAssist.Settings.VerticalOffsetBot.len() == 1 && TankRockAimAssist.Settings.VerticalOffsetBot[0] == 0.0)
				TankRockAimAssist.Settings.VerticalOffsetBot.clear();
		}
		catch(a)
		{
			TankRockAimAssist.Settings.VerticalOffsetBot = [];
		}
		
		try
		{
			foreach(i, v in TankRockAimAssist.Settings.CorrectionRatio)
			{
				if(v < 0.0)
					v = 0.0;
				else if(v > 1.0)
					v = 1.0;
				
				TankRockAimAssist.Settings.CorrectionRatio[i] = v.tofloat();
			}
			
			if(TankRockAimAssist.Settings.CorrectionRatio.len() == 1 && TankRockAimAssist.Settings.CorrectionRatio[0] == 0.0)
				TankRockAimAssist.Settings.CorrectionRatio.clear();
		}
		catch(a)
		{
			TankRockAimAssist.Settings.CorrectionRatio = [];
		}
		
		try
		{
			foreach(i, v in TankRockAimAssist.Settings.CorrectionRatioBot)
			{
				if(v < 0.0)
					v = 0.0;
				else if(v > 1.0)
					v = 1.0;
				
				TankRockAimAssist.Settings.CorrectionRatioBot[i] = v.tofloat();
			}
			
			if(TankRockAimAssist.Settings.CorrectionRatioBot.len() == 1 && TankRockAimAssist.Settings.CorrectionRatioBot[0] == 0.0)
				TankRockAimAssist.Settings.CorrectionRatioBot.clear();
		}
		catch(a)
		{
			TankRockAimAssist.Settings.CorrectionRatioBot = [];
		}
		
		delete LoadSettings;
	}
}

::TankRockAimAssistEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		TankRockAimAssist.LoadSettings();
		
		TankRockAimAssistEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::TankRockAimAssistEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnTankRock::Release::TankRockAimAssist (Tank, TankID, Rock, RockIndex, Position)
{
	local Target = null;
	local IsBot = IsPlayerABot(Tank);
	
	local offset;
	local ratio;
	if(IsBot)
	{
		Target = NetProps.GetPropEntity(Tank, "m_lookatPlayer");
		
		offset = TankRockAimAssist.Settings.VerticalOffsetBot;
		ratio = TankRockAimAssist.Settings.CorrectionRatioBot;
	}
	else
	{
		offset = TankRockAimAssist.Settings.VerticalOffset;
		ratio = TankRockAimAssist.Settings.CorrectionRatio;
	}
		
	if(!Target)
	{
		local d = -1.0;
		local dot;
		local pos1 = Position;
		local pos2;
		local vec1 = Rock.GetForwardVector();
		local vec2;
		
		foreach(surv in HelperLib.GetAliveSurvivors())
		{
			pos2 = surv.GetOrigin();
			vec2 = pos2 - pos1;
			
			dot = vec1.x*vec2.x + vec1.y*vec2.y;
			if(d < dot)
			{
				Target = surv;
				d = dot;
			}
		}
	}
	
	if(!Target)
		return;
	
	if(offset.len())
	{
		local v = Rock.GetVelocity();
		v.z += offset[RandomInt(0, offset.len()-1)];
		Rock.SetVelocity(v);
	}
	
	if(ratio.len() <= 0)
		return;
	
	TimerLib.AddTimer(0.01, function()
	{
		if(!Tank.IsValid())
			return false;
		
		if(!Target.IsValid())
		{
			if(IsBot)
				Target = NetProps.GetPropEntity(Tank, "m_lookatPlayer");
			
			if(!Target)
			{
				local d = 0.0;
				local dot;
				local pos1 = Position;
				local pos2;
				local vec1 = Rock.GetForwardVector();
				local vec2;
				
				foreach(surv in HelperLib.GetAliveSurvivors())
				{
					pos2 = surv.GetOrigin();
					vec2 = pos2 - pos1;
					
					dot = vec1.x*vec2.x + vec1.y*vec2.y;
					if(d < dot)
					{
						Target = surv;
						d = dot;
					}
				}
			}
		}
		
		if(Rock.IsValid() && Target)
		{
			local alpha = ratio[RandomInt(0, ratio.len()-1)];
			
			if(alpha == 0.0)
				return true;
			else
			{
				local pos1 = Rock.GetOrigin();
				local pos2 = Target.GetOrigin();
				pos1.z = 0.0;
				pos2.z = 0.0;
				
				local vec = (pos2 - pos1);
				local l = vec.Length();
				if(l <= 0.0)
					return false;
				
				vec = vec.Scale(1.0/l);
				
				local vel = Rock.GetVelocity();
				local z = vel.z;
				vel.z = 0.0;
				local f = vel.Length();
				if(f <= 0.0)
					return false;
				
				local new = vel.Scale(1 - alpha) + vec.Scale(alpha * f);
				new.z = z;
				
				Rock.SetVelocity(new);
			}
			
			return true;
		}
		
		return false;
	}, null, TIMER_REPEAT);
}