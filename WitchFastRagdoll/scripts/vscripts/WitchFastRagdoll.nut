/*
	Witch Fast Ragdoll by skysky199 (STEAM_1:0:56199937)
*/

/*
::WitchFastRagdoll <-
{
	
}
*/

::WitchFastRagdollEvents <-
{
	OnGameEvent_witch_killed = function (params)
	{
		local Witch = EntIndexToHScript(params.witchid);
		if(Witch)
		{
			DoEntFire("!self", "BecomeRagdoll", "", 0.0, null, Witch);
		}
	}
}

__CollectEventCallbacks(::WitchFastRagdollEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);