/*
	Stagger Away From Danger by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D & L4D2] Push Away From Danger - Acid and Fire
*	Author	:	SilverShot
*	Descrp	:	Pushes bots or players away from fires and spitter acid.
*	Link	:	https://forums.alliedmods.net/showthread.php?p=2823630
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=Silvers
*/

IncludeScript("HelperLib/HelperLib");

::StaggerAwayFromDanger <-
{
	Settings = 
	{
		DamageTypes = 3
		Targets = 3
		OnlyOnce = 0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("StaggerAwayFromDanger/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"DamageTypes = 3"
				"Targets = 3"
				"OnlyOnce = 0"
			]
			HelperLib.SaveTable("StaggerAwayFromDanger/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in StaggerAwayFromDanger.Settings)
				{
					StaggerAwayFromDanger.Settings[name] = val;
				}
			}
		}
		
		StaggerAwayFromDanger.Settings.DamageTypes = StaggerAwayFromDanger.Settings.DamageTypes.tointeger();
		StaggerAwayFromDanger.Settings.Targets = StaggerAwayFromDanger.Settings.Targets.tointeger();
		StaggerAwayFromDanger.Settings.OnlyOnce = !!StaggerAwayFromDanger.Settings.OnlyOnce;
		
		delete LoadSettings;
	}
}

::StaggerAwayFromDangerEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		StaggerAwayFromDanger.LoadSettings();
		
		StaggerAwayFromDangerEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_hurt = function (params)
    {
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(!Player.IsSurvivor() || Player.IsIncapacitated())
			return;
		switch(this.Targets & 3)
		{
			case 3:
				break;
			case 1:
			{
				if(!IsPlayerABot(Player))
					return;
				break;
			}
			case 2:
			{
				if(IsPlayerABot(Player))
					return;
				break;
			}
			default:
				return;
		}
		
		local type = "type" in params ? params.type : 0;
		
		if(((this.DamageTypes & 1) && ((type & DMG_BURN) && !(type & DMG_BULLET))) || ((this.DamageTypes & 2) && (type & DMG_RADIATION)))
		{
			local Attacker = "attackerentid" in params ? EntIndexToHScript(params.attackerentid) : null;
			if(!Attacker)
				return;
			
			if(this.OnlyOnce)
			{
				if(Attacker.ValidateScriptScope())
				{
					local Scope = Attacker.GetScriptScope();
					if(!("StaggerAwayFromDanger_Staggered" in Scope))
						Scope.StaggerAwayFromDanger_Staggered <- [];
					
					if(Scope.StaggerAwayFromDanger_Staggered.find(Player) != null)
						return;
					
					Scope.StaggerAwayFromDanger_Staggered.append(Player);
				}
			}
			
			//Player.GetOrigin() + (Attacker.GetOrigin() - Player.GetOrigin())
			Player.Stagger(Attacker.GetOrigin());
		}
    }.bindenv(::StaggerAwayFromDanger.Settings)
}

__CollectEventCallbacks(::StaggerAwayFromDangerEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);