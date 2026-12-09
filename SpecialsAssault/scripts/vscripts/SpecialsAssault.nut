/*
	Specials Assault by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("TimerLib/TimerLib");
IncludeScript("HelperLib/HelperLib");

::SpecialsAssault <-
{
	Settings = 
	{
		Smoker = 1
		Boomer = 1
		Hunter = 1
		Spitter = 1
		Jockey = 1
		Charger = 1
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("SpecialsAssault/Settings", SpecialsAssault.Settings.len());
		if (Table == null)
		{
			local Array = 
			[
				"Smoker = 1"
				"Boomer = 1"
				"Hunter = 1"
				"Spitter = 1"
				"Jockey = 1"
				"Charger = 1"
			]
			
			HelperLib.SaveTable("SpecialsAssault/Settings", {}, Array);
		}
		else
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					SpecialsAssault.Settings[name] = value;
				}
			}
		}
		
		SpecialsAssault.ShouldAssault = ((!!SpecialsAssault.Settings.Smoker).tointeger() << 1) + ((!!SpecialsAssault.Settings.Boomer).tointeger() << 2) + ((!!SpecialsAssault.Settings.Hunter).tointeger() << 3)
		+ ((!!SpecialsAssault.Settings.Spitter).tointeger() << 4) + ((!!SpecialsAssault.Settings.Jockey).tointeger() << 5) + ((!!SpecialsAssault.Settings.Charger).tointeger() << 6);
		
		delete LoadSettings;
	}
	
	ShouldAssault = 126
	InvalidSmokers = {}
	
	Assault = function()
	{
		StartAssault();
		
		foreach(player in HelperLib.GetAliveInfectedPlayers())
		{
			if(player.GetPlayerUserId() in SpecialsAssault.InvalidSmokers)
			{
				CommandABot({bot = player, cmd = BOT_CMD_RESET});
				continue;
			}
			
			local zclass = player.GetZombieType();
			if(zclass == 8 && Director.IsFinale())
				continue;
			if((1 << zclass) & SpecialsAssault.ShouldAssault)
				continue;
			if(NetProps.GetPropInt(player, "m_hasVisibleThreats"))
				continue;
			
			CommandABot({bot = player, cmd = BOT_CMD_RESET});
		}
		
		return false;
	}
	
	ForceMove = function(player)
	{
		if(!player.IsValid())
			return false;
		if (!IsPlayerABot(player) || player.IsDead() || player.IsDying() || !(player.GetPlayerUserId() in SpecialsAssault.InvalidSmokers))
			return false;
		
		local ability = NetProps.GetPropEntity(player, "m_customAbility");
		local cooldown = 0;
		if(ability)
			cooldown = NetProps.GetPropFloat(ability, "m_nextActivationTimer.m_timestamp") - Time();
		
		local player_pos = player.GetOrigin();
		local Nearest = {who = null, dist = 0.0};
		
		foreach(survivor in HelperLib.GetAliveSurvivors())
		{
			if(survivor.IsIncapacitated() || survivor.IsHangingFromLedge() || survivor.IsDominatedBySpecialInfected())
				continue;
			
			local sur_pos = survivor.GetOrigin();
			if(!Nearest.who)
			{
				Nearest.who = survivor;
				Nearest.dist = (player_pos - sur_pos).LengthSqr();
			}
			else
			{
				local distance = (player_pos - sur_pos).LengthSqr();
				if(distance < Nearest.dist)
				{
					Nearest.who = survivor;
					Nearest.dist = distance;
				}
			}
		}
		
		if(!Nearest.who)
			return true;
		
		CommandABot({bot = player, cmd = BOT_CMD_MOVE, pos = Nearest.who.GetOrigin()});
		
		return true;
	}
}

::SpecialsAssaultEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		SpecialsAssault.LoadSettings();
		
		SpecialsAssaultEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_player_first_spawn = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(!IsPlayerABot(Player))
			return;
		
		if((1 << Player.GetZombieType()) & SpecialsAssault.ShouldAssault)
		{
			TimerLib.AddTimerByName("SA_Assault", 0.2, SpecialsAssault.Assault);
		}
	}
	
	OnGameEvent_tongue_release = function (params)
	{
		if(SpecialsAssault.ShouldAssault & 2)
		{
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			
			CommandABot({bot = Player, cmd = BOT_CMD_RESET});
			SpecialsAssault.InvalidSmokers[params.userid] <- true;
			
			local ability = NetProps.GetPropEntity(Player, "m_customAbility");
			local cooldown = 20.0;
			if(ability)
				cooldown = NetProps.GetPropFloat(ability, "m_nextActivationTimer.m_duration");
			
			DoEntFire("!self", "RunScriptCode", format("if(%d in DirectorScript.SpecialsAssault.InvalidSmokers){delete DirectorScript.SpecialsAssault.InvalidSmokers[%d]}", params.userid, params.userid), cooldown, null, Entities.First());
			DoEntFire("!self", "RunScriptCode", "if(!(self.IsDead() || self.IsDying())){CommandABot({bot = self, cmd = BOT_CMD_RESET}); DirectorScript.SpecialsAssault.Assault()}", cooldown + 0.1, null, Player);
			
			if(SpecialsAssault.Settings.Smoker == 2)
			{
				TimerLib.AddTimerByName("SA_ForceMove" + params.userid.tostring(), 0.5, SpecialsAssault.ForceMove, Player, TIMER_REPEAT);
			}
		}
	}
}

__CollectEventCallbacks(::SpecialsAssaultEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);