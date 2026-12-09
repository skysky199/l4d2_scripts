/*
	Cutscene No Damage by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");

/*
*	Original SourceMod script:
*	Name	:	[L4D1/2] Cutscenes No Damage
*	Author	:	HarryPotter (fbef0102)
*	Descrp	:	Survivors won't take any damage when server is playing map cutscenes.
*	Link	:	https://github.com/fbef0102/L4D1_2-Plugins/blob/master/l4d_cutscene_nodamage/scripting/l4d_cutscene_nodamage.sp
*	Plugins	:	https://github.com/fbef0102/L4D1_2-Plugins
*/

::CutsceneNoDamage <-
{
	Settings = 
	{
		Blacklist = 1
		List = []
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("CutsceneNoDamage/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Blacklist = 1"
				"List ="
				"["
				"	//\"q_ancienttown\" //Home Town map 1"
				"]"
			]
			HelperLib.SaveTable("CutsceneNoDamage/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in CutsceneNoDamage.Settings)
				{
					CutsceneNoDamage.Settings[name] = val;
				}
			}
		}
		
		try
		{
			foreach(a, b in CutsceneNoDamage.Settings.List)
			{
				CutsceneNoDamage.Settings.List[a] = b.tostring().tolower();
			}
		}
		catch(a)
		{
			CutsceneNoDamage.Settings.List = [];
		}
		
		delete LoadSettings;
	}
	
	ViewControls = []
	ProtectTime = {}
}

::CutsceneNoDamageEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		CutsceneNoDamage.LoadSettings();
		
		try
		{
			delete ::EventLib.OnTakeDamage.Survivor.CutsceneNoDamage;
		}
		catch(aaa)
		{
		}
		
		if(CutsceneNoDamage.Settings.Blacklist)
		{
			if(CutsceneNoDamage.Settings.List.find(Director.GetMapName().tolower()) != null)
			{
				delete ::CutsceneNoDamage;
				delete ::CutsceneNoDamageEvents;
				return;
			}
		}
		else
		{
			if(CutsceneNoDamage.Settings.List.find(Director.GetMapName().tolower()) == null)
			{
				delete ::CutsceneNoDamage;
				delete ::CutsceneNoDamageEvents;
				return;
			}
		}
		
		delete CutsceneNoDamage.Settings;
		
		local ent = null;
		while(ent = Entities.FindByClassname(ent, "point_viewcontrol*"))
		{
			CutsceneNoDamage.ViewControls.append(ent);
		}
		
		if(CutsceneNoDamage.ViewControls.len())
		{
			::EventLib.OnTakeDamage.Survivor.CutsceneNoDamage <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
			{
				local view = NetProps.GetPropEntity(Victim, "m_hViewEntity");
				if(!view)
				{
					if(VictimID in this.ProtectTime)
					{
						if(this.ProtectTime[VictimID] > Time())
						{
							damagetable.DamageDone = 0.0;
						}
					}
					return;
				}
				
				if(this.ViewControls.find(view) != null)
				{
					this.ProtectTime[VictimID] <- Time() + 1.5;
					damagetable.DamageDone = 0.0;
				}
				else if(VictimID in this.ProtectTime)
				{
					if(this.ProtectTime[VictimID] > Time())
					{
						damagetable.DamageDone = 0.0;
					}
				}
			}.bindenv(::CutsceneNoDamage)
		}
		else
		{
			delete ::CutsceneNoDamage;
		}
		
		delete ::CutsceneNoDamageEvents;
    }
}

__CollectEventCallbacks(::CutsceneNoDamageEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);