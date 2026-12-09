/*
	Round start check by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("CacheLib/IsFirstRound");

::RoundStartCheck <-
{
	GetLocationOfStartCheckpoint = function()
	{
		local Areas = {};
		local Pos = Vector(0,0,0);
		local Center = Vector(0,0,0);
		local Nums = 0;
		
		NavMesh.GetAllAreas(Areas);
		
		foreach(area in Areas)
		{
			if(area.HasSpawnAttributes(TERROR_NAV_CHECKPOINT))
			{
				Center = area.GetCenter();
				if(GetFlowPercentForPosition(Center, false) <= 10.0)
				{
					Pos += Center;
					Nums++;
				}
			}
		}
		
		Pos = Nums == 0 ? false : Pos.Scale(1.0/Nums);
		
		if(Nums)
		{
			Pos.z += 50.0;
			local navArea = NavMesh.GetNearestNavArea(Pos, 1000, true, true);
			if(navArea != null)
				Pos = navArea.FindRandomSpot();
		}
		
		return Nums == 0 ? null : Pos;
	}
	
	GetPosition = function()
	{
		local pos = RoundStartCheck.GetLocationOfStartCheckpoint();
		
		if(pos == null)
		{
			local alive = Director.GetRandomSurvivor();
			if(alive)
				pos = alive.GetOrigin();
		}
		
		return pos;
	}
	
	CheckPlayers = function()
	{
		local pos = null;
		
		foreach(player in HelperLib.GetSurvivors())
		{
			if ((player.IsDead() || player.IsDying()) && (RoundStartCheck.IsRespawning.find(player) == null))
			{
				if(pos == null)
					pos = RoundStartCheck.GetPosition();
				
				HelperLib.RescueSurvivor(player, pos);
				DoEntFire("!self", "RunScriptCode", "self.SetHealth(100);if(self.GetActiveWeapon() == null){self.GiveItemWithSkin(\"weapon_pistol\", 0);}", 0.01, null, player);
				DoEntFire("!self", "CancelCurrentScene", "", 0.01, null, player);
				
				local id = player.GetPlayerUserId();
				if(id in RoundStartCheck.StartInvData)
				{
					foreach(s, w in RoundStartCheck.StartInvData[id])
					{
						DoEntFire("!self", "Use", "", 0.1, player, w);
					}
				}
				
				RoundStartCheck.IsRespawning.append(player);
				
				printl("Round Start Check: An abnormal death was detected! " + player.GetPlayerName() + " has been respawned.");
			}
			
			if(player.IsIncapacitated())
			{
				local id = player.GetPlayerUserId();
				if(id in RoundStartCheck.StartHealthData)
				{
					player.ReviveFromIncap();
					player.SetHealth(RoundStartCheck.StartHealthData[id].health);
					player.SetHealthBuffer(RoundStartCheck.StartHealthData[id].temphealth);
					player.SetReviveCount(RoundStartCheck.StartHealthData[id].revivecount);
				}
			}
			
			local nav = NavMesh.GetNearestNavArea(player.GetOrigin(), 100, true, true);
			if (nav == null)
			{
				if(pos == null)
					pos = RoundStartCheck.GetPosition();
				
				player.SetOrigin(pos);
				printl("Round Start Check: An invalid spawning position was detected! " + player.GetPlayerName() + " has been teleported to the start area.");
				continue;
			}
			
			local flowpercent = GetCurrentFlowPercentForPlayer(player);
			if (flowpercent >= 50.0 || (!nav.HasSpawnAttributes(NAV_SPAWN_CHECKPOINT) && flowpercent <= 0.0))
			{
				if(pos == null)
					pos = RoundStartCheck.GetPosition();
				
				player.SetOrigin(pos);
				printl("Round Start Check: An invalid spawning position was detected! " + player.GetPlayerName() + " has been teleported to the start area.");
				continue;
			}
		}
	}
	
	IsRespawning = []
	StartHealthData = {}
	StartInvData = {}
}

::RoundStartCheckEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		DoEntFire("!self", "RunScriptCode", "DirectorScript.RoundStartCheck.CheckPlayers()", 0.1, null, Entities.First());
		if(CacheLib.IsFirstRound)
			DoEntFire("!self", "RunScriptCode", "delete ::RoundStartCheck;delete ::RoundStartCheckEvents", 20.0, null, Entities.First());
		else
			DoEntFire("!self", "RunScriptCode", "delete ::RoundStartCheck;delete ::RoundStartCheckEvents", 1.0, null, Entities.First());
		
		RoundStartCheckEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_player_transitioned = function (params)
	{
		DoEntFire("!self", "RunScriptCode", "DirectorScript.RoundStartCheck.CheckPlayers()", 0.1, null, Entities.First());
	}

	OnGameEvent_player_spawn = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(Player)
		{
			if(Player.IsSurvivor())
			{
				RoundStartCheck.StartInvData[params.userid] <- {}
				GetInvTable(Player, RoundStartCheck.StartInvData[params.userid]);
				
				RoundStartCheck.StartHealthData[params.userid] <- 
				{
					health = Player.GetHealth()
					temphealth = Player.GetHealthBuffer()
					revivecount = NetProps.GetPropInt(Player, "m_currentReviveCount")
				}
			}
		}
	}
}

__CollectEventCallbacks(::RoundStartCheckEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);