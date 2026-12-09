/*
	Allow Item Pickup When Incapped by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnPlayerRunCmd");
IncludeScript("EventLib/OnConsoleCommand");

::AllowItemPickupWhenIncapped <-
{
	Settings = 
	{
		Button = 524288
		HoldButton = 0
		Range = 100.0
		
		ConsoleCmd = ""
		BindWithInput = 0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("AllowItemPickupWhenIncapped/Settings", AllowItemPickupWhenIncapped.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"Button = 524288"
				"HoldButton = 0"
				"Range = 100.0"
				""
				"ConsoleCmd = \"\""
				"BindWithInput = 0"
			]
			HelperLib.SaveTable("AllowItemPickupWhenIncapped/Settings", {}, Array);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in AllowItemPickupWhenIncapped.Settings)
				{
					AllowItemPickupWhenIncapped.Settings[setting] = val;
				}
			}
		}
		
		AllowItemPickupWhenIncapped.Settings.Button = AllowItemPickupWhenIncapped.Settings.Button.tointeger();
		AllowItemPickupWhenIncapped.Settings.HoldButton = AllowItemPickupWhenIncapped.Settings.HoldButton.tointeger();
		
		if(AllowItemPickupWhenIncapped.Settings.ConsoleCmd)
			AllowItemPickupWhenIncapped.Settings.ConsoleCmd = AllowItemPickupWhenIncapped.Settings.ConsoleCmd.tostring();
		else
			AllowItemPickupWhenIncapped.Settings.ConsoleCmd = "";
		
		if(AllowItemPickupWhenIncapped.Settings.ConsoleCmd != "")
		{
			local cmd = AllowItemPickupWhenIncapped.Settings.ConsoleCmd.tolower();
			local func = EventLib.OnPlayerRunCmd.Scanner.AllowItemPickupWhenIncapped;
			
			if(AllowItemPickupWhenIncapped.Settings.BindWithInput)
			{
				EventLib.OnConsoleCommand.Player.AllowItemPickupWhenIncapped <- function(Player, PlayerID, args, length, arg)
				{
					if(args[0].tolower() == cmd)
					{
						if(Player.ValidateScriptScope())
						{
							local scope = Player.GetScriptScope();
							if("AIPWI_Command_Allowed" in scope ? scope.AIPWI_Command_Allowed : true)
							{
								scope.AIPWI_Command_Allowed <- false;
								func(Player, PlayerID, 0, true);
								DoEntFire("!self", "RunScriptCode", "this.AIPWI_Command_Allowed <- true", 0.2, null, Player);
							}
						}
					}
				}
			}
			else
			{
				EventLib.OnConsoleCommand.Player.AllowItemPickupWhenIncapped <- function(Player, PlayerID, args, length, arg)
				{
					if(args[0].tolower() == cmd)
					{
						func(Player, PlayerID, 0, true);
					}
				}
			}
		}
		
		delete LoadSettings;
	}
}

::AllowItemPickupWhenIncappedEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		AllowItemPickupWhenIncapped.LoadSettings();
		
		AllowItemPickupWhenIncappedEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::AllowItemPickupWhenIncappedEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnPlayerRunCmd.Scanner.AllowItemPickupWhenIncapped <- function(Player, PlayerID, Button, ByCMD = false)
{
	if(!Player.IsIncapacitated())
		return;
	
	if(!ByCMD)
	{
		if(this.Settings.HoldButton)
		{
			if(!((this.Settings.HoldButton & Player.GetButtonMask()) && (Button & this.Settings.Button)))
				return;
		}
		else
		{
			if(!(Button & this.Settings.Button))
				return;
		}
	}
	
	local eyepos = Player.EyePosition();
	local eyevec = Player.EyeAngles().Forward();
	local ent = null;
	local name;
	local type;
	local range = this.Settings.Range;
	
	local entpos, entvec, vec_dot;
	
	local CanSeeOtherEntity = ::HelperLib.CanSeeOtherEntity.bindenv(::HelperLib);
	local BestEntity = null;
	local BestDot = 0.0;
	local BestType = 0;//1 = weapon and upgrade, 2 = button and finale_trigger, 3 = door
	
	while (ent = Entities.FindInSphere(ent, eyepos, range))
	{
		type = 0;
		name = ent.GetClassname();
		
		if(name.find("weapon_") != null || name.find("upgrade_") != null)
		{
			if(ent.GetOwnerEntity())
				continue;
			
			type = 1;
		}
		else if(name.find("_button") != null || name.find("finale") != null)
		{
			type = 2;
		}
		else if(name.find("prop_") != null)
		{
			if(name.find("_door") != null)
			{
				type = 3;
			}
			else if(NetProps.HasProp(ent, "m_isCarryable") && NetProps.GetPropInt(ent, "m_isCarryable") > 0)
			{
				type = 1;
			}
		}
		
		if(type == 0)
			continue;
		
		if(!CanSeeOtherEntity(Player, ent))
			continue;
		
		entpos = ent.GetCenter();
		entvec = entpos - eyepos;
		if(entvec.LengthSqr() <= 0.0)
			continue;
		
		entvec.Norm();
		
		//Perform dot product to get cos(θ), eyevec and entvec must be unit vectors, otherwise their lengths must be included in the calculation.
		vec_dot = eyevec.Dot(entvec);
		
		if(vec_dot >= 0.8)
		{
			if(vec_dot > BestDot)
			{
				BestEntity = ent;
				BestDot = vec_dot;
				BestType = type;
			}
		}
	}
	
	if(BestEntity)
	{
		if(BestType == 3)
		{
			switch(NetProps.GetPropInt(BestEntity, "m_eDoorState"))
			{
				case 0:
				{
					DoEntFire("!self", "OpenAwayFrom", "!activator", 0.0, Player, BestEntity);
					break;
				}
				case 2:
				{
					DoEntFire("!self", "Close", "", 0.0, null, BestEntity);
					break;
				}
			}
		}
		else
		{
			DoEntFire("!self", "Use", "", 0.0, Player, BestEntity);
		}
	}
}.bindenv(::AllowItemPickupWhenIncapped)