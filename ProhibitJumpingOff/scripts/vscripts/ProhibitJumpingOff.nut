/*
	Prohibit Jumping Off by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnConnected");
IncludeScript("EventLib/OnDisconnected");
IncludeScript("EventLib/OnTakeDamage");

::ProhibitJumpingOff <-
{
	Settings = 
	{
		Timer = 60.0
		Height = 500.0
		KickJumpTimes = 3
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("ProhibitJumpingOff/Settings");
		
		if (Table == null)
		{
			HelperLib.SaveTable("ProhibitJumpingOff/Settings", ProhibitJumpingOff.Settings);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in ProhibitJumpingOff.Settings)
				{
					ProhibitJumpingOff.Settings[setting] = val;
				}
			}
		}
		
		ProhibitJumpingOff.Settings.Timer = ProhibitJumpingOff.Settings.Timer.tofloat();
		ProhibitJumpingOff.Settings.Height = ProhibitJumpingOff.Settings.Height.tofloat();
		
		if(ProhibitJumpingOff.Settings.Timer <= 0.0)
		{
			EventLib.OnConnected.Player.ProhibitJumpingOff <- function(Player, PlayerID)
			{
				if(IsPlayerABot(Player) || !Player.IsSurvivor() || Director.IsSinglePlayerGame() || Player == GetListenServerHost())
					return;
				
				ProhibitJumpingOff.DetectTarget[PlayerID] <- true;
			}
		}
		else
		{
			EventLib.OnConnected.Player.ProhibitJumpingOff <- function(Player, PlayerID)
			{
				if(IsPlayerABot(Player) || !Player.IsSurvivor() || Director.IsSinglePlayerGame() || Player == GetListenServerHost())
					return;
				
				ProhibitJumpingOff.DetectTarget[PlayerID] <- true;
				
				local ClearTarget = function()
				{
					if(PlayerID in ProhibitJumpingOff.DetectTarget)
						delete ProhibitJumpingOff.DetectTarget[PlayerID];
					return false;
				}
				
				TimerLib.AddTimerByName("PJO_ClearTarget" + PlayerID.tostring(), ProhibitJumpingOff.Settings.Timer, ClearTarget);
			}
		}
		
		delete LoadSettings;
	}
	
	JumpStartPos = {}
	DetectTarget = {}
	FallingCauser = {}
	JumpTimes = {}
	BotOfIdlePlayer = {}
}

::ProhibitJumpingOffEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ProhibitJumpingOff.LoadSettings();
		
		if(!Director.IsSinglePlayerGame() && ProhibitJumpingOff.Settings.Timer <= 0.0)
		{
			foreach(human in HelperLib.GetHumanSurvivors())
			{
				if(human == GetListenServerHost())
					continue;
				ProhibitJumpingOff.DetectTarget[human.GetPlayerUserId()] <- true;
			}
		}
		
		ProhibitJumpingOffEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_player_transitioned = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(IsPlayerABot(Player) || Player = GetListenServerHost())
			return;
			
		local PlayerID = params.userid;
		ProhibitJumpingOff.DetectTarget[PlayerID] <- true;
		
		if(ProhibitJumpingOff.Settings.Timer > 0.0)
		{
			local ClearTarget = function()
			{
				if(PlayerID in ProhibitJumpingOff.DetectTarget)
					delete ProhibitJumpingOff.DetectTarget[PlayerID];
				return false;
			}
			
			TimerLib.AddTimerByName("PJO_ClearTarget" + PlayerID.tostring(), ProhibitJumpingOff.Settings.Timer, ClearTarget);
		}
	}
	
	OnGameEvent_player_bot_replace = function (params)
	{
		ProhibitJumpingOff.BotOfIdlePlayer[params.player] <- GetPlayerFromUserID(params.bot);
		
		if(params.player in ProhibitJumpingOff.JumpStartPos)
		{
			ProhibitJumpingOff.JumpStartPos[params.bot] <- ProhibitJumpingOff.JumpStartPos[params.player];
			delete ProhibitJumpingOff.JumpStartPos[params.player];
		}
		
		if(params.player in ProhibitJumpingOff.FallingCauser)
		{
			ProhibitJumpingOff.FallingCauser[params.bot] <- ProhibitJumpingOff.FallingCauser[params.player];
			delete ProhibitJumpingOff.FallingCauser[params.player];
		}
	}
	OnGameEvent_bot_player_replace = function (params)
	{
		if(params.bot in ProhibitJumpingOff.JumpStartPos)
		{
			ProhibitJumpingOff.JumpStartPos[params.player] <- ProhibitJumpingOff.JumpStartPos[params.bot];
			delete ProhibitJumpingOff.JumpStartPos[params.bot];
		}
		
		if(params.bot in ProhibitJumpingOff.FallingCauser)
		{
			ProhibitJumpingOff.FallingCauser[params.player] <- ProhibitJumpingOff.FallingCauser[params.bot];
			delete ProhibitJumpingOff.FallingCauser[params.bot];
		}
	}
	
	OnGameEvent_player_jump = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if (!Player)
			return;
		if (IsPlayerABot(Player) || !Player.IsSurvivor())
			return;
			
		local PlayerID = params.userid;	
		if (!(PlayerID in ProhibitJumpingOff.DetectTarget))
			return;
		
		ProhibitJumpingOff.JumpStartPos[PlayerID] <- Player.GetOrigin();
		
		local ClearPos = function()
		{
			if(!Player.IsValid())
			{
				if(PlayerID in ProhibitJumpingOff.JumpStartPos)
					delete ProhibitJumpingOff.JumpStartPos[PlayerID];
				return false;
			}
			if(!Player.IsSurvivor() || Player.IsHangingFromLedge() || Player.IsIncapacitated() || Player.IsDead() || Player.IsDying() || Player.IsDominatedBySpecialInfected() || (HelperLib.GetFlags(Player) & FL_ONGROUND))
			{
				if(PlayerID in ProhibitJumpingOff.JumpStartPos)
					delete ProhibitJumpingOff.JumpStartPos[PlayerID];
				return false;
			}
			
			return true;
		}
			
		TimerLib.AddTimer(0.1, ClearPos, null, TIMER_REPEAT);
	}
	
	OnGameEvent_player_jump_apex = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if (!Player)
			return;
		if (IsPlayerABot(Player) || !Player.IsSurvivor() || HelperLib.GetMoveType(Player) == MOVETYPE_NOCLIP)
			return;
		if (Player.IsHangingFromLedge() || Player.IsIncapacitated() || Player.IsDominatedBySpecialInfected())
			return;
			
		local PlayerID = params.userid;
		
		if (!(PlayerID in ProhibitJumpingOff.DetectTarget))
			return;
		
		if (!(PlayerID in ProhibitJumpingOff.JumpStartPos))
		{
			ProhibitJumpingOff.JumpStartPos[PlayerID] <- Player.GetOrigin();
			
			local ClearPos = function()
			{
				if(!Player.IsValid())
				{
					if(PlayerID in ProhibitJumpingOff.JumpStartPos)
						delete ProhibitJumpingOff.JumpStartPos[PlayerID];
					return false;
				}
				if(!Player.IsSurvivor() || Player.IsHangingFromLedge() || Player.IsIncapacitated() || Player.IsDead() || Player.IsDying() || Player.IsDominatedBySpecialInfected() || (HelperLib.GetFlags(Player) & FL_ONGROUND))
				{
					if(PlayerID in ProhibitJumpingOff.JumpStartPos)
						delete ProhibitJumpingOff.JumpStartPos[PlayerID];
					return false;
				}
				
				return true;
			}
			
			TimerLib.AddTimer(0.1, ClearPos, null, TIMER_REPEAT);
		}
	}
	OnGameEvent_player_falldamage = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if (!Player)
			return;
		if (IsPlayerABot(Player) || !Player.IsSurvivor())
			return;
		
		local PlayerID = params.userid;
		
		ProhibitJumpingOff.FallingCauser[PlayerID] <- "causer" in params ? GetPlayerFromUserID(params.causer) : null;
		
		local ClearCauser = function()
		{
			if(PlayerID in ProhibitJumpingOff.FallingCauser)
				delete ProhibitJumpingOff.FallingCauser[PlayerID];
			
			return false;
		}
		
		TimerLib.AddTimer(0.1, ClearCauser);
	}
	OnGameEvent_charger_impact = function (params)
	{
		local Victim = GetPlayerFromUserID(params.victim);
		if (!Victim)
			return;
		if (IsPlayerABot(Victim) || !Victim.IsSurvivor())
			return;
		
		local VictimID = params.victim;
		ProhibitJumpingOff.FallingCauser[VictimID] <- GetPlayerFromUserID(params.userid);
		
		local ClearCauser = function()
		{
			if(!Victim.IsValid())
			{
				if(VictimID in ProhibitJumpingOff.FallingCauser)
					delete ProhibitJumpingOff.FallingCauser[VictimID];
				return false;
			}
			if(!Victim.IsSurvivor() || Victim.IsHangingFromLedge() || Victim.IsDead() || Victim.IsDying() || (HelperLib.GetFlags(Victim) & FL_ONGROUND))
			{
				if(VictimID in ProhibitJumpingOff.FallingCauser)
					delete ProhibitJumpingOff.FallingCauser[VictimID];
				return false;
			}
			
			return true;
		}
		
		TimerLib.AddTimer(0.1, ClearCauser, null, TIMER_REPEAT);
	}
}

__CollectEventCallbacks(::ProhibitJumpingOffEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);


function EventLib::OnDisconnected::Player::ProhibitJumpingOff (Player, PlayerID, reason)
{
	if (PlayerID in ProhibitJumpingOff.DetectTarget)
		delete ProhibitJumpingOff.DetectTarget[PlayerID];
}

function EventLib::OnTakeDamage::Survivor::ProhibitJumpingOff (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & 16417)) // DMG_CRUSH|DMG_FALL|DMG_DROWN
		return;
	if (AttackerPlayer)
		return;
	if (Victim.IsHangingFromLedge() || Victim.IsIncapacitated() || Victim.IsDominatedBySpecialInfected())
		return;
	if (!(VictimID in ProhibitJumpingOff.JumpStartPos))
		return;
	
	local DeadPos = Victim.GetOrigin();
	local StartPos = ProhibitJumpingOff.JumpStartPos[VictimID];
	
	if (!(DamageType & DMG_DROWN) && (StartPos.z - DeadPos.z) < ProhibitJumpingOff.Settings.Height)
		return;
	
	local Causer;
	
	local GetCauser = function()
	{
		Causer = VictimID in ProhibitJumpingOff.FallingCauser ? ProhibitJumpingOff.FallingCauser[VictimID] : null;
	}
	HelperLib.RequestFrame(GetCauser);
	
	local Health = Victim.GetHealth();
	local TempHealth = Victim.GetHealthBuffer();
	local Inventory = {};
	GetInvTable(Victim, Inventory);
	
	local DeadCheck = function()
	{
		if(Causer)
			return;
		if(!Victim.IsValid())
		{
			local ret = true;
			local table = clone(ProhibitJumpingOff.BotOfIdlePlayer);
			foreach(id, bot in table)
			{
				if(bot == Victim)
				{
					Victim = GetPlayerFromUserID(id);
					if(!Victim)
					{
						delete ProhibitJumpingOff.BotOfIdlePlayer[id];
						continue;
					}
					
					VictimID = id;
					ret = false;
					break;
				}
			}
			if(ret)
				return;
		}
		else if(!Victim.IsSurvivor())
		{
			local ret = true;
			local table = clone(ProhibitJumpingOff.BotOfIdlePlayer);
			foreach(id, bot in ProhibitJumpingOff.BotOfIdlePlayer)
			{
				if(bot == Victim)
				{
					Victim = GetPlayerFromUserID(id);
					if(!Victim)
					{
						delete ProhibitJumpingOff.BotOfIdlePlayer[id];
						continue;
					}
					
					VictimID = id;
					ret = false;
					break;
				}
			}
			if(ret)
				return;
		}
		
		if(Victim.IsDying() || Victim.IsDead())
		{
			local navArea = NavMesh.GetNearestNavArea(StartPos, 128, true, true);
			if(navArea)
				StartPos = navArea.FindRandomSpot();
			else
			{
				local temp_pos = 
				[
					Vector(StartPos.x, StartPos.y, StartPos.z+10.0),
					Vector(StartPos.x+50.0, StartPos.y, StartPos.z+10.0),
					Vector(StartPos.x-50.0, StartPos.y, StartPos.z+10.0),
					Vector(StartPos.x, StartPos.y+50.0, StartPos.z+10.0),
					Vector(StartPos.x, StartPos.y-50.0, StartPos.z+10.0),
				]
				
				foreach(idx, vector in temp_pos)
				{
					local TraceTable = 
					{
						start = vector
						end = vector + Vector(0, 0, -9999999)
						ignore = Victim
						mask = 1174421507 //TRACE_MASK_SHOT
					}
					
					if (TraceLine(TraceTable))
					{
						if (TraceTable.hit && abs(TraceTable.pos.z - vector.z) <= 50)
						{
							StartPos = Vector(TraceTable.pos.x, TraceTable.pos.y, TraceTable.pos.z);
							break;
						}
					}
				}
			}
			
			Victim.ReviveByDefib();
			Victim.SetHealth(Health);
			Victim.SetHealthBuffer(TempHealth);
			Victim.SetVelocity(Vector(0,0,0));
			Victim.SetOrigin(StartPos);
			
			foreach(slot, weapon in Inventory)
			{
				if(!weapon.IsValid())
					continue;
				if(HelperLib.GetOwner(weapon))
					continue;
				DoEntFire("!self", "Use", "", 0.0, Victim, weapon);
			}
			
			local weapon = null;
			StartPos.z = StartPos.z + 10.0;
			
			while(weapon = Entities.FindByClassnameWithin(weapon, "weapon_*", DeadPos, 250.0))
			{	
				if(HelperLib.GetOwner(weapon))
					continue;
				if(weapon != "weapon_melee" && weapon != "weapon_pistol" && weapon != "weapon_pistol_magnum" && weapon != "weapon_chainsaw")
					continue;
				
				weapon.SetVelocity(Vector(0,0,0));
				weapon.SetOrigin(StartPos);
				HelperLib.SetMoveType(weapon, MOVETYPE_NONE);
			}
			
			if(VictimID in ProhibitJumpingOff.JumpTimes)
				ProhibitJumpingOff.JumpTimes[VictimID]++;
			else
				ProhibitJumpingOff.JumpTimes[VictimID] <- 1;
				
			if(!IsPlayerABot(Victim) && ProhibitJumpingOff.Settings.KickJumpTimes && ProhibitJumpingOff.JumpTimes[VictimID] >= ProhibitJumpingOff.Settings.KickJumpTimes)
			{
				SendToServerConsole("banid 0 " + Victim.GetNetworkIDString()); // ban until the server/host turns off l4d2.
				SendToServerConsole("kickid " + Victim.GetNetworkIDString() + " " + "Attempted suicide by jumping too many times");
			}
		}
	}
	
	TimerLib.AddTimerByName("PJO_DeadCheck" + VictimID.tostring(), 1.0, DeadCheck, null, TIMER_NO_REPLACE);
}