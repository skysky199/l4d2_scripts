/*
	Disable Witch Animation by skysky199 (STEAM_1:0:56199937)
*/

::DisableWitchAnimation <-
{
	SkipAnim = function(Witch)
	{
		if(NetProps.GetPropInt(Witch, "m_lifeState") != 0)
			return;
		
		local Anim = Witch.GetSequence();
		if(Anim == 30)
		{
			//Make witch stagger and then cancel stagger.
			Witch.TakeDamage(0.0001, 33554432, null); //DMG_STUMBLE
			NetProps.SetPropFloat(Witch, "m_flCycle", 1.0);
			
			/*
			//Alternative way, animation will be a little glitch.
			NetProps.SetPropFloat(Witch, "m_flPlaybackRate", 99.0);
			NetProps.SetPropInt(Witch, "m_nSequence", 0);
			*/
		}
		
		DoEntFire("!self", "RunScriptCode", "::DisableWitchAnimation.SkipAnim(self);", 0.01, null, Witch);
	}
}

::DisableWitchAnimationEvents <-
{
	OnGameEvent_witch_spawn = function (params)
	{
		local Witch = EntIndexToHScript(params.witchid);
		
		if(Witch)
			DoEntFire("!self", "RunScriptCode", "::DisableWitchAnimation.SkipAnim(self);", 0.1, null, Witch);
	}
}

__CollectEventCallbacks(::DisableWitchAnimationEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);