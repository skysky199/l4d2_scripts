/*
	Witch Behind Fix by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	l4d_witch_behind_fix
*	Author	:	HarryPotter (fbef0102)
*	Descrp	:	The witch turns back if nearby survivor scares her behind.
*	Link	:	https://github.com/fbef0102/L4D1_2-Plugins/tree/master/l4d_witch_behind_fix
*/

::WitchBehindFix <-
{
	CheckSequence = function(Witch, ang)
	{
		Witch.SetAngles(ang)
		if(Witch.GetSequence() == 30)
			DoEntFire("!self", "RunScriptCode", format("DirectorScript.WitchBehindFix.CheckSequence(self, QAngle(%f,%f,%f));", ang.x, ang.y, ang.z), 0.01, null, Witch);
	}
}

::WitchBehindFixEvents <-
{
	OnGameEvent_witch_harasser_set = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Witch = EntIndexToHScript(params.witchid);
		
		local dist = Player.GetOrigin() - Witch.GetOrigin();
		if(dist.LengthSqr() <= 22500.0)
		{
			local ang = Witch.GetAngles();
			ang.y = atan2(dist.y, dist.x) * 57.2957795;
			
			Witch.SetAngles(ang);
			
			DoEntFire("!self", "RunScriptCode", format("DirectorScript.WitchBehindFix.CheckSequence(self, QAngle(%f,%f,%f));", ang.x, ang.y, ang.z), 0.01, null, Witch);
		}
	}
}

__CollectEventCallbacks(::WitchBehindFixEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);