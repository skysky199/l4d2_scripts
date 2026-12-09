/*
	Chainsaw Drop Patch by skysky199 (STEAM_1:0:56199937)
*/

/*
::ChainsawDropPatch <-
{
	
}
*/

::ChainsawDropPatchEvents <-
{
	OnGameEvent_weapon_fire = function (params)
	{
		if(params.weaponid != 20)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		if(Weapon.Clip1() == 0)
		{
			local Inv = {};
			GetInvTable(Player, Inv);
			if("slot0" in Inv && Inv.slot0 != Weapon)
				Player.SwitchToItem(Inv.slot0.GetClassname());
			else if("slot1" in Inv && Inv.slot1 != Weapon)
				Player.SwitchToItem(Inv.slot1.GetClassname());
			else if("slot2" in Inv && Inv.slot2 != Weapon)
				Player.SwitchToItem(Inv.slot2.GetClassname());
			else if("slot3" in Inv && Inv.slot3 != Weapon)
				Player.SwitchToItem(Inv.slot3.GetClassname());
			else if("slot4" in Inv && Inv.slot4 != Weapon)
				Player.SwitchToItem(Inv.slot4.GetClassname());
			else
				NetProps.SetPropEntity(Player, "m_hActiveWeapon", null);
			
			NetProps.SetPropEntity(Weapon, "m_hOwner", null);
			NetProps.SetPropEntity(Weapon, "m_Collision.m_nSolidType", 0);
			
			if(Weapon.ValidateScriptScope())
			{
				local Scope = Weapon.GetScriptScope();

				Scope.CDP_ZeroClip <- true;
			}
			
			Weapon.SetClip1(1);
		}
	}
	
	OnGameEvent_player_use = function (params)
	{
		local Weapon = "targetid" in params ? EntIndexToHScript(params.targetid) : null;
		if(!Weapon)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(Weapon.GetOwnerEntity() != Player)
			return;
		
		if(Weapon.ValidateScriptScope())
		{
			local Scope = Weapon.GetScriptScope();
			if("CDP_ZeroClip" in Scope && Weapon.Clip1() == 1)
			{
				//Drop and re-pick up to prevent sounds from playing.
				Weapon.SetClip1(-1);
				Player.DropItem("weapon_chainsaw");
				NetProps.SetPropEntity(Weapon, "m_Collision.m_nSolidType", 0);
				
				DoEntFire("!self", "Use", "", 0.0, Player, Weapon);
				DoEntFire("!activator", "RunScriptCode", @"
				local Inv = {};
				GetInvTable(self, Inv);
				if(""slot0"" in Inv && Inv.slot0 != caller)
					self.SwitchToItem(Inv.slot0.GetClassname());
				else if(""slot1"" in Inv && Inv.slot1 != caller)
					self.SwitchToItem(Inv.slot1.GetClassname());
				else if(""slot2"" in Inv && Inv.slot2 != caller)
					self.SwitchToItem(Inv.slot2.GetClassname());
				else if(""slot3"" in Inv && Inv.slot3 != caller)
					self.SwitchToItem(Inv.slot3.GetClassname());
				else if(""slot4"" in Inv && Inv.slot4 != caller)
					self.SwitchToItem(Inv.slot4.GetClassname());
				else
					NetProps.SetPropEntity(self, ""m_hActiveWeapon"", null);", 0.0, Player, Weapon);
				DoEntFire("!self", "RunScriptCode", "NetProps.SetPropEntity(self, \"m_hOwner\", null);NetProps.SetPropEntity(self, \"m_Collision.m_nSolidType\", 0);self.SetClip1(1);", 0.0, null, Weapon);
			}
		}
	}
	
	OnGameEvent_revive_success = function (params)
	{
		local Player = GetPlayerFromUserID(params.subject);
		if(!Player)
			return;
		
		DoEntFire("!self", "RunScriptCode", @"
		local Inv = {};
		GetInvTable(self, Inv);
		
		foreach(slot, weapon in Inv)
		{
			if(weapon.ValidateScriptScope())
			{
				if(""CDP_ZeroClip"" in weapon.GetScriptScope())
				{
					::ChainsawDropPatchEvents.OnGameEvent_player_use({userid = self.GetPlayerUserId(), targetid = weapon.GetEntityIndex()});
				}
			}
		}", 0.0, null, Player);
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(params.team != 2)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		DoEntFire("!self", "RunScriptCode", @"
		local Inv = {};
		GetInvTable(self, Inv);
		
		foreach(slot, weapon in Inv)
		{
			if(weapon.ValidateScriptScope())
			{
				if(""CDP_ZeroClip"" in weapon.GetScriptScope())
				{
					NetProps.SetPropEntity(weapon, ""m_hOwner"", null);
					NetProps.SetPropEntity(weapon, ""m_Collision.m_nSolidType"", 0);
				}
			}
		}
		", 0.01, null, Player);
	}
	
	OnGameEvent_map_transition = function (params)
	{
		ChainsawDropPatchEvents.OnGameEvent_player_team = function(params){};
		ChainsawDropPatchEvents.OnGameEvent_revive_success = function(params){};
		
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsSurvivor())
			{
				if(player.IsIncapacitated())
				{
					local health = player.GetHealth();
					player.ReviveFromIncap();
					
					local Chainsaw = false;
					local Inv = {};
					GetInvTable(player, Inv);
					
					foreach(slot, weapon in Inv)
					{
						if(weapon.ValidateScriptScope())
						{
							if("CDP_ZeroClip" in weapon.GetScriptScope())
							{
								NetProps.SetPropEntity(weapon, "m_hOwner", player);
								weapon.SetClip1(1);
								Chainsaw = true;
							}
						}
					}
					if(!Chainsaw)
					{
						NetProps.SetPropInt(player, "m_isIncapacitated", 1);
						player.SetHealth(health);
					}
				}
				else
				{
					local Inv = {};
					GetInvTable(player, Inv);
					
					foreach(slot, weapon in Inv)
					{
						if(weapon.ValidateScriptScope())
						{
							if("CDP_ZeroClip" in weapon.GetScriptScope())
							{
								NetProps.SetPropEntity(weapon, "m_hOwner", player);
							}
						}
					}
				}
				
			}
		}
	}
}

__CollectEventCallbacks(::ChainsawDropPatchEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);