/*
	Infected Like Alarm Cars by skysky199 (STEAM_1:0:56199937)
*/

::InfectedLikeAlarmCars <-
{
	LastCarIndex = 0
}

::InfectedLikeAlarmCarsEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		InfectedLikeAlarmCarsEvents.OnGameEvent_triggered_car_alarm({});
		
		InfectedLikeAlarmCarsEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_create_panic_event = function (params)
	{
		InfectedLikeAlarmCarsEvents.OnGameEvent_triggered_car_alarm({});
	}
	
	OnGameEvent_triggered_car_alarm = function (params)
	{
		local lastid = InfectedLikeAlarmCars.LastCarIndex;
		local last = EntIndexToHScript(lastid);
		if(last && last.GetClassname() != "prop_car_alarm")
			last = null;
		
		while(last = Entities.FindByClassname(last, "prop_car_alarm"))
		{
			if(last.ValidateScriptScope())
			{
				local Scope = last.GetScriptScope();
				
				if(!("_info_chase" in Scope))
				{
					Scope._info_chase <- null;
				
					Scope.OnStart <- function()
					{
						local info_chase = this._info_chase;
						if(!info_chase)
							info_chase = SpawnEntityFromTable("info_goal_infected_chase", {origin = self.GetOrigin()});
						else if(!info_chase.IsValid())
							info_chase = SpawnEntityFromTable("info_goal_infected_chase", {origin = self.GetOrigin()});
						
						if(!info_chase)
							return;
							
						DoEntFire("!self", "SetParent", "!activator", 0.0, self, info_chase);
						DoEntFire("!self", "RunScriptCode", "self.SetLocalOrigin(Vector(0.0,0.0,100.0))", 0.0, null, info_chase);
						DoEntFire("!self", "Enable", "", 0.0, null, info_chase);
						DoEntFire("!self", "Kill", "", 30.0, null, info_chase);
						
						this._info_chase = info_chase;
					}
					Scope.OnEnd <- function()
					{
						local info_chase = this._info_chase;
						this._info_chase = null;
						
						if(!info_chase)
							return;
						else if(!info_chase.IsValid())
							return;
						
						info_chase.Kill();
					}
					
					last.ConnectOutput("OnCarAlarmStart", "OnStart");
					last.ConnectOutput("OnCarAlarmEnd", "OnEnd");
				}
				
				lastid = last.GetEntityIndex();
			}
		}
		
		InfectedLikeAlarmCars.LastCarIndex = lastid;
	}
}

__CollectEventCallbacks(::InfectedLikeAlarmCarsEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);