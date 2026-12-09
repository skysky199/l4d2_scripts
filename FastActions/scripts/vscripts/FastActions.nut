/*
	Fast Actions by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

if(!("FastActionsCache" in getroottable()))
{
	::FastActionsCache <- {};
	
	if(FastActionsCache == null)
		FastActionsCache = {};
}

::FastActions <-
{
	Settings = 
	{
		Duration = 0.1 	//Duration of convars if meet requirement
		UseConVarHeal = true
		UseConVarDefib = true
		UseConVarDeploy = true
		UseConVarRevive = true
	}
	
	function LoadSettings()
	{
		local table = HelperLib.LoadTable("FastActions/Settings", FastActions.Settings.len());
		
		if (table == null)
		{
			HelperLib.SaveTable("FastActions/Settings", FastActions.Settings);
		}
		else 
		{
			foreach(setting, val in table)
			{
				if (setting in FastActions.Settings)
				{
					FastActions.Settings[setting] = val;
				}
			}
		}
		
		FastActions.Settings.Duration = FastActions.Settings.Duration.tofloat();
		if(FastActions.Settings.Duration < 0.0)
			FastActions.Settings.Duration = 0.0;
		
		delete LoadSettings;
	}
	
	IsAnyoneLowHP = function ()
	{
		foreach(player in HelperLib.GetAliveSurvivors())
		{
			if (player.GetHealth() < 80 || player.IsIncapacitated())
				return true;
		}
		return false;
	}
	
	MeetReq = function (User)
	{
		return (!Director.IsFinale() && (HelperLib.IsSurvivorInStartArea(User) || (Director.AreAllSurvivorsInFinaleArea() && !HelperLib.GetAliveInfectedPlayers().len())));
	}
}

::FastActionsEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		FastActions.LoadSettings();
		
		FastActionsEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	OnGameEvent_map_transition = function (params)
	{
		foreach(cvar, val in FastActionsCache)
		{
			if(Convars.GetStr(cvar) != null)
			{
				Convars.SetValue(cvar, val);
			}
		}
	}
	
    OnGameEvent_heal_begin = function (params)
    {
        local Owner = GetPlayerFromUserID(params.userid);
		if(!Owner)
			return;
		local Target = GetPlayerFromUserID(params.subject);
		if(!Target)
			return;
		
		if (!Director.HasAnySurvivorLeftSafeArea() && FastActions.IsAnyoneLowHP() && Target.GetHealth() >= 80)
		{
			HelperLib.StopUsing(Owner);
			return;
		}
		
		if(FastActions.Settings.UseConVarHeal)
		{
			if(!("first_aid_kit_use_duration" in FastActionsCache))
				FastActionsCache.first_aid_kit_use_duration <- Convars.GetFloat("first_aid_kit_use_duration");
			
			if (FastActions.MeetReq(Owner))
			{
				if (Convars.GetFloat("first_aid_kit_use_duration") != FastActions.Settings.Duration)
				{
					Convars.SetValue("first_aid_kit_use_duration", FastActions.Settings.Duration);
					HelperLib.StopUsing(Owner);
					
					DoEntFire("!self", "RunScriptCode", "Convars.SetValue(\"first_aid_kit_use_duration\", DirectorScript.FastActionsCache.first_aid_kit_use_duration);", 0.01, null, Entities.First());
				}
			}
			else
			{
				if (Convars.GetFloat("first_aid_kit_use_duration") != FastActionsCache.first_aid_kit_use_duration)
				{
					Convars.SetValue("first_aid_kit_use_duration", FastActionsCache.first_aid_kit_use_duration);
					HelperLib.StopUsing(Owner);
				}
			}
		}
		else
		{
			if (FastActions.MeetReq(Owner))
			{
				local ActiveWeapon = Owner.GetActiveWeapon();
				if(!ActiveWeapon)
					return;
				
				if(FastActions.Settings.Duration > 0.0)
				{
					NetProps.SetPropFloat(Owner, "m_flProgressBarDuration", FastActions.Settings.Duration);
					if(Target != Owner)
						NetProps.SetPropFloat(Target, "m_flProgressBarDuration", FastActions.Settings.Duration);
					
					TimerLib.AddTimer(0.01, function(end)
					{
						if(!Owner.IsValid() || !Target.IsValid() || !ActiveWeapon.IsValid())
							return false;
						if(NetProps.GetPropInt(Owner, "m_iCurrentUseAction") != UseAction_Healing)
							return false;
						
						if(Time() >= end)
						{
							Owner.DropItem(ActiveWeapon.GetClassname());
							ActiveWeapon.Kill();
							
							local Health = Target.GetHealth();
							local Restored = ((Target.GetMaxHealth() - Health) * Convars.GetFloat("first_aid_heal_percent")).tointeger();
							
							Target.SetHealthBuffer(0.0);
							Target.SetHealth(Health + Restored);
							NetProps.SetPropInt(Target, "m_isGoingToDie", 0);
							Target.SetReviveCount(0);
							
							Target.PrecacheScriptSound("UI/LittleReward.wav");
							EmitSoundOn("UI/LittleReward.wav", Target);
							
							if(Owner != Target)
							{
								Owner.PrecacheScriptSound("UI/LittleReward.wav");
								EmitSoundOn("UI/LittleReward.wav", Owner);
							}
							
							FireGameEvent("heal_success", {userid = Owner.GetPlayerUserId(), subject = Target.GetPlayerUserId(), health_restored = Restored});
							
							return false;
						}
						
						return true;
					}, Time() + FastActions.Settings.Duration, TIMER_REPEAT);
				}
				else
				{
					Owner.DropItem(ActiveWeapon.GetClassname());
					ActiveWeapon.Kill();
							
					local Health = Target.GetHealth();
					local Restored = ((Target.GetMaxHealth() - Health) * Convars.GetFloat("first_aid_heal_percent")).tointeger();
					
					Target.SetHealthBuffer(0.0);
					Target.SetHealth(Health + Restored);
					NetProps.SetPropInt(Target, "m_isGoingToDie", 0);
					Target.SetReviveCount(0);
					
					Target.PrecacheScriptSound("UI/LittleReward.wav");
					EmitSoundOn("UI/LittleReward.wav", Target);
					
					if(Owner != Target)
					{
						Owner.PrecacheScriptSound("UI/LittleReward.wav");
						EmitSoundOn("UI/LittleReward.wav", Owner);
					}
					
					FireGameEvent("heal_success", {userid = params.userid, subject = params.subject, health_restored = Restored});
				}
			}
		}
    }
	
	OnGameEvent_defibrillator_begin = function (params)
    {
        local Owner = GetPlayerFromUserID(params.userid);
		if(!Owner)
			return;
		
		if(FastActions.Settings.UseConVarDefib)
		{
			if(!("defibrillator_use_duration" in FastActionsCache))
				FastActionsCache.defibrillator_use_duration <- Convars.GetFloat("defibrillator_use_duration");
				
			if (FastActions.MeetReq(Owner))
			{
				if (Convars.GetFloat("defibrillator_use_duration") != FastActions.Settings.Duration)
				{
					Convars.SetValue("defibrillator_use_duration", FastActions.Settings.Duration);
					HelperLib.StopUsing(Owner);
					
					DoEntFire("!self", "RunScriptCode", "Convars.SetValue(\"defibrillator_use_duration\", DirectorScript.FastActionsCache.defibrillator_use_duration);", 0.01, null, Entities.First());
				}
			}
			else
			{
				if (Convars.GetFloat("defibrillator_use_duration") != FastActionsCache.defibrillator_use_duration)
				{
					Convars.SetValue("defibrillator_use_duration", FastActionsCache.defibrillator_use_duration);
					HelperLib.StopUsing(Owner);
				}
			}
		}
		else
		{
			if (FastActions.MeetReq(Owner))
			{
				local Target = GetPlayerFromUserID(params.subject);
				if(!Target)
					return;
				
				local ActiveWeapon = Owner.GetActiveWeapon();
				if(!ActiveWeapon)
					return;
					
				if(FastActions.Settings.Duration > 0.0)
				{
					NetProps.SetPropFloat(Owner, "m_flProgressBarDuration", FastActions.Settings.Duration);
					NetProps.SetPropFloat(Target, "m_flProgressBarDuration", FastActions.Settings.Duration);
					
					TimerLib.AddTimer(0.01, function(end)
					{
						if(!Owner.IsValid() || !Target.IsValid() || !ActiveWeapon.IsValid())
							return false;
						if(NetProps.GetPropInt(Owner, "m_iCurrentUseAction") != UseAction_Defibing)
							return false;
						
						if(Time() >= end)
						{
							Owner.DropItem(ActiveWeapon.GetClassname());
							ActiveWeapon.Kill();
							
							Target.ReviveByDefib();
							
							FireGameEvent("defibrillator_used", {userid = Owner.GetPlayerUserId(), subject = Target.GetPlayerUserId()});
							
							return false;
						}
						
						return true;
					}, Time() + FastActions.Settings.Duration, TIMER_REPEAT);
				}
				else
				{
					Owner.DropItem(ActiveWeapon.GetClassname());
					ActiveWeapon.Kill();
					
					Target.ReviveByDefib();
					
					FireGameEvent("defibrillator_used", {userid = params.userid, subject = params.subject});
				}
			}
		}
	}
	
	OnGameEvent_upgrade_pack_begin = function (params)
    {
        local Owner = GetPlayerFromUserID(params.userid);
		if(!Owner)
			return;
		
		if(FastActions.Settings.UseConVarDeploy)
		{
			if(!("upgrade_pack_use_duration" in FastActionsCache))
				FastActionsCache.upgrade_pack_use_duration <- Convars.GetFloat("upgrade_pack_use_duration");
			
			if (FastActions.MeetReq(Owner))
			{
				if (Convars.GetFloat("upgrade_pack_use_duration") != FastActions.Settings.Duration)
				{
					Convars.SetValue("upgrade_pack_use_duration", FastActions.Settings.Duration);
					HelperLib.StopUsing(Owner);
					
					DoEntFire("!self", "RunScriptCode", "Convars.SetValue(\"upgrade_pack_use_duration\", DirectorScript.FastActionsCache.upgrade_pack_use_duration);", 0.01, null, Entities.First());
				}
			}
			else
			{
				if (Convars.GetFloat("upgrade_pack_use_duration") != FastActionsCache.upgrade_pack_use_duration)
				{
					Convars.SetValue("upgrade_pack_use_duration", FastActionsCache.upgrade_pack_use_duration);
					HelperLib.StopUsing(Owner);
				}
			}
		}
		else
		{
			if (FastActions.MeetReq(Owner))
			{
				local ActiveWeapon = Owner.GetActiveWeapon();
				if(!ActiveWeapon)
					return;
				
				switch(ActiveWeapon.GetClassname())
				{
					case "weapon_upgradepack_incendiary":
					{
						if(FastActions.Settings.Duration > 0.0)
						{
							NetProps.SetPropFloat(Owner, "m_flProgressBarDuration", FastActions.Settings.Duration);
							
							TimerLib.AddTimer(0.01, function(end)
							{
								if(!Owner.IsValid() || !ActiveWeapon.IsValid())
									return false;
								if(NetProps.GetPropInt(Owner, "m_iCurrentUseAction") != UseAction_DeployIncendiary)
									return false;
								
								if(Time() >= end)
								{
									Owner.DropItem(ActiveWeapon.GetClassname());
									ActiveWeapon.Kill();
									
									local upgrade = SpawnEntityFromTable("upgrade_ammo_incendiary", {origin = Owner.GetOrigin(), angles = Owner.GetAngles().ToKVString()});
									if(upgrade)
										FireGameEvent("upgrade_pack_used", {userid = Owner.GetPlayerUserId(), upgradeid = upgrade.GetEntityIndex()});
									
									return false;
								}
								
								return true;
							}, Time() + FastActions.Settings.Duration, TIMER_REPEAT);
						}
						else
						{
							Owner.DropItem(ActiveWeapon.GetClassname());
							ActiveWeapon.Kill();
							
							local upgrade = SpawnEntityFromTable("upgrade_ammo_incendiary", {origin = Owner.GetOrigin(), angles = Owner.GetAngles().ToKVString()});
							if(upgrade)
								FireGameEvent("upgrade_pack_used", {userid = params.userid, upgradeid = upgrade.GetEntityIndex()});
						}
						
						break;
					}
					case "weapon_upgradepack_explosive":
					{
						if(FastActions.Settings.Duration > 0.0)
						{
							NetProps.SetPropFloat(Owner, "m_flProgressBarDuration", FastActions.Settings.Duration);
							
							TimerLib.AddTimer(0.01, function(end)
							{
								if(!Owner.IsValid() || !ActiveWeapon.IsValid())
									return false;
								if(NetProps.GetPropInt(Owner, "m_iCurrentUseAction") != UseAction_DeployExplosive)
									return false;
								
								if(Time() >= end)
								{
									Owner.DropItem(ActiveWeapon.GetClassname());
									ActiveWeapon.Kill();
									
									local upgrade = SpawnEntityFromTable("upgrade_ammo_explosive", {origin = Owner.GetOrigin(), angles = Owner.GetAngles().ToKVString()});
									if(upgrade)
										FireGameEvent("upgrade_pack_used", {userid = Owner.GetPlayerUserId(), upgradeid = upgrade.GetEntityIndex()});
									
									return false;
								}
								
								return true;
							}, Time() + FastActions.Settings.Duration, TIMER_REPEAT);
						}
						else
						{
							Owner.DropItem(ActiveWeapon.GetClassname());
							ActiveWeapon.Kill();
							
							local upgrade = SpawnEntityFromTable("upgrade_ammo_explosive", {origin = Owner.GetOrigin(), angles = Owner.GetAngles().ToKVString()});
							if(upgrade)
								FireGameEvent("upgrade_pack_used", {userid = params.userid, upgradeid = upgrade.GetEntityIndex()});
						}
						
						break;
					}
				}
			}
		}
	}
	
	//No need to use StopUsing function because it's a pre-event
	OnGameEvent_revive_begin = function (params)
    {
        local Owner = GetPlayerFromUserID(params.userid);
		if(!Owner)
			return;
		
		if(FastActions.Settings.UseConVarRevive)
		{
			if(!("survivor_revive_duration" in FastActionsCache))
				FastActionsCache.survivor_revive_duration <- Convars.GetFloat("survivor_revive_duration");
			
			if (FastActions.MeetReq(Owner))
			{
				if (Convars.GetFloat("survivor_revive_duration") != FastActions.Settings.Duration)
				{
					Convars.SetValue("survivor_revive_duration", FastActions.Settings.Duration);
					
					DoEntFire("!self", "RunScriptCode", "Convars.SetValue(\"survivor_revive_duration\", DirectorScript.FastActionsCache.survivor_revive_duration);", 0.01, null, Entities.First());
				}
			}
			else
			{
				if (Convars.GetFloat("survivor_revive_duration") != FastActionsCache.survivor_revive_duration)
					Convars.SetValue("survivor_revive_duration", FastActionsCache.survivor_revive_duration);
			}
		}
		else
		{
			if (FastActions.MeetReq(Owner))
			{
				local Target = GetPlayerFromUserID(params.subject);
				if(!Target)
					return;
					
				if(FastActions.Settings.Duration >= 0.01)
				{
					DoEntFire("!self", "RunScriptCode", "NetProps.SetPropFloat(self, \"m_flProgressBarDuration\", ::FastActions.Settings.Duration);", 0.01, null, Owner);
					DoEntFire("!self", "RunScriptCode", "NetProps.SetPropFloat(self, \"m_flProgressBarDuration\", ::FastActions.Settings.Duration);", 0.01, null, Target);
					
					TimerLib.AddTimer(0.01, function(end)
					{
						if(!Owner.IsValid() || !Target.IsValid())
							return false;
						if(NetProps.GetPropEntity(Owner, "m_reviveTarget") != Target)
							return false;
						
						if(Time() >= end)
						{
							Target.ReviveFromIncap();
							
							return false;
						}
						
						return true;
					}, Time() + FastActions.Settings.Duration, TIMER_REPEAT);
				}
				else
				{
					DoEntFire("!self", "RunScriptCode", "self.ReviveFromIncap()", 0.01, null, Target);
				}
			}
		}
	}
}

__CollectEventCallbacks(::FastActionsEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);