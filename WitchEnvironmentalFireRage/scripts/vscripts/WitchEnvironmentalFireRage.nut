/*
	Witch Environmental Fire Rage by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::WitchEnvironmentalFireRage <-
{
	CheckRage = function(witch)
	{
		if(NetProps.GetPropFloat(witch, "m_rage") < 1.0)
		{
			::HelperLib.ForceWitchAttack(witch, Director.GetRandomSurvivor());
		}
	}
}

::WitchEnvironmentalFireRageEvents <-
{
	OnGameEvent_witch_spawn = function (params)
    {
		local Witch = EntIndexToHScript(params.witchid);
		if(!Witch)
			return;
		
		EntityOutputs.AddOutput(Witch, "OnIgnite", "!self", "RunScriptCode", "::WitchEnvironmentalFireRage.CheckRage(self)", 0.01, -1);
    }
}

__CollectEventCallbacks(::WitchEnvironmentalFireRageEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);