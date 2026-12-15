/*
	Disable Auto Reload by skysky199 (STEAM_1:0:56199937)
*/

::DisableAutoReload <-
{
	LockedWeapons = []
	LockedCount = 0
	
	Check = function(world)
	{
		local t = Time();
		local NextAttack;
		local weapon, owner;
		for(local i = this.LockedCount - 1; i >= 0; i--)
		{
			weapon = this.LockedWeapons[i];
			if(!weapon.IsValid())
			{
				this.LockedWeapons[i] = this.LockedWeapons[this.LockedCount-1];
				this.LockedCount--;
				this.LockedWeapons.pop();
				continue;
			}
			
			owner = weapon.GetOwnerEntity();
			
			if(owner == null || !owner.IsPlayer())
			{
				NetProps.SetPropFloat(weapon, "m_flNextPrimaryAttack", 0.0);
				
				this.LockedWeapons[i] = this.LockedWeapons[this.LockedCount-1];
				this.LockedCount--;
				this.LockedWeapons.pop();
				continue;
			}
			
			if(weapon.Clip1() > 0)
			{
				local duration = 0.0;
				local view = NetProps.GetPropEntity(owner, "m_hViewModel");
				if(view)
				{
					local seq = NetProps.GetPropInt(view, "m_nLayerSequence");
					if(seq >= 0)
					{
						duration = view.GetSequenceDuration(seq) + NetProps.GetPropFloat(view, "m_flLayerStartTime");
					}
				}
				
				NextAttack = NetProps.GetPropFloat(weapon, "m_flNextSecondaryAttack");
				if(NextAttack < duration)
					NextAttack = duration;
				
				NetProps.SetPropFloat(weapon, "m_flNextPrimaryAttack", NextAttack);
				NetProps.SetPropFloat(owner, "m_flNextAttack", NextAttack);
				
				this.LockedWeapons[i] = this.LockedWeapons[this.LockedCount-1];
				this.LockedCount--;
				this.LockedWeapons.pop();
				
				continue;
			}
			
			if(IsPlayerABot(owner) || owner.GetButtonMask() & 8192)//IN_RELOAD
			{
				local duration = 0.0;
				local view = NetProps.GetPropEntity(owner, "m_hViewModel");
				if(view)
				{
					local seq = NetProps.GetPropInt(view, "m_nLayerSequence");
					if(seq >= 0)
					{
						duration = view.GetSequenceDuration(seq) + NetProps.GetPropFloat(view, "m_flLayerStartTime");
					}
				}
				
				NextAttack = NetProps.GetPropFloat(weapon, "m_flNextSecondaryAttack");
				if(NextAttack < duration)
					NextAttack = duration;
				
				NetProps.SetPropFloat(weapon, "m_flNextPrimaryAttack", NextAttack);
				NetProps.SetPropFloat(owner, "m_flNextAttack", NextAttack);
				
				this.LockedWeapons[i] = this.LockedWeapons[this.LockedCount-1];
				this.LockedCount--;
				this.LockedWeapons.pop();
				
				DoEntFire("!self", "RunScriptCode", "::DisableAutoReload.CheckReload(self)", 0.01, null, weapon);
				continue;
			}
			
			if(owner.GetActiveWeapon() != weapon)
				continue;
			
			NextAttack = NetProps.GetPropFloat(weapon, "m_flNextPrimaryAttack");
			if((NextAttack - t) <= 999.9)
			{
				NetProps.SetPropFloat(weapon, "m_flNextPrimaryAttack", t + 999999.9);
			}
		}
		
		if(this.LockedCount > 0)
			DoEntFire("!self", "RunScriptCode", "::DisableAutoReload.Check(self);", 0.01, null, world);
	}
	
	CheckReload = function(weapon)
	{
		if(weapon.Clip1() > 0)
		{
			return;
		}
		
		local owner = weapon.GetOwnerEntity();
		
		if(owner == null || !owner.IsPlayer() || IsPlayerABot(owner))
		{
			return;
		}
		
		if(owner.GetActiveWeapon() != weapon)
		{
			if(this.LockedWeapons.find(weapon) == null)
			{
				if(this.LockedCount == 0)
					DoEntFire("!self", "RunScriptCode", "::DisableAutoReload.Check(self);", 0.01, null, Entities.First());
					
				this.LockedWeapons.append(weapon);
				this.LockedCount++;
			}
			
			return;
		}
		
		DoEntFire("!self", "RunScriptCode", "::DisableAutoReload.CheckReload(self)", 0.01, null, weapon);
	}
}

