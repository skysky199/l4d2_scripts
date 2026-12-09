/*
	Event Lib - OnTankRock by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnTankRock" in ::EventLib)
	return;

IncludeScript("EventLib/OnAbilityUse");
IncludeScript("TimerLib/TimerLib");

::EventLib.OnTankRock <-
{
	Scanner = {}
	Grab = {}
	Release = {}
	Hit = {}
	
	_RockCache = []//Store rocks thrown by tanks.
	
	GameEvents =
	{
		OnGameEvent_player_hurt = function (params)
		{
			if (!("attacker" in params) || !("weapon" in params))
				return;
			
			local AttackerID = params.attacker;
			local Attacker = GetPlayerFromUserID(params.attacker);
		
			if(!Attacker)
				return;
			if(Attacker.GetZombieType() != 8)
				return;
			
			if(params.weapon == "tank_rock")
			{
				local PlayerID = params.userid;
				local Player = GetPlayerFromUserID(PlayerID);
				if(!Player)
					return;
				
				local _OnTankRock = EventLib.OnTankRock;
				
				local Rock = null;
				foreach(index, rock in _OnTankRock._RockCache)
				{
					if(!rock.IsValid())
						continue;
					
					if(rock.ValidateScriptScope())
					{
						local scope = rock.GetScriptScope();
						
						if(scope._HasRockHit == false && rock.GetOwnerEntity() == Attacker)
						{
							scope._HasRockHit <- true;
							Rock = rock;
							break;
						}
					}
				}
				
				if(Rock)
				{
					local pos = Player.GetOrigin();
					
					foreach(func in _OnTankRock.Hit)
						func.call(_OnTankRock, Attacker, AttackerID, Player, PlayerID, Vector(pos.x, pos.y, pos.z));
				}
			}
		}
		
		OnGameEvent_player_incapacitated = function (params)
		{
			if (!("attacker" in params) || !("weapon" in params))
				return;
			
			local AttackerID = params.attacker;
			local Attacker = GetPlayerFromUserID(params.attacker);
		
			if(!Attacker)
				return;
			if(Attacker.GetZombieType() != 8)
				return;
			
			if(params.weapon == "tank_rock")
			{
				local PlayerID = params.userid;
				local Player = GetPlayerFromUserID(PlayerID);
				if(!Player)
					return;
					
				local _OnTankRock = EventLib.OnTankRock;
				
				local Rock = null;
				foreach(index, rock in _OnTankRock._RockCache)
				{
					if(!rock.IsValid())
						continue;
					
					if(rock.ValidateScriptScope())
					{
						local scope = rock.GetScriptScope();
						
						if(scope._HasRockHit == false && rock.GetOwnerEntity() == Attacker)
						{
							scope._HasRockHit <- true;
							Rock = rock;
							break;
						}
					}
				}
				
				if(Rock)
				{
					local pos = Player.GetOrigin();
					
					foreach(func in _OnTankRock.Hit)
						func.call(_OnTankRock, Attacker, AttackerID, Player, PlayerID, Vector(pos.x, pos.y, pos.z));
				}
			}
		}
	}
}//OnTankRock End

::EventLib.OnAbilityUse.Tank.OnTankRock <- function (Tank, TankID) 
{
	//WaitRockSpawn
	::TimerLib.AddTimer(0.01, function(args)
	{
		args.count++;
		if(args.count >= 500)
			return false;
		if(!Tank.IsValid())
			return false;
		if(Tank.IsIncapacitated() || Tank.IsDead() || Tank.IsDying())
			return false;
		
		for(local rock = Tank; rock = Entities.FindByClassname(rock, "tank_rock"); )
		{
			if(rock.GetOwnerEntity() == Tank && rock.ValidateScriptScope())
			{
				local scope = rock.GetScriptScope();
				local RockIndex = rock.GetEntityIndex();
				if("_HasRockHit" in scope)
					continue;
				
				local pos = rock.GetOrigin();
				
				scope._HasRockHit <- false;
				scope._LastPos <- pos;
				scope._GrabTime <- Time();
				
				this._RockCache.append(rock);
				
				foreach(func in this.Grab)
					func(Tank, TankID, rock, RockIndex, Vector(pos.x, pos.y, pos.z));
				
				return false;
			}
		}
		return true;
	}.bindenv(::EventLib.OnTankRock), {count = 0}, 1);//TIMER_REPEAT
}

::EventLib.OnTankRock.Grab._OnTankRock <- function (Tank, TankID, Rock, RockIndex, Position)
{
	local scope = Rock.GetScriptScope();
	
	//WaitRockThrow
	::TimerLib.AddTimer(0.01, function()
	{
		if(!Tank.IsValid())
			return false;
		if(Tank.IsIncapacitated() || Tank.IsDead() || Tank.IsDying())
			return false;
		if(scope._HasRockHit)
			return false;
		else if(Rock.IsValid())
		{
			local pos = Rock.GetOrigin();
			
			scope._LastPos = pos;
			
			if(NetProps.GetPropInt(Rock, "movetype") == 5)//MOVETYPE_FLYGRAVITY
			{
				foreach(func in this.Release)
					func(Tank, TankID, Rock, RockIndex, Vector(pos.x, pos.y, pos.z));
				
				return false;
			}
		}
		else
		{
			scope._HasRockHit <- true;
			
			if(Time() - scope._GrabTime > 0.1)
			{
				local pos = scope._LastPos;
				
				foreach(func in this.Hit)
					func(Tank, TankID, null, 0, Vector(pos.x, pos.y, pos.z));
			}
			
			return false;
		}
		
		return true;
	}.bindenv(this), null, 1);//TIMER_REPEAT
}

::EventLib.OnTankRock.Release._OnTankRock <- function (Tank, TankID, Rock, RockIndex, Position)
{
	local scope = Rock.GetScriptScope();
	
	//WaitRockHit
	::TimerLib.AddTimer(0.01, function()
	{
		if(scope._HasRockHit)
			return false;
		else if(Rock.IsValid())
		{
			scope._LastPos = Rock.GetOrigin();
		}
		else
		{
			if(!Tank.IsValid())
			{
				Tank = null;
				TankID = 0;
			}
			
			scope._HasRockHit <- true;
			local pos = scope._LastPos;
			
			foreach(func in this.Hit)
				func(Tank, TankID, null, 0, Vector(pos.x, pos.y, pos.z));
			
			return false;
		}
		
		return true;
	}.bindenv(this), null, 1);//TIMER_REPEAT
}
	
::EventLib.OnTankRock.Hit._OnTankRock <- function (Tank, TankID, Victim, VictimID, Position)
{
	for(local i = this._RockCache.len() - 1; i >= 0; i--)
	{
		if(!this._RockCache[i].IsValid())
			this._RockCache.remove(i);
	}
}

__CollectEventCallbacks(::EventLib.OnTankRock.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);