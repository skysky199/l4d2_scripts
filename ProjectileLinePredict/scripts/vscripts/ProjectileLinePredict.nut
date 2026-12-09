/*
	Projectile Line Predict by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D2] Projectile Line Predict
*	Author	:	LinLinLin (Miuwiki)
*	Descrp	:	Show the predict trace line of the projectile and the place where the projectile will finally stop.
*	Link	:	https://forums.alliedmods.net/showthread.php?p=2833420
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=LinLinLin
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnPlayerRunCmd");

::ProjectileLinePredict <-
{
	Settings = 
	{
		Targets = 3
		KeepHolding = 0
		Button = 32
		HoldButton = 0
		Width = 2.0
		Color = [255 255 255]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("ProjectileLinePredict/Settings", ProjectileLinePredict.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"Targets = 3"
				"KeepHolding = 0"
				"Button = 32"
				"HoldButton = 0"
				"Width = 2.0"
				"Color = [255 255 255]"
			]
			HelperLib.SaveTable("ProjectileLinePredict/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in ProjectileLinePredict.Settings)
				{
					ProjectileLinePredict.Settings[name] = val;
				}
			}
		}
		
		ProjectileLinePredict.Settings.Targets = ProjectileLinePredict.Settings.Targets.tointeger();
		
		ProjectileLinePredict.Settings.KeepHolding = !!ProjectileLinePredict.Settings.KeepHolding;
		
		ProjectileLinePredict.Settings.Button = ProjectileLinePredict.Settings.Button.tointeger();
		ProjectileLinePredict.Settings.HoldButton = ProjectileLinePredict.Settings.HoldButton.tointeger();
		
		ProjectileLinePredict.Settings.Width = ProjectileLinePredict.Settings.Width.tofloat();
		if(ProjectileLinePredict.Settings.Width < 0.1)
			ProjectileLinePredict.Settings.Width = 0.1;
		
		try
		{
			ProjectileLinePredict.Settings.Color[0] = ProjectileLinePredict.Settings.Color[0].tointeger() & 255;
			ProjectileLinePredict.Settings.Color[1] = ProjectileLinePredict.Settings.Color[1].tointeger() & 255;
			ProjectileLinePredict.Settings.Color[2] = ProjectileLinePredict.Settings.Color[2].tointeger() & 255;
		}
		catch(a)
		{
			ProjectileLinePredict.Settings.Color = [255 255 255];
		}
		
		delete LoadSettings;
	}
	
	//p = p0 + v0t + 1/2gt^2
	DoPredictLine = function(start_pos, start_vel, g, stepmax = 200)
	{
		local dt = this.Tick;
		local start_pos1 = null;
		local end_pos1 = null;
		local end_pos = null;
		local i = 0;
		local t;
		local tracetable = {};
		local TraceLineEx = ::HelperLib.TraceLineEx.bindenv(::HelperLib);
		
		t = dt;
		start_pos1 = start_pos + start_vel.Scale(t) + g.Scale(0.5 * t * t);
		
		tracetable = 
		{
			start = start_pos
			end = start_pos1
			mask = TRACE_MASK_ALL
			filter = function(ent)
			{
				return ent == Entities.First();
			}
		}
		
		i++;
		
		if(!TraceLineEx(tracetable))
		{
			local ret = 
			{
				start = start_pos
				end = start_pos
				control = start_pos
			}
			return ret;
		}
		if(tracetable.hit)
		{
			local ret = 
			{
				start = start_pos
				end = start_pos
				control = start_pos
			}
			return ret;
		}
		
		end_pos = start_pos1;
		
		while(stepmax > i)
		{
			t = (i+1)*dt;
			end_pos1 = end_pos;
			end_pos = start_pos + start_vel.Scale(t) + g.Scale(0.5 * t * t);
			
			tracetable = 
			{
				start = end_pos1
				end = end_pos
				mask = TRACE_MASK_ALL
				filter = function(ent)
				{
					return ent == Entities.First();
				}
			}
			
			i++;
			
			if(!TraceLineEx(tracetable))
				break;
			if(tracetable.hit)
				break;
		}
		
		if(!start_pos1 || !end_pos1 || !end_pos)
		{
			local ret = 
			{
				start = start_pos
				end = start_pos
				control = start_pos
			}
			return ret;
		}
		
		local control = this.GetControlPoint(start_pos, start_pos1, end_pos1, end_pos);
		if(control == null)
		{
			local ret = 
			{
				start = start_pos
				end = start_pos
				control = start_pos
			}
			return ret;
		}
		
		local ret = 
		{
			start = start_pos
			end = end_pos
			control = control
		}
		return ret;
	}
	
	//2 tangent lines intersection
	GetControlPoint = function(point1, point2, point3, point4)
	{
		/*
		local d1 = point2 - point1;
		local d2 = point4 - point3;
		local r  = point1 - point3;

		local a = d1.Dot(d1);
		local b = d1.Dot(d2);
		local c = d2.Dot(d2);
		local d = d1.Dot(r);
		local e = d2.Dot(r);

		local det = a * c - b * b;
		
		if(det <= 0.0)
			return null;
		
		local t = (b * e - c * d) / det;
		local s = (a * e - b * d) / det;
		
		local Q1 = point1 + d1 * t;
		local Q2 = point3 + d2 * s;
		
		return (Q1 + Q2) * 0.5;
		*/
		
		local d1 = point2 - point1;
		local d2 = point4 - point3;
		
		local cross = d1.Cross(d2);
		local lensqr = cross.LengthSqr();
		if(lensqr <= 0.0)
			return null;
		
		local t = ((point3 - point1).Cross(d2).Dot(cross)) / lensqr;
		
		return point1 + d1.Scale(t);
	}
	
	DrawLine = function(beam, start, end, control, width = 2.0, color = [0 255 0])
	{
		beam.SetOrigin(start);
		NetProps.SetPropVector(beam, "m_targetPosition", end);
		NetProps.SetPropVector(beam, "m_controlPosition", control);
		NetProps.SetPropFloat(beam, "m_scrollRate", 0.0);
		NetProps.SetPropFloat(beam, "m_flWidth", width);
		
		DoEntFire("!self", "color", color[0] + " " + color[1] + " " + color[2], 0.0, null, beam);
	}
	
	RemoveLine = function(PlayerID)
	{
		if(PlayerID in this.IsDrawing)
		{
			local beam = this.IsDrawing[PlayerID];
			if(this.IsDrawing[PlayerID].IsValid())
			{
				NetProps.SetPropVector(beam, "m_targetPosition", beam.GetOrigin());
				beam.SetModel("");
				this.IdleBeams.append(beam);
			}
			
			delete this.IsDrawing[PlayerID];
		}
	}
	
	Tick = 0.033
	IdleBeams = []
	IsDrawing = {}
	
	gravity = 800.0 * 0.4
	
	grenadelauncher_startpos_forward = 16.0
	grenadelauncher_startpos_right = 4.0
	grenadelauncher_startpos_up = 0.0
	grenadelauncher_vel_up = 100.0
	//grenadelauncher_vel_variance = 10.0
	grenadelauncher_velocity = 1200.0
}

::ProjectileLinePredictEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		ProjectileLinePredict.LoadSettings();
		
		if(!IsModelPrecached("sprites/laserbeam.spr"))
			PrecacheModel("sprites/laserbeam.spr");
		
		DoEntFire("!self", "RunScriptCode", format("::ProjectileLinePredict.Tick <- Time() - %f;", Time()), 0.01, null, Entities.First());
		
		DoEntFire("!self", "RunScriptCode", @"
		::ProjectileLinePredict.gravity <- Convars.GetFloat(""sv_gravity"") * 0.4;
		::ProjectileLinePredict.grenadelauncher_startpos_forward <- Convars.GetFloat(""grenadelauncher_startpos_forward"");
		::ProjectileLinePredict.grenadelauncher_startpos_right <- Convars.GetFloat(""grenadelauncher_startpos_right"");
		::ProjectileLinePredict.grenadelauncher_startpos_up <- Convars.GetFloat(""grenadelauncher_startpos_up"");
		::ProjectileLinePredict.grenadelauncher_vel_up <- Convars.GetFloat(""grenadelauncher_vel_up"");
		::ProjectileLinePredict.grenadelauncher_velocity <- Convars.GetFloat(""grenadelauncher_velocity"");
		", 1.0, null, Entities.First());
		
		ProjectileLinePredictEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_server_cvar = function (params)
    {
		if(params.cvarname == "sv_gravity")
			::ProjectileLinePredict.gravity <- Convars.GetFloat("sv_gravity") * 0.4;
    }
}

