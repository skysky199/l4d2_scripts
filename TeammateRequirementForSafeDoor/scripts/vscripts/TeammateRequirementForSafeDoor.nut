/*
	Teammate Requirement for Safe Door by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::TeammateRequirementForSafeDoor <-
{
	Settings = 
	{
		Threshold = 4
	}
	
	function LoadSettings()
	{
		local table = HelperLib.LoadTable("TeammateRequirementForSafeDoor/Settings");
		
		if(table == null)
		{
			local Array = 
			[
				"Threshold = 4"
			]
			
			HelperLib.SaveTable("TeammateRequirementForSafeDoor/Settings", {}, Array);
		}
		else
		{
			foreach(setting, val in table)
			{
				if (setting in TeammateRequirementForSafeDoor.Settings)
					TeammateRequirementForSafeDoor.Settings[setting] = val;
			}
		}
		
		delete LoadSettings;
	}
	
	IsSurvivorAmountValid = function(pos)
	{
		local total = 0;
		local count = 0;
		
		foreach(player in HelperLib.GetSurvivors())
		{
			total++;
			if(player.IsDead() || player.IsDying())
			{
				count++;
			}
			else if ((pos - player.GetOrigin()).LengthSqr() <= 250000.0)
			{
				count++;
			}
		}
		
		if(total < TeammateRequirementForSafeDoor.Settings.Threshold)
			return count >= total;
		else
			return count >= TeammateRequirementForSafeDoor.Settings.Threshold;
	}
}

::TeammateRequirementForSafeDoorEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		TeammateRequirementForSafeDoor.LoadSettings();
		
		if(TeammateRequirementForSafeDoor.Settings.Threshold <= 1)
		{
			delete ::TeammateRequirementForSafeDoor;
			delete ::TeammateRequirementForSafeDoorEvents;
			return;
		}
		
		local Door = null;
		while(Door = Entities.FindByClassname(Door, "prop_door_rotating_checkpoint"))
		{
			if(GetFlowPercentForPosition(Door.GetOrigin(), false) <= 80.0)
				continue;
			
			local MasterDoor = NetProps.GetPropEntity(Door, "m_hMaster");
			if(MasterDoor)
			{
				DoEntFire("!self", "Open", "", 0.0, null, MasterDoor);
				DoEntFire("!self", "Close", "", 0.1, null, MasterDoor);
				if(MasterDoor.ValidateScriptScope())
				{
					MasterDoor.GetScriptScope().RDR_OnFullyClosed <- function()
					{
						DoEntFire("!self", "SetSpeed", "0.0", 0.01, null, caller);
						DoEntFire("!self", "Open", "0.0", 0.1, null, caller);
						caller.DisconnectOutput("OnFullyClosed", "RDR_OnFullyClosed");
					}
					
					MasterDoor.ConnectOutput("OnFullyClosed", "RDR_OnFullyClosed");
				}
			}
			
			DoEntFire("!self", "Open", "", 0.0, null, Door);
			DoEntFire("!self", "Close", "", 0.1, null, Door);
			if(Door.ValidateScriptScope())
			{
				Door.GetScriptScope().RDR_OnFullyClosed <- function()
				{
					DoEntFire("!self", "SetSpeed", "0.0", 0.01, null, caller);
					DoEntFire("!self", "Open", "0.0", 0.1, null, caller);
					caller.DisconnectOutput("OnFullyClosed", "RDR_OnFullyClosed");
				}
				
				Door.ConnectOutput("OnFullyClosed", "RDR_OnFullyClosed");
			}
		}
		
		TeammateRequirementForSafeDoorEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_player_use = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Door = EntIndexToHScript(params.targetid);
		if(!Door)
			return;
		if(!NetProps.HasProp(Door, "m_bLocked"))
			return;
		if(Door.GetClassname().len() <= 20) //prop_door_rotating_checkpoint
			return;
		
		local pos = Door.GetOrigin();
		if(GetFlowPercentForPosition(Door.GetOrigin(), false) <= 80.0)
			return;
		
		local MasterDoor = NetProps.GetPropEntity(Door, "m_hMaster");
		if(MasterDoor)
			Door = MasterDoor;
		
		if(TeammateRequirementForSafeDoor.IsSurvivorAmountValid(Door.GetOrigin()))
		{
			delete ::TeammateRequirementForSafeDoorEvents;
			DoEntFire("!self", "SetSpeed", "200.0", 0.0, null, Door);
			DoEntFire("!self", "Close", "", 0.0, null, Door);
			DoEntFire("!self", "OpenAwayFrom", "!activator", 0.01, Player, Door);
		}
	}
	
	OnGameEvent_player_entered_checkpoint = function (params)
	{
		if("userid" in params)
		{
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			
			local pos = Player.GetOrigin();
			if(IsPlayerABot(Player) && NetProps.GetPropInt(Player, "m_iTeamNum") == 2 && GetFlowPercentForPosition(pos, false) >= 80.0)
			{
				local Door;
				if("door" in params)
					Door = EntIndexToHScript(params.door);
				else
					Door = Entities.FindByClassnameNearest("prop_door_rotating_checkpoint", pos, 500.0);
				
				if(Door)
				{
					if(TeammateRequirementForSafeDoor.IsSurvivorAmountValid(Door.GetOrigin()))
					{
						delete ::TeammateRequirementForSafeDoorEvents;
						DoEntFire("!self", "SetSpeed", "200.0", 0.0, null, Door);
						DoEntFire("!self", "Close", "", 0.0, null, Door);
						//DoEntFire("!self", "OpenAwayFrom", "!activator", 0.01, Player, Door);
						return;
					}
				}
				
				local player = null;
				while(player = Entities.FindByClassname(player, "player"))
				{
					if(player != Player)
					{
						Player.SetOrigin(player.GetOrigin());
						break;
					}
				}
			}
		}
	}
}

__CollectEventCallbacks(::TeammateRequirementForSafeDoorEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);