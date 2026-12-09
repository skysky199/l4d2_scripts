/*
	Drop Secondary Weapon On Death by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("WeaponLib/WeaponLib");
IncludeScript("HelperLib/HelperLib");
IncludeScript("CacheLib/Inventory");

::DropSecondaryWeapon <-
{
	Revive = {}//This is required, since defibrillator_used is fired after item_pickup
}

::DropSecondaryWeaponEvents <-
{
	OnGameEvent_player_death = function (params)
	{
		if (!("userid" in params))
			return;
			
		local Player = GetPlayerFromUserID(params.userid);
		if (!Player)
			return;
		if (!Player.IsSurvivor())
			return;
		
		if (!(params.userid in CacheLib.Inventory))
			return;
		if (!("slot1" in CacheLib.Inventory[params.userid]))
			return;
			
		local SecWeapon = CacheLib.Inventory[params.userid].slot1;
		if (!SecWeapon.IsValid())
			return;
		if (HelperLib.GetOwner(SecWeapon) != Player)
			return;
		
		local Weapon;
		local IsDual = false;
		local WeaponSkin = HelperLib.GetSkin(SecWeapon);
		local WeaponName = SecWeapon.GetClassname();
		local Name = WeaponName.slice(7, WeaponName.len());
		local SpawnPos = Player.EyePosition();
		local Velocity = Player.EyeAngles().Forward()*90.0;
		
		if (WeaponName[7] == 'm')
		{
			WeaponName = WeaponLib.GetMeleeName(SecWeapon);
			
			if (WeaponName == null)
				return;
				
			Weapon = SpawnEntityFromTable("weapon_melee", 
			{
				origin = SpawnPos,
				count = 1,
				melee_script_name = WeaponName,
			});
		}
		else if (WeaponName[7] == 'c')
		{
			Weapon = SpawnEntityFromTable(WeaponName, 
			{
				origin = SpawnPos,
				count = 1,
			});
		}
		else
		{
			IsDual = NetProps.GetPropInt(SecWeapon, "m_isDualWielding");
			
			Weapon = SpawnEntityFromTable(WeaponName, 
			{
				origin = SpawnPos,
				count = 1,
			});
		}
		
		if (Weapon)
		{
			HelperLib.SetSkin(Weapon, WeaponSkin);
			Weapon.ApplyAbsVelocityImpulse(Velocity);
			
			if (IsDual)
			{
				Weapon.SetClip1(SecWeapon.Clip1() >> 1);
				
				Weapon = SpawnEntityFromTable(WeaponName, 
				{
					origin = SpawnPos,
					count = 1,
				});
				
				if (Weapon)
				{
					HelperLib.SetSkin(Weapon, WeaponSkin);
					Weapon.ApplyAbsVelocityImpulse(Velocity);
					Weapon.SetClip1(SecWeapon.Clip1() >> 1);
				}
			}
			else
				Weapon.SetClip1(SecWeapon.Clip1());
			
			SecWeapon.ValidateScriptScope();
			Weapon.ValidateScriptScope();
			
			local scope_old = clone(SecWeapon.GetScriptScope());
			local scope = Weapon.GetScriptScope();
			
			delete scope_old.self;
			delete scope_old.__vname;
			delete scope_old.__vrefs;
			
			foreach(a, b in scope_old)
			{
				scope[a] <- b;
			}
			
			SecWeapon.Kill();
			FireGameEvent("weapon_drop", {userid = params.userid, item = Name, propid = Weapon.GetEntityIndex(), splitscreenplayer = 0});
			DropSecondaryWeapon.Revive[params.userid] <- Weapon;
		}
	}
	
	OnGameEvent_defibrillator_used = function (params)
	{
		if (params.subject in DropSecondaryWeapon.Revive)
		{
			local Player = GetPlayerFromUserID(params.subject);
			if(!Player)
				return;
				
			local SecWeapon = DropSecondaryWeapon.Revive[params.subject];
			delete DropSecondaryWeapon.Revive[params.subject];
			if (!SecWeapon.IsValid())
				return;
			
			if (!HelperLib.GetOwner(SecWeapon))
			{
				SecWeapon.SetOrigin(Player.GetCenter());
				DoEntFire("!self", "Use", "", 0.0, Player, SecWeapon);
			}
		}
	}
	
	OnGameEvent_player_bot_replace = function (params)
	{
		if (params.player in DropSecondaryWeapon.Revive)
		{
			DropSecondaryWeapon.Revive[params.bot] <- DropSecondaryWeapon.Revive[params.player];
			delete DropSecondaryWeapon.Revive[params.player];
		}
	}
	OnGameEvent_bot_player_replace = function (params)
	{
		if (params.bot in DropSecondaryWeapon.Revive)
		{
			DropSecondaryWeapon.Revive[params.player] <- DropSecondaryWeapon.Revive[params.bot];
			delete DropSecondaryWeapon.Revive[params.bot];
		}
	}
}

__CollectEventCallbacks(::DropSecondaryWeaponEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);