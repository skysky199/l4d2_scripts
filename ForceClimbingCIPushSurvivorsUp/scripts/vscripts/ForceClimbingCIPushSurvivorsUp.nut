/*
	Force Climbing CI Push Survivors Up by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnInfectedSpawned");

::ForceClimbingCIPushSurvivorsUp <-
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
	
	Pushing = {}
}

::ForceClimbingCIPushSurvivorsUpEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		DoEntFire("!self", "RunScriptCode", "::ForceClimbingCIPushSurvivorsUp.UpdateSurvivors()", 1.0, null, Entities.First());
		
		ForceClimbingCIPushSurvivorsUpEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_team = function (params)
    {
		if(params.team == 2 || params.team == 4)
			DoEntFire("!self", "RunScriptCode", "::ForceClimbingCIPushSurvivorsUp.UpdateSurvivors()", 0.01, null, Entities.First());
    }
}

__CollectEventCallbacks(::ForceClimbingCIPushSurvivorsUpEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnInfectedSpawned.Scanner.ForceClimbingCIPushSurvivorsUp <- function(Entity, EntityIndex, Gender)
{
	this.Infecteds.append(Entity);
	this.InfCount++;
}.bindenv(::ForceClimbingCIPushSurvivorsUp)

::EventLib.OnThink.Scanner.ForceClimbingCIPushSurvivorsUp <- function()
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
		if(survivor.IsDead() || survivor.IsDying() || survivor.IsIncapacitated() || survivor.IsDominatedBySpecialInfected())
			continue;
		
		survs.append({survivor = survivor, id = survivor.GetPlayerUserId(), pos = survivor.GetOrigin()});
		count++;
	}
	
	if(count == 0)
		return;
	
	local infected, sequence, attachment;
	local pos_inf, pos_dif, z, vel;
	local t = Time();
	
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
		
		sequence = infected.GetSequence();
		if(sequence <= 0)
			continue;
		
		sequence = infected.GetSequenceName(sequence).tolower();
		if(sequence.find("climb") == null)
			continue;
		
		attachment = infected.LookupAttachment("head");
		if(attachment <= 0)
			continue;
		
		pos_inf = infected.GetAttachmentOrigin(attachment);
		
		foreach(idx, tbl in survs)
		{
			survivor = tbl.survivor;
			pos_dif = tbl.pos - pos_inf;
			
			if(pos_dif.z < 0.0)
				continue;
			
			if(fabs(pos_dif.x) > 30.0 || fabs(pos_dif.y) > 30.0)
				continue;
			
			z = pos_inf.z + 50.0;
			if(z > tbl.pos.z)
			{
				tbl.pos.z = z;
				pos_dif.z = 0.0;
				pos_dif.Norm();
				vel = survivor.GetVelocity() + pos_dif.Scale(5.0);
				vel.z = 300.0;
				survivor.SetVelocity(vel);
				
				this.Pushing[tbl.id] <- t;
			}
		}
	}
	
	foreach(id, time in clone(this.Pushing))
	{
		if(t - time > 0.1)
		{		
			delete this.Pushing[id];
			continue;
		}
		else if (t == time)
		{
			continue;
		}
		
		survivor = GetPlayerFromUserID(id);
		if(survivor)
		{
			vel = survivor.GetVelocity();
			vel.z = 0.0;
			survivor.SetVelocity(vel);
		}
	}
}.bindenv(::ForceClimbingCIPushSurvivorsUp)