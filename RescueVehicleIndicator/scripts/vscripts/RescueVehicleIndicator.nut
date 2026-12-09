/*
	Rescue Vehicle Indicator by skysky199 (STEAM_1:0:56199937)
*/

if(!(IsMissionFinalMap() || Entities.FindByClassname(null, "env_outtro_stats") || Entities.FindByClassname(null, "trigger_finale")))
	return;

IncludeScript("HelperLib/HelperLib");

::RescueVehicleIndicator <-
{
	Settings = 
	{
		Models = 
		[
			"models/props_doors/checkpoint_door_02.mdl"
		]
		Colors = 
		[
			"255 165 0"
		]
		
		Flashing = 1
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("RescueVehicleIndicator/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Models = "
				"["
				"	\"models/props_doors/checkpoint_door_02.mdl\""
				"]"
				"Colors = "
				"["
				"	\"255 165 0\""
				"]"
				""
				"Flashing = 1"
			]
			HelperLib.SaveTable("RescueVehicleIndicator/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in RescueVehicleIndicator.Settings)
				{
					RescueVehicleIndicator.Settings[name] = val;
				}
			}
		}
		
		foreach(idx, mdl in RescueVehicleIndicator.Settings.Models)
		{
			RescueVehicleIndicator.Settings.Models[idx] = mdl.tostring();
		}
		foreach(idx, col in RescueVehicleIndicator.Settings.Colors)
		{
			RescueVehicleIndicator.Settings.Colors[idx] = col.tostring();
		}
		
		RescueVehicleIndicator.Settings.Flashing = !!RescueVehicleIndicator.Settings.Flashing;
		
		if(RescueVehicleIndicator.Settings.Models.len() > 0)
			RescueVehicleIndicator.model = RescueVehicleIndicator.Settings.Models[RandomInt(0, RescueVehicleIndicator.Settings.Models.len()-1)];
		
		if(RescueVehicleIndicator.model == null)
			RescueVehicleIndicator.model = "models/error.mdl";
		
		if(RescueVehicleIndicator.Settings.Colors.len() > 0)
			RescueVehicleIndicator.color = RescueVehicleIndicator.Settings.Colors[RandomInt(0, RescueVehicleIndicator.Settings.Colors.len()-1)];
		
		if(RescueVehicleIndicator.color == null)
			RescueVehicleIndicator.color = "255 165 0";
		
		delete LoadSettings;
	}
	
	GetRescuePosition = function()
	{
		local entity = null;
		local entity_pos = Vector(0,0,0);
		local navtbl = {};
		local Pos = Vector(0,0,0);
		local Nums = 0;
		local Areas = {};
		
		NavMesh.GetAllAreas(Areas);
		
		foreach(area in Areas)
		{
			if(area.HasSpawnAttributes(TERROR_NAV_RESCUE_VEHICLE))
			{
				Pos += area.GetCenter();
				Nums++;
			}
		}
		
		if (!Nums)
		{
			while ((entity = Entities.FindByClassname(entity, "trigger_escape")))
			{
				entity_pos = entity.GetOrigin();
				entity_pos.z += 50.0;
				NavMesh.GetNavAreasInRadius(entity_pos, 250.0, navtbl);
				
				foreach(navArea in navtbl)
				{
					Pos += navArea.GetCenter();
					Nums++;
				}
				
				if(Nums)
					break;
			}
		}
		
		if (!Nums)
		{
			while (entity = Entities.FindByClassname(entity, "trigger_multiple"))
			{
				if(NetProps.GetPropInt(entity, "m_iEntireTeam") != 2)
					continue;
				
				entity_pos = entity.GetOrigin();
				entity_pos.z += 50.0;
				NavMesh.GetNavAreasInRadius(entity_pos, 250.0, navtbl);
				foreach(navArea in navtbl)
				{
					Pos += navArea.GetCenter();
					Nums++;
				}
				
				if(Nums)
					break;
			}
		}
		
		Pos = Nums == 0 ? false : Pos.Scale(1.0/Nums);
		if(Nums)
			RescueVehicleIndicator.RescuePosition = Pos;
	}
	
	model = "models/props_doors/checkpoint_door_02.mdl"
	color = "255 165 0"
	
	RescuePosition = null
	Guide = null
}

::RescueVehicleIndicatorEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		RescueVehicleIndicator.LoadSettings();
		
		if(!IsModelPrecached(RescueVehicleIndicator.model))
			PrecacheModel(RescueVehicleIndicator.model);
		
		RescueVehicleIndicator.GetRescuePosition();
		
		RescueVehicleIndicatorEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_finale_vehicle_incoming = function (params)
	{
		if(RescueVehicleIndicator.RescuePosition == null)
			RescueVehicleIndicator.GetRescuePosition();
		
		if(RescueVehicleIndicator.RescuePosition != null && RescueVehicleIndicator.Guide == null)
		{
			local guide = SpawnEntityFromTable("prop_dynamic_override", 
			{
				targetname = "RVI_Giude"
				origin = RescueVehicleIndicator.RescuePosition
				model = RescueVehicleIndicator.model
				solid = 0
				rendermode = 10
				disableshadows = 1
				glowstate = 3
				glowrange = 99999
				glowrangemin = 150
				glowcolor = RescueVehicleIndicator.color
				spawnflags = 256
			});
			if(!guide)
				return;
			
			RescueVehicleIndicator.Guide = guide;
			
			if(RescueVehicleIndicator.Settings.Flashing)
				NetProps.SetPropInt(guide, "m_Glow.m_bFlashing", 1);
		}
	}
	
	OnGameEvent_finale_vehicle_ready = function (params)
	{
		if(RescueVehicleIndicator.RescuePosition == null)
			RescueVehicleIndicator.GetRescuePosition();
		
		if(RescueVehicleIndicator.RescuePosition != null && RescueVehicleIndicator.Guide == null)
		{
			local guide = SpawnEntityFromTable("prop_dynamic_override", 
			{
				targetname = "RVI_Giude"
				origin = RescueVehicleIndicator.RescuePosition
				model = RescueVehicleIndicator.model
				solid = 0
				rendermode = 10
				disableshadows = 1
				glowstate = 3
				glowrange = 99999
				glowrangemin = 150
				glowcolor = RescueVehicleIndicator.color
				spawnflags = 256
			});
			if(!guide)
				return;
			
			RescueVehicleIndicator.Guide = guide;
			
			if(RescueVehicleIndicator.Settings.Flashing)
				NetProps.SetPropInt(guide, "m_Glow.m_bFlashing", 1);
		}
	}
	
	OnGameEvent_finale_vehicle_leaving = function (params)
	{
		if(RescueVehicleIndicator.Guide && RescueVehicleIndicator.Guide.IsValid())
			RescueVehicleIndicator.Guide.Kill();
	}
	
}

__CollectEventCallbacks(::RescueVehicleIndicatorEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);