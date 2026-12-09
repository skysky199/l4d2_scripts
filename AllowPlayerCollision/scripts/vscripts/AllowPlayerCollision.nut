/*
	Allow Player Collision by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D2] Survivor Collision & ladder
*	Author	:	LinLinLin
*	Descrp	:	Allow survivor collision and make human ladder.
*	Link	:	https://forums.alliedmods.net/showthread.php?t=350163
*/

Convars.SetValue("z_avoidteammates", 0);

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnThink");

::AllowPlayerCollision <-
{
	Settings = 
	{
		TargetsOnly = 0
		HumansOnly = 0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("AllowPlayerCollision/Settings", AllowPlayerCollision.Settings.len());
		if (Table == null)
		{
			local Array = 
			[
				"TargetsOnly = 0"
				"HumansOnly = 0"
			]
			
			HelperLib.SaveTable("AllowPlayerCollision/Settings", {}, Array);
		}
		else
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					AllowPlayerCollision.Settings[name] = value;
				}
			}
		}
		
		delete LoadSettings;
	}
	
	Humans = []
	
	UpdateHumans = function()
	{
		this.Humans.clear();
		
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsValid())
			{
				if(!IsPlayerABot(player))
					this.Humans.append(player.GetPlayerUserId());
			}
		}
	}
	
	NoClipPlayer = function(Player)
	{
		if(this.Settings.TargetsOnly == 1)
		{
			if (!Player.IsSurvivor())
				NetProps.SetPropInt(Player, "m_CollisionGroup", COLLISION_GROUP_DISSOLVING);
			else if(IsPlayerABot(Player) && (this.Settings.HumansOnly == 3 || (this.Settings.HumansOnly == 1 && Player.IsSurvivor()) || (this.Settings.HumansOnly == 2 && !Player.IsSurvivor())))
				NetProps.SetPropInt(Player, "m_CollisionGroup", COLLISION_GROUP_DISSOLVING);
			else
				NetProps.SetPropInt(Player, "m_CollisionGroup", COLLISION_GROUP_PLAYER);
		}
		else if (this.Settings.TargetsOnly == 2)
		{
			if (Player.IsSurvivor())
				NetProps.SetPropInt(Player, "m_CollisionGroup", COLLISION_GROUP_DISSOLVING);
			else if(IsPlayerABot(Player) && (this.Settings.HumansOnly == 3 || (this.Settings.HumansOnly == 1 && Player.IsSurvivor()) || (this.Settings.HumansOnly == 2 && !Player.IsSurvivor())))
				NetProps.SetPropInt(Player, "m_CollisionGroup", COLLISION_GROUP_DISSOLVING);
			else
				NetProps.SetPropInt(Player, "m_CollisionGroup", COLLISION_GROUP_PLAYER);
		}
		else
		{
			if(IsPlayerABot(Player) && (this.Settings.HumansOnly == 3 || (this.Settings.HumansOnly == 1 && Player.IsSurvivor()) || (this.Settings.HumansOnly == 2 && !Player.IsSurvivor())))
				NetProps.SetPropInt(Player, "m_CollisionGroup", COLLISION_GROUP_DISSOLVING);
			else
				NetProps.SetPropInt(Player, "m_CollisionGroup", COLLISION_GROUP_PLAYER);
		}
	}
}

::AllowPlayerCollisionEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		DoEntFire("!self", "RunScriptCode", "::AllowPlayerCollision.UpdateHumans()", 1.0, null, Entities.First());
		DoEntFire("!self", "RunScriptCode", "foreach(player in HelperLib.GetPlayers()){::AllowPlayerCollision.NoClipPlayer(player)}", 1.0, null, Entities.First());
		
		AllowPlayerCollision.LoadSettings();
		
		AllowPlayerCollisionEvents.OnGameEvent_round_start_post_nav = function (params)
		{
			DoEntFire("!self", "RunScriptCode", "::AllowPlayerCollision.UpdateHumans()", 1.0, null, Entities.First());
			DoEntFire("!self", "RunScriptCode", "foreach(player in HelperLib.GetPlayers()){::AllowPlayerCollision.NoClipPlayer(player)}", 1.0, null, Entities.First());
			
			AllowPlayerCollisionEvents.OnGameEvent_round_start_post_nav = function (params){};
		}
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(!params.isbot)
			DoEntFire("!self", "RunScriptCode", "::AllowPlayerCollision.UpdateHumans()", 0.01, null, Entities.First());
		
		if(params.disconnect)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		DoEntFire("!self", "RunScriptCode", "::AllowPlayerCollision.NoClipPlayer(self)", 0.01, null, Player);
	}
	
	OnGameEvent_jockey_ride = function (params)
	{
		local Victim = GetPlayerFromUserID(params.victim);
		if(Victim.IsSurvivor())
			return;
		
		local Jockey = GetPlayerFromUserID(params.userid);
		
		Jockey.Stagger(Vector(0,0,0));
		NetProps.SetPropFloat(Jockey, "m_staggerTimer.m_timestamp", Time());
		
		local ability = NetProps.GetPropEntity(Jockey, "m_customAbility");
		if(ability)
		{
			NetProps.SetPropFloat(ability, "m_nextActivationTimer.m_duration", 1.0);
			NetProps.SetPropFloat(ability, "m_nextActivationTimer.m_timestamp", Time() + 1.0);
		}
	}
	
	OnGameEvent_tongue_grab = function (params)
	{
		local Attacker = GetPlayerFromUserID(params.userid);
		if(!Attacker)
			return;
		
		NetProps.SetPropInt(Attacker, "m_CollisionGroup", COLLISION_GROUP_PLAYER);
	}
	
	OnGameEvent_tongue_release = function (params)
	{
		local Attacker = GetPlayerFromUserID(params.userid);
		if(!Attacker)
			return;
		
		this.NoClipPlayer(Attacker);
	}.bindenv(::AllowPlayerCollision)
	
	OnGameEvent_player_shoved = function (params)
	{
		local Victim = GetPlayerFromUserID(params.userid);
		if(!Victim)
			return;
		if(Victim.GetZombieType() != 3)
			return;
		
		local Player = NetProps.GetPropEntity(Victim, "m_pounceVictim");
		if(Player && NetProps.GetPropInt(Victim, "m_CollisionGroup") == COLLISION_GROUP_DISSOLVING)
		{
			local Attacker = GetPlayerFromUserID(params.attacker);
			if(Attacker)
				Victim.Stagger(Victim.GetOrigin().Scale(2.0) - Attacker.GetOrigin());
			else
				Victim.Stagger(Vector(0.0,0.0,0.0));
		}
	}
}

__CollectEventCallbacks(::AllowPlayerCollisionEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnThink.Scanner.AllowPlayerCollision <- function()
{
	foreach(userid in this.Humans)
	{
		local player = GetPlayerFromUserID(userid);
		if(!player)
		{
			this.UpdateHumans();
			break;
		}
		if(player.IsSurvivor())
		{
			local ent = NetProps.GetPropEntity(player, "m_hGroundEntity");
			
			if(!ent)
				continue;
			if(!ent.IsPlayer())
				continue;
			if(!ent.IsSurvivor())
				continue;
			
			NetProps.SetPropEntity(player, "m_hGroundEntity", Entities.First());
		}
		else
		{
			local ent = NetProps.GetPropEntity(player, "m_hGroundEntity");
			
			if(!ent)
				continue;
			if(!ent.IsPlayer())
				continue;
			if(ent.IsSurvivor())
				continue;
			
			NetProps.SetPropEntity(player, "m_hGroundEntity", Entities.First());
		}
	}
}.bindenv(::AllowPlayerCollision)