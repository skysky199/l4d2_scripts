/*
	No Grenade Throwing - Response Rules by skysky199 (STEAM_1:0:56199937)
*/
	
g_rr.rr_ProcessRules(
[
	{
		name = "ThrewGrenade",
		criteria =
		[
			[ "concept", "ThrewGrenade" ],
		],
		responses =
		[
			{   scenename = "",   }
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}
]);