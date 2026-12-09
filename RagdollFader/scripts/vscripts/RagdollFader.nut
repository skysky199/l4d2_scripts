/*
	Ragdoll Fader by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D & L4D2] Dissolve Infected - l4d_ragdoll_fader
*	Author	:	SilverShot
*	Descrp	:	Removes infected ragdolls.
*	Link	:	https://forums.alliedmods.net/showpost.php?p=2677866&postcount=62
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=Silvers
*/

::RagdollFader <-
{
	CreateFader = function()
	{
		if(Entities.FindByName(null, "RagdollFader"))
			return;
		
		local ent = SpawnEntityFromTable("func_ragdoll_fader", {targetname = "RagdollFader"})
		
		if(ent)
		{
			NetProps.SetPropVector(ent, "m_Collision.m_vecMaxs", Vector(999999.0, 999999.0, 999999.0));
			NetProps.SetPropVector(ent, "m_Collision.m_vecMins", Vector(-999999.0, -999999.0, -999999.0));
			NetProps.SetPropInt(ent, "m_Collision.m_nSolidType", 2);
		}
	}
}

::RagdollFaderEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		DoEntFire("!self", "RunScriptCode", "DirectorScript.RagdollFader.CreateFader()", 2.0, null, Entities.First());
		
		RagdollFaderEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_player_spawn = function (params)
	{
		DoEntFire("!self", "RunScriptCode", "DirectorScript.RagdollFader.CreateFader()", 2.0, null, Entities.First());
		
		RagdollFaderEvents.OnGameEvent_player_spawn = function (params){};
	}
	
	OnGameEvent_round_end = function (params)
	{
		local ent = Entities.FindByName(null, "RagdollFader");
		if(ent)
			ent.Kill();
	}
	OnGameEvent_map_transition = function (params)
	{
		RagdollFaderEvents.OnGameEvent_round_end({});
	}
	OnGameEvent_mission_lost = function (params)
	{
		RagdollFaderEvents.OnGameEvent_round_end({});
	}
	OnGameEvent_finale_vehicle_leaving = function (params)
	{
		RagdollFaderEvents.OnGameEvent_round_end({});
	}
}

__CollectEventCallbacks(::RagdollFaderEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);