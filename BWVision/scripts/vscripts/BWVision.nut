/*
	Black and White Vision by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnConsoleCommand");

::BWVision <-
{
	Settings = 
	{
		AllowedInLast = 0
		
		Button = 0
		HoldButton = 0
		
		ChatCmd = "bw"
		
		ConsoleCmd = ""
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("BWVision/Settings", BWVision.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"AllowedInLast = 0"
				""
				"Button = 0"
				"HoldButton = 0"
				""
				"ChatCmd = \"bw\""
				""
				"ConsoleCmd = \"\""
			]
			HelperLib.SaveTable("BWVision/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in BWVision.Settings)
				{
					BWVision.Settings[name] = val;
				}
			}
		}
		
		BWVision.Settings.Button = BWVision.Settings.Button.tointeger();
		BWVision.Settings.HoldButton = BWVision.Settings.HoldButton.tointeger();
		
		if(BWVision.Settings.ChatCmd != null)
			BWVision.Settings.ChatCmd = BWVision.Settings.ChatCmd.tostring();
		else
			BWVision.Settings.ChatCmd = "";
		
		if(BWVision.Settings.ConsoleCmd != null)
			BWVision.Settings.ConsoleCmd = BWVision.Settings.ConsoleCmd.tostring();
		else
			BWVision.Settings.ConsoleCmd = "";
		
		delete LoadSettings;
	}
	
	ToggleBlackWhite = function(Player)
	{
		if(!Player.IsSurvivor())
			return;
		if(!this.Settings.AllowedInLast && Player.IsOnThirdStrike())
			return;
		
		local Status = NetProps.GetPropInt(Player, "m_bIsOnThirdStrike");
		if(Status)
		{
			NetProps.SetPropInt(Player, "m_bIsOnThirdStrike", 0);
		}
		else
		{
			NetProps.SetPropInt(Player, "m_bIsOnThirdStrike", 1);
		}
	}
	
	Wait = {}
}

::BWVisionEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		BWVision.LoadSettings();
		
		if(BWVision.Settings.Button || BWVision.Settings.HoldButton)
		{
			IncludeScript("EventLib/OnPlayerRunCmd");
			
			::EventLib.OnPlayerRunCmd.Scanner.BWVision <- function (Player, PlayerID, Button)
			{
				if(this.Settings.HoldButton == 0)
				{
					if(Button & this.Settings.Button)
					{
						this.ToggleBlackWhite(Player);
					}
				}
				else if(Button & this.Settings.Button && this.Settings.HoldButton & Player.GetButtonMask())
				{
					this.ToggleBlackWhite(Player);
				}
			}.bindenv(::BWVision)
		}
		else
		{
			try
			{
				delete ::EventLib.OnPlayerRunCmd.Scanner.BWVision;
			}
			catch(aaaa)
			{
			}
		}
		
		if(BWVision.Settings.ChatCmd != "")
		{
			IncludeScript("EventLib/OnChatTriggers");
			
			::EventLib.OnChatTriggers.Player.BWVision <- function (Player, PlayerID, args, length, text)
			{
				if(args[0].tolower() == this.Settings.ChatCmd)
				{
					this.ToggleBlackWhite(Player);
				}
			}.bindenv(::BWVision)
		}
		else
		{
			try
			{
				delete ::EventLib.OnChatTriggers.Player.BWVision;
			}
			catch(aaaa)
			{
			}
		}
		
		if(BWVision.Settings.ConsoleCmd != "")
		{
			::EventLib.OnConsoleCommand.Player.BWVision <- function(Player, PlayerID, args, length, arg)
			{
				if(args[0].tolower() == this.Settings.ConsoleCmd)
				{
					if(PlayerID in this.Wait)
						return;
					
					this.ToggleBlackWhite(Player);
					
					this.Wait[PlayerID] <- true;
					TimerLib.AddTimer(0.2, function(scope)
					{
						if(PlayerID in scope.Wait)
							delete scope.Wait[PlayerID];
						
						return false;
					}, this);
				}
			}.bindenv(::BWVision)
		}
		else
		{
			try
			{
				delete EventLib.OnConsoleCommand.Player.BWVision;
			}
			catch(a)
			{
				
			}
		}
		
		//BWVisionEvents.OnGameEvent_round_start_post_nav = function (params){}
		delete ::BWVisionEvents;
    }
}

__CollectEventCallbacks(::BWVisionEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);