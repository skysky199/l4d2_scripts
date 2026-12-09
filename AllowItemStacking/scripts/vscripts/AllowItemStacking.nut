/*
	Allow Item Stacking by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("WeaponLib/WeaponLib");

::AllowItemStacking <-
{
	Settings = 
	{
		Amount = 
		{
			weapon_molotov = 1
			weapon_pipe_bomb = 1
			weapon_vomitjar = 1
			weapon_first_aid_kit = 1
			weapon_defibrillator = 1
			weapon_upgradepack_explosive = 1
			weapon_upgradepack_incendiary = 1
			weapon_pain_pills = 1
			weapon_adrenaline = 1
		}
		DropWithStack = 1
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("AllowItemStacking/Settings", AllowItemStacking.Settings.len());
		if (Table == null)
		{
			local Array = 
			[
				"Amount = "
				"{"
				"	weapon_molotov = 1"
				"	weapon_pipe_bomb = 1"
				"	weapon_vomitjar = 1"
				"	weapon_first_aid_kit = 1"
				"	weapon_defibrillator = 1"
				"	weapon_upgradepack_explosive = 1"
				"	weapon_upgradepack_incendiary = 1"
				"	weapon_pain_pills = 1"
				"	weapon_adrenaline = 1"
				"}"
				"DropWithStack = 1"
			]
			
			HelperLib.SaveTable("AllowItemStacking/Settings", {}, Array);
		}
		else
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					if(typeof(value) == "table")
					{
						foreach(n, v in value)
						{
							if (n in Settings[name])
								AllowItemStacking.Settings[name][n] = v;
						}
					}
					else
						AllowItemStacking.Settings[name] = value;
				}
			}
		}
		
		Table = clone(AllowItemStacking.Settings.Amount);
		foreach(w, v in Table)
		{
			if(v <= 0)
				delete AllowItemStacking.Settings.Amount[w];
			else
				AllowItemStacking.Settings.Amount[w] = v.tointeger();
		}
		
		AllowItemStacking.Settings.DropWithStack = !!AllowItemStacking.Settings.DropWithStack;
		
		delete LoadSettings;
	}
	
	SpawnerGiving = {}
}

::AllowItemStackingEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		AllowItemStacking.LoadSettings();
		
		AllowItemStackingEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_transitioned = function (params)
    {
		TimerLib.AddTimerByName("AllowItemStacking_Restore", 1.0, function()
		{
			local ent = null;
			local clip1;
			local scope = {};
			while(ent = Entities.FindByClassname(ent, "weapon_*"))
			{
				if(ent.GetClassname() in AllowItemStacking.Settings.Amount)
				{
					clip1 = ent.Clip1();
					if(clip1 > 0)
					{
						clip1 = clip1 >> 8;
						if(clip1 > 0)
						{
							if(ent.ValidateScriptScope())
							{
								scope = ent.GetScriptScope();
								scope.AllowItemStacking_Extra <- clip1;
								ent.SetClip1(-1);
							}
						}
					}
				}
			}
			return false;
		});
    }
	
	OnGameEvent_map_transition = function (params)
	{
		local ent = null;
		local scope = {};
		while(ent = Entities.FindByClassname(ent, "weapon_*"))
		{
			if(ent.ValidateScriptScope())
			{
				scope = ent.GetScriptScope();
				if("AllowItemStacking_Extra" in scope && scope.AllowItemStacking_Extra > 0)
				{
					ent.SetClip1(scope.AllowItemStacking_Extra << 8);
				}
			}
		}
	}
	
	OnGameEvent_molotov_thrown = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		if(!Weapon.ValidateScriptScope())
			return;
		
		local Scope = Weapon.GetScriptScope();
		if("AllowItemStacking_Extra" in Scope && Scope.AllowItemStacking_Extra > 0)
		{
			Scope.AllowItemStacking_Extra--;
			local AmmoType = HelperLib.GetAmmoType(Weapon);
			local Ammo = HelperLib.GetReserveAmmo(Weapon, Player, AmmoType);
			HelperLib.SetReserveAmmo(Weapon, Ammo+1, Player, AmmoType);
		}
	}
	
	OnGameEvent_weapon_fire = function (params)
	{
		switch(params.weaponid)
		{
			case 14://pipebomb
			case 25://green juice
			{
				local Player = GetPlayerFromUserID(params.userid);
				if(!Player)
					return;
				
				local Weapon = Player.GetActiveWeapon();
				if(!Weapon)
					return;
				if(!Weapon.ValidateScriptScope())
					return;
				
				local Scope = Weapon.GetScriptScope();
				if("AllowItemStacking_Extra" in Scope && Scope.AllowItemStacking_Extra > 0)
				{
					TimerLib.AddTimer(0.01, function()
					{
						if(!Player.IsValid() || !Weapon.IsValid())
							return false;
						if(Player.GetActiveWeapon() != Weapon)
							return false;
						
						if(NetProps.GetPropInt(Weapon, "m_bRedraw") > 0)
						{
							Scope.AllowItemStacking_Extra--;
							local AmmoType = HelperLib.GetAmmoType(Weapon);
							local Ammo = HelperLib.GetReserveAmmo(Weapon, Player, AmmoType);
							HelperLib.SetReserveAmmo(Weapon, Ammo+1, Player, AmmoType);
							return false;
						}
						
						return true;
					}, null, TIMER_REPEAT);
				}
				
				break;
			}
		}
	}
	
	OnGameEvent_weapon_drop = function (params)
	{
		if("item" in params && "propid" in params)
		{
			local PlayerID = params.userid;
			local ItemName = params.item;
			local Weapon = EntIndexToHScript(params.propid);
			if(!Weapon)
				return;
			local Scope = Weapon.GetScriptScope();
			local Extra = "AllowItemStacking_Extra" in Scope && Scope.AllowItemStacking_Extra > 0
			
			if(!this.Settings.DropWithStack)
			{
				if(Extra)
				{
					HelperLib.RequestFrame(function()
					{
						local pos = Weapon.GetOrigin();
						local name = "weapon_" + ItemName;
						local vel = Weapon.GetVelocity().Scale(-1.0);
						local ang = Weapon.GetAngles().ToKVString();
						local count = Scope.AllowItemStacking_Extra;
						Scope.AllowItemStacking_Extra = 0;
						local ent;
						local func = ::AllowItemStackingEvents.OnGameEvent_weapon_drop;
						::AllowItemStackingEvents.OnGameEvent_weapon_drop = function(params){};
						
						for(local i = 0; i < count; i++)
						{
							ent = SpawnEntityFromTable(name, 
							{
								origin = pos + Vector(RandomFloat(-10.0, 10.0), RandomFloat(-10.0, 10.0), RandomFloat(-10.0, 10.0))
								angles = ang
							});
							if(ent)
							{
								ent.ApplyAbsVelocityImpulse(vel + Vector(RandomFloat(-100.0, 100.0), RandomFloat(-100.0, 100.0), RandomFloat(-100.0, 100.0)));
								FireGameEvent("weapon_drop", {userid = PlayerID, item = ItemName, propid = ent.GetEntityIndex()});
							}
						}
						
						::AllowItemStackingEvents.OnGameEvent_weapon_drop = func;
					}, null, Weapon);
				}
			}
			
			switch(ItemName)
			{
				case "first_aid_kit":
				case "defibrillator":
				case "upgradepack_explosive":
				case "upgradepack_incendiary":
					break;
				default:
					return;
			}
			
			local Player = GetPlayerFromUserID(PlayerID);
			if(!Player)
				return;
			
			if(Extra)
			{
				local name = "weapon_" + ItemName;
				local pos = Player.GetOrigin();
				
				HelperLib.RequestFrame(function()
				{
					if(Weapon.IsValid())
						return;
					
					Scope.AllowItemStacking_Extra--;
					
					Weapon = SpawnEntityFromTable(name, {origin = pos});
					if(!Weapon)
						return;
					if(Weapon.ValidateScriptScope())
					{
						local new = Weapon.GetScriptScope();
						local old = clone(Scope);
						delete old.self;
						delete old.__vrefs;
						delete old.__vname;
						foreach(a, b in old)
						{
							new[a] <- b;
						}
					}
					
					if(Player.IsValid())
						DoEntFire("!self", "Use", "", 0.0, Player, Weapon);
				});
			}
		}
	}.bindenv(::AllowItemStacking)
	
	OnGameEvent_pills_used = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		if(!Weapon.ValidateScriptScope())
			return;
		
		local Scope = Weapon.GetScriptScope();
		if("AllowItemStacking_Extra" in Scope && Scope.AllowItemStacking_Extra > 0)
		{
			local name = "weapon_pain_pills";
			local pos = Player.GetOrigin();
			
			Scope.AllowItemStacking_Extra--;
			HelperLib.RequestFrame(function()
			{
				if(Weapon.IsValid())
					return;
				
				Weapon = SpawnEntityFromTable(name, {origin = pos});
				if(!Weapon)
					return;
				if(Weapon.ValidateScriptScope())
				{
					local new = Weapon.GetScriptScope();
					local old = clone(Scope);
					delete old.self;
					delete old.__vrefs;
					delete old.__vname;
					foreach(a, b in old)
					{
						new[a] <- b;
					}
				}
				
				if(Player.IsValid())
					DoEntFire("!self", "Use", "", 0.0, Player, Weapon);
			});
		}
	}
	
	OnGameEvent_adrenaline_used = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		if(!Weapon.ValidateScriptScope())
			return;
		
		local Scope = Weapon.GetScriptScope();
		if("AllowItemStacking_Extra" in Scope && Scope.AllowItemStacking_Extra > 0)
		{
			local name = "weapon_adrenaline";
			local pos = Player.GetOrigin();
			
			Scope.AllowItemStacking_Extra--;
			HelperLib.RequestFrame(function()
			{
				if(Weapon.IsValid())
					return;
				
				Weapon = SpawnEntityFromTable(name, {origin = pos});
				if(!Weapon)
					return;
				if(Weapon.ValidateScriptScope())
				{
					local new = Weapon.GetScriptScope();
					local old = clone(Scope);
					delete old.self;
					delete old.__vrefs;
					delete old.__vname;
					foreach(a, b in old)
					{
						new[a] <- b;
					}
				}
				
				if(Player.IsValid())
					DoEntFire("!self", "Use", "", 0.0, Player, Weapon);
			});
		}
	}
	
	OnGameEvent_player_use = function (params)
	{
		local PlayerID = params.userid;
		if(PlayerID in this.SpawnerGiving)
		{
			if(Time() - this.SpawnerGiving[PlayerID] < 0.01)
				return;
		}
		
		local Player = GetPlayerFromUserID(PlayerID);
		local Target = EntIndexToHScript(params.targetid);
		
		if(!Player || !Target)
			return;
		if(Target.GetOwnerEntity())
			return;
		
		local name = Target.GetClassname();
		if(name[0] != 'w')
			return;
		
		local weaponid = WeaponLib.GetWeaponID(Target, false);
		local itemcount = 0;
		if(weaponid)
		{
			itemcount = NetProps.GetPropInt(Target, "m_spawnflags") & 8 ? 999 : NetProps.GetPropInt(Target, "m_itemCount");
			if(itemcount <= 0)
				return;
			
			name = WeaponLib.GetWeaponNameFromID(weaponid);
		}
		
		local amount = this.Settings.Amount;
		if(name && name in amount)
		{
			local Item = null;
			local Inv = {};
			GetInvTable(Player, Inv);
			foreach(slot, weapon in Inv)
			{
				if(weapon.GetClassname() == name)
				{
					Item = weapon;
					break;
				}
			}
			if(!Item)
				return;
			
			if(Target.ValidateScriptScope() && Item.ValidateScriptScope())
			{
				local ItemScope = Item.GetScriptScope();
				if(!("AllowItemStacking_Extra" in ItemScope))
					ItemScope.AllowItemStacking_Extra <- 0;
				
				local Count = amount[name] - ItemScope.AllowItemStacking_Extra;
				if(Count <= 0)
					return;
				
				if(weaponid)
				{
					if(itemcount != 999)
					{
						itemcount--
						if(itemcount > 0)
							NetProps.SetPropInt(Target, "m_itemCount", itemcount);
						else
							Target.Kill()
					}
					
					local Ammo = HelperLib.GetMaxAmmo(Item);
					if(Ammo <= 0)
						Ammo = 1;
					if(Ammo > Count)
						Ammo = Count;
					
					ItemScope.AllowItemStacking_Extra += Ammo;
				}
				else
				{
					local Ammo = NetProps.GetPropInt(Target, "m_iExtraPrimaryAmmo");
					if(Ammo <= 0)
						Ammo = 1;
					
					local Scope = Target.GetScriptScope();
					local remain = -1;
					if("AllowItemStacking_Extra" in Scope)
					{
						remain = Scope.AllowItemStacking_Extra - Count;
						if(remain > 0)
						{
							Ammo += Count;
							Scope.AllowItemStacking_Extra = remain;
						}
						else
						{
							Ammo += Scope.AllowItemStacking_Extra;
							Scope.AllowItemStacking_Extra = 0;
						}
					}
					
					if(Ammo > Count)
						Ammo = Count;
					ItemScope.AllowItemStacking_Extra += Ammo;
					
					if(remain < 0)
						Target.Kill();
				}
			}
		}
	}.bindenv(::AllowItemStacking)
	
	OnGameEvent_spawner_give_item = function (params)
	{
		this[params.userid] <- Time();
	}.bindenv(::AllowItemStacking.SpawnerGiving)
}

__CollectEventCallbacks(::AllowItemStackingEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);