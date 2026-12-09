/*
	Spitter Goo Fly Fix by skysky199 (STEAM_1:0:56199937)
*/

if("EventLib" in getroottable() && "OnEntitySpawned" in EventLib)
{

IncludeScript("EventLib/OnEntitySpawned");
IncludeScript("TimerLib/TimerLib");

::EventLib.OnEntitySpawned.Scanner.SpitterGooFlyFix <- function(Entity, EntityIndex, Classname)
{
	if(Classname == "spitter_projectile")
	{
		TimerLib.AddTimerByName("SFFF_" + EntityIndex.tostring(), 0.1, function()
		{
			if(!Entity.IsValid())
				return false;
			
			local p = Entity.GetOrigin();
			local player = Entities.FindByClassnameNearest("player", p, 10.0);
			if(player)
			{
				TimerLib.AddTimer(0.1, function(last_pos)
				{
					if(Entity.IsValid() && player.IsValid())
					{
						local ent_pos = Entity.GetOrigin();
						local vec = player.GetOrigin() - ent_pos;
						
						if(fabs(vec.x) <= 2.0 && fabs(vec.y) <= 2.0 && fabs(vec.z) <= 5.0 && (ent_pos.z - last_pos.z) > 0.0)
						{
							Entity.Kill();
						}
					}
					
					return false;
				}, p);
			}
			
			return true;
		}, null, TIMER_REPEAT);
	}
}

}
else
{

IncludeScript("TimerLib/TimerLib");

/*
::SpitterGooFlyFix <-
{
	
}
*/

::SpitterGooFlyFixEvents <-
{
	OnGameEvent_ability_use = function (params)
	{
		if(params.ability != "ability_spit")
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local GetGooDelay = function()
		{
			local goo = Entities.FindByClassnameNearest("spitter_projectile", Player.GetOrigin(), 300.0);
			
			if(!goo)
				return false;
			
			local CheckPlayer = function()
			{
				if(!goo.IsValid())
					return false;
				
				local p = goo.GetOrigin();
				local player = Entities.FindByClassnameNearest("player", p, 10.0);
				if(player)
				{
					local Delay = function(args)
					{
						local ent = args.ent;
						local pos = args.pos;
						
						if(ent.IsValid() && player.IsValid())
						{
							local ent_pos = ent.GetOrigin();
							local vec = player.GetOrigin() - ent_pos;
							
							if(fabs(vec.x) <= 2.0 && fabs(vec.y) <= 2.0 && fabs(vec.z) <= 5.0 && (ent_pos.z - pos.z) > 0.0)
							{
								ent.Kill();
							}
						}
						
						return false;
					}
					
					TimerLib.AddTimer(0.1, Delay, {ent = goo, pos = p});
				}
				
				return true;
			}
			
			TimerLib.AddTimerByName("SFFF_" + goo.GetEntityIndex().tostring(), 0.1, CheckPlayer, null, TIMER_REPEAT);
			
			return false;
		}
		
		TimerLib.AddTimer(0.25, GetGooDelay);
	}
	
	OnGameEvent_player_jump_apex = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local movetype = NetProps.GetPropInt(Player, "movetype");
		if(movetype == MOVETYPE_NOCLIP)
			return;
		
		local goo = null;
		
		local Delay = function(args)
		{
			local ent = args.ent;
			local pos = args.pos;
			
			if(ent.IsValid() && Player.IsValid())
			{
				local ent_pos = ent.GetOrigin();
				local vec = Player.GetOrigin() - ent_pos;
				
				if(fabs(vec.x) <= 2.0 && fabs(vec.y) <= 2.0 && fabs(vec.z) <= 5.0 && (ent_pos.z - pos.z) > 0.0)
				{
					ent.Kill();
				}
			}
			
			return false;
		}
		
		while((goo = Entities.FindByClassnameWithin(goo, "spitter_projectile", Player.GetOrigin(), 15.0)) != null)
		{
			TimerLib.AddTimer(0.1, Delay, {ent = goo, pos = goo.GetOrigin()});
		}
	}
}

__CollectEventCallbacks(::SpitterGooFlyFixEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

}