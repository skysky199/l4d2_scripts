/*
	Uncommon Infected Headshot Instant Kill by skysky199 (STEAM_1:0:56199937)
*/

/*
m_Gender = 
-1: Unknow         0: Tank/Unknow            1: L4D2 male CI/male SI     2: L4D2 female CI/female SI/Witch
 3: Bill           4: Zoey                   5: Francis                  6: Louis
 7: Nick           8: Rochelle               9: Coach                   10: Ellis     
11: Ceda          12: Mudman                13: Roadcrew                14: Fallen Survivor       
15: Riot          16: Clown                 17: Jimmy                   19: Witch bride
20:	L4D1 police   21: L4D1 male CI          22: L4D1 female CI
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");

::UncommonHeadshot <-
{
	Settings = 
	{
		Riot = true
		FallenSurvivor = true
		Jimmy = true
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("UncommonHeadshot/Settings");
		
		if (Table == null)
		{
			HelperLib.SaveTable("UncommonHeadshot/Settings", Settings);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in UncommonHeadshot.Settings)
				{
					UncommonHeadshot.Settings[name] = value;
				}
			}
		}
		
		if(UncommonHeadshot.Settings.FallenSurvivor)
			UncommonHeadshot.Targets.append(14);
		if(UncommonHeadshot.Settings.Jimmy)
			UncommonHeadshot.Targets.append(17);
		if(UncommonHeadshot.Settings.Riot)
			UncommonHeadshot.Targets.append(15);
		
		delete LoadSettings;
	}
	
	Targets = []
}

::UncommonHeadshotEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		UncommonHeadshot.LoadSettings();
		
		delete UncommonHeadshot.Settings;
		
		if(!UncommonHeadshot.Targets.len())
		{
			delete EventLib.OnTakeDamage.Common.UncommonHeadshot;
			delete ::UncommonHeadshot;
		}
		
		delete ::UncommonHeadshotEvents;
	}
}

__CollectEventCallbacks(::UncommonHeadshotEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Common.UncommonHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_HEADSHOT) || Damage < 1.0 || !Weapon)
		return;
	
	local Gender = NetProps.GetPropInt(Victim, "m_Gender");
	if(this.Targets.find(Gender) == null)
		return;
	
	HelperLib.KillInfected(Victim, DamageType, AttackerPlayer ? AttackerPlayer : AttackerEntity);
}.bindenv(::UncommonHeadshot)

if("OnTakeDamage_Post" in ::EventLib && "UncommonHeadshot" in ::EventLib.OnTakeDamage_Post.Common)
	delete ::EventLib.OnTakeDamage_Post.Common.UncommonHeadshot;