__CollectEventCallbacks(::ProjectileLinePredictEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnPlayerRunCmd.Scanner.ProjectileLinePredict <- function(Player, PlayerID, Button)
{
	if(!(Button & this.Settings.Button))
		return;
	if(this.Settings.HoldButton)
	{
		if(!(Player.GetButtonMask() & this.Settings.HoldButton))
			return;
	}
	
	local beam;
	if(PlayerID in this.IsDrawing)
	{
		beam = this.IsDrawing[PlayerID];
		if(this.IsDrawing[PlayerID].IsValid())
		{
			NetProps.SetPropVector(beam, "m_targetPosition", beam.GetOrigin());
			beam.SetModel("");
			this.IdleBeams.append(beam);
		}
		
		delete this.IsDrawing[PlayerID];
		return;
	}
	else
	{
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		
		switch(this.Settings.Targets & 3)
		{
			case 3:
			{
				if(!NetProps.HasProp(Weapon, "m_bRedraw") && Weapon.GetClassname() != "weapon_grenade_launcher")
					return;
				break;
			}
			case 1:
			{
				if(!NetProps.HasProp(Weapon, "m_bRedraw"))
					return;
				break;
			}
			case 2:
			{
				if(Weapon.GetClassname() != "weapon_grenade_launcher")
					return;
				break;
			}
			default:
			{
				return;
			}
		}
		
		beam = (0 in this.IdleBeams) ? this.IdleBeams.pop() : SpawnEntityFromTable("env_quadraticbeam", {origin = Vector(0.0,0.0,0.0)});
		if(beam && beam.IsValid())
		{
			this.IsDrawing[PlayerID] <- beam;
			beam.SetModel("sprites/laserbeam.spr");
		}
		else
		{
			return;
		}
	}
	
	TimerLib.TriggerTimer(TimerLib.AddTimer(0.05, function(scope)
	{
		if(!Player.IsValid() || !beam.IsValid())
		{
			scope.RemoveLine(PlayerID);
			return false;
		}
		
		if(scope.Settings.KeepHolding)
		{
			if(!(Player.GetButtonMask() & scope.Settings.Button))
			{
				scope.RemoveLine(PlayerID);
				return false;
			}
		}
		
		if(PlayerID in scope.IsDrawing)
		{
			local Weapon = Player.GetActiveWeapon();
			if(!Weapon)
			{
				scope.RemoveLine(PlayerID);
				return false;
			}
			
			switch(scope.Settings.Targets & 3)
			{
				case 3:
				{
					local IsGL = false;
					if(Weapon.GetClassname() == "weapon_grenade_launcher")
						IsGL = true;
					else if (!NetProps.HasProp(Weapon, "m_bRedraw"))
					{
						scope.RemoveLine(PlayerID);
						return false;
					}
					
					if(IsGL)
					{
						local pos = Player.EyePosition();
						local ang = Player.EyeAngles();
						local forward = ang.Forward();
						local right = ang.Left(); //returns right vector.
						local up = ang.Up();
						pos += forward * scope.grenadelauncher_startpos_forward;
						pos += right * scope.grenadelauncher_startpos_right;
						pos += up * scope.grenadelauncher_startpos_up;
						
						local vel = forward.Scale(scope.grenadelauncher_velocity) + up.Scale(scope.grenadelauncher_vel_up);
						
						local ret = scope.DoPredictLine(
						pos,
						vel,
						Vector(0.0,0.0,-scope.gravity));
						
						scope.DrawLine(beam, ret.start, ret.end, ret.control, scope.Settings.Width, scope.Settings.Color);
					}
					else
					{
						local ang = Player.EyeAngles();
						local forward = ang.Forward();
						
						local ret = scope.DoPredictLine(
						Player.EyePosition() + forward.Scale(16.0),
						forward.Scale(750.0) + Player.GetVelocity(),
						Vector(0.0,0.0,-scope.gravity));
						
						scope.DrawLine(beam, ret.start, ret.end, ret.control, scope.Settings.Width, scope.Settings.Color);
					}
					
					break;
				}
				case 1:
				{
					if (!NetProps.HasProp(Weapon, "m_bRedraw"))
					{
						scope.RemoveLine(PlayerID);
						return false;
					}
					
					local ang = Player.EyeAngles();
					local forward = ang.Forward();
					
					local ret = scope.DoPredictLine(
					Player.EyePosition() + forward.Scale(16.0),
					forward.Scale(750.0) + Player.GetVelocity(),
					Vector(0.0,0.0,-scope.gravity));
					
					scope.DrawLine(beam, ret.start, ret.end, ret.control, scope.Settings.Width, scope.Settings.Color);
					
					break;
				}
				case 2:
				{
					if(Weapon.GetClassname() != "weapon_grenade_launcher")
					{
						scope.RemoveLine(PlayerID);
						return false;
					}
					
					local pos = Player.EyePosition();
					local ang = Player.EyeAngles();
					local forward = ang.Forward();
					local right = ang.Left(); //returns right vector.
					local up = ang.Up();
					pos += forward * scope.grenadelauncher_startpos_forward;
					pos += right * scope.grenadelauncher_startpos_right;
					pos += up * scope.grenadelauncher_startpos_up;
					
					local vel = forward.Scale(scope.grenadelauncher_velocity) + up.Scale(scope.grenadelauncher_vel_up);
					
					local ret = scope.DoPredictLine(
					pos,
					vel,
					Vector(0.0,0.0,-scope.gravity));
					
					scope.DrawLine(beam, ret.start, ret.end, ret.control, scope.Settings.Width, scope.Settings.Color);
					
					break;
				}
			}
			
			return true;
		}
		
		return false;
	}, this, TIMER_REPEAT));
}.bindenv(::ProjectileLinePredict)