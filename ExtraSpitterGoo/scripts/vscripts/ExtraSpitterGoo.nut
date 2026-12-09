/*
	Extra Spitter Goo by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnAbilityUse");

::ExtraSpitterGoo <-
{
	Settings = 
	{
		Extras = 
		[
			//          fw    right up                right up
			{offset = [ 0.0,  25.0, 0.0 ], theta = [  15.0, 0.0 ]},
			{offset = [ 0.0, -25.0, 0.0 ], theta = [ -15.0, 0.0 ]},
			
			/*
			{offset = [ - 7.3,  17.7, 0.0 ], theta = [  45.0, 0.0 ]},
			{offset = [ -25.0,  25.0, 0.0 ], theta = [  90.0, 0.0 ]},
			{offset = [ -42.7,  17.7, 0.0 ], theta = [ 135.0, 0.0 ]},
			{offset = [ -50.0,   0.0, 0.0 ], theta = [ 180.0, 0.0 ]},
			{offset = [ -42.7, -17.7, 0.0 ], theta = [ 225.0, 0.0 ]},
			{offset = [ -25.0, -25.0, 0.0 ], theta = [ 270.0, 0.0 ]},
			{offset = [ - 7.3, -17.7, 0.0 ], theta = [ 315.0, 0.0 ]},
			*/
		]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("ExtraSpitterGoo/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Extras ="
				"["
				"	//          fw    right up                right up"
				"	{offset = [ 0.0,  25.0, 0.0 ], theta = [  15.0, 0.0 ]},"
				"	{offset = [ 0.0, -25.0, 0.0 ], theta = [ -15.0, 0.0 ]},"
				"]"
			]
			HelperLib.SaveTable("ExtraSpitterGoo/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in ExtraSpitterGoo.Settings)
				{
					ExtraSpitterGoo.Settings[name] = val;
				}
			}
		}
		
		if(typeof(ExtraSpitterGoo.Settings.Extras) != "array")
		{
			ExtraSpitterGoo.Settings.Extras = 
			[
				{offset = [ 0.0,  25.0, 0.0 ], theta = [  15.0, 0.0 ]},
				{offset = [ 0.0, -25.0, 0.0 ], theta = [ -15.0, 0.0 ]},
			]
		}
		else
		{
			Table = clone(ExtraSpitterGoo.Settings.Extras);
			foreach(idx, tbl in Table)
			{
				if(!("offset" in tbl) || !("theta" in tbl))
					delete ExtraSpitterGoo.Settings.Extras[idx];
				
				try
				{
					while(tbl.offset.len() < 3)
						tbl.offset.append(0.0);
					
					tbl.offset[0] = tbl.offset[0].tofloat();
					tbl.offset[1] = tbl.offset[1].tofloat();
					tbl.offset[2] = tbl.offset[2].tofloat();
					
					while(tbl.theta.len() < 2)
						tbl.theta.append(0.0);
					
					tbl.theta[0] = tbl.theta[0].tofloat() * PI/180.0;
					tbl.theta[1] = tbl.theta[1].tofloat() * PI/180.0;
				}
				catch(a)
				{
					delete ExtraSpitterGoo.Settings.Extras[idx];
				}
			}
		}
		
		delete LoadSettings;
	}
	
	OnSpitterPrj = function(projectile, spitter)
	{
		local pos = projectile.GetOrigin();
		local vel = projectile.GetVelocity();
		local speed = vel.Length();
		vel.Norm();
		
		local forward = Vector(vel.x, vel.y, 0);
		forward.Norm();

		local right = Vector(forward.y, -forward.x, 0);
		
		local up = Vector(0.0,0.0,1.0);

		local last_prj = projectile;
		local prj = projectile;
		while (prj = Entities.FindByClassname(prj, "spitter_projectile"))
			last_prj = prj;
			
		if(projectile.ValidateScriptScope())
			projectile.GetScriptScope().ExtraSpitterGoo_Checked <- true;
		
		local vel_extra = Vector(0.0,0.0,0.0);
		local cy, sy, cp, sp, cx, sx, newxy, newz;
		local xy = sqrt(1.0 - vel.z*vel.z);
		if (xy <= 0.0)
			return;
		
		local inv = 1.0/xy;

		foreach (data in this.Settings.Extras)
		{
			DropSpit(pos + forward * data.offset[0] + right * data.offset[1] + up * data.offset[2]);

			prj = Entities.FindByClassname(last_prj, "spitter_projectile");
			last_prj = prj;
			
			/*
			y = atan2(vel.y, vel.x) - data.theta[0];
			p = asin(vel.z) + data.theta[1];
			cp = cos(p);
			vel_extra = Vector(cp * cos(y), cp * sin(y), sin(p));
			*/
			
			cy = cos(data.theta[0]);
			sy = sin(data.theta[0]);
			
			cp = cos(data.theta[1]);
			sp = sin(data.theta[1]);
			
			newxy = xy * cp - vel.z * sp;
			newz = vel.z * cp + xy * sp;
			
			cx = vel.x * inv;
			sx = vel.y * inv;
			
			vel_extra = Vector(newxy * (cx * cy + sx * sy), newxy * (sx * cy - cx * sy), newz);
			prj.SetVelocity(vel_extra * speed);
			if(spitter)
				NetProps.SetPropEntity(prj, "m_hThrower", spitter);
			
			if(prj.ValidateScriptScope())
				prj.GetScriptScope().ExtraSpitterGoo_Checked <- true;
		}
	}
}

::ExtraSpitterGooEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		ExtraSpitterGoo.LoadSettings();
		
		ExtraSpitterGooEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::ExtraSpitterGooEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnAbilityUse.Spitter.ExtraSpitterGoo <- function(Player, PlayerID)
{
	TimerLib.AddTimerByName("ExtraSpitterGoo_WaitSpit", 0.01, function(scope)
	{
		if(!Player.IsValid())
			return false;
		
		local prj = Player;
		while(prj = Entities.FindByClassname(prj, "spitter_projectile"))
		{
			if(prj.GetOwnerEntity() == Player)
			{
				if(prj.ValidateScriptScope() && !("ExtraSpitterGoo_Checked" in prj.GetScriptScope()))
				{
					TimerLib.AddTimer(0.01, function()
					{
						if(prj.IsValid())
							scope.OnSpitterPrj(prj, prj.GetOwnerEntity());
					});
					
					return false;
				}
			}
		}
		
		if(Player.IsDead() || Player.IsDying())
			return false;
		
		return true;
	}, this, TIMER_REPEAT);
}.bindenv(::ExtraSpitterGoo)