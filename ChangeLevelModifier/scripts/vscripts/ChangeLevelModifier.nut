/*
	Change Level Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::ChangeLevelModifier <-
{
	Settings = 
	{
		
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("ChangeLevelModifier/Settings");
		
		if (Table == null)
		{
			local Array =
			[
				"//c1m1_hotel = \"c1m1_hotel\""
				"//c1m2_streets = \"c1m2_streets\""
				"//c1m3_mall = \"c1m3_mall\""
				"//c1m4_atrium = \"c1m4_atrium\""
				""
				"//c2m1_highway = \"c2m1_highway\""
				"//c2m2_fairgrounds = \"c2m2_fairgrounds\""
				"//c2m3_coaster = \"c2m3_coaster\""
				"//c2m4_barns = \"c2m4_barns\""
				"//c2m5_concert = \"c2m5_concert\""
				""
				"//c3m1_plankcountry = \"c3m1_plankcountry\""
				"//c3m2_swamp = \"c3m2_swamp\""
				"//c3m3_shantytown = \"c3m3_shantytown\""
				"//c3m4_plantation = \"c3m4_plantation\""
				""
				"//c4m1_milltown_a = \"c4m1_milltown_a\""
				"//c4m2_sugarmill_a = \"c4m2_sugarmill_a\""
				"//c4m3_sugarmill_b = \"c4m3_sugarmill_b\""
				"//c4m4_milltown_b = \"c4m4_milltown_b\""
				"//c4m5_milltown_escape = \"c4m5_milltown_escape\""
				""
				"//c5m1_waterfront = \"c5m1_waterfront\""
				"//c5m2_park = \"c5m2_park\""
				"//c5m3_cemetery = \"c5m3_cemetery\""
				"//c5m4_quarter = \"c5m4_quarter\""
				"//c5m5_bridge = \"c5m5_bridge\""
				""
				"//c6m1_riverbank = \"c6m1_riverbank\""
				"//c6m2_bedlam = \"c6m2_bedlam\""
				"//c6m3_port = \"c6m3_port\""
				""
				"//c7m1_docks = \"c7m1_docks\""
				"//c7m2_barge = \"c7m2_barge\""
				"//c7m3_port = \"c7m3_port\""
				""
				"//c8m1_apartment = \"c8m1_apartment\""
				"//c8m2_subway = \"c8m2_subway\""
				"//c8m3_sewers = \"c8m3_sewers\""
				"//c8m4_interior = \"c8m4_interior\""
				"//c8m5_rooftop = \"c8m5_rooftop\""
				""
				"//c9m1_alleys = \"c9m1_alleys\""
				"//c9m2_lots = \"c9m2_lots\""
				""
				"//c10m1_caves = \"c10m1_caves\""
				"//c10m2_drainage = \"c10m2_drainage\""
				"//c10m3_ranchhouse = \"c10m3_ranchhouse\""
				"//c10m4_mainstreet = \"c10m4_mainstreet\""
				"//c10m5_church = \"c10m5_church\""
				""
				"//c11m1_greenhouse = \"c11m1_greenhouse\""
				"//c11m2_offices = \"c11m2_offices\""
				"//c11m3_garage = \"c11m3_garage\""
				"//c11m4_terminal = \"c11m4_terminal\""
				"//c11m5_runway = \"c11m5_runway\""
				""
				"//c12m1_hilltop = \"c12m1_hilltop\""
				"//c12m2_traintunnel = \"c12m2_traintunnel\""
				"//c12m3_bridge = \"c12m3_bridge\""
				"//c12m4_barn = \"c12m4_barn\""
				"//c12m5_cornfield = \"c12m5_cornfield\""
				""
				"//c13m1_alpinecreek = \"c13m1_alpinecreek\""
				"//c13m2_southpinestream = \"c13m2_southpinestream\""
				"//c13m3_memorialbridge = \"c13m3_memorialbridge\""
				"//c13m4_cutthroatcreek = \"c13m4_cutthroatcreek\""
				""
				"//c14m1_junkyard = \"c14m1_junkyard\""
				"//c14m2_lighthouse = \"c14m2_lighthouse\""
			]
			
			HelperLib.SaveTable("ChangeLevelModifier/Settings", {}, Array);
		}
		else 
		{
			local mapname = Director.GetMapName();
			if(mapname in Table)
			{
				if(typeof(Table[mapname]) == "array")
					ChangeLevelModifier.Settings.NextMap <- Table[mapname][RandomInt(0, Table[mapname].len()-1)].tostring();
				else
					ChangeLevelModifier.Settings.NextMap <- Table[mapname].tostring();
			}
		}
		
		delete LoadSettings;
	}
}


::ChangeLevelModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ChangeLevelModifier.LoadSettings();
		if("NextMap" in ChangeLevelModifier.Settings)
		{
			EntFire("info_changelevel", "RunScriptCode", format("NetProps.SetPropString(self, \"m_mapName\", \"%s\")", ChangeLevelModifier.Settings.NextMap));
			EntFire("trigger_changelevel", "RunScriptCode", format("NetProps.SetPropString(self, \"m_mapName\", \"%s\")", ChangeLevelModifier.Settings.NextMap));
		}
		
		ChangeLevelModifierEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_finale_vehicle_leaving = function (params)
	{
		if("NextMap" in ChangeLevelModifier.Settings)
			DoEntFire("!self", "RunScriptCode", format("SendToServerConsole(\"changelevel %s\")", ChangeLevelModifier.Settings.NextMap), 5.0, null, Entities.First());
	}
}

__CollectEventCallbacks(::ChangeLevelModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);