::DisableAutoReloadEvents <-
{
	OnGameEvent_weapon_fire = function (params)
	{
		switch(params.weaponid)
		{
			case 1:  // weapon_pistol
			case 2:  // weapon_smg
			case 3:  // weapon_pumpshotgun
			case 4:  // weapon_autoshotgun
			case 5:  // weapon_rifle
			case 6:  // weapon_hunting_rifle
			case 7:  // weapon_smg_silenced
			case 8:  // weapon_shotgun_chrome
			case 9:  // weapon_rifle_desert
			case 10: // weapon_sniper_military
			case 11: // weapon_shotgun_spas
			case 21: // weapon_grenade_launcher
			case 26: // weapon_rifle_ak47
			case 32: // weapon_pistol_magnum
			case 33: // weapon_smg_mp5
			case 34: // weapon_rifle_sg552
			case 35: // weapon_sniper_awp
			case 36: // weapon_sniper_scout
			case 37: // weapon_rifle_m60
				break;
			default:
				return;
		}
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(IsPlayerABot(Player))
			return;
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		
		if(Weapon.Clip1() == 1)
		{
			if(this.LockedWeapons.find(Weapon) == null)
			{
				if(this.LockedCount == 0)
					DoEntFire("!self", "RunScriptCode", "::DisableAutoReload.Check(self);", 0.0, null, Entities.First());
					
				this.LockedWeapons.append(Weapon);
				this.LockedCount++;
			}
		}
	}.bindenv(::DisableAutoReload)
	
	OnGameEvent_weapon_reload = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(IsPlayerABot(Player))
			return;
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		
		if(Weapon.Clip1() == 0)
		{
			DoEntFire("!self", "RunScriptCode", "::DisableAutoReload.CheckReload(self)", 0.01, null, Weapon);
		}
	}.bindenv(::DisableAutoReload)
	
	OnGameEvent_bot_player_replace = function (params)
	{
		local Player = GetPlayerFromUserID(params.player);
		if(!Player)
			return;
		
		local Inv = {};
		GetInvTable(Player, Inv);
		foreach(s, w in Inv)
		{
			if(w.Clip1() == 0 && NetProps.HasProp(w, "m_upgradeBitVec"))
			{
				if(this.LockedWeapons.find(w) == null)
				{
					if(this.LockedCount == 0)
						DoEntFire("!self", "RunScriptCode", "::DisableAutoReload.Check(self);", 0.0, null, Entities.First());
						
					this.LockedWeapons.append(w);
					this.LockedCount++;
				}
			}
		}
	}.bindenv(::DisableAutoReload)
	
	OnGameEvent_item_pickup = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(IsPlayerABot(Player))
			return;
		
		local Inv = {};
		GetInvTable(Player, Inv);
		foreach(s, w in Inv)
		{
			if(w.Clip1() == 0 && NetProps.HasProp(w, "m_upgradeBitVec"))
			{
				if(this.LockedWeapons.find(w) == null)
				{
					if(this.LockedCount == 0)
						DoEntFire("!self", "RunScriptCode", "::DisableAutoReload.Check(self);", 0.0, null, Entities.First());
						
					this.LockedWeapons.append(w);
					this.LockedCount++;
				}
			}
		}
	}.bindenv(::DisableAutoReload)
	
	OnGameEvent_player_use = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(IsPlayerABot(Player))
			return;
		
		local Inv = {};
		GetInvTable(Player, Inv);
		foreach(s, w in Inv)
		{
			if(w.Clip1() == 0 && NetProps.HasProp(w, "m_upgradeBitVec"))
			{
				if(this.LockedWeapons.find(w) == null)
				{
					if(this.LockedCount == 0)
						DoEntFire("!self", "RunScriptCode", "::DisableAutoReload.Check(self);", 0.0, null, Entities.First());
						
					this.LockedWeapons.append(w);
					this.LockedCount++;
				}
			}
		}
	}.bindenv(::DisableAutoReload)
}

__CollectEventCallbacks(::DisableAutoReloadEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);