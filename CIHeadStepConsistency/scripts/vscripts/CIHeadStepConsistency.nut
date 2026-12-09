/*
	CI Head-Step Consistency by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnInfectedSpawned");

::CIHeadStepConsistency <-
{
	Survivors = []
	UpdateSurvivors = function()
	{
		this.Survivors.clear();
		local player;
		for(local i = 1; i <= MaxClients; i++)
		{
			player = PlayerInstanceFromIndex(i);
			if(player && player.IsSurvivor())
				this.Survivors.append(player);
		}
	}
	
	Infecteds = []
	InfCount = 0
}

::CIHeadStepConsistencyEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		DoEntFire("!self", "RunScriptCode", "::CIHeadStepConsistency.UpdateSurvivors()", 1.0, null, Entities.First());
		
		CIHeadStepConsistencyEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_team = function (params)
    {
		if(params.team == 2 || params.team == 4)
			DoEntFire("!self", "RunScriptCode", "::CIHeadStepConsistency.UpdateSurvivors()", 0.01, null, Entities.First());
    }
}

__CollectEventCallbacks(::CIHeadStepConsistencyEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnInfectedSpawned.Scanner.CIHeadStepConsistency <- function(Entity, EntityIndex, Gender)
{
	this.Infecteds.append(Entity);
	this.InfCount++;
}.bindenv(::CIHeadStepConsistency)

::EventLib.OnThink.Scanner.CIHeadStepConsistency <- function()
{
	local survs = [];
	local count = 0;
	local survivor;
	
	foreach(survivor in this.Survivors)
	{
		if(!survivor.IsValid())
			continue;
		if(!survivor.IsSurvivor())
			continue;
		if(survivor.IsDead() || survivor.IsDying() || survivor.IsIncapacitated())
			continue;
		if(NetProps.GetPropEntity(survivor, "m_hGroundEntity") == null)
			continue;
		
		survs.append({survivor = survivor, pos = survivor.GetOrigin()});
		count++;
	}
	
	if(count == 0)
		return;
	
	local infected, attachment;
	local pos_inf, pos_dif;
	
	for(local i = this.InfCount - 1; i >= 0; i--)
	{
		infected = this.Infecteds[i];
		
		if(!infected.IsValid())
		{
			this.Infecteds[i] = this.Infecteds[this.InfCount-1];
			this.InfCount--;
			this.Infecteds.pop();
			continue;
		}
		
		if(infected.GetHealth() <= 0)
			continue;
		
		attachment = infected.LookupAttachment("head");
		if(attachment <= 0)
			continue;
		
		pos_inf = infected.GetAttachmentOrigin(attachment);
		
		foreach(idx, tbl in survs)
		{
			survivor = tbl.survivor;
			pos_dif = tbl.pos - pos_inf;
			
			if(pos_dif.z < 0.0 || pos_dif.z > 15.0)
				continue;
			
			if(fabs(pos_dif.x) > 30.0 || fabs(pos_dif.y) > 30.0)
				continue;
			
			NetProps.SetPropEntity(survivor, "m_hGroundEntity", infected);
			
			survs.remove(idx);
			count--;
			
			if(count > 0)
				break;
			else
				return;
		}
	}
}.bindenv(::CIHeadStepConsistency)