/*
	Spawn Tank On Cola Pickup by skysky199 (STEAM_1:0:56199937)
*/

/*
::SpawnTankOnColaPickup <-
{
	
}
*/

::SpawnTankOnColaPickupEvents <-
{
	OnGameEvent_item_pickup = function (params)
    {
		if(params.item != "cola_bottles")
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		if(Weapon.GetClassname() != "weapon_cola_bottles")
			return;
		if(!Weapon.ValidateScriptScope())
			return;
		
		local Scope = Weapon.GetScriptScope();
		if("SpawnTankOnColaPickup_Used" in Scope)
			return;
		Scope.SpawnTankOnColaPickup_Used <- true;
		
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsSurvivor() || player.IsDead() || player.IsDying() || player.IsIncapacitated())
				continue;
			
			if(player.GetZombieType() == 8)
				return;
		}
		
		local DOTable = DirectorScript.GetDirectorOptions();
		local TankLimit = null;
		local cm_TankLimit = null;
		
		if("TankLimit" in DOTable)
			TankLimit = DOTable.TankLimit;
		if("cm_TankLimit" in DOTable)
			cm_TankLimit = DOTable.cm_TankLimit;
		
		DOTable.TankLimit <- 789;
		DOTable.cm_TankLimit <- 789;
		
		ZSpawn({type = 8});
		
		if(DOTable.TankLimit == 789)
		{
			if(TankLimit == null)
				delete DOTable.TankLimit;
			else
				DOTable.TankLimit = TankLimit;
		}
		
		if(DOTable.cm_TankLimit == 789)
		{
			if(cm_TankLimit == null)
				delete DOTable.cm_TankLimit;
			else
				DOTable.cm_TankLimit = cm_TankLimit;
		}
    }
}

__CollectEventCallbacks(::SpawnTankOnColaPickupEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);