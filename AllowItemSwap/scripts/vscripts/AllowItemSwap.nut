/*
	Allow Item Swap by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
//IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnPlayerRunCmd");

::AllowItemSwap <-
{
	Settings = 
	{
		Button = 524288
		HoldButton = 0
		
		Swap = 
		{
			weapon_pipe_bomb = ["weapon_molotov"]
			weapon_molotov = ["weapon_vomitjar"]
			weapon_vomitjar = ["weapon_pipe_bomb"]
			
			weapon_first_aid_kit = ["weapon_defibrillator"]
			weapon_defibrillator = ["weapon_upgradepack_explosive"]
			weapon_upgradepack_explosive = ["weapon_upgradepack_incendiary"]
			weapon_upgradepack_incendiary = ["weapon_first_aid_kit"]
			
			weapon_pain_pills = ["weapon_adrenaline"]
			weapon_adrenaline = ["weapon_pain_pills"]
		}
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("AllowItemSwap/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Button = 524288"
				"HoldButton = 0"
				""
				"Swap = "
				"{"
				"	weapon_pipe_bomb = [\"weapon_molotov\"]"
				"	weapon_molotov = [\"weapon_vomitjar\"]"
				"	weapon_vomitjar = [\"weapon_pipe_bomb\"]"
				""	
				"	weapon_first_aid_kit = [\"weapon_defibrillator\"]"
				"	weapon_defibrillator = [\"weapon_upgradepack_explosive\"]"
				"	weapon_upgradepack_explosive = [\"weapon_upgradepack_incendiary\"]"
				"	weapon_upgradepack_incendiary = [\"weapon_first_aid_kit\"]"
				""	
				"	weapon_pain_pills = [\"weapon_adrenaline\"]"
				"	weapon_adrenaline = [\"weapon_pain_pills\"]"
				"}"
			]
			HelperLib.SaveTable("AllowItemSwap/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in AllowItemSwap.Settings)
				{
					AllowItemSwap.Settings[name] = val;
				}
			}
		}
		
		AllowItemSwap.Settings.Button = AllowItemSwap.Settings.Button.tointeger();
		AllowItemSwap.Settings.HoldButton = AllowItemSwap.Settings.HoldButton.tointeger();
		
		foreach(from, to in AllowItemSwap.Settings.Swap)
		{
			if(typeof(to) == "array")
			{
				foreach(idx, t in to)
					AllowItemSwap.Settings.Swap[from][idx] = (t == null ? "" : t.tostring());
			}
			else if(typeof(to) == "table")
			{
				local new = [];
				foreach(t in to)
					new.append(t.tostring());
				AllowItemSwap.Settings.Swap[from] = new;
			}
			else
			{
				AllowItemSwap.Settings.Swap[from] = [to.tostring()];
			}
		}
		
		delete LoadSettings;
	}
}

::AllowItemSwapEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		AllowItemSwap.LoadSettings();
		
		AllowItemSwapEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::AllowItemSwapEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnPlayerRunCmd.Scanner.AllowItemSwap <- function(Player, PlayerID, Button)
{
	if(!(Button & this.Settings.Button))
		return;
	if(this.Settings.HoldButton && !(this.Settings.HoldButton & Player.GetButtonMask()))
		return;
	
	local Weapon = Player.GetActiveWeapon();
	if(!Weapon)
		return;
	
	local FromName = Weapon.GetClassname();
	if(!this.Settings.Swap.rawin(FromName))
		return;
	
	local swap = this.Settings.Swap[FromName];
	local len = swap.len();
	local ToName = swap[RandomInt(0, len-1)];
	
	if(ToName == FromName)
		return;
	
	local AmmoType = HelperLib.GetAmmoType(Weapon);
	switch(AmmoType)
	{
		case 16: //backpack items
		case 15: case 18: //medicine
		case 1: case 2: //pistols
		{
			break;
		}
		default:
		{
			local Ammo = HelperLib.GetReserveAmmo(Weapon, Player, AmmoType);
			if(Ammo <= 0)
				return;
			break;
		}
	}
	
	HelperLib.DropItemNoFireEvents(Player, FromName);
	Weapon.Kill();
	
	if(ToName != "")
	{
		Player.GiveItem(ToName);
		Player.SwitchToItem(ToName);
	}
}.bindenv(::AllowItemSwap)

