/*
	No Fast Healing on Map Transition by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D2] No Map Transition Fast Healing
*	Author	:	little_froy
*	Descrp	:	Interrupt healing on map transition by changing weapon.
*	Link	:	https://forums.alliedmods.net/showthread.php?p=2831042
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=little_froy
*/

IncludeScript("HelperLib/HelperLib");

::NoFastHealingOnMapTransition <-
{
	Settings = 
	{
		Blacklist = 1
		List =
		[
			//"STEAM_1:0:56199937"
		]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("NoFastHealingOnMapTransition/Settings");
		if (Table == null)
		{
			local Array = 
			[
				"Blacklist = 1"
				"List ="
				"["
				"	//\"STEAM_x:x:xxxxxxx\" //example"
				"]"
			]
			HelperLib.SaveTable("NoFastHealingOnMapTransition/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in NoFastHealingOnMapTransition.Settings)
				{
					NoFastHealingOnMapTransition.Settings[name] = val;
				}
			}
		}
		
		NoFastHealingOnMapTransition.Settings.Blacklist = !!NoFastHealingOnMapTransition.Settings.Blacklist;
		if(typeof(NoFastHealingOnMapTransition.Settings.List) != "array")
			NoFastHealingOnMapTransition.Settings.List = [];
		
		delete LoadSettings;
	}
}

::NoFastHealingOnMapTransitionEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		NoFastHealingOnMapTransition.LoadSettings();
		
		NoFastHealingOnMapTransitionEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_map_transition = function (params)
    {
		local steamid;
		local kit;
		local inv = {};
		
		foreach(player in HelperLib.GetAliveSurvivorHumans())
		{
			steamid = player.GetNetworkIDString();
			if(NoFastHealingOnMapTransition.Settings.Blacklist)
			{
				if(NoFastHealingOnMapTransition.Settings.List.find(steamid) != null)
					continue;
			}
			else
			{
				if(NoFastHealingOnMapTransition.Settings.List.find(steamid) == null)
					continue;
			}
			
			if(NetProps.GetPropInt(player, "m_iCurrentUseAction") == 1)//Healing
			{
				kit = player.GetActiveWeapon();
				inv.clear();
				GetInvTable(player, inv);
				
				foreach(slot, weapon in inv)
				{
					if(weapon != kit)
					{
						player.SwitchToItem(weapon.GetClassname());
						player.SwitchToItem("weapon_first_aid_kit");
						break;
					}
				}
			}
		}
    }
}

__CollectEventCallbacks(::NoFastHealingOnMapTransitionEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);