/*
	Silent Hill Ending Override by skysky199 (STEAM_1:0:56199937)
*/

/*
shfinale1
shfinale2
shfinale3
shfinale4
l4d_sh12_theend
l4d_SH_Theend2
l4d_SH_Theend3
l4d_SH_Theend4
*/

switch(Director.GetMapName().tolower())
{
	case "l4d_sh11_nowhere":
	{
		if(!IsModelPrecached("models/props_mill/freightelevatorbutton02.mdl"))
			PrecacheModel("models/props_mill/freightelevatorbutton02.mdl");
		
		if(!("SilentHillEndingOverride" in getroottable()))
		{
			::SilentHillEndingOverride <- 0;
		}
		
		::SilentHillEndingOverrideEvents <-
		{
			OnGameEvent_round_start_post_nav = function (params)
			{
				DoEntFire("info_changelevel", "RunScriptCode", "self.ValidateScriptScope()", 0.0, null, null);
				DoEntFire("info_changelevel", "RunScriptCode", @"
				this.SilentHillEndingOverride_Original <- NetProps.GetPropString(self, ""m_mapName"")
				this.SilentHillEndingOverride_ForceEnding <- function(end = 0)
				{
					switch(end)
					{
						case 1:
						{
							NetProps.SetPropString(self, ""m_mapName"", ""l4d_sh12_theend"");
							::SilentHillEndingOverride <- 1;
							break;
						}
						case 2:
						{
							NetProps.SetPropString(self, ""m_mapName"", ""l4d_SH_Theend2"");
							::SilentHillEndingOverride <- 2;
							break;
						}
						case 3:
						{
							NetProps.SetPropString(self, ""m_mapName"", ""l4d_SH_Theend3"");
							::SilentHillEndingOverride <- 3;
							break;
						}
						case 4:
						{
							NetProps.SetPropString(self, ""m_mapName"", ""l4d_SH_Theend4"");
							::SilentHillEndingOverride <- 4;
							break;
						}
						default:
						{
							NetProps.SetPropString(self, ""m_mapName"", this.SilentHillEndingOverride_Original);
							::SilentHillEndingOverride <- 0;
							break;
						}
					}
				}", 0.0, null, null);
				
				local button0 = SpawnEntityFromTable("prop_dynamic", 
				{
					targetname = "SilentHillEndingOverride0"
					origin = "-825.0 -242.0 -1336.0"
					angles = "0.0 270.0 0.0"
					model = "models/props_mill/freightelevatorbutton02.mdl"
					solid = 0
				});
				
				local button1 = SpawnEntityFromTable("prop_dynamic", 
				{
					targetname = "SilentHillEndingOverride1"
					origin = "-800.0 -242.0 -1336.0"
					angles = "0.0 270.0 0.0"
					model = "models/props_mill/freightelevatorbutton02.mdl"
					solid = 0
				});
				
				local button2 = SpawnEntityFromTable("prop_dynamic", 
				{
					targetname = "SilentHillEndingOverride2"
					origin = "-775.0 -242.0 -1336.0"
					angles = "0.0 270.0 0.0"
					model = "models/props_mill/freightelevatorbutton02.mdl"
					solid = 0
				});
				
				local button3 = SpawnEntityFromTable("prop_dynamic", 
				{
					targetname = "SilentHillEndingOverride3"
					origin = "-750.0 -242.0 -1336.0"
					angles = "0.0 270.0 0.0"
					model = "models/props_mill/freightelevatorbutton02.mdl"
					solid = 0
				});
				
				local button4 = SpawnEntityFromTable("prop_dynamic", 
				{
					targetname = "SilentHillEndingOverride4"
					origin = "-725.0 -242.0 -1336.0"
					angles = "0.0 270.0 0.0"
					model = "models/props_mill/freightelevatorbutton02.mdl"
					solid = 0
				});
				
				local usetarget0 = SpawnEntityFromTable("point_script_use_target", 
				{
					model = "SilentHillEndingOverride0"
				});
				
				local usetarget1 = SpawnEntityFromTable("point_script_use_target", 
				{
					model = "SilentHillEndingOverride1"
				});
				
				local usetarget2 = SpawnEntityFromTable("point_script_use_target", 
				{
					model = "SilentHillEndingOverride2"
				});
				
				local usetarget3 = SpawnEntityFromTable("point_script_use_target", 
				{
					model = "SilentHillEndingOverride3"
				});
				
				local usetarget4 = SpawnEntityFromTable("point_script_use_target", 
				{
					model = "SilentHillEndingOverride4"
				});
				
				if(!button0 || !button1 || !button2 || !button3 || !button4 || !usetarget0 || !usetarget1 || !usetarget2 || !usetarget3 || !usetarget4)
					return;
				
				EntityOutputs.AddOutput(usetarget0, "OnUseFinished", "info_changelevel", "RunScriptCode", "this.SilentHillEndingOverride_ForceEnding(0)", 0.0, -1);
				EntityOutputs.AddOutput(usetarget1, "OnUseFinished", "info_changelevel", "RunScriptCode", "this.SilentHillEndingOverride_ForceEnding(1)", 0.0, -1);
				EntityOutputs.AddOutput(usetarget2, "OnUseFinished", "info_changelevel", "RunScriptCode", "this.SilentHillEndingOverride_ForceEnding(2)", 0.0, -1);
				EntityOutputs.AddOutput(usetarget3, "OnUseFinished", "info_changelevel", "RunScriptCode", "this.SilentHillEndingOverride_ForceEnding(3)", 0.0, -1);
				EntityOutputs.AddOutput(usetarget4, "OnUseFinished", "info_changelevel", "RunScriptCode", "this.SilentHillEndingOverride_ForceEnding(4)", 0.0, -1);
				
				EntityOutputs.AddOutput(usetarget0, "OnUseFinished", "SilentHillEndingOverride*", "RunScriptCode", @"NetProps.SetPropInt(self, ""m_Glow.m_iGlowType"", 0);", 0.0, -1);
				EntityOutputs.AddOutput(usetarget1, "OnUseFinished", "SilentHillEndingOverride*", "RunScriptCode", @"NetProps.SetPropInt(self, ""m_Glow.m_iGlowType"", 0);", 0.0, -1);
				EntityOutputs.AddOutput(usetarget2, "OnUseFinished", "SilentHillEndingOverride*", "RunScriptCode", @"NetProps.SetPropInt(self, ""m_Glow.m_iGlowType"", 0);", 0.0, -1);
				EntityOutputs.AddOutput(usetarget3, "OnUseFinished", "SilentHillEndingOverride*", "RunScriptCode", @"NetProps.SetPropInt(self, ""m_Glow.m_iGlowType"", 0);", 0.0, -1);
				EntityOutputs.AddOutput(usetarget4, "OnUseFinished", "SilentHillEndingOverride*", "RunScriptCode", @"NetProps.SetPropInt(self, ""m_Glow.m_iGlowType"", 0);", 0.0, -1);
				
				EntityOutputs.AddOutput(usetarget0, "OnUseFinished", "SilentHillEndingOverride0", "RunScriptCode", @"
				NetProps.SetPropInt(self, ""m_Glow.m_iGlowType"", 2);
				NetProps.SetPropInt(self, ""m_Glow.m_nGlowRange"", 500);
				NetProps.SetPropInt(self, ""m_Glow.m_glowColorOverride"", 0xFFFFFF);
				", 0.1, -1);
				
				EntityOutputs.AddOutput(usetarget1, "OnUseFinished", "SilentHillEndingOverride1", "RunScriptCode", @"
				NetProps.SetPropInt(self, ""m_Glow.m_iGlowType"", 2);
				NetProps.SetPropInt(self, ""m_Glow.m_nGlowRange"", 500);
				NetProps.SetPropInt(self, ""m_Glow.m_glowColorOverride"", 0xFFFFFF);", 0.1, -1);
				
				EntityOutputs.AddOutput(usetarget2, "OnUseFinished", "SilentHillEndingOverride2", "RunScriptCode", @"
				NetProps.SetPropInt(self, ""m_Glow.m_iGlowType"", 2);
				NetProps.SetPropInt(self, ""m_Glow.m_nGlowRange"", 500);
				NetProps.SetPropInt(self, ""m_Glow.m_glowColorOverride"", 0xFFFFFF);", 0.1, -1);
				
				EntityOutputs.AddOutput(usetarget3, "OnUseFinished", "SilentHillEndingOverride3", "RunScriptCode", @"
				NetProps.SetPropInt(self, ""m_Glow.m_iGlowType"", 2);
				NetProps.SetPropInt(self, ""m_Glow.m_nGlowRange"", 500);
				NetProps.SetPropInt(self, ""m_Glow.m_glowColorOverride"", 0xFFFFFF);", 0.1, -1);
				
				EntityOutputs.AddOutput(usetarget4, "OnUseFinished", "SilentHillEndingOverride4", "RunScriptCode", @"
				NetProps.SetPropInt(self, ""m_Glow.m_iGlowType"", 2);
				NetProps.SetPropInt(self, ""m_Glow.m_nGlowRange"", 500);
				NetProps.SetPropInt(self, ""m_Glow.m_glowColorOverride"", 0xFFFFFF);", 0.1, -1);
				
				usetarget0.CanShowBuildPanel(true);
				usetarget0.SetProgressBarFinishTime(1.0);
				usetarget0.SetProgressBarText("Reset to Default");
				
				usetarget1.CanShowBuildPanel(true);
				usetarget1.SetProgressBarFinishTime(1.0);
				usetarget1.SetProgressBarText("Force Ending 1");
				
				usetarget2.CanShowBuildPanel(true);
				usetarget2.SetProgressBarFinishTime(1.0);
				usetarget2.SetProgressBarText("Force Ending 2");
				
				usetarget3.CanShowBuildPanel(true);
				usetarget3.SetProgressBarFinishTime(1.0);
				usetarget3.SetProgressBarText("Force Ending 3");
				
				usetarget4.CanShowBuildPanel(true);
				usetarget4.SetProgressBarFinishTime(1.0);
				usetarget4.SetProgressBarText("Force Ending 4");
				
				if(::SilentHillEndingOverride != 0)
				{
					DoEntFire("info_changelevel", "RunScriptCode", format("this.SilentHillEndingOverride_ForceEnding(%d)", ::SilentHillEndingOverride), 0.0, null, null);
				}
				
				DoEntFire("SilentHillEndingOverride" + ::SilentHillEndingOverride.tostring(), "RunScriptCode", @"
				NetProps.SetPropInt(self, ""m_Glow.m_iGlowType"", 2);
				NetProps.SetPropInt(self, ""m_Glow.m_nGlowRange"", 500);
				NetProps.SetPropInt(self, ""m_Glow.m_glowColorOverride"", 0xFFFFFF);", 0.1, null, null);
				
				delete ::SilentHillEndingOverrideEvents;
			}
		}

		__CollectEventCallbacks(::SilentHillEndingOverrideEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
		
		break;
	}
	case "l4d_sh12_theend": case "l4d_sh_theend2": case "l4d_sh_theend3": case "l4d_sh_theend4":
	{
		local landmark = Entities.FindByName(null, "shfinale*");
		if(!landmark)
			return;
		
		local landmark_name = landmark.GetName();
		local name;
		for(local i = 1; i <= 4; i++)
		{
			name = "shfinale" + i.tostring();
			if(landmark_name != name)
			{
				SpawnEntityFromTable("info_landmark", 
				{
					targetname = name
					origin = landmark.GetOrigin()
				})
			}
		}
		
		break;
	}
}