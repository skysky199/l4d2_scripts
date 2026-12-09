/*
	Overkill Errors Fix by skysky199 (STEAM_1:0:56199937)
*/

local map = Director.GetMapName();

if(map == "gasrunpart2")
{
	EntFire("logic_script", "RunScriptCode", @"
	function FindSurvivors()
	{
		printl (""looking for survivors..."");
		survivors_found <- 0;
		survivors <- [];
		
		local sur = null;
		while(sur = Entities.FindByClassname(sur, ""player""))
		{
			if (sur.IsValid() && sur.IsSurvivor())
			{
				printl("" found: ""+sur);
				survivors.append(sur);
				survivors_found++;
			}
		}
	}
	
	function Think()
	{
		if (!survivors_found)
		{
			return   // don't want to get called before we have found the surviors or errors
		}
		
		if (!path_follow)
		{
			return   // no target for path to follow, nothing to do
		}
		local v = Vector(0,0,0);
		scount <- 0;

		// Add all our survivors together and divide by count for the average position
		foreach(s,m in survivors)
		{
			if(!m.IsValid())
			{
				FindSurvivors();
				return;
			}
			if(!m.IsSurvivor())
			{
				FindSurvivors();
				return;
			}
			if (!m.IsDead() && !m.IsDying()) // don't count players with 1 health, ie dead
			{ 
				sorigin <- m.GetOrigin();
				v += sorigin
				scount++;
			}
		}
		
		if (scount)// should never not be 1 survivor, but...
		{ 
			v.x /= scount
			v.y /= scount
			v.z /= scount
		}
		
		// now v has our average of the players, move the info_target there
		path_follow.SetOrigin(v)
		
		if (Ambulance_Train)
		{
			// compute distance to model once a second
			if ( ThinkCounter++ % 10 == 0)
			{
				porigin <- Ambulance_Train.GetOrigin();   // chopper
				sorigin <- v;               // computed center of survivors
				chopper_distance =  sqrt(pow(porigin.x - sorigin.x,2) + pow(porigin.y - sorigin.y,2)+pow(porigin.z - sorigin.z,2))
				printl(""distance is ""+ chopper_distance   ); // comment this out
				if (chopper_distance > 1100)
				{
					DoEntFire( Relay_Speed.GetName(), ""Trigger"", ""50"", 0, null, null )
				}
				if (chopper_distance < 1100)
				{
					DoEntFire( Relay_Speed2.GetName(), ""Trigger"", ""50"", 0, null, null )
				}
				if (chopper_distance < 800)
				{
					DoEntFire( Relay_Speed3.GetName(), ""Trigger"", ""50"", 0, null, null )
				}
			}
		}
	}");
}
else if(map == "gasrun")
{
	EntFire("logic_script", "RunScriptCode", @"
	function FindSurvivors()
	{
		printl (""looking for survivors..."");
		survivors_found <- 0;
		survivors <- [];
		
		local sur = null;
		while(sur = Entities.FindByClassname(sur, ""player""))
		{
			if (sur.IsValid() && sur.IsSurvivor())
			{
				printl("" found: ""+sur);
				survivors.append(sur);
				survivors_found++;
			}
		}
	}
	
	function Think()
	{
		if (!survivors_found)
		{
			return   // don't want to get called before we have found the surviors or errors
		}
		
		if (!path_follow)
		{
			return   // no target for path to follow, nothing to do
		}
		local v = Vector(0,0,0);
		scount <- 0;

		// Add all our survivors together and divide by count for the average position
		foreach(s,m in survivors)
		{
			if(!m.IsValid())
			{
				FindSurvivors();
				return;
			}
			if(!m.IsSurvivor())
			{
				FindSurvivors();
				return;
			}
			if (!m.IsDead() && !m.IsDying()) // don't count players with 1 health, ie dead
			{ 
				sorigin <- m.GetOrigin();
				v += sorigin
				scount++;
			}
		}
		
		if (scount)// should never not be 1 survivor, but...
		{ 
			v.x /= scount
			v.y /= scount
			v.z /= scount
		}
		
		// now v has our average of the players, move the info_target there
		path_follow.SetOrigin(v)

		if (chopper_train)
		{
			// compute distance to model once a second
			if ( ThinkCounter++ % 10 == 0)
			{
				porigin <- chopper_train.GetOrigin();   // chopper
				sorigin <- v;               // computed center of survivors
				chopper_distance =  sqrt(pow(porigin.x - sorigin.x,2) + pow(porigin.y - sorigin.y,2)+pow(porigin.z - sorigin.z,2))
				//  printl(""distance is ""+ chopper_distance   ); // comment this out
				if (chopper_distance > 1050)
				{
					DoEntFire( Relay_Speed.GetName(), ""Trigger"", ""50"", 0, null, null )
				}
				if (chopper_distance < 1050)
				{
					DoEntFire( Relay_Speed2.GetName(), ""Trigger"", ""50"", 0, null, null )
				}
				if (chopper_distance < 500)
				{
					DoEntFire( Relay_Speed3.GetName(), ""Trigger"", ""50"", 0, null, null )
				}
			}
		}
	}");
	
	EntFire("Teleport1", "RunScriptCode", "self.ValidateScriptScope()");
	
	EntFire("Teleport1", "RunScriptCode", @"
	InputEnable <- function()
	{
		DoEntFire(""!self"", ""Disable"", """", 0.01, null, self);
		
		local dest = Entities.FindByName(null, ""Teleport1Target"");
		if(!dest)
		{
			return true;
		}
		
		local pos = dest.GetOrigin();
		local sur = null;
		while(sur = Entities.FindByClassname(sur, ""player""))
		{
			if (sur.IsValid() && sur.IsSurvivor())
			{
				sur.SetOrigin(pos);
			}
		}
		
		return false;
	}
	");
	
	EntFire("env_instructor_hint", "RunScriptCode", @"
	local str = NetProps.GetPropString(self, ""m_iszCaption"");
	if(str.len() > 3 && str[3] == -76)
	{
		NetProps.SetPropString(self, ""m_iszCaption"", ""Don't get killed by the gas!"");
	}
	");
}