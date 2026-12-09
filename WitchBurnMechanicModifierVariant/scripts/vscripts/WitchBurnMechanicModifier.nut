/*
	Witch Burn Mechanic Modifier <Variant> by skysky199 (STEAM_1:0:56199937)
*/

//IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnTakeDamage_Post_infected");

::WitchBurnMechanicModifier <-
{
	incendiary_ammo_burn_time = 4.0
	
	IsBurning = {}
	
	Extinguish = function(args)
	{
		local Victim = args.Victim;
		local VictimID = args.VictimID;
		
		if(!Victim.IsValid())
			return false;
		if(NetProps.GetPropInt(Victim, "m_lifeState") != 0)
			return false;
		
		if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
		{
			DoEntFire("!self", "IgniteLifetime", "0", 0.0, null, Victim);
			NetProps.SetPropInt(Victim, "m_bIsBurning", 0);
		}
		
		DoEntFire("!self", "RunScriptCode", "::WitchBurnMechanicModifier.Reset(self)", 1.0, null, Victim);
		
		if(this.IsBurning.rawin(VictimID))
			delete this.IsBurning[VictimID];
			
		return false;
	}
	
	Reset = function(Witch)
	{
		if(Witch.GetSequence() == 39 && !NetProps.GetPropEntity(Witch, "m_hEffectEntity") && NetProps.GetPropInt(Witch, "m_lifeState") == 0)
		{
			NetProps.SetPropFloat(Witch, "m_rage", 0.0);
			NetProps.SetPropFloat(Witch, "m_wanderrage", 0.0);
			CommandABot({bot = Witch, cmd = BOT_CMD_RESET});
		}
	}
}

::WitchBurnMechanicModifier.Extinguish = ::WitchBurnMechanicModifier.Extinguish.bindenv(::WitchBurnMechanicModifier)

::WitchBurnMechanicModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		WitchBurnMechanicModifier.incendiary_ammo_burn_time <- Convars.GetFloat("incendiary_ammo_burn_time");
		
		DoEntFire("!self", "RunScriptCode", @"
		::WitchBurnMechanicModifier.incendiary_ammo_burn_time <- Convars.GetFloat(""incendiary_ammo_burn_time"");", 1.0, null, Entities.First());
		
		//WitchBurnMechanicModifierEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_witch_spawn = function (params)
	{
		local index = params.witchid;
		if(this.IsBurning.rawin(index))
			delete this.IsBurning[index];
	}.bindenv(::WitchBurnMechanicModifier)
	
	OnGameEvent_witch_killed = function (params)
	{
		local index = params.witchid;
		if(this.IsBurning.rawin(index))
			delete this.IsBurning[index];
		
		local Witch = EntIndexToHScript(index);
		if(Witch)
		{
			DoEntFire("!self", "RunScriptCode", "local anim = self.GetSequence();if(anim == 6 || anim == 7){EmitSoundOn(\"npc/witch/voice/die/female_death_1.wav\", self);DoEntFire(\"!self\", \"BecomeRagdoll\", \"\", 0.0, null, self);}", 0.01, null, Witch);
		}
	}.bindenv(::WitchBurnMechanicModifier)
}

__CollectEventCallbacks(::WitchBurnMechanicModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage_Post.Witch.WitchBurnMechanicModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(DamageType & DMG_BURN)
	{
		if(DamageType & DMG_BULLET && !this.IsBurning.rawin(VictimID))
		{
			TimerLib.AddTimerByName("WBMM_Extinguish" + VictimID.tostring(), this.incendiary_ammo_burn_time, this.Extinguish, {Victim = Victim, VictimID = VictimID}, TIMER_NO_REPLACE);
		}
		
		local IsInWater = NetProps.GetPropInt(Victim, "m_nWaterLevel") > 0;
		
		if(IsInWater)
		{
			if(this.IsBurning.rawin(VictimID))
				delete this.IsBurning[VictimID];
		}
		else
			this.IsBurning[VictimID] <- true;
		
		if(DamageType & DMG_DIRECT)
		{
			if(IsInWater)
			{
				this.Extinguish({Victim = Victim, VictimID = VictimID});
			}
		}
	}
}.bindenv(::WitchBurnMechanicModifier)