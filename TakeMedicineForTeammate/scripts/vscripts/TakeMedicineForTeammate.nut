/*
	Take Medicine For Teammate by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnConsoleCommand");

::TakeMedicineForTeammate <-
{
	Settings = 
	{
		Range = 100.0
		Animation = 
		{
			ViewModel = 
			{
				Pills = "ACT_VM_USE_PAINPILLS_LAYER"
				Adren = "ACT_VM_PRIMARYATTACK_LAYER"
			}
			Player = 
			{
				Pills = "ACT_TERROR_USE_PILLS"
				Adren = "ACT_TERROR_USE_ADRENALINE"
			}
		}
		
		Button = 32
		HoldButton = 0
		ChatCmd = ""
		ConsoleCmd = ""
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("TakeMedicineForTeammate/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Range = 100.0"
				"Animation ="
				"{"
				"	ViewModel ="
				"	{"
				"		Pills = \"ACT_VM_USE_PAINPILLS_LAYER\""
				"		Adren = \"ACT_VM_PRIMARYATTACK_LAYER\""
				"	}"
				"	Player ="
				"	{"
				"		Pills = \"ACT_TERROR_USE_PILLS\""
				"		Adren = \"ACT_TERROR_USE_ADRENALINE\""
				"	}"
				"}"
				""
				"Button = 32"
				"HoldButton = 0"
				"ChatCmd = \"\""
				"ConsoleCmd = \"\""
			]
			HelperLib.SaveTable("TakeMedicineForTeammate/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in TakeMedicineForTeammate.Settings)
				{
					TakeMedicineForTeammate.Settings[name] = val;
				}
			}
		}
		
		TakeMedicineForTeammate.Settings.Range = TakeMedicineForTeammate.Settings.Range.tofloat();
		TakeMedicineForTeammate.RangeSqr = TakeMedicineForTeammate.Settings.Range * TakeMedicineForTeammate.Settings.Range;
		
		TakeMedicineForTeammate.Settings.Button = TakeMedicineForTeammate.Settings.Button.tointeger();
		TakeMedicineForTeammate.Settings.HoldButton = TakeMedicineForTeammate.Settings.HoldButton.tointeger();
		
		if(TakeMedicineForTeammate.Settings.ChatCmd != null)
			TakeMedicineForTeammate.Settings.ChatCmd = TakeMedicineForTeammate.Settings.ChatCmd.tostring();
		else
			TakeMedicineForTeammate.Settings.ChatCmd = "";
		
		if(TakeMedicineForTeammate.Settings.ConsoleCmd != null)
			TakeMedicineForTeammate.Settings.ConsoleCmd = TakeMedicineForTeammate.Settings.ConsoleCmd.tostring();
		else
			TakeMedicineForTeammate.Settings.ConsoleCmd = "";
		
		delete LoadSettings;
	}
	
	RangeSqr = 10000.0
	Eating = {}
	
	GetAimingSurvivor = function(player, range_sqr = 10000.0)
	{
		local vec1 = player.EyeAngles().Forward();
		vec1.z = 0.0;
		vec1.Norm();
		
		local pos1 = player.GetOrigin();
		
		local pos2;
		local pos_dif;
		local dot;
		local best = null;
		local best_dot = 0.0;
		foreach(survivor in ::HelperLib.GetAliveSurvivors())
		{
			if(survivor == player)
				continue;
				
			pos2 = survivor.GetOrigin();
			pos_dif = pos2 - pos1;
			
			if(fabs(pos_dif.z) <= 200.0 && pos_dif.LengthSqr() <= range_sqr)
			{
				pos_dif.z = 0.0;
				pos_dif.Norm();
				dot = vec1.Dot(pos_dif);
				if(dot >= 0.8 && dot > best_dot)
				{
					best = survivor;
					best_dot = dot;
				}
			}
		}
		
		return best;
	}
	
	UseForPlayer = function(Player, PlayerID)
	{
		if(PlayerID in this.Eating)
			return;
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		if(NetProps.GetPropFloat(Weapon, "m_flNextPrimaryAttack") > Time())
			return;
		
		local type = 0;
		switch(Weapon.GetClassname())
		{
			case "weapon_pain_pills":
			{
				type = 1;
				break;
			}
			case "weapon_adrenaline":
			{
				type = 2;
				break;
			}
		}
		
		if(type == 0)
			return;
		
		local Target = this.GetAimingSurvivor(Player, this.RangeSqr);
		if(!Target)
			return;
		
		if(type == 1)
		{
			if((Target.GetHealth() + Target.GetHealthBuffer().tointeger() + 1) >= Target.GetMaxHealth())
				return;
			
			this.Eating[PlayerID] <- true;
			
			local duration = 0.5;
			
			if(this.Settings.Animation.ViewModel.Pills != "")
			{
				local view = NetProps.GetPropEntity(Player, "m_hViewModel");
				if(view)
				{
					local seq = view.LookupSequence(this.Settings.Animation.ViewModel.Pills);
					if(seq >= 0)
					{
						NetProps.SetPropInt(view, "m_nLayerSequence", seq);
						NetProps.SetPropFloat(view, "m_flLayerStartTime", Time());
						duration = view.GetSequenceDuration(seq) - 0.15;
						if(duration < 0.0)
							duration = 0.0;
					}
				}
			}
			
			if(this.Settings.Animation.Player.Pills != "")
			{
				::HelperLib.PlayAnimation(Player, this.Settings.Animation.Player.Pills, true, false, true, false, false, false, false, false, false, -1, 0.0);
			}
			
			duration += Time();
			NetProps.SetPropFloat(Weapon, "m_flNextPrimaryAttack", duration + 1.0);
			
			::TimerLib.AddTimer(0.01, function()
			{
				if(!Player.IsValid())
				{
					if(PlayerID in this.Eating)
						delete this.Eating[PlayerID];
					return false;
				}
				
				if(Player.GetActiveWeapon() != Weapon
				|| !Target.IsValid() || Target.IsIncapacitated() || Target.IsDead() || Target.IsDying()
				|| Target.IsImmobilized() || Target.IsDominatedBySpecialInfected())
				{
					if(PlayerID in this.Eating)
						delete this.Eating[PlayerID];
					
					::HelperLib.PlayAnimation(Player, "CLEAR");
					return false;
				}
				
				if(Time() > duration)
				{
					if(PlayerID in this.Eating)
						delete this.Eating[PlayerID];
					
					local temp = Target.GetHealthBuffer();
					local health = Target.GetHealth();
					local max = Target.GetMaxHealth();
					local id = Target.GetPlayerUserId();
					
					::HelperLib.DropItemNoFireEvents(Player, "weapon_pain_pills");
					
					local new_temp = temp + Convars.GetFloat("pain_pills_health_value");
					if((health + new_temp) > max.tofloat())
					{
						new_temp = (max - health).tofloat();
					}
					
					Target.SetHealthBuffer(new_temp);
					QueueSpeak(Target, "EatPills", 0.0, "");
					
					FireGameEvent("pills_used", {userid = id, subject = id});
					
					Weapon.Kill();
					
					return false;
				}
				
				return true;
			}.bindenv(this), null, TIMER_REPEAT);
		}
		else if(type == 2)
		{
			this.Eating[PlayerID] <- true;
			
			local duration = 1.35;
			
			if(this.Settings.Animation.ViewModel.Adren != "")
			{
				local view = NetProps.GetPropEntity(Player, "m_hViewModel");
				if(view)
				{
					local seq = view.LookupSequence(this.Settings.Animation.ViewModel.Adren);
					if(seq >= 0)
					{
						NetProps.SetPropInt(view, "m_nLayerSequence", seq);
						NetProps.SetPropFloat(view, "m_flLayerStartTime", Time());
						duration = view.GetSequenceDuration(4) - 0.15;
						if(duration < 0.0)
							duration = 0.0;
					}
				}
			}
			
			if(this.Settings.Animation.Player.Adren != "")
			{
				::HelperLib.PlayAnimation(Player, this.Settings.Animation.Player.Adren, true, false, true, false, false, false, false, false, false, -1, 0.0);
			}
			
			duration += Time();
			NetProps.SetPropFloat(Weapon, "m_flNextPrimaryAttack", duration + 1.0);
			
			::TimerLib.AddTimer(0.01, function()
			{
				if(!Player.IsValid())
				{
					if(PlayerID in this.Eating)
						delete this.Eating[PlayerID];
					return false;
				}
				
				if(Player.GetActiveWeapon() != Weapon
				|| !Target.IsValid() || Target.IsIncapacitated() || Target.IsDead() || Target.IsDying()
				|| Target.IsImmobilized() || Target.IsDominatedBySpecialInfected())
				{
					if(PlayerID in this.Eating)
						delete this.Eating[PlayerID];
					
					::HelperLib.PlayAnimation(Player, "CLEAR");
					return false;
				}
				
				if(Time() > duration)
				{
					if(PlayerID in this.Eating)
						delete this.Eating[PlayerID];
					
					local temp = Target.GetHealthBuffer();
					local health = Target.GetHealth();
					local max = Target.GetMaxHealth();
					local id = Target.GetPlayerUserId();
					
					::HelperLib.DropItemNoFireEvents(Player, "weapon_adrenaline");
					
					local new_temp = temp + Convars.GetFloat("adrenaline_health_buffer");
					if((health + new_temp) > max.tofloat())
					{
						new_temp = (max - health).tofloat();
					}
					
					local d = Convars.GetFloat("adrenaline_duration");
					if(d > 0.0)
						Target.UseAdrenaline(d);
					
					Target.SetHealthBuffer(new_temp);
					QueueSpeak(Target, "UseAdrenaline", 0.0, "");
					
					FireGameEvent("adrenaline_used", {userid = id});
					
					Weapon.Kill();
					
					return false;
				}
				
				return true;
			}.bindenv(this), null, TIMER_REPEAT);
		}
	}
}

::TakeMedicineForTeammateEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		TakeMedicineForTeammate.LoadSettings();
		
		if(TakeMedicineForTeammate.Settings.Button)
		{
			IncludeScript("EventLib/OnPlayerRunCmd");
			
			::EventLib.OnPlayerRunCmd.Scanner.TakeMedicineForTeammate <- function(Player, PlayerID, Button)
			{
				if(this.Settings.HoldButton)
				{
					if(Player.GetButtonMask() & this.Settings.HoldButton && Button & this.Settings.Button)
					{
						this.UseForPlayer(Player, PlayerID);
					}
				}
				else
				{
					if(Button & this.Settings.Button)
					{
						this.UseForPlayer(Player, PlayerID);
					}
				}
			}.bindenv(::TakeMedicineForTeammate)
		}
		else 
		{
			try
			{
				delete ::EventLib.OnPlayerRunCmd.Scanner.TakeMedicineForTeammate;
			}
			catch(a)
			{
			}
		}
		
		if(TakeMedicineForTeammate.Settings.ChatCmd != "")
		{
			IncludeScript("EventLib/OnChatTriggers");
			
			::EventLib.OnChatTriggers.Player.TakeMedicineForTeammate <- function(Player, PlayerID, args, length, text)
			{
				local cmd = args[0].tolower();
				if(cmd == TakeMedicineForTeammate.Settings.ChatCmd)
				{
					this.UseForPlayer(Player, PlayerID);
				}
			}.bindenv(::TakeMedicineForTeammate)
		}
		else 
		{
			try
			{
				delete ::EventLib.OnChatTriggers.Player.TakeMedicineForTeammate;
			}
			catch(a)
			{
			}
		}
		
		if(TakeMedicineForTeammate.Settings.ConsoleCmd != "")
		{
			::EventLib.OnConsoleCommand.Player.TakeMedicineForTeammate <- function(Player, PlayerID, args, length, arg)
			{
				local cmd = args[0].tolower();
				if(cmd == TakeMedicineForTeammate.Settings.ChatCmd)
				{
					this.UseForPlayer(Player, PlayerID);
				}
			}.bindenv(::TakeMedicineForTeammate)
		}
		else 
		{
			try
			{
				delete ::EventLib.OnConsoleCommand.Player.TakeMedicineForTeammate;
			}
			catch(a)
			{
			}
		}
		
		TakeMedicineForTeammateEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::TakeMedicineForTeammateEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);