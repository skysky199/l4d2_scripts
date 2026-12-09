/*
	Bot Can Use Defibrillator by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::BotCanUseDefibrillator <-
{
	Settings = 
	{
		Targets = 3
		Range = 1000.0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("BotCanUseDefibrillator/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Targets = 3"
				"Range = 1000.0"
			]
			HelperLib.SaveTable("BotCanUseDefibrillator/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if(name in BotCanUseDefibrillator.Settings)
				{
					BotCanUseDefibrillator.Settings[name] = val;
				}
			}
		}
		
		BotCanUseDefibrillator.Settings.Targets = BotCanUseDefibrillator.Settings.Targets.tointeger();
		
		BotCanUseDefibrillator.Settings.Range = BotCanUseDefibrillator.Settings.Range.tofloat();
		
		delete LoadSettings;
	}
	
	player_use_radius_sqr = 9216
	
	Defibs = []
	DefibCount = 0
	
	Deads = []
	DeadCount = 0
	
	Commanding = {}
	CmdCount = 0
	
	GetBestBody = function(bot, id)
	{
		local nav1 = NavMesh.GetNearestNavArea(bot.GetOrigin(), 250.0, true, true);
		if(!nav1)
			return null;
		
		local nav2;
		local body, dist, character, isbot;
		local best = null;
		local best_dist = 999999.9;
		local best_isbot = true;
		
		if(id in this.Commanding)
		{
			dist = -1.0;
			body = this.Commanding[id].body;
			if(body && body.IsValid())
			{
				nav2 = NavMesh.GetNearestNavArea(body.GetOrigin(), 250.0, true, true);
				if(nav2)
				{
					dist = NavMesh.NavAreaTravelDistance(nav1, nav2, this.Settings.Range);
				}
				
				if(dist >= 0.0)
				{
					character = GetPlayerFromCharacter(NetProps.GetPropInt(body, "m_nCharacterType"));
					if(character)
					{
						best = body;
						best_isbot = IsPlayerABot(character);
						best_dist = dist;
					}
				}
			}
		}
		
		for(local i = this.DeadCount - 1; i >= 0; i--)
		{
			body = this.Deads[i];
			if(!body.IsValid())
			{
				this.Deads[i] = this.Deads[this.DeadCount-1];
				this.Deads.pop();
				this.DeadCount--;
				continue;
			}
			
			foreach(id, tbl in this.Commanding)
			{
				if(tbl.body == body)
				{
					body = null;
					break;
				}
			}
			
			if(body == null)
				continue;
			
			character = GetPlayerFromCharacter(NetProps.GetPropInt(body, "m_nCharacterType"));
			if(!character)
				continue;
			
			isbot = IsPlayerABot(character);
			
			switch(this.Settings.Targets & 3)
			{
				case 3:
				{
					break;
				}
				case 1:
				{
					if(isbot)
						continue;
					break;
				}
				case 2:
				{
					if(!isbot)
						continue;
					break;
				}
				default:
				{
					continue;
				}
			}
			
			nav2 = NavMesh.GetNearestNavArea(body.GetOrigin(), 250.0, true, true);
			if(!nav2)
				continue;
			
			dist = NavMesh.NavAreaTravelDistance(nav1, nav2, this.Settings.Range);
			if(dist < 0.0)
				continue;
			
			if(isbot)
			{
				if(!best_isbot)
					continue;
				if(dist > best_dist)
					continue;
			}
			else
			{
				if(!best_isbot && dist > best_dist)
					continue;
			}
			
			best_dist = dist;
			best = body;
			best_isbot = isbot;
		}
		
		return best;
	}
	
	ResetBot = function(bot, id, weapon = null)
	{
		if(id in this.Commanding)
		{
			delete this.Commanding[id];
			this.CmdCount--;
		}
		
		if(bot.IsValid())
		{
			CommandABot({bot = bot, cmd = BOT_CMD_RESET});
			NetProps.SetPropInt(bot, "m_afButtonForced", NetProps.GetPropInt(bot, "m_afButtonForced") & (~IN_ATTACK2));
			
			if(weapon && weapon == bot.GetActiveWeapon())
			{
				local Inv = {};
				GetInvTable(bot, Inv);
				if("slot0" in Inv)
					bot.SwitchToItem(Inv.slot0.GetClassname());
				else if("slot1" in Inv)
					bot.SwitchToItem(Inv.slot1.GetClassname());
			}
		}
	}
	
	OnThink = function()
	{
		if(this.DefibCount == 0)
			return false;
		if(this.DeadCount == 0)
			return false;
		
		local owner;
		local id;
		local debfib;
		local body;
		for(local i = this.DefibCount - 1; i >= 0; i--)
		{
			debfib = this.Defibs[i];
			if(!debfib.IsValid())
			{
				this.Defibs[i] = this.Defibs[this.DefibCount-1];
				this.Defibs.pop();
				this.DefibCount--;
				continue;
			}
			
			owner = debfib.GetOwnerEntity();
			if(!owner || !owner.IsPlayer() || !IsPlayerABot(owner))
			{
				this.Defibs[i] = this.Defibs[this.DefibCount-1];
				this.Defibs.pop();
				this.DefibCount--;
				continue;
			}
			
			if(owner.IsInCombat() || owner.IsStaggering() || owner.IsDominatedBySpecialInfected() || (owner.IsImmobilized() && NetProps.GetPropInt(owner, "m_iCurrentUseAction") != 4))
				continue;
			
			id = owner.GetPlayerUserId();
			
			body = this.GetBestBody(owner, id);
			if(!body)
				continue;
			
			if(this.CmdCount == 0)
			{
				this.OnMove();
				::TimerLib.AddTimerByName("BotCanUseDefibrillator_OnMove", 2.0, this.OnMove.bindenv(this), null, TIMER_REPEAT);
				::TimerLib.AddTimerByName("BotCanUseDefibrillator_OnCheck", 0.01, this.OnCheck.bindenv(this), null, TIMER_REPEAT);
			}
			
			if(id in this.Commanding)
			{
				this.Commanding[id] =
				{
					weapon = debfib
					bot = owner
					body = body
				}
			}
			else
			{
				this.CmdCount++;
				this.Commanding[id] <-
				{
					weapon = debfib
					bot = owner
					body = body
				}
			}
		}
		
		return true;
	}
	
	OnMove = function()
	{
		if(this.CmdCount == 0)
			return false;
		
		local action;
		local target;
		
		foreach(id, tbl in clone(this.Commanding))
		{
			if(!tbl.weapon.IsValid() || !tbl.bot.IsValid() || !tbl.body.IsValid()
			|| tbl.weapon.GetOwnerEntity() != tbl.bot || tbl.bot.IsInCombat() || tbl.bot.IsStaggering() || tbl.bot.IsDominatedBySpecialInfected())
			{
				this.ResetBot(tbl.bot, id, tbl.weapon);
				continue;
			}
			
			action = NetProps.GetPropInt(tbl.bot, "m_iCurrentUseAction");
			
			if(action != 4 && tbl.bot.IsImmobilized())
			{
				this.ResetBot(tbl.bot, id, tbl.weapon);
				continue;
			}
			
			if(action == 4)
			{
				target = NetProps.GetPropEntity(tbl.bot, "m_useActionTarget");
				if(target != tbl.body && (target.GetOrigin() - tbl.body.GetOrigin()).LengthSqr() >= 10000.0)
				{
					NetProps.SetPropInt(tbl.bot, "m_afButtonForced", NetProps.GetPropInt(tbl.bot, "m_afButtonForced") & (~IN_ATTACK2));
				}
			}
			
			if(action <= 0)
			{
				CommandABot({bot = tbl.bot, pos = tbl.body.GetOrigin(), cmd = BOT_CMD_MOVE});
			}
		}
		
		return true;
	}
	
	OnCheck = function()
	{
		if(this.CmdCount == 0)
			return false;
		
		local action;
		local target;
		local pos1, pos2, pos_dif, ang;
		local QAngleFromVector = ::HelperLib.QAngleFromVector.bindenv(::HelperLib);
		
		foreach(id, tbl in clone(this.Commanding))
		{
			if(!tbl.weapon.IsValid() || !tbl.bot.IsValid() || !tbl.body.IsValid()
			|| tbl.weapon.GetOwnerEntity() != tbl.bot || tbl.bot.IsInCombat() || tbl.bot.IsStaggering() || tbl.bot.IsDominatedBySpecialInfected())
			{
				this.ResetBot(tbl.bot, id, tbl.weapon);
				continue;
			}
			
			action = NetProps.GetPropInt(tbl.bot, "m_iCurrentUseAction");
			
			if(action != 4 && tbl.bot.IsImmobilized())
			{
				this.ResetBot(tbl.bot, id, tbl.weapon);
				continue;
			}
			
			if(action == 4)
			{
				target = NetProps.GetPropEntity(tbl.bot, "m_useActionTarget");
				if(target != tbl.body && (target.GetOrigin() - tbl.body.GetOrigin()).LengthSqr() >= 10000.0)
				{
					NetProps.SetPropInt(tbl.bot, "m_afButtonForced", NetProps.GetPropInt(tbl.bot, "m_afButtonForced") & (~IN_ATTACK2));
					
					CommandABot({bot = tbl.bot, pos = tbl.body.GetOrigin(), cmd = BOT_CMD_MOVE});
				}
				
			}
			
			if(action <= 0)
			{
				pos1 = tbl.bot.GetOrigin();
				pos2 = tbl.body.GetOrigin();
				pos_dif = pos2 - pos1;
				if(pos_dif.LengthSqr() <= this.player_use_radius_sqr)
				{
					pos1 = tbl.bot.EyePosition();
					tbl.bot.SnapEyeAngles(QAngleFromVector(pos2 - pos1));
					tbl.bot.SwitchToItem("weapon_defibrillator");
					NetProps.SetPropInt(tbl.bot, "m_afButtonForced", NetProps.GetPropInt(tbl.bot, "m_afButtonForced") | IN_ATTACK2);
				}
			}
		}
		
		return true;
	}
}

::BotCanUseDefibrillatorEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		BotCanUseDefibrillator.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", @"
		local player_use_radius = Convars.GetFloat(""player_use_radius"");
		::BotCanUseDefibrillator.player_use_radius_sqr <- player_use_radius*player_use_radius;"
		, 1.0, null, Entities.First())
		
		BotCanUseDefibrillatorEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_team = function (params)
	{
		if(!params.disconnect && params.isbot && params.team == 2)
		{
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			
			::TimerLib.AddTimer(0.1, function()
			{
				if(!Player.IsValid())
					return false;
				
				local Inv = {};
				GetInvTable(Player, Inv);
				foreach(s, w in Inv)
				{
					if(w.GetClassname() == "weapon_defibrillator")
					{
						if(this.Defibs.find(w) == null)
						{
							this.Defibs.append(w);
							this.DefibCount++;
						}
						
						break;
					}
				}
				
				if(this.DefibCount > 0 && this.DeadCount > 0)
				{
					this.OnThink();
					::TimerLib.AddTimerByName("BotCanUseDefibrillator_OnThink", 1.0, this.OnThink.bindenv(this), null, TIMER_REPEAT|TIMER_NO_REPLACE);
				}
				
				return false;
			}.bindenv(this));
		}
	}.bindenv(::BotCanUseDefibrillator)
	
	OnGameEvent_item_pickup = function (params)
    {
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(!IsPlayerABot(Player))
			return;
		
		if("item" in params && params.item == "defibrillator")
		{
			::TimerLib.AddTimer(0.1, function()
			{
				if(!Player.IsValid())
					return false;
				
				local Inv = {};
				GetInvTable(Player, Inv);
				foreach(s, w in Inv)
				{
					if(w.GetClassname() == "weapon_defibrillator")
					{
						if(this.Defibs.find(w) == null)
						{
							this.Defibs.append(w);
							this.DefibCount++;
						}
						
						break;
					}
				}
				
				if(this.DefibCount > 0 && this.DeadCount > 0)
				{
					this.OnThink();
					::TimerLib.AddTimerByName("BotCanUseDefibrillator_OnThink", 1.0, this.OnThink.bindenv(this), null, TIMER_REPEAT|TIMER_NO_REPLACE);
				}
				
				return false;
			}.bindenv(this));
		}
    }.bindenv(::BotCanUseDefibrillator)
	
	OnGameEvent_player_death = function (params)
	{
		local Player = "userid" in params ? GetPlayerFromUserID(params.userid) : null;
		if(!Player)
			return;
		if(!Player.IsSurvivor())
			return;
		
		::TimerLib.AddTimer(0.1, function()
		{
			local ent = Player;
			while(ent = Entities.FindByClassname(ent, "survivor_death_model"))
			{
				if(this.Deads.find(ent) == null)
				{
					this.Deads.append(ent);
					this.DeadCount++;
				}
			}
			
			if(this.DefibCount > 0 && this.DeadCount > 0)
			{
				this.OnThink();
				::TimerLib.AddTimerByName("BotCanUseDefibrillator_OnThink", 1.0, this.OnThink.bindenv(this), null, TIMER_REPEAT|TIMER_NO_REPLACE);
			}
			
			return false;
		}.bindenv(this));
	}.bindenv(::BotCanUseDefibrillator)
}

__CollectEventCallbacks(::BotCanUseDefibrillatorEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);