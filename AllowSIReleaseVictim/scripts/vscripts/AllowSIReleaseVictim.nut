/*
	Allow SI Release Victim by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnPlayerRunCmd");

::AllowSIReleaseVictim <-
{
	Settings = 
	{
		NextAbility = 
		{
			Smoker = 5.0
			Hunter = 5.0
			Jockey = 5.0
			Charger = 5.0
		}
		NextAttack = 
		{
			Smoker = 3.0
			Hunter = 3.0
			Jockey = 3.0
			Charger = 3.0
		}
		Stamina = 
		{
			Smoker = 4000.0
			Hunter = 4000.0
			Jockey = 4000.0
			Charger = 4000.0
		}
		
		Button = 4
		HoldButton = 0
		
		ConsoleCmd = ""
		BindWithInput = 0
	}
	
	function LoadSettings()
	{
		local table = HelperLib.LoadTable("AllowSIReleaseVictim/Settings");
		
		if(table == null)
		{
			local Array = 
			[
				"NextAbility = "
				"{"
				"	Smoker = 5.0"
				"	Hunter = 5.0"
				"	Jockey = 5.0"
				"	Charger = 5.0"
				"}"
				"NextAttack = "
				"{"
				"	Smoker = 3.0"
				"	Hunter = 3.0"
				"	Jockey = 3.0"
				"	Charger = 3.0"
				"}"
				"Stamina = "
				"{"
				"	Smoker = 4000.0"
				"	Hunter = 4000.0"
				"	Jockey = 4000.0"
				"	Charger = 4000.0"
				"}"
				""
				"Button = 4"
				"HoldButton = 0"
				""
				"ConsoleCmd = \"\""
				"BindWithInput = 0"
			]
			
			HelperLib.SaveTable("AllowSIReleaseVictim/Settings", {}, Array);
		}
		else
		{
			foreach(setting, val in table)
			{
				if (setting in AllowSIReleaseVictim.Settings)
				{
					if(typeof(val) == "table")
					{
						foreach(s, v in val)
						{
							if(s in AllowSIReleaseVictim.Settings[setting])
							{
								AllowSIReleaseVictim.Settings[setting][s] = v.tofloat();
							}
						}
					}
					else
						AllowSIReleaseVictim.Settings[setting] = val;
				}
			}
		}
		
		AllowSIReleaseVictim.Settings.Button = AllowSIReleaseVictim.Settings.Button.tointeger();
		AllowSIReleaseVictim.Settings.HoldButton = AllowSIReleaseVictim.Settings.HoldButton.tointeger();
		
		if(AllowSIReleaseVictim.Settings.ConsoleCmd)
			AllowSIReleaseVictim.Settings.ConsoleCmd = AllowSIReleaseVictim.Settings.ConsoleCmd.tostring();
		else
			AllowSIReleaseVictim.Settings.ConsoleCmd = "";
		
		if(AllowSIReleaseVictim.Settings.ConsoleCmd != "")
		{
			local cmd = AllowSIReleaseVictim.Settings.ConsoleCmd.tolower();
			local func = EventLib.OnPlayerRunCmd.Scanner.AllowSIReleaseVictim;
			
			if(AllowSIReleaseVictim.Settings.BindWithInput)
			{
				EventLib.OnConsoleCommand.Player.AllowSIReleaseVictim <- function(Player, PlayerID, args, length, arg)
				{
					if(args[0].tolower() == cmd)
					{
						if(Player.ValidateScriptScope())
						{
							local scope = Player.GetScriptScope();
							if("ASIRV_Command_Allowed" in scope ? scope.ASIRV_Command_Allowed : true)
							{
								scope.ASIRV_Command_Allowed <- false;
								func(Player, PlayerID, 0, true);
								DoEntFire("!self", "RunScriptCode", "this.ASIRV_Command_Allowed <- true", 0.2, null, Player);
							}
						}
					}
				}
			}
			else
			{
				EventLib.OnConsoleCommand.Player.AllowSIReleaseVictim <- function(Player, PlayerID, args, length, arg)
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

::AllowSIReleaseVictimEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		AllowSIReleaseVictim.LoadSettings();
		
		AllowSIReleaseVictimEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
}

__CollectEventCallbacks(::AllowSIReleaseVictimEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnPlayerRunCmd::Scanner::AllowSIReleaseVictim (Player, PlayerID, Button, ByCMD = false)
{
	if(ByCMD || ((!AllowSIReleaseVictim.Settings.HoldButton || AllowSIReleaseVictim.Settings.HoldButton & Player.GetButtonMask()) && (Button & AllowSIReleaseVictim.Settings.Button)))
	{
		switch(Player.GetZombieType())
		{
			case 1:
			{
				if(NetProps.GetPropEntity(Player, "m_tongueVictim"))
				{
					local GameTime = Time();
					
					Player.Stagger(Vector(0,0,0));
					NetProps.SetPropFloat(Player, "m_staggerTimer.m_timestamp", GameTime);
					
					if(AllowSIReleaseVictim.Settings.NextAbility.Smoker > 0.0)
					{
						local ability = NetProps.GetPropEntity(Player, "m_customAbility");
						if(ability)
						{
							NetProps.SetPropFloat(ability, "m_nextActivationTimer.m_timestamp", GameTime + AllowSIReleaseVictim.Settings.NextAbility.Smoker);
							NetProps.SetPropFloat(ability, "m_nextActivationTimer.m_duration", AllowSIReleaseVictim.Settings.NextAbility.Smoker);
						}
					}
					
					if(AllowSIReleaseVictim.Settings.NextAttack.Smoker > 0.0)
					{
						local weapon = Player.GetActiveWeapon();
						if(weapon)
							NetProps.SetPropFloat(weapon, "m_flNextSecondaryAttack", GameTime + AllowSIReleaseVictim.Settings.NextAttack.Smoker);
					}
					
					NetProps.SetPropFloat(Player, "m_flStamina", AllowSIReleaseVictim.Settings.Stamina.Smoker);
				}
				break;
			}
			case 3:
			{
				if(NetProps.GetPropEntity(Player, "m_pounceVictim"))
				{
					local GameTime = Time();
					
					Player.Stagger(Vector(0,0,0));
					NetProps.SetPropFloat(Player, "m_staggerTimer.m_timestamp", GameTime);
					
					if(AllowSIReleaseVictim.Settings.NextAbility.Hunter > 0.0)
					{
						local ability = NetProps.GetPropEntity(Player, "m_customAbility");
						if(ability)
						{
							NetProps.SetPropFloat(ability, "m_nextActivationTimer.m_timestamp", GameTime + AllowSIReleaseVictim.Settings.NextAbility.Hunter);
							NetProps.SetPropFloat(ability, "m_nextActivationTimer.m_duration", AllowSIReleaseVictim.Settings.NextAbility.Hunter);
						}
					}
					
					if(AllowSIReleaseVictim.Settings.NextAttack.Hunter > 0.0)
					{
						local weapon = Player.GetActiveWeapon();
						if(weapon)
							NetProps.SetPropFloat(weapon, "m_flNextSecondaryAttack", GameTime + AllowSIReleaseVictim.Settings.NextAttack.Hunter);
					}
					
					NetProps.SetPropFloat(Player, "m_flStamina", AllowSIReleaseVictim.Settings.Stamina.Hunter);
				}
				break;
			}
			case 5:
			{
				if(NetProps.GetPropEntity(Player, "m_jockeyVictim"))
				{
					local GameTime = Time();
					
					Player.Stagger(Vector(0,0,0));
					NetProps.SetPropFloat(Player, "m_staggerTimer.m_timestamp", Time());
					
					if(AllowSIReleaseVictim.Settings.NextAbility.Jockey > 0.0)
					{
						local ability = NetProps.GetPropEntity(Player, "m_customAbility");
						if(ability)
						{
							NetProps.SetPropFloat(ability, "m_nextActivationTimer.m_timestamp", GameTime + AllowSIReleaseVictim.Settings.NextAbility.Jockey);
							NetProps.SetPropFloat(ability, "m_nextActivationTimer.m_duration", AllowSIReleaseVictim.Settings.NextAbility.Jockey);
						}
					}
					
					if(AllowSIReleaseVictim.Settings.NextAttack.Jockey > 0.0)
					{
						local weapon = Player.GetActiveWeapon();
						if(weapon)
							NetProps.SetPropFloat(weapon, "m_flNextSecondaryAttack", GameTime + AllowSIReleaseVictim.Settings.NextAttack.Jockey);
					}
					
					NetProps.SetPropFloat(Player, "m_flStamina", AllowSIReleaseVictim.Settings.Stamina.Jockey);
				}
				break;
			}
			case 6:
			{
				if(NetProps.GetPropEntity(Player, "m_pummelVictim"))
				{
					local GameTime = Time();
					
					Player.Stagger(Vector(0,0,0));
					NetProps.SetPropFloat(Player, "m_staggerTimer.m_timestamp", GameTime);
					
					if(AllowSIReleaseVictim.Settings.NextAbility.Charger > 0.0)
					{
						local ability = NetProps.GetPropEntity(Player, "m_customAbility");
						if(ability)
						{
							NetProps.SetPropFloat(ability, "m_nextActivationTimer.m_timestamp", GameTime + AllowSIReleaseVictim.Settings.NextAbility.Charger);
							NetProps.SetPropFloat(ability, "m_nextActivationTimer.m_duration", AllowSIReleaseVictim.Settings.NextAbility.Charger);
						}
					}
					
					if(AllowSIReleaseVictim.Settings.NextAttack.Charger > 0.0)
					{
						local weapon = Player.GetActiveWeapon();
						if(weapon)
							NetProps.SetPropFloat(weapon, "m_flNextSecondaryAttack", GameTime + AllowSIReleaseVictim.Settings.NextAttack.Charger);
					}
					
					NetProps.SetPropFloat(Player, "m_flStamina", AllowSIReleaseVictim.Settings.Stamina.Charger);
				}
				break;
			}
		}
	}
}
