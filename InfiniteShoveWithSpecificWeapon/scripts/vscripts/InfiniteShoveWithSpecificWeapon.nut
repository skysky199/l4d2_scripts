/*
	Infinite Shove With Specific Weapon by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("WeaponLib/WeaponLib");
IncludeScript("EventLib/OnPlayerRunCmd");

::InfiniteShoveWithSpecificWeapon <-
{
	Settings = 
	{
		Weapons = 
		[
			"fireaxe"
		]
		
		Blacklist = 1
		List = 
		[
		]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("InfiniteShoveWithSpecificWeapon/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Weapons ="
				"["
				"	\"fireaxe\""
				"]"
				""
				"Blacklist = 1"
				"List =" 
				"["
				"	//\"STEAM_x:x:xxxxxxx\" //example"
				"]"
			]
			HelperLib.SaveTable("InfiniteShoveWithSpecificWeapon/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in InfiniteShoveWithSpecificWeapon.Settings)
				{
					InfiniteShoveWithSpecificWeapon.Settings[name] = val;
				}
			}
		}
		
		if(typeof(InfiniteShoveWithSpecificWeapon.Settings.Weapons) != "array")
		{
			InfiniteShoveWithSpecificWeapon.Settings.Weapons = [];
		}
		
		InfiniteShoveWithSpecificWeapon.Settings.Blacklist = !!InfiniteShoveWithSpecificWeapon.Settings.Blacklist;
		
		if(typeof(InfiniteShoveWithSpecificWeapon.Settings.List) != "array")
		{
			InfiniteShoveWithSpecificWeapon.Settings.List = [];
		}
		
		delete LoadSettings;
	}
	
	min_penalty = 5
}

::InfiniteShoveWithSpecificWeaponEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		InfiniteShoveWithSpecificWeapon.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", @"
		if(HasPlayerControlledZombies())
		{
			::InfiniteShoveWithSpecificWeapon.min_penalty <- Convars.GetFloat(""z_gun_swing_vs_min_penalty"").tointeger();
		}
		else
		{
			::InfiniteShoveWithSpecificWeapon.min_penalty <- Convars.GetFloat(""z_gun_swing_coop_min_penalty"").tointeger();
		}
		", 1.0, null, Entities.First());
		
		InfiniteShoveWithSpecificWeaponEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::InfiniteShoveWithSpecificWeaponEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnPlayerRunCmd.Scanner.InfiniteShoveWithSpecificWeapon <- function(Player, PlayerID, Button)
{
	if(Button & IN_ATTACK2)
	{
		local steamid = Player.GetNetworkIDString();
		if(this.Settings.Blacklist)
		{
			if(this.Settings.List.find(steamid) != null)
				return;
		}
		else
		{
			if(this.Settings.List.find(steamid) == null)
				return;
		}
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		
		local Name = Weapon.GetClassname();
		if(this.Settings.Weapons.find(Name) == null)
		{
			if(Name == "weapon_melee")
			{
				Name = WeaponLib.GetMeleeName(Weapon);
				if(this.Settings.Weapons.find(Name) == null)
					return;
			}
			else
				return;
		}
		
		NetProps.SetPropInt(Player, "m_iShovePenalty", this.min_penalty);
		NetProps.SetPropFloat(Player, "m_flNextShoveTime", NetProps.GetPropFloat(Weapon, "m_flNextSecondaryAttack"));
		
		TimerLib.AddTimer(0.1, function(penalty)
		{
			if(!Player.IsValid())
				return false;
			if(Player.GetActiveWeapon() != Weapon)
				return false;
			if(!(Player.GetButtonMask() & IN_ATTACK2))
				return false;
			
			NetProps.SetPropInt(Player, "m_iShovePenalty", penalty);
			return true;
		}, this.min_penalty, TIMER_REPEAT);
	}
}.bindenv(::InfiniteShoveWithSpecificWeapon)