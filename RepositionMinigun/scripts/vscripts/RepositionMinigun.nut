/*
	Reposition Minigun by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnConsoleCommand");

::RepositionMinigun <-
{
	Settings = 
	{
		KeepHolding = 0
		Button = 0
		HoldButton = 0
		
		ChatCmd = "rpm"
		
		ConsoleCmd = ""
		
		BlockAttack = 0
		BlockJump = 0
		SpeedMod = 0
		PlayAnim = 0
		PlaceMode = 0
		LockAngle = 0
		AngleOffset = 0.0
		HideViewModel = 0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("RepositionMinigun/Settings", RepositionMinigun.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"KeepHolding = 0"
				"Button = 0"
				"HoldButton = 0"
				""
				"ChatCmd = \"rpm\""
				""
				"ConsoleCmd = \"\""
				""
				"BlockAttack = 0"
				"BlockJump = 0"
				"SpeedMod = 0"
				"PlayAnim = 0"
				"PlaceMode = 0"
				"LockAngle = 0"
				"AngleOffset = 0.0"
				"HideViewModel = 0"
			]
			HelperLib.SaveTable("RepositionMinigun/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in RepositionMinigun.Settings)
				{
					RepositionMinigun.Settings[name] = val;
				}
			}
		}
		
		RepositionMinigun.Settings.KeepHolding = RepositionMinigun.Settings.KeepHolding.tointeger();
		
		RepositionMinigun.Settings.Button = RepositionMinigun.Settings.Button.tointeger();
		RepositionMinigun.Settings.HoldButton = RepositionMinigun.Settings.HoldButton.tointeger();
		if(RepositionMinigun.Settings.Button == 0)
			RepositionMinigun.Settings.HoldButton = 0;
		
		if(RepositionMinigun.Settings.ChatCmd)
			RepositionMinigun.Settings.ChatCmd = RepositionMinigun.Settings.ChatCmd.tostring();
		else
			RepositionMinigun.Settings.ChatCmd = "";
			
		if(RepositionMinigun.Settings.ConsoleCmd)
			RepositionMinigun.Settings.ConsoleCmd = RepositionMinigun.Settings.ConsoleCmd.tostring();
		else
			RepositionMinigun.Settings.ConsoleCmd = "";
		
		RepositionMinigun.Settings.BlockAttack = RepositionMinigun.Settings.BlockAttack.tointeger();
		RepositionMinigun.Settings.BlockJump = RepositionMinigun.Settings.BlockJump.tointeger();
		RepositionMinigun.Settings.SpeedMod = RepositionMinigun.Settings.SpeedMod.tointeger();
		RepositionMinigun.Settings.PlayAnim = RepositionMinigun.Settings.PlayAnim.tointeger();
		RepositionMinigun.Settings.PlaceMode = RepositionMinigun.Settings.PlaceMode.tointeger();
		RepositionMinigun.Settings.LockAngle = RepositionMinigun.Settings.LockAngle.tointeger();
		RepositionMinigun.Settings.AngleOffset = RepositionMinigun.Settings.AngleOffset.tofloat();
		RepositionMinigun.Settings.HideViewModel = RepositionMinigun.Settings.HideViewModel.tointeger();
		
		delete LoadSettings;
	}
	
	Reposition = function(Player, PlayerID)
	{
		if(PlayerID in this.Placing && this.Placing[PlayerID])
		{
			this.Placing[PlayerID] = false;
			return;
		}
		
		local Minigun = HelperLib.GetLookingEntity(Player);
		if(!Minigun)
			return;
		local Name = Minigun.GetClassname();
		if(Name != "prop_minigun" && Name != "prop_minigun_l4d1")
			return;
		if(NetProps.GetPropEntity(Minigun, "m_owner"))
			return;
		
		if(this.Settings.AngleOffset != 0.0)
		{
			local ang = Player.GetAngles();
			ang.y += this.Settings.AngleOffset;
			Minigun.SetAngles(ang);
		}
		
		local Fake = SpawnEntityFromTable("prop_dynamic_override", 
		{
			origin = Minigun.GetOrigin()
			angles = Minigun.GetAngles().ToKVString()
			model = Minigun.GetModelName()
			solid = 0
			disableshadows = 1
		});
		
		if(!Fake)
			return;
		
		this.Placing[PlayerID] <- true;
		
		NetProps.SetPropInt(Minigun, "m_CollisionGroup", COLLISION_GROUP_DEBRIS);
		NetProps.SetPropInt(Minigun, "m_fEffects", NetProps.GetPropInt(Minigun, "m_fEffects") | 32);
		
		Minigun.SetOrigin(Vector(0.0,0.0,0.0));
		
		local BlockAttack = this.Settings.BlockAttack;
		if(BlockAttack & 2)
			NetProps.SetPropFloat(Player, "m_flNextShoveTime", Time() + 9999999.9);
		
		local SpeedMod = this.Settings.SpeedMod;
		if(SpeedMod)
			Player.SetFriction(GetFriction(Player) * SpeedMod);
		
		local PlayAnim = this.Settings.PlayAnim;
		local AnimName;
		if(PlayAnim)
			AnimName = GetCharacterDisplayName(Player) == "Coach" ? "ACT_WALK_INJURED_PISTOL" : "ACT_TERROR_TUG";
		
		local InitAngles = Player.GetAngles();
		
		TimerLib.AddTimer(0.01, function(place)
		{
			if(!Minigun.IsValid())
			{
				Fake.Kill();
				if(PlayerID in place)
					delete place[PlayerID];
				return false;
			}
			
			if(!Player.IsValid())
			{
				Minigun.SetOrigin(Fake.GetOrigin());
				Minigun.SetAngles(Fake.GetAngles());
				NetProps.SetPropInt(Minigun, "m_CollisionGroup", COLLISION_GROUP_NONE);
				NetProps.SetPropInt(Minigun, "m_fEffects", NetProps.GetPropInt(Minigun, "m_fEffects") & (~32));
				
				NetProps.SetPropInt(Fake, "m_fEffects", 32);
				
				DoEntFire("!self", "SetParent", "!activator", 0.0, Fake, Minigun);
				DoEntFire("!self", "ClearParent", "", 0.1, null, Minigun);
				DoEntFire("!self", "Kill", "", 0.1, null, Fake);
				
				if(PlayerID in place)
					delete place[PlayerID];
				return false;
			}
			
			local GameTime = Time();
			
			if(Player.IsDead() || Player.IsDying())
			{
				Minigun.SetOrigin(Fake.GetOrigin());
				Minigun.SetAngles(Fake.GetAngles());
				NetProps.SetPropInt(Minigun, "m_CollisionGroup", COLLISION_GROUP_NONE);
				NetProps.SetPropInt(Minigun, "m_fEffects", NetProps.GetPropInt(Minigun, "m_fEffects") & (~32));
				
				NetProps.SetPropInt(Fake, "m_fEffects", 32);
				
				DoEntFire("!self", "SetParent", "!activator", 0.0, Fake, Minigun);
				DoEntFire("!self", "ClearParent", "", 0.1, null, Minigun);
				DoEntFire("!self", "Kill", "", 0.1, null, Fake);
					
				if(SpeedMod)
					Player.SetFriction(GetFriction(Player) / SpeedMod);
				
				if(PlayerID in place)
					place[PlayerID] = false;
				
				if(BlockAttack)
				{
					if(BlockAttack & 1)
					{
						local weapon = Player.GetActiveWeapon();
						if(weapon)
						{
							NetProps.SetPropFloat(weapon, "m_flNextPrimaryAttack", GameTime);
						}
					}
					
					if(BlockAttack & 2)
						NetProps.SetPropFloat(Player, "m_flNextShoveTime", GameTime);
				}
				
				if(this.Settings.BlockJump)
				{
					//NetProps.SetPropInt(Player, "m_afButtonDisabled", NetProps.GetPropInt(Player, "m_afButtonDisabled") & (~IN_JUMP));
					NetProps.SetPropFloat(Player, "m_jumpSupressedUntil", 0.0);
				}
				
				if(PlayAnim)
				{
					HelperLib.PlayAnimation(Player, "CLEAR");
				}
				
				if(this.Settings.HideViewModel)
				{
					local viewmodel = NetProps.GetPropEntity(Player, "m_hViewModel");
					if(viewmodel)
					{
						NetProps.SetPropEntity(viewmodel, "m_hOwner", Player);
					}
				}
				
				return false;
			}
			if(!place[PlayerID])
			{
				if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
				{
					Minigun.SetOrigin(Fake.GetOrigin());
					Minigun.SetAngles(Fake.GetAngles());
					NetProps.SetPropInt(Minigun, "m_CollisionGroup", COLLISION_GROUP_NONE);
					NetProps.SetPropInt(Minigun, "m_fEffects", NetProps.GetPropInt(Minigun, "m_fEffects") & (~32));
					
					NetProps.SetPropInt(Fake, "m_fEffects", 32);
					
					DoEntFire("!self", "SetParent", "!activator", 0.0, Fake, Minigun);
					DoEntFire("!self", "ClearParent", "", 0.1, null, Minigun);
					DoEntFire("!self", "Kill", "", 0.1, null, Fake);
					
					if(SpeedMod)
						Player.SetFriction(GetFriction(Player) / SpeedMod);
					
					if(BlockAttack)
					{
						if(BlockAttack & 1)
						{
							local weapon = Player.GetActiveWeapon();
							if(weapon)
							{
								NetProps.SetPropFloat(weapon, "m_flNextPrimaryAttack", GameTime);
							}
						}
						
						if(BlockAttack & 2)
							NetProps.SetPropFloat(Player, "m_flNextShoveTime", GameTime);
					}
					
					if(this.Settings.BlockJump)
					{
						//NetProps.SetPropInt(Player, "m_afButtonDisabled", NetProps.GetPropInt(Player, "m_afButtonDisabled") & (~IN_JUMP));
						NetProps.SetPropFloat(Player, "m_jumpSupressedUntil", 0.0);
					}
					
					if(PlayAnim)
					{
						HelperLib.PlayAnimation(Player, "CLEAR");
					}
					
					if(this.Settings.HideViewModel)
					{
						local viewmodel = NetProps.GetPropEntity(Player, "m_hViewModel");
						if(viewmodel)
						{
							NetProps.SetPropEntity(viewmodel, "m_hOwner", Player);
						}
					}
					
					return false;
				}
			}
			
			local pos = null;
			if(this.Settings.PlaceMode == 1)
			{
				local startpos = Player.EyePosition();
				local TraceTable = 
				{
					start = startpos
					end = startpos + Player.EyeAngles().Forward().Scale(60.0)
					ignore = Player
					mask = TRACE_MASK_ALL
				}
				
				if(TraceLine(TraceTable) && "pos" in TraceTable)
				{
					startpos = TraceTable.pos;
					TraceTable = 
					{
						start = startpos
						end = startpos - Vector(0.0, 0.0, 250.0)
						ignore = Player
						mask = TRACE_MASK_ALL
					}
					
					if(TraceLine(TraceTable) && "pos" in TraceTable && TraceTable.hit)
					{
						pos = TraceTable.pos;
					}
				}
			}
			
			if(pos == null)
				pos = Player.GetOrigin() + Player.GetForwardVector().Scale(40.0);
			
			Fake.SetOrigin(pos);
			
			if(this.Settings.LockAngle == 0)
			{
				local ang = Player.GetAngles();
				
				if(this.Settings.AngleOffset != 0.0)
				{
					ang.y += this.Settings.AngleOffset;
					Fake.SetAngles(ang);
				}
				
				Fake.SetAngles(ang);
			}
			else if(this.Settings.LockAngle == 2)
			{
				local ang = Minigun.GetAngles() + Player.GetAngles() - InitAngles;
				
				if(this.Settings.AngleOffset != 0.0)
				{
					ang.y += this.Settings.AngleOffset;
					Fake.SetAngles(ang);
				}
				
				Fake.SetAngles(ang);
			}
			
			if(PlayAnim)
			{
				if(Player.IsImmobilized() || Player.IsStaggering() || Player.IsDominatedBySpecialInfected())
					HelperLib.PlayAnimation(Player, "CLEAR");
				else if(Player.GetButtonMask() & 1560)
					HelperLib.PlayAnimation(Player, AnimName, false, false, true, true, true, false, false, false, false, -1, 0.0);
				else
					HelperLib.PlayAnimation(Player, "CLEAR");
			}
			
			if(BlockAttack & 1)
			{
				local weapon = Player.GetActiveWeapon();
				if(weapon)
				{
					if(NetProps.GetPropFloat(weapon, "m_flNextPrimaryAttack") - GameTime > -10.0)
						NetProps.SetPropFloat(weapon, "m_flNextPrimaryAttack", GameTime + 9999999.9);
				}
			}
			
			if(this.Settings.BlockJump)
			{
				//NetProps.SetPropInt(Player, "m_afButtonDisabled", NetProps.GetPropInt(Player, "m_afButtonDisabled") | IN_JUMP);
				NetProps.SetPropFloat(Player, "m_jumpSupressedUntil", Time() + 9999999.9);
			}
			
			if(this.Settings.HideViewModel)
			{
				local viewmodel = NetProps.GetPropEntity(Player, "m_hViewModel");
				if(viewmodel)
				{
					NetProps.SetPropEntity(viewmodel, "m_hOwner", null);
				}
			}
			
			if(this.Settings.KeepHolding)
			{
				if(!(Player.GetButtonMask() & this.Settings.Button))
				{
					this.Reposition(Player, PlayerID);
				}
			}
			
			return true;
		}.bindenv(this), this.Placing, TIMER_REPEAT);
	}
	
	Placing = {}
}

::RepositionMinigunEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		RepositionMinigun.LoadSettings();
		
		if(RepositionMinigun.Settings.Button || RepositionMinigun.Settings.HoldButton)
		{
			IncludeScript("EventLib/OnPlayerRunCmd");
			
			local button = RepositionMinigun.Settings.Button;
			local holdbutton = RepositionMinigun.Settings.HoldButton;
			
			EventLib.OnPlayerRunCmd.Scanner.RepositionMinigun <- function (Player, PlayerID, Button)
			{
				if(holdbutton == 0)
				{
					if(Button & button)
						this.Reposition(Player, PlayerID);
				}
				else if(Button & button && holdbutton & Player.GetButtonMask())
				{
					this.Reposition(Player, PlayerID);
				}
			}.bindenv(::RepositionMinigun)
		}
		else
		{
			try
			{
				delete EventLib.OnPlayerRunCmd.Scanner.RepositionMinigun;
			}
			catch(a)
			{
				
			}
		}
		
		if(RepositionMinigun.Settings.ChatCmd.len())
		{
			IncludeScript("EventLib/OnChatTriggers");
			
			local cmd = RepositionMinigun.Settings.ChatCmd;
			
			EventLib.OnChatTriggers.Player.RepositionMinigun <- function (Player, PlayerID, args, length, text)
			{
				if(args[0].tolower() == cmd)
				{
					this.Reposition(Player, PlayerID);
				}
			}.bindenv(::RepositionMinigun)
		}
		else
		{
			try
			{
				delete EventLib.OnChatTriggers.Player.RepositionMinigun;
			}
			catch(a)
			{
				
			}
		}
		
		if(RepositionMinigun.Settings.ConsoleCmd.len())
		{
			local cmd = RepositionMinigun.Settings.ConsoleCmd;
			local cooldown = {};
			
			EventLib.OnConsoleCommand.Player.RepositionMinigun <- function(Player, PlayerID, args, length, arg)
			{
				if(args[0].tolower() == cmd)
				{
					if(PlayerID in cooldown)
						return;
					
					this.Reposition(Player, PlayerID);
					cooldown[PlayerID] <- true;
					TimerLib.AddTimer(0.2, function()
					{
						if(PlayerID in cooldown)
							delete cooldown[PlayerID];
					});
				}
			}.bindenv(::RepositionMinigun)
		}
		else
		{
			try
			{
				delete EventLib.OnConsoleCommand.Player.RepositionMinigun;
			}
			catch(a)
			{
				
			}
		}
		
		RepositionMinigunEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::RepositionMinigunEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);