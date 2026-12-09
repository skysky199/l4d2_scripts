/*
	Wandering Witch Random Stumble by skysky199 (STEAM_1:0:56199937)
*/

::WanderingWitchRandomStumble <-
{
	DummyEnt = Entities.FindByName(null, "DummyEntityForStumble")
	
	StumbleWitch = function(Witch)
	{
		if(NetProps.GetPropInt(Witch, "m_lifeState") != 0)
			return;
		
		local anim = Witch.GetSequence();
		if((anim == 2 || anim == 10 || anim == 11) && NetProps.GetPropFloat(Witch, "m_wanderrage") == 0.0)
		{
			if(this.DummyEnt && this.DummyEnt.IsValid())
				this.DummyEnt.SetOrigin(Witch.GetOrigin() - Witch.GetForwardVector());
			else if((this.DummyEnt = Entities.FindByName(null, "DummyEntityForStumble")) == null)
				this.DummyEnt = SpawnEntityFromTable("info_target", {targetname = "DummyEntityForStumble", origin = Witch.GetOrigin() - Witch.GetForwardVector()});
				
			Witch.TakeDamage(0.01, 1073741888, this.DummyEnt);//DMG_BLAST|DMG_HEADSHOT
			
			DoEntFire("!self", "RunScriptCode", "NetProps.SetPropFloat(self, \"m_flCycle\", 1.0);", 0.5, null, Witch);
		}
		
		DoEntFire("!self", "RunScriptCode", "::WanderingWitchRandomStumble.StumbleWitch(self)", RandomFloat(22.2, 66.6), null, Witch);
	}
}

::WanderingWitchRandomStumbleEvents <-
{
	OnGameEvent_witch_spawn = function (params)
    {
		local Witch = EntIndexToHScript(params.witchid);
		if(!Witch)
			return;
		
		DoEntFire("!self", "RunScriptCode", "::WanderingWitchRandomStumble.StumbleWitch(self)", RandomFloat(12.3, 23.4), null, Witch);
    }
}

__CollectEventCallbacks(::WanderingWitchRandomStumbleEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

if(!(WanderingWitchRandomStumble.DummyEnt && WanderingWitchRandomStumble.DummyEnt.IsValid()))
{
	WanderingWitchRandomStumble.DummyEnt = SpawnEntityFromTable("info_target", {targetname = "DummyEntityForStumble", origin = Vector(0.0,0.0,0.0)});
}