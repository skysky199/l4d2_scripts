/*
	Allow Fire In Water by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnEntitySpawned");

::AllowFireInWater <-
{
	inferno_flame_lifetime = 15.0
	inferno_damage = 2.0
}

::AllowFireInWaterEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		DoEntFire("!self", "RunScriptCode", @"
		AllowFireInWater.inferno_flame_lifetime <- Convars.GetFloat(""inferno_flame_lifetime"");
		AllowFireInWater.inferno_damage <- Convars.GetFloat(""inferno_damage"") / 20.0;
		", 1.0, null, Entities.First());
	
		if(!IsSoundPrecached("Inferno.Start"))
			PrecacheSound("Inferno.Start");
		
		AllowFireInWaterEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
}

__CollectEventCallbacks(::AllowFireInWaterEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnEntitySpawned::Scanner::AllowFireInWater (Entity, EntityIndex, Classname)
{
	if(Classname == "inferno" && NetProps.GetPropInt(Entity, "m_fireCount") <= 0)
	{
		local attacker = Entity.GetOwnerEntity();
		if(!attacker)
			attacker = Entities.First();
		
		local pos = Entity.GetOrigin();
		local trigger_hurt = SpawnEntityFromTable("script_trigger_hurt", {targetname = "AFIW_trigger_hurt", origin = pos, extent = Vector(125.0, 125.0, 125.0), damage = 0, damagetype = 0, damagecap = 0, damagemodel = 0, spawnflags = 64, StartDisabled = 1});
		if(!trigger_hurt)
			return;
		if(!trigger_hurt.ValidateScriptScope())
			return;
		
		local duration = AllowFireInWater.inferno_flame_lifetime;
		local damage = AllowFireInWater.inferno_damage;
		
		DoEntFire("!self", "Enable", "", 2.0, null, trigger_hurt);
		DoEntFire("!self", "Kill", "", duration, null, trigger_hurt);
		
		local scope = trigger_hurt.GetScriptScope();
		scope.Damage <- function()
		{
			if(!attacker.IsValid())
				attacker = Entities.First();
			
			activator.TakeDamage(damage, 2056, attacker); //DMG_BURN|DMG_BLAMELESS_FRIENDLY_FIRE
		}
		
		scope.Init <- function()
		{
			if(!attacker.IsValid())
				attacker = Entities.First();
			
			activator.TakeDamage(0.0, 2056, attacker); //DMG_BURN|DMG_BLAMELESS_FRIENDLY_FIRE
		}
		
		trigger_hurt.ConnectOutput("OnHurt", "Damage");
		trigger_hurt.ConnectOutput("OnHurtPlayer", "Damage");
		trigger_hurt.ConnectOutput("OnStartTouch", "Init");
		
		EmitSoundOn("Inferno.Start", trigger_hurt);
		
		local codes = 
		[
			"self.SetLocalOrigin(Vector( 100.0,  0.0,   0.0))",
			"self.SetLocalOrigin(Vector(-100.0,  0.0,   0.0))",
			"self.SetLocalOrigin(Vector(   0.0,  100.0, 0.0))",
			"self.SetLocalOrigin(Vector(   0.0, -100.0, 0.0))",
			"self.SetLocalOrigin(Vector( 100.0,  0.0,   0.0))",
			"self.SetLocalOrigin(Vector( 70.71,  70.71, 0.0))",
			"self.SetLocalOrigin(Vector(-70.71,  70.71, 0.0))",
			"self.SetLocalOrigin(Vector( 70.71, -70.71, 0.0))",
			"self.SetLocalOrigin(Vector(-70.71, -70.71, 0.0))",
		];
		
		local particle = SpawnEntityFromTable("info_particle_system", {origin = pos, effect_name = "molotov_groundfire"});
		if(!particle)
			return;
		
		DoEntFire("!self", "Start", "", 0.1, null, particle);
		DoEntFire("!self", "SetParent", "!activator", 0.0, trigger_hurt, particle);
		
		for(local i = 7; i >= 0; i--)
		{
			particle = SpawnEntityFromTable("info_particle_system", {origin = pos, effect_name = "molotov_groundfire"});
			if(!particle)
				return;
			
			DoEntFire("!self", "Start", "", 0.2, null, particle);
			DoEntFire("!self", "SetParent", "!activator", 0.0, trigger_hurt, particle);
			DoEntFire("!self", "RunScriptCode", codes[i], 0.0, null, particle);
		}
	}
}