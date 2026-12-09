/*
	Reusable Rescue Closet by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::ReusableRescueCloset <-
{
	Settings = 
	{
		Disconnect = 1
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("ReusableRescueCloset/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Disconnect = 1"
			]
			HelperLib.SaveTable("ReusableRescueCloset/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in ReusableRescueCloset.Settings)
				{
					ReusableRescueCloset.Settings[name] = val;
				}
			}
		}
		
		delete LoadSettings;
	}
}

::ReusableRescueClosetEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		ReusableRescueCloset.LoadSettings();
		
		if(!IsModelPrecached("models/editor/playerstart.mdl"))
			PrecacheModel("models/editor/playerstart.mdl");
		
		if(ReusableRescueCloset.Settings.Disconnect)
		{
			local survivor_rescue = null;
			while(survivor_rescue = Entities.FindByClassname(survivor_rescue, "info_survivor_rescue"))
			{
				TimerLib.AddTimer(3.0, function(ent)
				{
					if(ent.IsValid())
					{
						SpawnEntityFromTable("info_survivor_rescue",
						{
							origin = ent.GetOrigin()
							angles = ent.GetAngles().ToKVString()
							mins = NetProps.GetPropVector(ent, "m_Collision.m_vecMins")
							maxs = NetProps.GetPropVector(ent, "m_Collision.m_vecMaxs")
							solid = 0
							model = "models/editor/playerstart.mdl"
						});
						
						ent.Kill();
					}
				}, survivor_rescue);
			}
			
			TimerLib.AddTimerByName("RRC_RespawnRescue" + Time().tostring(), 2.0, function()
			{
				local door = null;
				while(door = Entities.FindByClassname(door, "prop_door_rotating"))
				{
					if(NetProps.GetPropInt(door, "m_isRescueDoor"))
					{
						DoEntFire("!self", "Toggle", "", 0.0, null, door);
						DoEntFire("!self", "Toggle", "", 4.0, null, door);
					}
				}
			});
		}
			
		ReusableRescueClosetEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_survivor_rescued = function (params)
    {
		local Player = GetPlayerFromUserID(params.victim);
		if(!Player)
			return;
		
		local pos = Player.GetOrigin();
		
		TimerLib.AddTimerByName("RRC_RespawnRescue" + Time().tostring(), 0.1, function()
		{
			local arr = [];
			local survivor_rescue = null;
			while(survivor_rescue = Entities.FindByClassnameWithin(survivor_rescue, "info_survivor_rescue", pos, 500.0))
			{
				if(NetProps.GetPropEntity(survivor_rescue, "m_survivor"))
					DoEntFire("!self", "Rescue", "", 0.0, null, survivor_rescue);
				
				TimerLib.AddTimer(5.0, function(ent)
				{
					if(ent.IsValid())
					{
						SpawnEntityFromTable("info_survivor_rescue",
						{
							origin = ent.GetOrigin()
							angles = ent.GetAngles().ToKVString()
							mins = NetProps.GetPropVector(ent, "m_Collision.m_vecMins")
							maxs = NetProps.GetPropVector(ent, "m_Collision.m_vecMaxs")
							solid = 0
							model = "models/editor/playerstart.mdl"
						});
						
						ent.Kill();
					}
				}, survivor_rescue);
			}
		});
    }
}

__CollectEventCallbacks(::ReusableRescueClosetEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);