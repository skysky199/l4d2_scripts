/*
	Running CI Random Stumble by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnInfectedSpawned")

::RunningCIRandomStumble <-
{
	DummyEnt = Entities.FindByName(null, "DummyEntityForStumble")
	
	StumbleInfected = function(Infected)
	{
		if(NetProps.GetPropInt(Infected, "m_lifeState") != 0)
			return;
		
		local anim = Infected.GetSequence();
		if(Infected.GetSequenceName(anim).tolower().find("run") != null)
		{
			if(this.DummyEnt && this.DummyEnt.IsValid())
				this.DummyEnt.SetOrigin(Infected.GetOrigin() - Infected.GetForwardVector());
			else if((this.DummyEnt = Entities.FindByName(null, "DummyEntityForStumble")) == null)
				this.DummyEnt = SpawnEntityFromTable("info_target", {targetname = "DummyEntityForStumble", origin = Infected.GetOrigin() - Infected.GetForwardVector()});
			
			Infected.TakeDamage(0.01, 33554432, this.DummyEnt);//DMG_STUMBLE
			
			//DoEntFire("!self", "RunScriptCode", "NetProps.SetPropFloat(self, \"m_flCycle\", 1.0);", 0.5, null, Infected);
		}
		
		DoEntFire("!self", "RunScriptCode", "::RunningCIRandomStumble.StumbleInfected(self)", RandomFloat(22.2, 66.6), null, Infected);
	}
}

::EventLib.OnInfectedSpawned.Scanner.RunningCIRandomStumble <- function(Entity, EntityIndex, Gender)
{
	DoEntFire("!self", "RunScriptCode", "::RunningCIRandomStumble.StumbleInfected(self)", RandomFloat(12.3, 23.4), null, Entity);
}

if(!(RunningCIRandomStumble.DummyEnt && RunningCIRandomStumble.DummyEnt.IsValid()))
{
	RunningCIRandomStumble.DummyEnt = SpawnEntityFromTable("info_target", {targetname = "DummyEntityForStumble", origin = Vector(0.0,0.0,0.0)});
}