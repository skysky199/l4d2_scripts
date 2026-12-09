/*
	Remove Upgrades Limit with Ammo Check by skysky199 (STEAM_1:0:56199937)
*/
/*
::RemoveUpgradesLimit <-
{	
}
*/
::RemoveUpgradesLimitEvents <-
{
	OnGameEvent_upgrade_pack_added = function (params)
	{
		local Upgrade = EntIndexToHScript(params.upgradeid);
		if(!Upgrade)
			return;
		if(!NetProps.HasProp(Upgrade, "m_iUsedBySurvivorsMask"))
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Inv = {};
		GetInvTable(Player, Inv);
		local Weapon = "slot0" in Inv ? Inv.slot0 : null;
		if(!Weapon)
			return;
		
		if(!Upgrade.ValidateScriptScope())
			return;
		
		local Scope = Upgrade.GetScriptScope();
		if(!("RUL_CheckUpgradeAmmo" in Scope))
		{
			Scope.RUL_Data <- []
			Scope.RUL_Count <- 0
			Scope.RUL_CheckUpgradeAmmo <- function()
			{
				local data;
				local weapon;
				local owner;
				local character;
				for(local i = this.RUL_Count-1; i >= 0; i--)
				{
					data = RUL_Data[i];
					weapon = data.weapon;
					owner = data.owner;
					character = data.character;
					if(!weapon.IsValid() || !owner.IsValid())
					{
						NetProps.SetPropInt(self, "m_iUsedBySurvivorsMask", NetProps.GetPropInt(self, "m_iUsedBySurvivorsMask") & (~character));
						this.RUL_Count--;
						this.RUL_Data.remove(i);
					}
					else if(weapon.GetOwnerEntity() != owner)
					{
						NetProps.SetPropInt(self, "m_iUsedBySurvivorsMask", NetProps.GetPropInt(self, "m_iUsedBySurvivorsMask") & (~character));
						this.RUL_Count--;
						this.RUL_Data.remove(i);
					}
					else
					{
						if(NetProps.GetPropInt(weapon, "m_nUpgradedPrimaryAmmoLoaded") <= 0)
						{
							NetProps.SetPropInt(self, "m_iUsedBySurvivorsMask", NetProps.GetPropInt(self, "m_iUsedBySurvivorsMask") & (~character));
							this.RUL_Count--;
							this.RUL_Data.remove(i);
						}
					}
				}
				
				if(this.RUL_Count > 0)
					DoEntFire("!self", "RunScriptCode", "this.RUL_CheckUpgradeAmmo()", 0.1, null, self);
				else
				{
					delete this.RUL_Data;
					delete this.RUL_Count;
					delete this.RUL_CheckUpgradeAmmo;
				}
			}
			
			DoEntFire("!self", "RunScriptCode", "this.RUL_CheckUpgradeAmmo()", 0.1, null, Upgrade);
		}
		
		Scope.RUL_Data.append(
		{
			weapon = Weapon
			owner = Player
			character = 1 << NetProps.GetPropInt(Player, "m_survivorCharacter")
		});
		Scope.RUL_Count++;
	}
}

__CollectEventCallbacks(::RemoveUpgradesLimitEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);