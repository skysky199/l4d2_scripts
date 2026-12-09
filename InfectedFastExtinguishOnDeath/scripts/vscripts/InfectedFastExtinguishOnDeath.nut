/*
	Infected Fast Extinguish On Death by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnDeath");

::InfectedFastExtinguishOnDeath <-
{
	Settings = 
	{
		FastExtinguish = 3
		FastRagdoll = 1
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("InfectedFastExtinguishOnDeath/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"FastExtinguish = 3"
				"FastRagdoll = 1"
			]
			
			HelperLib.SaveTable("InfectedFastExtinguishOnDeath/Settings", {}, Array);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in InfectedFastExtinguishOnDeath.Settings)
				{
					InfectedFastExtinguishOnDeath.Settings[setting] = val.tointeger();
				}
			}
		}
		
		switch(InfectedFastExtinguishOnDeath.Settings.FastExtinguish & 3)
		{
			case 0:
			{
				delete EventLib.OnDeath.Specials_Tank.InfectedFastExtinguishOnDeath;
				
				if(InfectedFastExtinguishOnDeath.Settings.FastRagdoll == 1)
				{
					EventLib.OnDeath.Common.InfectedFastExtinguishOnDeath <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
							DoEntFire("!self", "BecomeRagdoll", "", 0.0, null, Victim);
					}
					EventLib.OnDeath.Witch.InfectedFastExtinguishOnDeath <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
							DoEntFire("!self", "BecomeRagdoll", "", 0.0, null, Victim);
					}
				}
				else if(InfectedFastExtinguishOnDeath.Settings.FastRagdoll == 2)
				{
					EventLib.OnDeath.Common.InfectedFastExtinguishOnDeath <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						DoEntFire("!self", "BecomeRagdoll", "", 0.0, null, Victim);
					}
					EventLib.OnDeath.Witch.InfectedFastExtinguishOnDeath <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						DoEntFire("!self", "BecomeRagdoll", "", 0.0, null, Victim);
					}
				}
				else
				{
					delete EventLib.OnDeath.Common.InfectedFastExtinguishOnDeath;
					delete EventLib.OnDeath.Witch.InfectedFastExtinguishOnDeath;
				}
				break;
			}
			case 1:
			{
				if(InfectedFastExtinguishOnDeath.Settings.FastRagdoll == 1)
				{
					EventLib.OnDeath.Common.InfectedFastExtinguishOnDeath <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
							DoEntFire("!self", "BecomeRagdoll", "", 0.0, null, Victim);
					}
					EventLib.OnDeath.Witch.InfectedFastExtinguishOnDeath <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
							DoEntFire("!self", "BecomeRagdoll", "", 0.0, null, Victim);
					}
				}
				else if(InfectedFastExtinguishOnDeath.Settings.FastRagdoll == 2)
				{
					EventLib.OnDeath.Common.InfectedFastExtinguishOnDeath <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						DoEntFire("!self", "BecomeRagdoll", "", 0.0, null, Victim);
					}
					EventLib.OnDeath.Witch.InfectedFastExtinguishOnDeath <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						DoEntFire("!self", "BecomeRagdoll", "", 0.0, null, Victim);
					}
				}
				else
				{
					delete EventLib.OnDeath.Common.InfectedFastExtinguishOnDeath;
					delete EventLib.OnDeath.Witch.InfectedFastExtinguishOnDeath;
				}
				break;
			}
			case 2:
			{
				delete EventLib.OnDeath.Specials_Tank.InfectedFastExtinguishOnDeath;
				
				if(InfectedFastExtinguishOnDeath.Settings.FastRagdoll == 1)
				{
					
				}
				else if(InfectedFastExtinguishOnDeath.Settings.FastRagdoll == 2)
				{
					EventLib.OnDeath.Common.InfectedFastExtinguishOnDeath <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						DoEntFire("!self", "BecomeRagdoll", "", 0.0, null, Victim);
						if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
						{
							local Effect = NetProps.GetPropEntity(Victim, "m_hEffectEntity");
							if(Effect)
								Effect.Kill();
						}
					}
					EventLib.OnDeath.Witch.InfectedFastExtinguishOnDeath <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						DoEntFire("!self", "BecomeRagdoll", "", 0.0, null, Victim);
						if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
						{
							local Effect = NetProps.GetPropEntity(Victim, "m_hEffectEntity");
							if(Effect)
								Effect.Kill();
						}
					}
				}
				else
				{
					EventLib.OnDeath.Common.InfectedFastExtinguishOnDeath <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
						{
							local Effect = NetProps.GetPropEntity(Victim, "m_hEffectEntity");
							if(Effect)
								Effect.Kill();
						}
					}
					EventLib.OnDeath.Witch.InfectedFastExtinguishOnDeath <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
						{
							local Effect = NetProps.GetPropEntity(Victim, "m_hEffectEntity");
							if(Effect)
								Effect.Kill();
						}
					}
				}
				break;
			}
			default:
			{
				if(InfectedFastExtinguishOnDeath.Settings.FastRagdoll == 1)
				{
					
				}
				else if(InfectedFastExtinguishOnDeath.Settings.FastRagdoll == 2)
				{
					EventLib.OnDeath.Common.InfectedFastExtinguishOnDeath <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						DoEntFire("!self", "BecomeRagdoll", "", 0.0, null, Victim);
						if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
						{
							local Effect = NetProps.GetPropEntity(Victim, "m_hEffectEntity");
							if(Effect)
								Effect.Kill();
						}
					}
					EventLib.OnDeath.Witch.InfectedFastExtinguishOnDeath <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						DoEntFire("!self", "BecomeRagdoll", "", 0.0, null, Victim);
						if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
						{
							local Effect = NetProps.GetPropEntity(Victim, "m_hEffectEntity");
							if(Effect)
								Effect.Kill();
						}
					}
				}
				else
				{
					EventLib.OnDeath.Common.InfectedFastExtinguishOnDeath <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
						{
							local Effect = NetProps.GetPropEntity(Victim, "m_hEffectEntity");
							if(Effect)
								Effect.Kill();
						}
					}
					EventLib.OnDeath.Witch.InfectedFastExtinguishOnDeath <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
						{
							local Effect = NetProps.GetPropEntity(Victim, "m_hEffectEntity");
							if(Effect)
								Effect.Kill();
						}
					}
				}
				break;
			}
		}
		
		delete LoadSettings;
	}
}


::InfectedFastExtinguishOnDeathEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		InfectedFastExtinguishOnDeath.LoadSettings();
		
		InfectedFastExtinguishOnDeathEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
}

__CollectEventCallbacks(::InfectedFastExtinguishOnDeathEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnDeath::Specials_Tank::InfectedFastExtinguishOnDeath (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	local Ragdoll = NetProps.GetPropEntity(Victim, "m_hRagdoll");
	if(Ragdoll)
		NetProps.SetPropInt(Ragdoll, "m_bOnFire", 0);
}

function EventLib::OnDeath::Common::InfectedFastExtinguishOnDeath (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
	{
		DoEntFire("!self", "BecomeRagdoll", "", 0.0, null, Victim);
		local Effect = NetProps.GetPropEntity(Victim, "m_hEffectEntity");
		if(Effect)
			Effect.Kill();
	}
}

function EventLib::OnDeath::Witch::InfectedFastExtinguishOnDeath (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
	{
		DoEntFire("!self", "BecomeRagdoll", "", 0.0, null, Victim);
		local Effect = NetProps.GetPropEntity(Victim, "m_hEffectEntity");
		if(Effect)
			Effect.Kill();
	}
}