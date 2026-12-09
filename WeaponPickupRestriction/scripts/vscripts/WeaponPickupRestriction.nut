/*
	Weapon Pickup Restriction by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("WeaponLib/WeaponLib");

::WeaponPickupRestriction <-
{
	Settings = 
	{
		Rules = 
		{
			weapon_rifle_m60 = ["weapon_grenade_launcher", "weapon_chainsaw"]
			weapon_grenade_launcher = ["weapon_rifle_m60", "weapon_chainsaw"]
			weapon_chainsaw = ["weapon_grenade_launcher", "weapon_rifle_m60"]
		}
		
		Blacklist = 1
		List = []
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("WeaponPickupRestriction/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Rules ="
				"{"
				"	weapon_rifle_m60 = [\"weapon_grenade_launcher\", \"weapon_chainsaw\"]"
				"	weapon_grenade_launcher = [\"weapon_rifle_m60\", \"weapon_chainsaw\"]"
				"	weapon_chainsaw = [\"weapon_grenade_launcher\", \"weapon_rifle_m60\"]"
				"}"
			]
			
			HelperLib.SaveTable("WeaponPickupRestriction/Settings", {}, Array);
		}
		else
		{
			foreach(setting, val in Table)
			{
				if (setting in WeaponPickupRestriction.Settings)
				{
					if(typeof(val) == "table")
					{
						WeaponPickupRestriction.Settings[setting] = val;
					}
				}
			}
		}
		
		Table = clone(WeaponPickupRestriction.Settings.Rules);
		foreach(w, arr in Table)
		{
			local type = typeof(arr);
			if(type == "array")
			{
				foreach(idx, val in arr)
				{
					WeaponPickupRestriction.Settings.Rules[w][idx] = val.tostring();
				}
			}
			else if(type == "table")
			{
				local temp = [];
				foreach(idx, val in arr)
				{
					temp.append(idx.tostring());
				}
				
				WeaponPickupRestriction.Settings.Rules[w] = temp;
			}
			else if(type == "string")
			{
				local temp = [arr];
				WeaponPickupRestriction.Settings.Rules[w] = temp;
			}
			else
			{
				delete WeaponPickupRestriction.Settings.Rule[w];
			}
		}
		
		delete LoadSettings;
	}
	
	function LoadList()
	{
		local Table = HelperLib.LoadTable("WeaponPickupRestriction/PlayerList");
		
		if (Table == null)
		{
			local Array = 
			[
				"Blacklist = 1"
				"List = "
				"["
				"	//\"STEAM_x:x:xxxxxxx\" //example"
				"]"
			]
			
			HelperLib.SaveTable("WeaponPickupRestriction/PlayerList", {}, Array);
		}
		else
		{
			foreach(setting, val in Table)
			{
				if (setting in WeaponPickupRestriction.Settings)
				{
					WeaponPickupRestriction.Settings[setting] = val;
				}
			}
		}
		
		delete LoadList;
	}
	
	CheckInv = function(Player, Weapon, Inv)
	{
		local name1 = Weapon.GetClassname();
		local name2;
		local skip = false;
		
		if (name1 == "weapon_melee")
		{
			local melee = WeaponLib.GetMeleeName(Weapon);
			if(melee in this.Settings.Rules)
			{
				name1 = melee;
				skip = true;
			}
		}
		
		if(skip || name1 in this.Settings.Rules)
		{
			foreach(slot, weapon in Inv)
			{
				if(weapon == Weapon)
					continue;
					
				name2 = weapon.GetClassname();
				if(this.Settings.Rules[name1].find(name2) != null)
				{
					local ammotype = NetProps.GetPropInt(weapon, "m_iPrimaryAmmoType");
					local ammo = NetProps.GetPropIntArray(Player, "m_iAmmo", ammotype);
					
					local eye = Player.EyeAngles();
					Player.SnapEyeAngles(QAngle(90,0,0));
					Player.DropItem(name2);
					Player.SnapEyeAngles(eye);
					
					NetProps.SetPropIntArray(Player, "m_iAmmo", 0, ammotype);
					NetProps.SetPropInt(weapon, "m_iExtraPrimaryAmmo", ammo);
					if(name2 == "weapon_defibrillator")
						NetProps.SetPropInt(weapon, "m_iWorldModelIndex", NetProps.GetPropInt(weapon, "m_nModelIndex"));
				}
				else if(name2 == "weapon_melee")
				{
					name2 = WeaponLib.GetMeleeName(weapon);
					if(!name2)
						continue;
					
					if(this.Settings.Rules[name1].find(name2) != null)
					{
						local eye = Player.EyeAngles();
						Player.SnapEyeAngles(QAngle(90,0,0));
						Player.DropItem("weapon_melee");
						Player.SnapEyeAngles(eye);
					}
					
				}
			}
		}
	}
}

::WeaponPickupRestrictionEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		WeaponPickupRestriction.LoadList();
		WeaponPickupRestriction.LoadSettings();
		
		WeaponPickupRestrictionEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_item_pickup = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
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
		
		HelperLib.RequestFrame(function(scope)
		{
			local classname = "weapon_" + params.item;
			
			local Inv = {};
			GetInvTable(self, Inv);
			
			local Weapon;
			foreach(slot, weapon in Inv)
			{
				if(weapon.GetClassname() == classname)
				{
					Weapon = weapon;
					break;
				}
			}
			
			if(!Weapon)
				return;
			
			scope.CheckInv(self, Weapon, Inv);
		}, this, Player);
	}.bindenv(::WeaponPickupRestriction)
	
	OnGameEvent_player_use = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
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
		
		local Target = EntIndexToHScript(params.targetid);
		if(!Target)
			return;
		
		local name = Target.GetClassname();
		
		if(name[0] != 'w' || name.find("weapon_") == null)
			return;
		
		local Inv = {};
		GetInvTable(Player, Inv);
		
		local Weapon;
		if(name.find("_spawn") != null)
		{
			local classname = WeaponLib.GetWeaponNameFromID(WeaponLib.GetWeaponID(Target));
			if(!classname)
				classname = name;
			
			foreach(slot, weapon in Inv)
			{
				if(weapon.GetClassname() == classname)
				{
					Weapon = weapon;
					break;
				}
			}
		}
		else
		{
			Weapon = Target;
			//Target = null;
		}
		
		if(!Weapon)
			return;
		
		this.CheckInv(Player, Weapon, Inv);
	}.bindenv(::WeaponPickupRestriction)
}

__CollectEventCallbacks(::WeaponPickupRestrictionEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);