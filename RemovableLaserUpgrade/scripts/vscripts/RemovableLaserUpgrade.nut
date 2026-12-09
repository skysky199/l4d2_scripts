/*
	Removable Laser Upgrade by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnConsoleCommand");

::RemovableLaserUpgrade <-
{
	Settings = 
	{
		Button = 0
		HoldButton = 0
		
		ChatCmd = "rl"
		
		ConsoleCmd = ""
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("RemovableLaserUpgrade/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Button = 0"
				"HoldButton = 0"
				""
				"ChatCmd = \"rl\""
				""
				"ConsoleCmd = \"\""
			]
			HelperLib.SaveTable("RemovableLaserUpgrade/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in RemovableLaserUpgrade.Settings)
				{
					RemovableLaserUpgrade.Settings[name] = val;
				}
			}
		}
		
		RemovableLaserUpgrade.Settings.Button = RemovableLaserUpgrade.Settings.Button.tointeger();
		RemovableLaserUpgrade.Settings.HoldButton = RemovableLaserUpgrade.Settings.HoldButton.tointeger();
		if(RemovableLaserUpgrade.Settings.Button == 0)
			RemovableLaserUpgrade.Settings.HoldButton = 0;
		
		if(RemovableLaserUpgrade.Settings.ChatCmd)
			RemovableLaserUpgrade.Settings.ChatCmd = RemovableLaserUpgrade.Settings.ChatCmd.tostring();
		else
			RemovableLaserUpgrade.Settings.ChatCmd = "";
			
		if(RemovableLaserUpgrade.Settings.ConsoleCmd)
			RemovableLaserUpgrade.Settings.ConsoleCmd = RemovableLaserUpgrade.Settings.ConsoleCmd.tostring();
		else
			RemovableLaserUpgrade.Settings.ConsoleCmd = "";
		
		delete LoadSettings;
	}
	
	RemoveLaser = function(Player)
	{
		if(!Player.IsSurvivor())
			return;
		
		local Weapon;
		
		local Inventory = {};
		GetInvTable(Player, Inventory);
		
		if("slot0" in Inventory)
		{
			local w = Inventory.slot0;
			local ammotype = HelperLib.GetAmmoType(w);
			local ammo = HelperLib.GetReserveAmmo(w, Player, ammotype);
			if(ammo == 0 && w.Clip1() == 0)
			{
				Weapon = w;
			}
			else
			{
				Weapon = Player.GetActiveWeapon();
			}
		}
		else
		{
			Weapon = Player.GetActiveWeapon();
		}
		
		if(Player.IsImmobilized() || Player.IsDominatedBySpecialInfected() || !(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND))
			return;
		
		local Upgrade = 0;
		if(NetProps.HasProp(Weapon, "m_upgradeBitVec"))
			Upgrade = NetProps.GetPropInt(Weapon, "m_upgradeBitVec");
		
		if(Upgrade & 4)
		{
			local name = UniqueString();
			local pos = Player.GetOrigin();
			local FakeLaserBox = SpawnEntityFromTable("prop_dynamic_override", 
			{
				targetname = name
				origin = pos
				solid = 0
				model = "models/w_models/Weapons/w_laser_sights.mdl"
				rendermode = 0
				spawnflags = 256
			});
			
			if(!FakeLaserBox)
				return;
			
			local FakeButton = SpawnEntityFromTable("point_script_use_target", 
			{
				origin = pos
				model = name
				vscripts = "RemovableLaserUpgrade/point_script_use_target"
			});
			
			if(!FakeButton || !FakeButton.ValidateScriptScope())
			{
				FakeLaserBox.Kill();
				return;
			}
			
			FakeButton.CanShowBuildPanel(false);
			FakeButton.SetProgressBarFinishTime(0.0);
			
			HelperLib.SetEntityGlow(FakeLaserBox, 2, 50, 0, 16777215);
			
			local Scope = FakeButton.GetScriptScope();
			
			Scope.Owner <- Player;
			Scope.Laser <- FakeLaserBox;
			
			NetProps.SetPropInt(Weapon, "m_upgradeBitVec", Upgrade & (~4));
		}
	}
}

::RemovableLaserUpgradeEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		RemovableLaserUpgrade.LoadSettings();
		
		if(RemovableLaserUpgrade.Settings.Button || RemovableLaserUpgrade.Settings.HoldButton)
		{
			IncludeScript("EventLib/OnPlayerRunCmd");
			
			::EventLib.OnPlayerRunCmd.Scanner.RemovableLaserUpgrade <- function (Player, PlayerID, Button)
			{
				if(this.Settings.HoldButton == 0)
				{
					if(Button & this.Settings.Button)
						this.RemoveLaser(Player);
				}
				else if(Button & this.Settings.Button && this.Settings.HoldButton & Player.GetButtonMask())
				{
					this.RemoveLaser(Player);
				}
			}.bindenv(::RemovableLaserUpgrade)
		}
		else
		{
			try
			{
				delete EventLib.OnPlayerRunCmd.Scanner.RemovableLaserUpgrade;
			}
			catch(a)
			{
				
			}
		}
		
		if(RemovableLaserUpgrade.Settings.ChatCmd.len())
		{
			IncludeScript("EventLib/OnChatTriggers");
			
			::EventLib.OnChatTriggers.Player.RemovableLaserUpgrade <- function (Player, PlayerID, args, length, text)
			{
				if(args[0].tolower() == this.Settings.ChatCmd)
				{
					this.RemoveLaser(Player);
				}
			}.bindenv(::RemovableLaserUpgrade)
		}
		else
		{
			try
			{
				delete EventLib.OnChatTriggers.Player.RemovableLaserUpgrade;
			}
			catch(a)
			{
				
			}
		}
		
		if(RemovableLaserUpgrade.Settings.ConsoleCmd.len())
		{
			::EventLib.OnConsoleCommand.Player.RemovableLaserUpgrade <- function(Player, PlayerID, args, length, arg)
			{
				if(args[0].tolower() == this.Settings.ConsoleCmd)
				{
					this.RemoveLaser(Player);
				}
			}.bindenv(::RemovableLaserUpgrade)
		}
		else
		{
			try
			{
				delete EventLib.OnConsoleCommand.Player.RemovableLaserUpgrade;
			}
			catch(a)
			{
				
			}
		}
		
		//RemovableLaserUpgradeEvents.OnGameEvent_round_start_post_nav = function (params){}
		delete ::RemovableLaserUpgradeEvents;
    }
}

__CollectEventCallbacks(::RemovableLaserUpgradeEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);