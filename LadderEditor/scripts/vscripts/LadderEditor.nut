/*
	Ladder Editor by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnThink");
IncludeScript("EventLib/OnChatTriggers");

::LadderEditor <-
{
	DrawLadderBound = function(ladder, nav_ladder, r, g, b, duration)
	{
		local pos = ladder.GetOrigin();
		local bottom = nav_ladder.GetBottomOrigin() + pos;
		local top = nav_ladder.GetTopOrigin() + pos;
		local width = nav_ladder.GetWidth();
		local normal = NetProps.GetPropVector(ladder, "m_climbableNormal");
		
		local right = Vector(0, 0, 1).Cross(normal);
		right.Norm();
		
		local half = right * (width * 0.5);
		
		local bottom_left  = bottom - half;
		local bottom_right = bottom + half;
		local top_left     = top - half;
		local top_right    = top + half;
		
		DebugDrawLine(bottom_left, bottom_right, r, g, b, true, duration);
		DebugDrawLine(top_left, top_right, r, g, b, true, duration);
		DebugDrawLine(bottom_left, top_left, r, g, b, true, duration);
		DebugDrawLine(bottom_right, top_right, r, g, b, true, duration);
	}
	
	GetSourceNavLadder = function(ladder)
	{
		local scope = ladder.GetScriptScope();
		if(scope && "_source" in ladder)
		{
			return scope._source.nav_ladder;
		}
		else
		{
			local ladders = {};
			NavMesh.GetAllLadders(ladders);
			
			local model = ladder.GetModelName();
			local ent;
			foreach(name, nav in ladders)
			{
				ent = nav.GetLadderEntity();
				if(ent && ent.GetModelName() == model)
				{
					return nav;
				}
			}
		}
		
		return null;
	}
	
	GetAimingLadder = function(Player)
	{
		local start = Player.EyePosition();
		local eye = Player.EyeAngles();
		local eye_vec = eye.Forward();
		local trace = 
		{
			start = start
			end = start + eye_vec.Scale(200.0)
			ignore = Player
			mask = TRACE_MASK_ALL
		}
		
		if (!TraceLine(trace))
			return null;
		if (!("pos" in trace))
			return null;
		
		local pos = trace.pos;
		
		local vec;
		local dot;
		local dot_best = -1.0;
		local nav_ladder = null
		local ladder = null;
		local pos_ladder;
		local scope;
		
		eye_vec.z = 0.0;
		
		local nav;
		local ent = null;
		while(ent = Entities.FindByClassname(ent, "func_simpleladder"))
		{
			nav = this.GetSourceNavLadder(ent);
			if(nav)
			{
				pos_ladder = (nav.GetBottomOrigin() + nav.GetTopOrigin() + ent.GetOrigin().Scale(2.0)).Scale(0.5);
				if((pos_ladder - pos).LengthSqr() <= 1000000.0)
				{
					vec = pos_ladder - start;
					vec.z = 0.0;
					vec.Norm();
					dot = vec.Dot(eye_vec);
					if(dot > 0.8 && dot > dot_best)
					{
						nav_ladder = nav;
						ladder = ent;
						dot_best = dot;
					}
				}
			}
		}
		
		if(ladder)
			return {nav_ladder = nav_ladder, ladder = ladder};
		
		return null;
	}
	
	Selecting = null
	Moving = false
	Rotating = false
}

::EventLib.OnThink.Scanner.LadderEditor <- function()
{
	local clone_ladder = this.Selecting;
	
	if(clone_ladder && clone_ladder.IsValid())
	{
		local scope = clone_ladder.GetScriptScope();
		if(scope && "_source" in scope)
		{
			local Player = GetListenServerHost();
			if(Player)
			{
				if(this.Moving)
				{
					local start = Player.EyePosition();
					local trace = 
					{
						start = start
						end = start + Player.EyeAngles().Forward().Scale(500.0)
						ignore = Player
						mask = TRACE_MASK_SHOT
					}
					
					if(TraceLine(trace))
					{
						if("pos" in trace)
						{
							clone_ladder.SetOrigin(trace.pos - scope._source.nav_ladder.GetBottomOrigin());
						}
					}
				}
				
				if(this.Rotating)
				{
					local n = Player.EyeAngles().Forward().Scale(-1.0);
					n.z = 0.0;
					n.Norm();
					
					NetProps.SetPropVector(clone_ladder, "m_climbableNormal", n);
				}
				
				this.DrawLadderBound(clone_ladder, scope._source.nav_ladder, 255, 255, 0, 0.1);
				
				local pos = clone_ladder.GetOrigin();
				local abs_pos = scope._source.nav_ladder.GetBottomOrigin() + pos;
				local normal = NetProps.GetPropVector(clone_ladder, "m_climbableNormal");
				local ang = atan2(-normal.y, -normal.x) * 57.295779513;
				
				ClientPrint(Player, HUD_PRINTCENTER, format("abs pos: %.2f %.2f %.2f\npos: %.2f %.2f %.2f\nang: %.2f (deg)", abs_pos.x, abs_pos.y, abs_pos.z, pos.x, pos.y, pos.z, ang));
			}
			else
			{
				this.Selecting = null;
			}
		}
		else
		{
			this.Selecting = null;
		}
	}
	else
	{
		this.Moving = false;
		this.Rotating = false;
	}
}.bindenv(::LadderEditor)

::EventLib.OnChatTriggers.Player.LadderEditor <- function(Player, PlayerID, args, length, text)
{
	if(Player != GetListenServerHost())
		return;
	
	local cmd = args[0].tolower();
	switch(cmd)
	{
		case "ladder_show":
		{
			ClientPrint(Player, HUD_PRINTTALK, "See console for the output.");
			
			printl("\nLadders:\n");
			
			local name;
			local pos;
			local abs_pos;
			local normal;
			local ang;
			
			local scope;
			local ladder = null;
			local nav;
			local hammerid;
			local h;
			local w;
			while(ladder = Entities.FindByClassname(ladder, "func_simpleladder"))
			{
				nav = this.GetSourceNavLadder(ladder);
				if(nav)
				{
					name = ladder.GetName();
					pos = ladder.GetOrigin();
					abs_pos = nav.GetBottomOrigin() + pos;
					normal = NetProps.GetPropVector(ladder, "m_climbableNormal");
					ang = atan2(-normal.y, -normal.x) * 57.295779513;
					hammerid = NetProps.GetPropInt(ladder, "m_iHammerID");
					h = nav.GetLength();
					w = nav.GetWidth();
					
					printl(format("[%d] func_simpleladder: %s (hammerid: %d)\n	model: \"%s\"\n	pos: %.2f %.2f %.2f (abs: %.2f %.2f %.2f)\n	normal: %.2f %.2f %.2f (ang: %.2f (deg))\n	height: %f\n	width: %f\n",
						ladder.GetEntityIndex(), name, hammerid,
						ladder.GetModelName(),
						pos.x, pos.y, pos.z, abs_pos.x, abs_pos.y, abs_pos.z,
						normal.x, normal.y, normal.z, ang, 
						h,
						w));
				}
				else
				{
					name = ladder.GetName();
					pos = ladder.GetOrigin();
					normal = NetProps.GetPropVector(ladder, "m_climbableNormal");
					ang = atan2(-normal.y, -normal.x) * 57.295779513;
					hammerid = NetProps.GetPropInt(ladder, "m_iHammerID");
					
					error(format("[%d] func_simpleladder: %s (hammerid: %d)\n	model: \"%s\"\n	pos: %.2f %.2f %.2f (abs: invalid)\n	normal: %.2f %.2f %.2f (ang: %f (deg))\n	height: invalid\n	width: invalid\n\n",
						ladder.GetEntityIndex(), name, hammerid, 
						ladder.GetModelName(),
						pos.x, pos.y, pos.z,
						normal.x, normal.y, normal.z, ang, 
						h,
						w));
				}
			}
			
			break;
		}
		case "ladder_draw":
		{
			local scope;
			local ladder = null;
			local nav;
			while(ladder = Entities.FindByClassname(ladder, "func_simpleladder"))
			{
				if(ladder == this.Selecting)
					continue;
				
				scope = ladder.GetScriptScope();
				if(ladder.GetName() == "clone_ladder")
				{
					this.DrawLadderBound(ladder, scope._source.nav_ladder, 0, 255, 0, 60.0);
				}
				else
				{
					nav = this.GetSourceNavLadder(ladder);
					if(nav)
					{
						if(NetProps.GetPropInt(ladder, "m_iHammerID") > 0)
						{
							this.DrawLadderBound(ladder, nav, 255, 0, 0, 60.0);
						}
						else
						{
							this.DrawLadderBound(ladder, nav, 0, 0, 255, 60.0);
						}
					}
					else
					{
						printl("LadderEditor: Invalid ladder. Cannot draw lines!");
					}
				}
			}
			
			ClientPrint(Player, HUD_PRINTTALK, "Lines drawn.");
			
			break;
		}
		case "ladder_clear":
		{
			ClientPrint(Player, HUD_PRINTTALK, "Drawing lines cleared.");
			
			DebugDrawClear();
			
			break;
		}
		case "ladder_clone":
		{
			local ladder = null;
			local nav_ladder = null;
			
			if(length > 1)
			{
				ladder = EntIndexToHScript(args[1].tointeger())
				if(ladder)
				{
					nav_ladder = this.GetSourceNavLadder(ladder);
				}
			}
			
			if(!ladder || !nav_ladder)
			{
				local tbl = this.GetAimingLadder(Player);
				if(!tbl)
				{
					ClientPrint(Player, HUD_PRINTTALK, "No valid ladder found!");
					break;
				}
				
				nav_ladder = tbl.nav_ladder;
				ladder = tbl.ladder;
			}
			
			local clone_ladder = SpawnEntityFromTable("func_simpleladder", 
			{
				targetname = "clone_ladder"
				model = ladder.GetModelName()
				origin = ladder.GetOrigin()
				TeamNum = 0
			});
			
			if(!clone_ladder || !clone_ladder.ValidateScriptScope())
				break;
			
			NetProps.SetPropVector(clone_ladder, "m_climbableNormal", NetProps.GetPropVector(ladder, "m_climbableNormal"));
			
			clone_ladder.GetScriptScope()._source <- 
			{
				ladder = ladder
				nav_ladder = nav_ladder
			}
			
			this.Selecting = clone_ladder;
			this.Moving = true;
			
			ClientPrint(Player, HUD_PRINTTALK, "Ladder cloned.");
			
			break;
		}
		case "ladder_move":
		{
			local clone_ladder = this.Selecting;
			if(clone_ladder == null || !clone_ladder.IsValid())
			{
				ClientPrint(Player, HUD_PRINTTALK, "No clone ladder selected!");
				break;
			}
			
			if(this.Moving)
			{
				ClientPrint(Player, HUD_PRINTTALK, "Stop moving.");
			}
			else
			{
				ClientPrint(Player, HUD_PRINTTALK, "Start moving.");
			}
			
			this.Moving = !this.Moving;
			
			break;
		}
		case "ladder_rotate":
		{
			local clone_ladder = this.Selecting;
			if(clone_ladder == null || !clone_ladder.IsValid())
			{
				ClientPrint(Player, HUD_PRINTTALK, "No clone ladder selected!");
				break;
			}
			
			if(this.Rotating)
			{
				ClientPrint(Player, HUD_PRINTTALK, "Stop rotating.");
			}
			else
			{
				ClientPrint(Player, HUD_PRINTTALK, "Start rotating.");
			}
			
			this.Rotating = !this.Rotating;
			
			break;
		}
		case "ladder_stop":
		{
			local clone_ladder = this.Selecting;
			if(clone_ladder == null || !clone_ladder.IsValid())
			{
				ClientPrint(Player, HUD_PRINTTALK, "No clone ladder selected!");
				break;
			}
			
			this.Moving = false;
			this.Rotating = false;
			
			ClientPrint(Player, HUD_PRINTTALK, "Stop moving and rotating.");
			
			break;
		}
		case "ladder_pos":
		{
			local clone_ladder = this.Selecting;
			if(clone_ladder == null || !clone_ladder.IsValid())
			{
				ClientPrint(Player, HUD_PRINTTALK, "No clone ladder selected!");
				break;
			}
			
			if(length <= 3)
			{
				local pos = clone_ladder.GetOrigin();
				
				ClientPrint(Player, HUD_PRINTTALK, format("Current position: %.2f %.2f %.2f", pos.x, pos.y, pos.z));
			}
			else
			{
				clone_ladder.SetOrigin(Vector(args[1].tofloat(), args[2].tofloat(), args[3].tofloat()));
				ClientPrint(Player, HUD_PRINTTALK, "Position set.");
				
				this.Moving = false;
			}
			
			break;
		}
		case "ladder_ang":
		{
			local clone_ladder = this.Selecting;
			if(clone_ladder == null || !clone_ladder.IsValid())
			{
				ClientPrint(Player, HUD_PRINTTALK, "No clone ladder selected!");
				break;
			}
			
			if(length <= 1)
			{
				local normal = NetProps.GetPropVector(clone_ladder, "m_climbableNormal");
				local ang = atan2(-normal.y, -normal.x) * 57.295779513;
				
				ClientPrint(Player, HUD_PRINTTALK, format("Current angle: %.2f ", ang));
			}
			else
			{
				local normal = QAngle(0.0, args[1].tofloat(), 0.0).Forward().Scale(-1.0);
				normal.z = 0.0;
				normal.Norm();
				
				NetProps.SetPropVector(clone_ladder, "m_climbableNormal", normal);
				ClientPrint(Player, HUD_PRINTTALK, "Angle set.");
				
				this.Rotating = false;
			}
			
			break;
		}
		case "ladder_select":
		{
			local tbl = this.GetAimingLadder(Player);
			if(!tbl)
			{
				ClientPrint(Player, HUD_PRINTTALK, "No valid ladder found!");
				break;
			}
			
			local nav_ladder = tbl.nav_ladder;
			local ladder = tbl.ladder;
			
			local clone_ladder = this.Selecting;
			if(ladder != clone_ladder)
			{
				local nav_ladder = tbl.nav_ladder;
				local ladder = tbl.ladder;
				local scope = ladder.GetScriptScope();
				if("_source" in scope)
				{
					ClientPrint(Player, HUD_PRINTTALK, "Selected a clone ladder.");
					this.Selecting = ladder;
				}
				else
				{
					ClientPrint(Player, HUD_PRINTTALK, "No valid ladder found!");
				}
			}
			else
			{
				ClientPrint(Player, HUD_PRINTTALK, "Deselected a clone ladder.");
				this.Selecting = null;
			}
			
			break;
		}
		case "ladder_remove": case "ladder_delete":
		{
			local clone_ladder = this.Selecting;
			if(clone_ladder == null || !clone_ladder.IsValid())
			{
				ClientPrint(Player, HUD_PRINTTALK, "No clone ladder selected!");
				break;
			}
			
			this.Selecting = null;
			clone_ladder.Kill();
			
			ClientPrint(Player, HUD_PRINTTALK, "Removed the clone ladder.");
			
			break;
		}
		case "ladder_remove_all": case "ladder_delete_all":
		{
			EntFire("clone_ladder", "Kill");
			this.Selecting = null;
			
			ClientPrint(Player, HUD_PRINTTALK, "All clone ladders have been removed.");
			
			break;
		}
		case "ladder_team": case "ladder_teamnum":
		{
			local clone_ladder = this.Selecting;
			if(clone_ladder == null || !clone_ladder.IsValid())
			{
				ClientPrint(Player, HUD_PRINTTALK, "No clone ladder selected!");
				break;
			}
			
			if(length <= 1)
			{
				ClientPrint(Player, HUD_PRINTTALK, format("Current team num: %d ", NetProps.GetPropInt(clone_ladder, "m_iTeamNum")));
				ClientPrint(Player, HUD_PRINTTALK, "0: Any team");
				ClientPrint(Player, HUD_PRINTTALK, "1: Spectator");
				ClientPrint(Player, HUD_PRINTTALK, "2: Survivor");
				ClientPrint(Player, HUD_PRINTTALK, "3: Infected");
				ClientPrint(Player, HUD_PRINTTALK, "4: L4D1_Survivor");
			}
			else
			{
				NetProps.SetPropInt(clone_ladder, "m_iTeamNum", args[1].tointeger());
				
				ClientPrint(Player, HUD_PRINTTALK, "Team num set.");
			}
			
			break;
		}
		case "ladder_save":
		{
			local ladder = this.Selecting;
			if(ladder == null || !ladder.IsValid())
			{
				ClientPrint(Player, HUD_PRINTTALK, "No clone ladder selected!");
				break;
			}
			
			this.Selecting = null;
			
			local new = "";
			local tbl = {};
			LocalTime(tbl);
			local targetname = "ladder_" + tbl.year.tostring() + "_" + tbl.month.tostring() + "_" + tbl.day.tostring() + "_" + tbl.hour.tostring() + tbl.minute.tostring() + tbl.second.tostring();
			
			local pos = ladder.GetOrigin();
			local abs_pos = ladder.GetScriptScope()._source.nav_ladder.GetBottomOrigin() + pos;
			local normal = NetProps.GetPropVector(ladder, "m_climbableNormal");
			local ang = atan2(-normal.y, -normal.x) * 57.295779513;
			
			new += format("%s = \n", targetname);
			new +=        "{\n";
			new += format("	model = \"%s\"\n", ladder.GetModelName());
			new += format("	origin = Vector(%f, %f, %f) //abs: \"%.2f %.2f %.2f\"\n", pos.x, pos.y, pos.z, abs_pos.x, abs_pos.y, abs_pos.z);
			new += format("	normal = Vector(%f, %f, %f) //ang: %.2f (deg)\n", normal.x, normal.y, normal.z, ang);
			new += format("	TeamNum = %d\n", NetProps.GetPropInt(ladder, "m_iTeamNum"));
			new +=        "}\n";
			
			local map = Director.GetMapName();
			local text = FileToString("ladderspawner/maps/" + map +".tbl");
			if(text && text != "")
			{
				local first = text.find("{");
				if (first != null)
				{
					text = text.slice(0, first) + text.slice(first + 1);
					
					local last = null;
					local pos = 0;
					
					while((pos = text.find("}", pos)) != null)
					{
						last = pos;
						pos++;
					}
					
					if (last != null)
					{
						text = text.slice(0, last) + text.slice(last + 1);
					}
				}
			}
			else
			{
				text = "\n";
			}
			
			local result = "{" + text + new + "}\n";
			
			if(result.len() <= 16000)
			{
				StringToFile("ladderspawner/maps/" + map +".tbl", result);
				
				ClientPrint(Player, HUD_PRINTTALK, "The ladder has been saved to /ems/ladderspawner/maps/" + map + ".tbl");
			}
			else
			{
				ClientPrint(Player, HUD_PRINTTALK, "Failed to save ladder - character limit reached!");
			}
			break;
		}
		case "ladder_save_all":
		{
			this.Selecting = null;
			
			local new = "";
			local tbl = {};
			LocalTime(tbl);
			local targetname = "ladder_" + tbl.year.tostring() + "_" + tbl.month.tostring() + "_" + tbl.day.tostring() + "_" + tbl.hour.tostring() + tbl.minute.tostring() + tbl.second.tostring();
			local count = 0;
			
			local pos, abs_pos, ang, normal;
			
			local ladder = null;
			while(ladder = Entities.FindByName(ladder, "clone_ladder"))
			{
				pos = ladder.GetOrigin();
				abs_pos = ladder.GetScriptScope()._source.nav_ladder.GetBottomOrigin() + pos;
				normal = NetProps.GetPropVector(ladder, "m_climbableNormal");
				ang = atan2(-normal.y, -normal.x) * 57.295779513;
				
				count++;
				
				new += format("%s = \n", targetname + "_" + count.tostring());
				new +=        "{\n";
				new += format("	model = \"%s\"\n", ladder.GetModelName());
				new += format("	origin = Vector(%f, %f, %f) //abs: \"%.2f %.2f %.2f\"\n", pos.x, pos.y, pos.z, abs_pos.x, abs_pos.y, abs_pos.z);
				new += format("	normal = Vector(%f, %f, %f) //ang: %.2f (deg)\n", normal.x, normal.y, normal.z, ang);
				new += format("	TeamNum = %d\n", NetProps.GetPropInt(ladder, "m_iTeamNum"));
				new +=        "}\n";
			}
			
			if(new == "")
			{
				ClientPrint(Player, HUD_PRINTTALK, "No clone ladder found!");
				break;
			}
			
			
			local map = Director.GetMapName();
			local text = FileToString("ladderspawner/maps/" + map +".tbl");
			if(text && text != "")
			{
				local first = text.find("{");
				if (first != null)
				{
					text = text.slice(0, first) + text.slice(first + 1);
					
					local last = null;
					local pos = 0;
					
					while((pos = text.find("}", pos)) != null)
					{
						last = pos;
						pos++;
					}
					
					if (last != null)
					{
						text = text.slice(0, last) + text.slice(last + 1);
					}
				}
			}
			else
			{
				text = "\n";
			}
			
			local result = "{" + text + new + "}\n";
			
			if(result.len() <= 16000)
			{
				StringToFile("ladderspawner/maps/" + map +".tbl", result);
				
				ClientPrint(Player, HUD_PRINTTALK, "All clone ladders have been saved to /ems/ladderspawner/maps/" + map + ".tbl");
			}
			else
			{
				ClientPrint(Player, HUD_PRINTTALK, "Failed to save ladders - character limit reached!");
			}
			break;
		}
	}
}.bindenv(::LadderEditor)