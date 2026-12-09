/*
	Remove Slow Movement by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::RemoveSlowMovement <-
{
	Settings = 
	{
		Target = 0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("RemoveSlowMovement/maps/" + Director.GetMapName());
		if(Table == null)
		{
			Table = HelperLib.LoadTable("RemoveSlowMovement/Settings");
			if (Table == null)
			{
				local Array = 
				[
					"Target = 0"
				]
				
				HelperLib.SaveTable("RemoveSlowMovement/Settings", {}, Array);
			}
			else
			{
				foreach(name, value in Table)
				{
					if (name in Settings)
					{
						RemoveSlowMovement.Settings[name] = value.tointeger();
					}
				}
			}
		}
		else
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					RemoveSlowMovement.Settings[name] = value.tointeger();
				}
			}
		}
		
		delete LoadSettings;
	}
}

::RemoveSlowMovementEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		RemoveSlowMovement.LoadSettings();
		
		switch(RemoveSlowMovement.Settings.Target)
		{
			case -1:
			{
				break;
			}
			case 1:
			{
				local ent = null;
				
				while(ent = Entities.FindByClassname(ent, "trigger_playermovement"))
				{
					local nav = NavMesh.GetNearestNavArea(ent.GetCenter(), 200.0, true, true);
					if(!nav)
						NetProps.SetPropInt(ent, "m_spawnflags", NetProps.GetPropInt(ent, "m_spawnflags") & (~4096));
					else if (!nav.IsUnderwater())
						NetProps.SetPropInt(ent, "m_spawnflags", NetProps.GetPropInt(ent, "m_spawnflags") & (~4096));
				}
				
				break;
			}
			case 2:
			{
				local ent = null;
		
				while(ent = Entities.FindByClassname(ent, "trigger_playermovement"))
				{
					local nav = NavMesh.GetNearestNavArea(ent.GetCenter(), 200.0, true, true);
					if(nav)
					{
						if (nav.IsUnderwater())
							NetProps.SetPropInt(ent, "m_spawnflags", NetProps.GetPropInt(ent, "m_spawnflags") & (~4096));
					}
				}
				
				if("SessionOptions" in getroottable())
					SessionOptions.WaterSlowsMovement <- 0;
				else
					DirectorScript.GetDirectorOptions().WaterSlowsMovement <- 0;
				
				break;
			}
			default:
			{
				local ent = null;
				
				while(ent = Entities.FindByClassname(ent, "trigger_playermovement"))
				{
					NetProps.SetPropInt(ent, "m_spawnflags", NetProps.GetPropInt(ent, "m_spawnflags") & (~4096));
				}
				
				if("SessionOptions" in getroottable())
					SessionOptions.WaterSlowsMovement <- 0;
				else
					DirectorScript.GetDirectorOptions().WaterSlowsMovement <- 0;
				
				break;
			}
		}
		
		delete ::RemoveSlowMovement;
		delete ::RemoveSlowMovementEvents;
	}
}

__CollectEventCallbacks(::RemoveSlowMovementEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);