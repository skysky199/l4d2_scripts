/*
	Prop Modifier Addon by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("WeaponLib/WeaponLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnPlayerRunCmd");
IncludeScript("EventLib/OnChatTriggers");

::PropModifier_Addon <-
{
	IsAdmin = function (Player)
	{
		if (Director.IsSinglePlayerGame() || Player == GetListenServerHost())
			return true;
		return false;
	}
	
	Admins = {}
}

::EventLib.OnThink.Scanner.PropModifier <- function()
{
	local player, prop;
	foreach(id, tbl in this.Admins)
	{
		player = GetPlayerFromUserID(id)
		if(!player)
			continue;
		
		prop = tbl.CurrentProp;
		if(prop && prop.IsValid())
		{
			local pos = prop.GetOrigin();
			local ang = prop.GetAngles();
			
			ClientPrint(player, HUD_PRINTCENTER, format("pos: %.2f %.2f %.2f\nang: %.2f %.2f %.2f", pos.x, pos.y, pos.z, ang.x, ang.y, ang.z));
			
			if(tbl.Moving)
			{
				local start = player.EyePosition();
				local trace = 
				{
					start = start
					end = start + player.EyeAngles().Forward().Scale(500.0)
					mask = TRACE_MASK_SHOT
					filter = function(ent)
					{
						if(ent == player)
							return false;
						if(ent == prop)
							return false;
						
						return true;
					}
				}
				
				if(::HelperLib.TraceLineEx(trace))
				{
					if("pos" in trace)
					{
						prop.SetOrigin(trace.pos);
					}
				}
			}
			if(tbl.Rotating)
			{
				prop.SetAngles(player.GetAngles());
			}
		}
	}
}.bindenv(::PropModifier_Addon)

::EventLib.OnPlayerRunCmd.Scanner.PropModifier <- function(Player, PlayerID, Button)
{
	if(!(PlayerID in this.Admins))
		return;
	
	if(NetProps.GetPropInt(Player, "m_MoveType") == 0)
	{
		NetProps.SetPropInt(Player, "m_MoveType", 2);
	}
	
	local scope = this.Admins[PlayerID];
	local ent = scope.CurrentProp;
		
	if (!ent)
		return;
	if (!ent.IsValid())
		return;
	
	if(scope.PosStep > 0)
	{
		if(Player.GetButtonMask() & BUTTON_ATTACK)
		{
			Player.SetVelocity(Vector(0,0,0));
			NetProps.SetPropInt(Player, "m_MoveType", 0);
		}
		else
			return;
		
		local pos = ent.GetOrigin();
		local dir = "x";
		
		if(Button & BUTTON_FORWARD)
		{
			local looking = Player.GetForwardVector();
			local abslooking = {};
			abslooking.x <- fabs(looking.x);
			abslooking.y <- fabs(looking.y);
			
			if(abslooking.x >= abslooking.y)
				dir = "x";
			else
				dir = "y";
				
			if(looking[dir] >= 0)
				pos[dir] += scope.PosStep;
			else
				pos[dir] -= scope.PosStep;
				
			ent.SetOrigin(pos);
			//ClientPrint(Player, HUD_PRINTTALK, "\x01" + "Set pos to " + pos.tostring());
		}
		if(Button & BUTTON_BACK)
		{
			local looking = Player.GetForwardVector();
			local abslooking = {};
			abslooking.x <- fabs(looking.x);
			abslooking.y <- fabs(looking.y);
			
			if(abslooking.x >= abslooking.y)
				dir = "x";
			else
				dir = "y";
				
			if(looking[dir] >= 0)
				pos[dir] -= scope.PosStep;
			else
				pos[dir] += scope.PosStep;
				
			ent.SetOrigin(pos);
			
			//ClientPrint(Player, HUD_PRINTTALK, "\x01" + "Set pos to " + pos.tostring());
		}
		if(Button & BUTTON_MOVELEFT)
		{
			local looking = Player.GetAngles();
			looking.y += 90.0;
			looking = HelperLib.VectorFromQAngle(looking);
			local abslooking = {};
			abslooking.x <- fabs(looking.x);
			abslooking.y <- fabs(looking.y);
			
			if(abslooking.x >= abslooking.y)
				dir = "x";
			else
				dir = "y";
				
			if(looking[dir] >= 0)
				pos[dir] += scope.PosStep;
			else
				pos[dir] -= scope.PosStep;
			
			ent.SetOrigin(pos);
			
			//ClientPrint(Player, HUD_PRINTTALK, "\x01" + "Set pos to " + pos.tostring());
		}
		if(Button & BUTTON_MOVERIGHT)
		{
			local looking = Player.GetAngles();
			looking.y += 90.0;
			looking = HelperLib.VectorFromQAngle(looking);
			local abslooking = {};
			abslooking.x <- fabs(looking.x);
			abslooking.y <- fabs(looking.y);
			
			if(abslooking.x >= abslooking.y)
				dir = "x";
			else
				dir = "y";
				
			if(looking[dir] >= 0)
				pos[dir] -= scope.PosStep;
			else
				pos[dir] += scope.PosStep;
			
			ent.SetOrigin(pos);
			
			//ClientPrint(Player, HUD_PRINTTALK, "\x01" + "Set pos to " + pos.tostring());
		}
		if(Button & (BUTTON_WALK|BUTTON_SCORE))
		{
			pos.z += scope.PosStep;
			ent.SetOrigin(pos);
			
			//ClientPrint(Player, HUD_PRINTTALK, "\x01" + "Set pos to " + pos.tostring());
		}
		if(Button & BUTTON_DUCK)
		{
			pos.z -= scope.PosStep;
			ent.SetOrigin(pos);
			
			//ClientPrint(Player, HUD_PRINTTALK, "\x01" + "Set pos to " + pos.tostring());
		}
	}
	else if(scope.AngStep > 0)
	{
		if(Player.GetButtonMask() & BUTTON_ATTACK)
		{
			Player.SetVelocity(Vector(0,0,0));
			NetProps.SetPropInt(Player, "m_MoveType", 0);
		}
		else
			return;
		
		local ang = ent.GetAngles();
		if(Button & BUTTON_FORWARD)
		{
			ang.x += scope.AngStep;
			if(ang.x >= 360.0)
				ang.x -= 360.0;
				
			ent.SetAngles(ang);
			
			//ClientPrint(Player, HUD_PRINTTALK, "\x01" + "Set ang to " + ang.tostring());
		}
		if(Button & BUTTON_BACK)
		{
			ang.x -= scope.AngStep;
			if (ang.x < 0)
				ang.x += 360.0;
			ent.SetAngles(ang);
			
			//ClientPrint(Player, HUD_PRINTTALK, "\x01" + "Set ang to " + ang.tostring());
		}
		if(Button & BUTTON_MOVELEFT)
		{
			ang.y += scope.AngStep;
			if(ang.y >= 360.0)
				ang.y -= 360.0;
			ent.SetAngles(ang);
			
			//ClientPrint(Player, HUD_PRINTTALK, "\x01" + "Set ang to " + ang.tostring());
		}
		if(Button & BUTTON_MOVERIGHT)
		{
			ang.y -= scope.AngStep;
			if (ang.y < 0)
				ang.y += 360.0;
			ent.SetAngles(ang);
			
			//ClientPrint(Player, HUD_PRINTTALK, "\x01" + "Set ang to " + ang.tostring());
		}
		if(Button & (BUTTON_WALK|BUTTON_SCORE))
		{
			ang.z += scope.AngStep;
			if(ang.z >= 360.0)
				ang.z -= 360.0;
			ent.SetAngles(ang);
			
			//ClientPrint(Player, HUD_PRINTTALK, "\x01" + "Set ang to " + ang.tostring());
		}
		if(Button & BUTTON_DUCK)
		{
			ang.z -= scope.AngStep;
			if (ang.z < 0)
				ang.z += 360.0;
			ent.SetAngles(ang);
			
			//ClientPrint(Player, HUD_PRINTTALK, "\x01" + "Set ang to " + ang.tostring());
		}
	}
}.bindenv(::PropModifier_Addon)

::EventLib.OnChatTriggers.Player.PropModifier <- function(Player, PlayerID, args, length, text)
{
	if ("AdminSystem" in getroottable())
	{
		if (!AdminSystem.IsAdmin(VSLib.Player(Player)))
			return;
	}
	else if ("AdminCommands" in getroottable())
	{
		if (!AdminCommands.HasAdminFlags(Player, "bz"))
			return;
	}
	else if (!PropModifier_Addon.IsAdmin(Player))
		return;
	
	if(!(PlayerID in this.Admins))
	{
		this.Admins[PlayerID] <-
		{
			PosStep = 0
			AngStep = 0
			CurrentProp = null
			
			Moving = false
			Rotating = false
		}
	}
	
	local scope = this.Admins[PlayerID];
	
	local cmd = args[0].tolower();
	switch(cmd)
	{
		case "prop_look":
		{
			local ent = null;
			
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
				if(trace.hit && trace.enthit && trace.enthit != Entities.First())
					ent = trace.enthit;
			}
			
			if(!ent && "pos" in trace)
			{
				ent = Entities.FindByClassnameNearest("prop_*", trace.pos, 100.0);
				if(!ent)
				{
					ent = Entities.FindByClassnameNearest("upgrade_*", trace.pos, 100.0);
				}
				if(!ent)
				{
					ent = Entities.FindByClassnameNearest("weapon_*", trace.pos, 100.0);
					if(ent && ent.GetOwnerEntity())
						ent = null;
				}
			}
			
			if(ent)
			{
				local classname = ent.GetClassname();
				local pos = ent.GetOrigin().ToKVString();
				local ang = ent.GetAngles().ToKVString();
				local hamerid = NetProps.GetPropInt(ent, "m_iHammerID").tostring();
				local meleename = classname.find("melee") != null ? WeaponLib.GetMeleeName(ent) : null;
				
				local text = "";
				
				if(meleename)
				{
					text = "Current looking prop:\n"
						+ "classname = \"" + classname + "\" (" + meleename + ")\n"
						+ "origin = \"" + pos + "\"\n"
						+ "angles = \"" + ang + "\"\n"
						+ "model = \"" + ent.GetModelName() + "\"\n"
						+ "hammerid = \"" + hamerid + "\"";
				}
				else
				{
					local weaponname = classname.find("_spawn") != null ? WeaponLib.GetWeaponNameFromModel(ent) : null;
					
					if(weaponname)
					{
						text = "Current looking prop:\n"
							+ "classname = \"" + classname + "\" (" + weaponname + ")\n"
							+ "origin = \"" + pos + "\"\n"
							+ "angles = \"" + ang + "\"\n"
							+ "model = \"" + ent.GetModelName() + "\"\n"
							+ "hammerid = \"" + hamerid + "\"";
					}
					else
					{
						text = "Current looking prop:\n"
							+ "classname = \"" + classname + "\"\n"
							+ "origin = \"" + pos + "\"\n"
							+ "angles = \"" + ang + "\"\n"
							+ "model = \"" + ent.GetModelName() + "\"\n"
							+ "hammerid = \"" + hamerid + "\"";
					}
				}
				PrintLib.PrintToChatEx(0.1, Player, text);
			}
			else
			{
				PrintLib.PrintToChatEx(0.1, Player, "Current looking prop:\n(none)");
			}
			
			break;
		}
		case "lock": case "prop_lock":
		{
			local ent = scope.CurrentProp;
			if(ent)
			{
				if(ent.IsValid())
					HelperLib.SetEntityGlow(ent);
			}
			scope.CurrentProp = null;
			
			ent = null;
			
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
				if(trace.hit && trace.enthit && trace.enthit != Entities.First())
					ent = trace.enthit;
			}
			
			if(!ent && "pos" in trace)
			{
				ent = Entities.FindByClassnameNearest("prop_*", trace.pos, 100.0);
				if(!ent)
				{
					ent = Entities.FindByClassnameNearest("upgrade_*", trace.pos, 100.0);
				}
				if(!ent)
				{
					ent = Entities.FindByClassnameNearest("weapon_*", trace.pos, 100.0);
					if(ent && ent.GetOwnerEntity())
						ent = null;
				}
			}
			
			if(ent)
			{
				local name = ent.GetClassname();
				if(name == "player" || name == "infected" || name == "witch")
					return;
				
				HelperLib.SetEntityGlow(ent, 3, 100000.0, 0.0, 42230);
				
				scope.CurrentProp = ent;
				local text = "Locked prop: " + ent.GetClassname();
				text += "\n";
				text += "To save spawn-prop settings, use !prop_save \x04<0=static 1=physics 2=dynamic> (No need if it's a weapon)\x01";
				text += "\n";
				text += "To save delete-prop settings, use !prop_del";
				PrintLib.PrintToChatEx(0.1, Player, text);
			}
			
			break;
		}
		case "unlock": case "prop_unlock":
		{
			local ent = scope.CurrentProp;
			if(ent)
			{
				if(ent.IsValid())
					HelperLib.SetEntityGlow(ent);
			}
			scope.CurrentProp = null;
			
			break;
		}
		case "prop_clone":
		{
			local ent = scope.CurrentProp;
			if(!ent || !ent.IsValid())
			{
				ent = null;
				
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
					if(trace.hit && trace.enthit && trace.enthit != Entities.First())
						ent = trace.enthit;
				}
				
				if(!ent && "pos" in trace)
				{
					ent = Entities.FindByClassnameNearest("prop_*", trace.pos, 100.0);
					if(!ent)
					{
						ent = Entities.FindByClassnameNearest("upgrade_*", trace.pos, 100.0);
					}
					if(!ent)
					{
						ent = Entities.FindByClassnameNearest("weapon_*", trace.pos, 100.0);
					}
				}
			}
			else
			{
				HelperLib.SetEntityGlow(ent);
			}
			
			if(ent)
			{
				local classname = ent.GetClassname();
				local kvs = 
				{
					origin = ent.GetOrigin()
					angles = ent.GetAngles().ToKVString()
					model = ent.GetModelName()
				}
				
				if(NetProps.HasProp(ent, "m_spawnflags"))
					kvs.spawnflags <- NetProps.GetPropInt(ent, "m_spawnflags");
				
				if(NetProps.HasProp(ent, "m_nSkin"))
					kvs.skin <- NetProps.GetPropInt(ent, "m_nSkin");
				
				if(NetProps.HasProp(ent, "m_nWeaponSkin"))
					kvs.weaponskin <- NetProps.GetPropInt(ent, "m_nWeaponSkin");
				
				switch(classname)
				{
					case "weapon_melee": case "weapon_melee_spawn":
					{
						classname = "weapon_melee_spawn";
						kvs.melee_weapon <- WeaponLib.GetMeleeName(ent);
						if(kvs.melee_weapon == null)
							kvs.melee_weapon = "any";
						kvs.count <- 1;
						
						break;
					}
					case "weapon_spawn":
					{
						kvs.weapon_selection <- WeaponLib.GetWeaponNameFromModel(ent);
						if(kvs.weapon_selection == null)
							kvs.weapon_selection = "any";
						
						kvs.count <- 4;
						kvs.spawn_without_director <- 1;
						
						break;
					}
					default:
					{
						if(classname.find("_spawn") != null)
						{
							classname = "weapon_spawn";
							kvs.weapon_selection <- WeaponLib.GetWeaponNameFromModel(ent);
							if(kvs.weapon_selection == null)
								kvs.weapon_selection = "any";
							
							kvs.count <- 4;
							kvs.spawn_without_director <- 1;
						}
						else if (classname.find("prop_door_") != null)
							kvs.speed <- 200;
						
						break;
					}
				}
				
				scope.CurrentProp = SpawnEntityFromTable(classname, kvs);
				if(scope.CurrentProp)
				{
					HelperLib.RequestFrame(function()
					{
						HelperLib.SetEntityGlow(scope.CurrentProp, 3, 100000.0, 0.0, 42230);
						scope.Moving = true;
					}, null, scope.CurrentProp);
				}
			}
			
			break;
		}
		case "prop_remove":
		{
			local ent = scope.CurrentProp;
			if(ent && ent.IsValid())
			{
				HelperLib.SetEntityGlow(ent);
				ent.Kill();
			}
			
			break;
		}
		case "prop_move":
		{
			scope.Moving = !scope.Moving;
			
			break;
		}
		case "prop_rotate":
		{
			scope.Rotating = !scope.Rotating;
			
			break;
		}
		case "prop_stop":
		{
			scope.Moving = false;
			scope.Rotating = false;
			
			break;
		}
		case "prop_pos":
		{
			local ent = scope.CurrentProp;
			if(ent && ent.IsValid())
			{
				if(length <= 3)
				{
					local pos = ent.GetOrigin();
					
					ClientPrint(Player, HUD_PRINTTALK, format("Current position: %.2f %.2f %.2f", pos.x, pos.y, pos.z));
				}
				else
				{
					scope.Moving = false;
					ent.SetOrigin(Vector(args[1].tofloat(), args[2].tofloat(), args[3].tofloat()));
				}
			}
			
			break;
		}
		case "prop_ang":
		{
			local ent = scope.CurrentProp;
			if(ent && ent.IsValid())
			{
				if(length <= 3)
				{
					local ang = ent.GetAngles();
					
					ClientPrint(Player, HUD_PRINTTALK, format("Current angles: %.2f %.2f %.2f", ang.x, ang.y, ang.z));
				}
				else
				{
					scope.Rotating = false;
					ent.SetAngles(Vector(args[1].tofloat(), args[2].tofloat(), args[3].tofloat()));
				}
			}
			
			break;
		}
		case "pos":
		{
			if (length >= 2)
			{
				scope.AngStep = 0;
				
				scope.PosStep = args[1].tofloat();
			}
			
			break;
		}
		case "ang":
		{
			if (length >= 2)
			{
				scope.PosStep = 0;
				
				scope.AngStep = args[1].tofloat();
			}
			
			break;
		}
		case "angzero": case "zeroang":
		{
			local ent = scope.CurrentProp;
			if(ent && ent.IsValid())
			{
				ent.SetAngles(QAngle(0,0,0));
			}
			
			break;
		}
		case "lookpos": case "poslook":
		{
			local ent = scope.CurrentProp;
			if(ent && ent.IsValid())
			{
				ent.SetOrigin(HelperLib.GetLookingPosition(Player));
			}
			
			break;
		}
		case "prop_delete": case "prop_del":
		{
			local ent = scope.CurrentProp;
			scope.CurrentProp = null;
			if(ent && ent.IsValid())
			{
				local map = Director.GetMapName();
				local text = FileToString("PropModifier/Delete/" + map +".tbl");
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
				
				if(text == null)
					text = "{\n}";
				
				local new = "";
				local tbl = {};
				LocalTime(tbl);
				local targetname = "prop_delete_" + tbl.year.tostring() + "_" + tbl.month.tostring() + "_" + tbl.day.tostring() + "_" + tbl.hour.tostring() + tbl.minute.tostring() + tbl.second.tostring();
				
				local hammerid = NetProps.GetPropInt(ent, "m_iHammerID");
				local classname = ent.GetClassname();
				local pos = ent.GetOrigin();
				
				if(hammerid > 0)
				{
					new += format("%s = \n", targetname);
					new +=        "{\n";
					new += format("	hammerid = %d\n", hammerid);
					new += format("	//classname = \"%s\"\n", classname);
					new += format("	//origin = \"%s\"\n", pos.ToKVString());
					new +=        "}\n";
				}
				else
				{
					local modelname = ent.GetModelName();
					
					new += format("%s = \n", targetname);
					new +=        "{\n";
					new += format("	classname = \"%s\"\n", classname);
					new += format("	modelname = \"%s\"\n", modelname);
					new += format("	origin = \"%s\"\n", pos.ToKVString());
					new +=        "}\n";
				}
				
				local result = "{" + text + new + "}\n";
				
				if(result.len() <= 16000)
				{
					StringToFile("PropModifier/Delete/" + map + ".tbl", result);
					
					PrintLib.PrintToChatEx(0.1, Player, "Saved prop settings to "+ "\x04" + "ems/PropModifier/Delete/" + map + ".tbl");
					
					HelperLib.SetEntityGlow(ent);
					ent.Kill();
				}
				else
				{
					PrintLib.PrintToChatEx(0.1, Player, "Failed to save prop - character limit reached!");
				}
			}
			
			break;
		}
		case "prop_save":
		{
			local ent = scope.CurrentProp;
			scope.CurrentProp = null;
			
			if(ent && ent.IsValid())
			{
				local map = Director.GetMapName();
				local text = FileToString("PropModifier/Spawn/" + map +".tbl");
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
				
				if(text == null)
					text = "{\n}";
				
				local new = "";
				local tbl = {};
				LocalTime(tbl);
				local targetname = "prop_spawn_" + tbl.year.tostring() + "_" + tbl.month.tostring() + "_" + tbl.day.tostring() + "_" + tbl.hour.tostring() + tbl.minute.tostring() + tbl.second.tostring();
				
				local classname = ent.GetClassname();
				local modelname = ent.GetModelName();
				local pos = ent.GetOrigin();
				local ang = ent.GetAngles();
				local arg1 = length >= 2 ? args[1].tointeger() : 0;
				
				local temp = 0;
				
				while(temp = modelname.find(@"\"))
					modelname = modelname.slice(0, temp) + "/" + modelname.slice(temp+1, modelname.len())
				
				switch(classname)
				{
					case "prop_minigun": case "prop_minigun_l4d1":
					{
						new += format("%s = \n", targetname);
						new +=        "{\n";
						new += format("	classname = \"%s\"\n", classname);
						new += format("	origin = \"%s\"\n", pos.ToKVString());
						new += format("	angles = \"%s\"\n", ang.ToKVString());
						new += format("	model = \"%s\"\n", modelname);
						new +=        "	spawnflags = 0\n";
						new +=        "	body = 0\n";
						new +=        "	fadescale = 1\n";
						new +=        "	MaxAnimTime = 10\n";
						new +=        "	MaxPitch = 50\n";
						new +=        "	MaxYaw = 65\n";
						new +=        "	MinAnimTime = 5\n";
						new +=        "	MinPitch = -25\n";
						new +=        "	StartDisabled = 0\n";
						new +=        "}\n";
						
						break;
					}
					case "prop_physics": case "prop_dynamic":
					{
						if(arg1 == 1)
						{
							new += format("%s = \n", "prop_physics_override");
							new +=        "{\n";
							new += format("	classname = \"%s\"\n", classname);
							new += format("	origin = \"%s\"\n", pos.ToKVString());
							new += format("	angles = \"%s\"\n", ang.ToKVString());
							new += format("	model = \"%s\"\n", modelname);
							new +=        "}\n";
						}
						else if(arg1 == 2)
						{
							new += format("%s = \n", "prop_dynamic_override");
							new +=        "{\n";
							new += format("	classname = \"%s\"\n", classname);
							new += format("	origin = \"%s\"\n", pos.ToKVString());
							new += format("	angles = \"%s\"\n", ang.ToKVString());
							new += format("	model = \"%s\"\n", modelname);
							new +=        "	solid = 0\n";
							new +=        "}\n";
						}
						else
						{
							new += format("%s = \n", "prop_dynamic_override");
							new +=        "{\n";
							new += format("	classname = \"%s\"\n", classname);
							new += format("	origin = \"%s\"\n", pos.ToKVString());
							new += format("	angles = \"%s\"\n", ang.ToKVString());
							new += format("	model = \"%s\"\n", modelname);
							new +=        "	solid = 6\n";
							new +=        "}\n";
						}
						
						break;
					}
					case "prop_door_rotating": case "prop_door_rotating_checkpoint":
					{
						new += format("%s = \n", targetname);
						new +=        "{\n";
						new += format("	classname = \"%s\"\n", classname);
						new += format("	origin = \"%s\"\n", pos.ToKVString());
						new += format("	angles = \"%s\"\n", ang.ToKVString());
						new += format("	model = \"%s\"\n", modelname);
						new +=        "	solid = 6\n";
						new +=        "	speed = 200\n";
						new +=        "}\n";
						
						break;
					}
					case "upgrade_laser_sight": case "upgrade_ammo_explosive": case "upgrade_ammo_explosive":
					{
						new += format("%s = \n", targetname);
						new +=        "{\n";
						new += format("	classname = \"%s\"\n", classname);
						new += format("	origin = \"%s\"\n", pos.ToKVString());
						new += format("	angles = \"%s\"\n", ang.ToKVString());
						new +=        "}\n";
						
						break;
					}
					case "weapon_ammo_spawn":
					{
						local skin = NetProps.HasProp(ent, "m_nWeaponSkin") ? NetProps.GetPropInt(ent, "m_nWeaponSkin") : (NetProps.HasProp(ent, "m_nSkin") ? NetProps.GetPropInt(ent, "m_nSkin") : 0);
						
						new += format("%s = \n", targetname);
						new +=        "{\n";
						new += format("	classname = \"%s\"\n", classname);
						new += format("	origin = \"%s\"\n", pos.ToKVString());
						new += format("	angles = \"%s\"\n", ang.ToKVString());
						new += format("	model = \"%s\"\n", modelname);
						new += format("	weaponskin = %d\n", skin);
						new +=        "	spawnflags = 0\n";
						new +=        "	count = 1\n";
						new +=        "}\n";
						
						break;
					}
					case "weapon_melee": case "weapon_melee_spawn":
					{
						local meleename = WeaponLib.GetMeleeName(ent);
						if(meleename == null || meleename == "")
						{
							meleename = "any";
						}
						
						local skin = NetProps.HasProp(ent, "m_nWeaponSkin") ? NetProps.GetPropInt(ent, "m_nWeaponSkin") : (NetProps.HasProp(ent, "m_nSkin") ? NetProps.GetPropInt(ent, "m_nSkin") : 0);
						
						new += format("%s = \n", targetname);
						new +=        "{\n";
						new += format("	classname = \"%s\"\n", "weapon_melee_spawn");
						new += format("	origin = \"%s\"\n", pos.ToKVString());
						new += format("	angles = \"%s\"\n", ang.ToKVString());
						new += format("	melee_weapon = \"%s\"\n", meleename);
						new += format("	weaponskin = %d\n", skin);
						new +=        "	spawnflags = 0\n";
						new +=        "	count = 1\n";
						new +=        "}\n";
						
						break;
					}
					default:
					{
						if(classname.find("weapon_") != null)
						{
							local weaponname = WeaponLib.GetWeaponNameFromModel(ent);
							if(weaponname == null || weaponname == "")
							{
								weaponname = "any";
							}
							
							local skin = NetProps.HasProp(ent, "m_nWeaponSkin") ? NetProps.GetPropInt(ent, "m_nWeaponSkin") : (NetProps.HasProp(ent, "m_nSkin") ? NetProps.GetPropInt(ent, "m_nSkin") : 0);
							
							new += format("%s = \n", targetname);
							new +=        "{\n";
							new += format("	classname = \"%s\"\n", "weapon_spawn");
							new += format("	origin = \"%s\"\n", pos.ToKVString());
							new += format("	angles = \"%s\"\n", ang.ToKVString());
							new += format("	weapon_selection = \"%s\"\n", weaponname);
							new += format("	weaponskin = %d\n", skin);
							new +=        "	spawnflags = 0\n";
							new +=        "	count = 4\n";
							new +=        "	spawn_without_director = 1\n";
							new +=        "}\n";
						}
						else
						{
							new += format("%s = \n", targetname);
							new +=        "{\n";
							new += format("	classname = \"%s\"\n", classname);
							new += format("	origin = \"%s\"\n", pos.ToKVString());
							new += format("	angles = \"%s\"\n", ang.ToKVString());
							new += format("	model = \"%s\"\n", modelname);
							new +=        "	solid = 6\n";
							new +=        "}\n";
						}
						
						break;
					}
				}
				
				local result = "{" + text + new + "}\n";
				
				if(result.len() <= 16000)
				{
					StringToFile("PropModifier/Spawn/" + map + ".tbl", result);
					
					PrintLib.PrintToChatEx(0.1, Player, "Saved prop settings to "+ "\x04" + "ems/PropModifier/Spawn/" + map + ".tbl");
					
					HelperLib.SetEntityGlow(ent);
				}
				else
				{
					PrintLib.PrintToChatEx(0.1, Player, "Failed to save prop - character limit reached!");
				}
			}
			
			break;
		}
	}
}.bindenv(::PropModifier_Addon)