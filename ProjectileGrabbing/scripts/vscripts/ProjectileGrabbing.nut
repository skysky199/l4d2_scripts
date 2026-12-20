/*
	Projectile Grabbing by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnPlayerRunCmd");
IncludeScript("EventLib/OnConsoleCommand");

::ProjectileGrabbing <-
{
	Settings = 
	{
		Targets = 63
		BlockAttack = 1
		
		Button = 32
		HoldButton = 0
		ChatCmd = ""
		ConsoleCmd = ""
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("ProjectileGrabbing/Settings");
		
		if (Table == null)
		{
			HelperLib.SaveTable("ProjectileGrabbing/Settings", @"
			Targets = 63
			BlockAttack = 1
			
			Button = 32
			HoldButton = 0
			ChatCmd = """"
			ConsoleCmd = """"
			");
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in ProjectileGrabbing.Settings)
				{
					ProjectileGrabbing.Settings[name] = val;
				}
			}
		}
		
		ProjectileGrabbing.Settings.Targets =  ProjectileGrabbing.Settings.Targets.tointeger();
		
		for(local i = ProjectileGrabbing.PrjNames.len()-1; i >= 0; i--)
		{
			if((ProjectileGrabbing.Settings.Targets & (1 << i)) == 0)
			{
				ProjectileGrabbing.PrjNames.remove(i);
			}
		}
		
		ProjectileGrabbing.Settings.BlockAttack = !!ProjectileGrabbing.Settings.BlockAttack;
		
		ProjectileGrabbing.Settings.Button = ProjectileGrabbing.Settings.Button.tointeger();
		ProjectileGrabbing.Settings.HoldButton = ProjectileGrabbing.Settings.HoldButton.tointeger();
		
		if(ProjectileGrabbing.Settings.ChatCmd == null)
			ProjectileGrabbing.Settings.ChatCmd = "";
		else
			ProjectileGrabbing.Settings.ChatCmd = ProjectileGrabbing.Settings.ChatCmd.tostring();
		
		if(ProjectileGrabbing.Settings.ConsoleCmd == null)
			ProjectileGrabbing.Settings.ConsoleCmd = "";
		else
			ProjectileGrabbing.Settings.ConsoleCmd = ProjectileGrabbing.Settings.ConsoleCmd.tostring();
		
		delete LoadSettings;
	}
	
	PrjNames = 
	[
		"molotov_projectile"
		"pipe_bomb_projectile"
		"vomitjar_projectile"
		"grenade_launcher_projectile"
		"tank_rock"
		"spitter_projectile"
	]
	
	Grabing = {}
	
	ReleasePrj = function(player, id)
	{
		if(id in this.Grabing)
		{
			local ent = this.Grabing[id];
			delete this.Grabing[id];
			
			if(ent.IsValid())
			{
				ent.SetVelocity(Vector(0.0,0.0,0.0));
			}
		}
	}
	
	ThrowPrj = function(player, id)
	{
		if(id in this.Grabing)
		{
			local ent = this.Grabing[id];
			delete this.Grabing[id];
			
			if(ent.IsValid())
			{
				ent.SetVelocity(player.EyeAngles().Forward().Scale(750.0) + player.GetVelocity());
				
				local classname = ent.GetClassname();
				if(classname != "tank_rock" && classname != "spitter_projectile")
				{
					ent.ApplyLocalAngularVelocityImpulse(Vector(RandomFloat(-1200.0, 1200.0), 0.0, 600.0));
				}
			}
		}
	}
	
	GrabPrj = function(player, id)
	{
		if(id in this.Grabing && this.Grabing[id].IsValid())
		{
			return;
		}
		
		if(!player.IsSurvivor() || player.IsDead() || player.IsDying() || player.IsIncapacitated() || player.IsImmobilized() || player.IsDominatedBySpecialInfected())
			return;
		
		local ent = ::HelperLib.GetLookingEntityEx(player, this.PrjNames, 200.0);
		if(!ent)
			return;
		
		this.Grabing[id] <- ent;
		
		local classname = ent.GetClassname();
		local IsRockOrAcid = classname == "tank_rock" || classname == "spitter_projectile";
		
		local ViewModel, Unlock;
		if(this.Settings.BlockAttack)
		{
			ViewModel = NetProps.GetPropEntity(player, "m_hViewModel");
			NetProps.SetPropEntity(ViewModel, "m_hOwner", null);
			
			Unlock = function(player)
			{
				NetProps.SetPropEntity(ViewModel, "m_hOwner", player);
				
				local weapon = player.GetActiveWeapon();
				if(weapon)
				{
					NetProps.SetPropFloat(weapon, "m_flNextPrimaryAttack", 0.0);
					
					NetProps.SetPropEntity(player, "m_hActiveWeapon", null);
					player.SwitchToItem(weapon.GetClassname());
				}
			}
		}
		
		local LastPos = ent.GetCenter();
		local Timeout = 3;
		
		::TimerLib.AddTimer(0.01, function()
		{
			if(!(id in this.Grabing))
			{
				if(this.Settings.BlockAttack)
				{
					if(player.IsValid())
					{
						Unlock(player);
					}
				}
				
				return false;
			}
			
			if(!player.IsValid())
			{
				if(id in this.Grabing)
					delete this.Grabing[id];
				return false;
			}
			
			if(!ent.IsValid() || !player.IsSurvivor() || player.IsDead() || player.IsDying() || player.IsIncapacitated()
			|| player.IsImmobilized() || player.IsDominatedBySpecialInfected())
			{
				if(this.Settings.BlockAttack)
				{
					Unlock(player);
				}
				
				delete this.Grabing[id];
				
				return false;
			}
			
			if(this.Settings.BlockAttack)
			{
				local weapon = player.GetActiveWeapon();
				local t = Time();
				if(NetProps.GetPropFloat(weapon, "m_flNextPrimaryAttack") - t <= 9999.9)
					NetProps.SetPropFloat(weapon, "m_flNextPrimaryAttack", t + 999999.9);
			}
			
			ent.SetAngles(QAngle(0.0,0.0,0.0));
			
			local pos_ent = ent.GetCenter();
			local pos_ent_last = LastPos;
			LastPos = pos_ent;
			
			local eye_pos = player.EyePosition();
			local forward = player.EyeAngles().Forward();
			
			if((pos_ent - eye_pos).LengthSqr() >= (IsRockOrAcid ? 40000.0 : 8000.0))
			{
				if(this.Settings.BlockAttack)
				{
					Unlock(player);
				}
				
				delete this.Grabing[id];
				
				return false;
			}
			
			local target_pos = player.EyePosition() + forward.Scale(IsRockOrAcid ? 125.0 : 35.0);
			
			if((pos_ent_last - pos_ent).LengthSqr() == 0.0 && (pos_ent - target_pos).LengthSqr() > 4.0)
			{
				Timeout--;
				if(Timeout <= 0)
				{
					if(this.Settings.BlockAttack)
					{
						Unlock(player);
					}
					
					delete this.Grabing[id];
					
					return false;
				}
			}
			else
			{
				Timeout = 3;
			}
			
			local error = target_pos - pos_ent;
			
			local vel = error.Scale(10.0) + player.GetVelocity().Scale(1.5);
			
			//Without doing this, it will explode for some reason.
			if(fabs(vel.z) < 0.1)
			{
				vel.z += 5.0;
			}
			
			//ent.ApplyAbsVelocityImpulse(vel - GetPhysVelocity(ent)); //for entities that do not accept velocity changes, such as physics props.
			ent.SetVelocity(vel);
			
			return true;
		}.bindenv(this), null, TIMER_REPEAT);
	}
}

::ProjectileGrabbingEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		ProjectileGrabbing.LoadSettings();
		
		if(ProjectileGrabbing.Settings.Button == 0 && ProjectileGrabbing.Settings.HoldButton == 0)
		{
			::EventLib.OnPlayerRunCmd.Scanner.ProjectileGrabbing <- function(Player, PlayerID, Button)
			{
				if(Button & IN_ATTACK)
				{
					this.ThrowPrj(Player, PlayerID);
				}
				else if(Button & IN_ATTACK2)
				{
					this.ReleasePrj(Player, PlayerID);
				}
			}.bindenv(::ProjectileGrabbing)
		}
		
		if(ProjectileGrabbing.Settings.ChatCmd != "")
		{
			IncludeScript("EventLib/OnChatTriggers");
			
			::EventLib.OnChatTriggers.Player.ProjectileGrabbing <- function (Player, PlayerID, args, length, text)
			{
				if(args[0].tolower() == this.Settings.ChatCmd)
				{
					this.GrabPrj(Player, PlayerID);
				}
			}.bindenv(::ProjectileGrabbing)
		}
		else
		{
			try
			{
				delete ::EventLib.OnChatTriggers.Player.ProjectileGrabbing;
			}
			catch(aaaa)
			{
			}
		}
		
		if(ProjectileGrabbing.Settings.ConsoleCmd != "")
		{
			ProjectileGrabbing.Wait <- {};
			
			::EventLib.OnConsoleCommand.Player.ProjectileGrabbing <- function(Player, PlayerID, args, length, arg)
			{
				if(args[0].tolower() == this.Settings.ConsoleCmd)
				{
					if(PlayerID in this.Wait)
						return;
					
					this.GrabPrj(Player, PlayerID);
					
					this.Wait[PlayerID] <- true;
					::TimerLib.AddTimer(0.2, function(scope)
					{
						if(PlayerID in scope.Wait)
							delete scope.Wait[PlayerID];
						
						return false;
					}, this);
				}
			}.bindenv(::ProjectileGrabbing)
		}
		else
		{
			try
			{
				delete ::EventLib.OnConsoleCommand.Player.ProjectileGrabbing;
			}
			catch(a)
			{
				
			}
		}
		
		ProjectileGrabbingEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::ProjectileGrabbingEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnPlayerRunCmd.Scanner.ProjectileGrabbing <- function(Player, PlayerID, Button)
{
	if(Button & this.Settings.Button)
	{
		if(!this.Settings.HoldButton || (Player.GetButtonMask() & this.Settings.HoldButton))
		{
			this.GrabPrj(Player, PlayerID);
		}
	}
	
	if(Button & IN_ATTACK)
	{
		this.ThrowPrj(Player, PlayerID);
	}
	else if(Button & IN_ATTACK2)
	{
		this.ReleasePrj(Player, PlayerID);
	}
}.bindenv(::ProjectileGrabbing)