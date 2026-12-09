/*
	Allow Pickup Identical Item by skysky199 (STEAM_1:0:56199937)
*/


::AllowPickupIdenticalItem <-
{
	LastGive = {}
	
	WeaponIDToName = 
	{
		[14] = "weapon_pipe_bomb",
		[13] = "weapon_molotov",
		[25] = "weapon_vomitjar",
		[12] = "weapon_first_aid_kit",
		[24] = "weapon_defibrillator",
		[31] = "weapon_upgradepack_explosive",
		[30] = "weapon_upgradepack_incendiary",
		[15] = "weapon_pain_pills",
		[23] = "weapon_adrenaline",
	}
}


::AllowPickupIdenticalItemEvents <-
{
	OnGameEvent_item_pickup = function (params)
    {
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		DoEntFire("!self", "RunScriptCode", @"
		local Inv ={};
		GetInvTable(self, Inv);
		
		if(""slot2"" in Inv)
			Inv.slot2.SetClip1(-1);
		if(""slot3"" in Inv)
			Inv.slot3.SetClip1(-1);
		if(""slot4"" in Inv)
			Inv.slot4.SetClip1(-1);
		", 0.0, null, Player);
    }
	
	OnGameEvent_weapon_drop = function (params)
    {
		if("item" in params)
		{
			switch(params.item)
			{
				case "pipe_bomb": case "molotov": case "vomitjar":
				case "first_aid_kit": case "defibrillator": case "upgradepack_explosive": case "upgradepack_incendiary":
				case "pain_pills": case "adrenaline":
				{
					local Weapon = "propid" in params ? EntIndexToHScript(params.propid) : null;
					if(!Weapon)
						return;
					
					if(Weapon.Clip1() == -1)
					{
						Weapon.SetClip1(1);
					}
					break;
				}
			}
		}
	}
	
	OnGameEvent_player_use = function (params)
    {
		local userid = params.userid;
		local Player = GetPlayerFromUserID(userid);
		if(!Player)
			return;
		if((userid in this.LastGive) && (Time() - this.LastGive[userid]) < 0.01)
			return;
		
		local Target = EntIndexToHScript(params.targetid);
		if(!Target)
			return;
		if(Target.GetClassname()[0] != 'w')
			return;
		
		local WeaponID = 0;
		if (NetProps.HasProp(Target, "m_weaponID"))
			WeaponID = NetProps.GetPropInt(Target, "m_weaponID");
		
		if(WeaponID == 0)
			return;
		
		local Name = WeaponID in this.WeaponIDToName ? this.WeaponIDToName[WeaponID] : null;
		if(Name == null)
			return;
		
		local Inv = {};
		GetInvTable(Player, Inv);
		foreach(slot, weapon in Inv)
		{
			if(weapon.GetClassname() == Name)
			{
				local eye = Player.EyeAngles();
				Player.SnapEyeAngles(QAngle(90.0,0.0,0.0));
				Player.DropItem(Name);
				Player.SnapEyeAngles(eye);
				
				DoEntFire("!self", "Use", "", 0.0, Player, Target);
				
				if(Name == "weapon_defibrillator")
				{
					NetProps.SetPropInt(weapon, "m_iWorldModelIndex", NetProps.GetPropInt(weapon, "m_nModelIndex"));
				}
				break;
			}
		}
    }.bindenv(::AllowPickupIdenticalItem)
	
	OnGameEvent_spawner_give_item = function (params)
	{
		this.LastGive[params.userid] <- Time();
		
		local Spawner = EntIndexToHScript(params.spawner);
		if(!Spawner)
			return;
		
		if(NetProps.GetPropInt(Spawner, "m_spawnflags") & 8)
			return;
		
		DoEntFire("!self", "RunScriptCode", @"
		if(NetProps.GetPropInt(self, ""m_itemCount"") == 0)
			self.Kill();
		", 0.1, null, Spawner);
	}.bindenv(::AllowPickupIdenticalItem)
}

__CollectEventCallbacks(::AllowPickupIdenticalItemEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);