/*
	One 4 Nine (map) Visual Effect Removal by skysky199 (STEAM_1:0:56199937)
*/

::One4NineVisual <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		local ent = null;
		while (ent = Entities.FindByClassname(ent, "color_correction"))
		{
			ent.Kill();
		}
		
		One4NineVisual.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::One4NineVisual, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);


/*
//Alternative.
local ent = null;
while (ent = Entities.Next(ent))
{
	if (NetProps.HasProp(ent, "m_iHammerID"))
	{
		local hammerid = NetProps.GetPropInt(ent, "m_iHammerID");
		if(hammerid == 12390 || hammerid == 677715 || hammerid == 677719 || hammerid == 3445 || hammerid == 3449)
		{
			ent.Kill();
		}
		//No working
		else if (hammerid == 92671)
		{
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_a", "disable", "", 5, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_new1", "disable", "", 5, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_new2", "disable", "", 5, -1);
		}
		else if (hammerid == 677709)
		{
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_a", "enable", "", 0, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "correction1", "disable", "", 0, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "correction2", "disable", "", 0, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_new1", "enable", "", 30, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_new2", "enable", "", 60, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_a", "enable", "", 90, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_new2", "enable", "", 150, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_a", "disable", "", 30, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_new1", "disable", "", 60, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_new2", "disable", "", 90, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_new1", "disable", "", 150, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_new1", "setfadeoutduration", "10", 140, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_new2", "setfadeinduration", "10", 140, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_new1", "setfadeinduration", "10", 20, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_a", "setfadeoutduration", "10", 20, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_new2", "setfadeinduration", "10", 50, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_new1", "setfadeoutduration", "10", 50, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_a", "setfadeinduration", "10", 80, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_new2", "setfadeoutduration", "10", 80, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_new1", "setfadeinduration", "10", 110, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_a", "setfadeoutduration", "10", 110, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_new1", "enable", "", 120, -1);
			EntityOutputs.AddOutput(ent, "OnTrigger", "cc_tomb_a", "disable", "", 120, -1);
		}
	}
}
*/