/*
	Admin System Give Patch by skysky199 (STEAM_1:0:56199937)
*/

::AdminSystemGivePatch <-
{
	IsMelee = function (name)
	{
		local Melee =
		[
			"weapon_baseball_bat"
			"weapon_cricket_bat"
			"weapon_crowbar"
			"weapon_electric_guitar"
			"weapon_fireaxe"
			"weapon_frying_pan"
			"weapon_golfclub"
			"weapon_katana"
			"weapon_knife"
			"weapon_machete"
			"weapon_pitchfork"
			"weapon_shovel"
			"weapon_tonfa"
			"weapon_chainsaw"
		]
		
		for (local i = 0; i < Melee.len(); i++)
		{
			if (name == Melee[i])
				return true;
		}
		return false;
	}
	
	DropEquipped = function(Player, WeaponName)
	{
		if (AdminSystemGivePatch.IsMelee(WeaponName))
			return -1;
			
		local Inventory = Player.GetHeldItems();
		
		if ("slot0" in Inventory)
		{
			if (WeaponName == Inventory.slot0.GetClassname())
				return 0;
		}
		if ("slot1" in Inventory)
		{
			if (WeaponName == Inventory.slot1.GetClassname())
				return 1;
		}
		if ("slot2" in Inventory)
		{
			if (WeaponName == Inventory.slot2.GetClassname())
				return 2;
		}
		if ("slot3" in Inventory)
		{
			if (WeaponName == Inventory.slot3.GetClassname())
				return 3;
		}
		if ("slot4" in Inventory)
		{
			if (WeaponName == Inventory.slot4.GetClassname())
				return 4;
		}
		if ("slot5" in Inventory)
		{
			if (WeaponName == Inventory.slot5.GetClassname())
				return 5;
		}
			
		return -1;
	}
	
}

::AdminSystemGivePatchEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		if ("AdminSystem" in getroottable())
		{
			AdminSystem.GiveCmd <- function ( player, args )
			{
				local Survivor = GetArgument(1);
				local Weapon = GetArgument(2);
				local Skin = GetArgument(3);
				local LookingSurvivor = player.GetLookingEntity();
				local Target = Utils.GetPlayerFromName(GetArgument(1));

				if (!AdminSystem.IsPrivileged( player ))
					return;
				
				Survivor = Survivor.tolower();
				local DropItem = -1;
				
				if ( Skin != null )
				{
					if ( Skin >= "0" )
						Skin = Skin.tointeger();
					
					if ( Survivor == "!picker" )
					{
						if ( LookingSurvivor != null && LookingSurvivor.GetClassname() == "player" && LookingSurvivor.GetPlayerType() == Z_SURVIVOR )
						{
							if ((DropItem = AdminSystemGivePatch.DropEquipped(LookingSurvivor, "weapon_" + Weapon.tolower())) != -1)
							{
								if (DropItem == 0)
								{
									LookingSurvivor.SwitchTo("weapon_" + Weapon.tolower());
									local ActiveWeapon = LookingSurvivor.GetActiveWeapon();
									local WeaponAmmo = NetProps.GetPropIntArray(LookingSurvivor, "m_iAmmo", NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
									LookingSurvivor.Drop(DropItem);
									NetProps.SetPropIntArray(LookingSurvivor, "m_iAmmo", WeaponAmmo, NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
								}
								else if (DropItem == 1 && Weapon.tolower() == "pistol")
								{
									if (LookingSurvivor.HasDualPistols())
										LookingSurvivor.Drop(DropItem);
								}
								else
									LookingSurvivor.Drop(DropItem);
							}
							LookingSurvivor.Give(Weapon, Skin);
						}
						else
							return;
					}
					else
					{
						if ( Survivor == "all" )
						{
							foreach(survivor in Players.AliveSurvivors())
							{
								if ((DropItem = AdminSystemGivePatch.DropEquipped(survivor, "weapon_" + Weapon.tolower())) != -1)
								{
									if (DropItem == 0)
									{
										survivor.SwitchTo("weapon_" + Weapon.tolower());
										local ActiveWeapon = survivor.GetActiveWeapon();
										local WeaponAmmo = NetProps.GetPropIntArray(survivor, "m_iAmmo", NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
										survivor.Drop(DropItem);
										NetProps.SetPropIntArray(survivor, "m_iAmmo", WeaponAmmo, NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
									}
									else if (DropItem == 1 && Weapon.tolower() == "pistol")
									{
										if (survivor.HasDualPistols())
											survivor.Drop(DropItem);
									}
									else
										survivor.Drop(DropItem);
								}
								survivor.Give(Weapon, Skin);
							}
						}
						else if ( Survivor == "l4d1" )
						{
							foreach(survivor in Players.L4D1Survivors())
							{
								if ((DropItem = AdminSystemGivePatch.DropEquipped(survivor, "weapon_" + Weapon.tolower())) != -1)
								{
									if (DropItem == 0)
									{
										survivor.SwitchTo("weapon_" + Weapon.tolower());
										local ActiveWeapon = survivor.GetActiveWeapon();
										local WeaponAmmo = NetProps.GetPropIntArray(survivor, "m_iAmmo", NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
										survivor.Drop(DropItem);
										NetProps.SetPropIntArray(survivor, "m_iAmmo", WeaponAmmo, NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
									}
									else if (DropItem == 1 && Weapon.tolower() == "pistol")
									{
										if (survivor.HasDualPistols())
											survivor.Drop(DropItem);
									}
									else
										survivor.Drop(DropItem);
								}
								survivor.Give(Weapon, Skin);
							}
						}
						else if ( Survivor == "bots" )
						{
							foreach(survivor in Players.AliveSurvivorBots())
							{
								if ((DropItem = AdminSystemGivePatch.DropEquipped(survivor, "weapon_" + Weapon.tolower())) != -1)
								{
									if (DropItem == 0)
									{
										survivor.SwitchTo("weapon_" + Weapon.tolower());
										local ActiveWeapon = survivor.GetActiveWeapon();
										local WeaponAmmo = NetProps.GetPropIntArray(survivor, "m_iAmmo", NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
										survivor.Drop(DropItem);
										NetProps.SetPropIntArray(survivor, "m_iAmmo", WeaponAmmo, NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
									}
									else if (DropItem == 1 && Weapon.tolower() == "pistol")
									{
										if (survivor.HasDualPistols())
											survivor.Drop(DropItem);
									}
									else
										survivor.Drop(DropItem);
								}
								survivor.Give(Weapon, Skin);
							}
						}
						else
						{
							if ( !Target )
								return;
							
							if ((DropItem = AdminSystemGivePatch.DropEquipped(Target, "weapon_" + Weapon.tolower())) != -1)
							{
								if (DropItem == 0)
								{
									Target.SwitchTo("weapon_" + Weapon.tolower());
									local ActiveWeapon = Target.GetActiveWeapon();
									local WeaponAmmo = NetProps.GetPropIntArray(Target, "m_iAmmo", NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
									Target.Drop(DropItem);
									NetProps.SetPropIntArray(Target, "m_iAmmo", WeaponAmmo, NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
								}
								else if (DropItem == 1 && Weapon.tolower() == "pistol")
								{
									if (Target.HasDualPistols())
										Target.Drop(DropItem);
								}
								else
									Target.Drop(DropItem);
							}
							Target.Give(Weapon, Skin);
						}
					}
				}
				else
				{
					if ( Weapon != null )
					{
						if ( Survivor == "!picker" )
						{
							if ( LookingSurvivor != null && LookingSurvivor.GetClassname() == "player" && LookingSurvivor.GetPlayerType() == Z_SURVIVOR )
							{
								if ((DropItem = AdminSystemGivePatch.DropEquipped(LookingSurvivor, "weapon_" + Weapon.tolower())) != -1)
								{
									if (DropItem == 0)
									{
										LookingSurvivor.SwitchTo("weapon_" + Weapon.tolower());
										local ActiveWeapon = LookingSurvivor.GetActiveWeapon();
										local WeaponAmmo = NetProps.GetPropIntArray(LookingSurvivor, "m_iAmmo", NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
										LookingSurvivor.Drop(DropItem);
										NetProps.SetPropIntArray(LookingSurvivor, "m_iAmmo", WeaponAmmo, NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
									}
									else if (DropItem == 1 && Weapon.tolower() == "pistol")
									{
										if (LookingSurvivor.HasDualPistols())
												LookingSurvivor.Drop(DropItem);
									}
									else
										LookingSurvivor.Drop(DropItem);
								}
								LookingSurvivor.Give(Weapon);
							}
							else
								return;
						}
						else
						{
							if ( Survivor == "all" )
							{
								foreach(survivor in Players.AliveSurvivors())
								{
									if ((DropItem = AdminSystemGivePatch.DropEquipped(survivor, "weapon_" + Weapon.tolower())) != -1)
									{
										if (DropItem == 0)
										{
											survivor.SwitchTo("weapon_" + Weapon.tolower());
											local ActiveWeapon = survivor.GetActiveWeapon();
											local WeaponAmmo = NetProps.GetPropIntArray(survivor, "m_iAmmo", NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
											survivor.Drop(DropItem);
											NetProps.SetPropIntArray(survivor, "m_iAmmo", WeaponAmmo, NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
										}
										else if (DropItem == 1 && Weapon.tolower() == "pistol")
										{
											if (survivor.HasDualPistols())
												survivor.Drop(DropItem);
										}
										else
											survivor.Drop(DropItem);
									}
									survivor.Give(Weapon);
								}
							}
							else if ( Survivor == "l4d1" )
							{
								foreach(survivor in Players.L4D1Survivors())
								{
									if ((DropItem = AdminSystemGivePatch.DropEquipped(survivor, "weapon_" + Weapon.tolower())) != -1)
									{
										if (DropItem == 0)
										{
											survivor.SwitchTo("weapon_" + Weapon.tolower());
											local ActiveWeapon = survivor.GetActiveWeapon();
											local WeaponAmmo = NetProps.GetPropIntArray(survivor, "m_iAmmo", NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
											survivor.Drop(DropItem);
											NetProps.SetPropIntArray(survivor, "m_iAmmo", WeaponAmmo, NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
										}
										else if (DropItem == 1 && Weapon.tolower() == "pistol")
										{
											if (survivor.HasDualPistols())
												survivor.Drop(DropItem);
										}
										else
											survivor.Drop(DropItem);
									}
									survivor.Give(Weapon);
								}
							}
							else if ( Survivor == "bots" )
							{
								foreach(survivor in Players.AliveSurvivorBots())
								{
									if ((DropItem = AdminSystemGivePatch.DropEquipped(survivor, "weapon_" + Weapon.tolower())) != -1)
									{
										if (DropItem == 0)
										{
											survivor.SwitchTo("weapon_" + Weapon.tolower());
											local ActiveWeapon = survivor.GetActiveWeapon();
											local WeaponAmmo = NetProps.GetPropIntArray(survivor, "m_iAmmo", NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
											survivor.Drop(DropItem);
											NetProps.SetPropIntArray(survivor, "m_iAmmo", WeaponAmmo, NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
										}
										else if (DropItem == 1 && Weapon.tolower() == "pistol")
										{
											if (survivor.HasDualPistols())
												survivor.Drop(DropItem);
										}
										else
											survivor.Drop(DropItem);
									}
									survivor.Give(Weapon);
								}
							}
							else
							{
								if ( Weapon >= "0" && Weapon <= "99" )
								{
									if ((DropItem = AdminSystemGivePatch.DropEquipped(player, "weapon_" + Survivor.tolower())) != -1)
									{
										if (DropItem == 0)
										{
											player.SwitchTo("weapon_" + Survivor.tolower());
											local ActiveWeapon = player.GetActiveWeapon();
											local WeaponAmmo = NetProps.GetPropIntArray(player, "m_iAmmo", NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
											player.Drop(DropItem);
											NetProps.SetPropIntArray(player, "m_iAmmo", WeaponAmmo, NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
										}
										else if (DropItem == 1 && Survivor.tolower() == "pistol")
										{
											if (player.HasDualPistols())
												player.Drop(DropItem);
										}
										else
											player.Drop(DropItem);
									}
									player.Give(Survivor, Weapon.tointeger());
								}
								else
								{
									if ( !Target )
										return;
										
									if ((DropItem = AdminSystemGivePatch.DropEquipped(Target, "weapon_" + Weapon.tolower())) != -1)
									{
										if (DropItem == 0)
										{
											Target.SwitchTo("weapon_" + Weapon.tolower());
											local ActiveWeapon = Target.GetActiveWeapon();
											local WeaponAmmo = NetProps.GetPropIntArray(Target, "m_iAmmo", NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
											Target.Drop(DropItem);
											NetProps.SetPropIntArray(Target, "m_iAmmo", WeaponAmmo, NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
										}
										else if (DropItem == 1 && Weapon.tolower() == "pistol")
										{
											if (Target.HasDualPistols())
												Target.Drop(DropItem);
										}
										else
											Target.Drop(DropItem);
									}
									Target.Give(Weapon);
								}
							}
						}
					}
					else
					{
						if ((DropItem = AdminSystemGivePatch.DropEquipped(player, "weapon_" + Survivor.tolower())) != -1)
						{
							if (DropItem == 0)
							{
								player.SwitchTo("weapon_" + Survivor.tolower());
								local ActiveWeapon = player.GetActiveWeapon();
								local WeaponAmmo = NetProps.GetPropIntArray(player, "m_iAmmo", NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
								player.Drop(DropItem);
								NetProps.SetPropIntArray(player, "m_iAmmo", WeaponAmmo, NetProps.GetPropInt(ActiveWeapon, "m_iPrimaryAmmoType"));
							}
							else if (DropItem == 1 && Survivor.tolower() == "pistol")
							{
								if (player.HasDualPistols())
									player.Drop(DropItem);
							}
							else
								player.Drop(DropItem);
						}
						player.Give(Survivor);
					}
				}
			}
		}
	}
}

__CollectEventCallbacks(::AdminSystemGivePatchEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);