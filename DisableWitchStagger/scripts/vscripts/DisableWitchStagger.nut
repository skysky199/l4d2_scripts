/*
	Disable Witch Stagger by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnTakeDamage");

::DisableWitchStagger <-
{
	SkipAnim = function(Witch)
	{
		if(NetProps.GetPropInt(Witch, "m_lifeState") != 0)
			return;
			
		local Anim = Witch.GetSequence();
		if(Anim >= 44 && Anim <= 51)
		{
			NetProps.SetPropFloat(Witch, "m_flCycle", 1.0);
			Witch.SetSequence(6);
		}
		
		DoEntFire("!self", "RunScriptCode", "::DisableWitchStagger.SkipAnim(self);", 0.01, null, Witch);
	}
}

::DisableWitchStaggerEvents <-
{
	OnGameEvent_witch_spawn = function (params)
	{
		local Witch = EntIndexToHScript(params.witchid);
		
		if(Witch)
			DoEntFire("!self", "RunScriptCode", "::DisableWitchStagger.SkipAnim(self);", 0.1, null, Witch);
	}
}

__CollectEventCallbacks(::DisableWitchStaggerEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnTakeDamage::Witch::DisableWitchStagger (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	damagetable.DamageType = damagetable.DamageType & (~DMG_BLAST);
}