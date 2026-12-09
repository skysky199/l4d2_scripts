/*
	Weak Boss Spawner by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnSpawn");

if(!("WeakBossSpawnerCache" in getroottable()))
{
	::WeakBossSpawnerCache <- {};
}

::WeakBossSpawner <-
{
	Settings = 
	{
		Tank =
		{
			Chance = 50
			Amount = [1 2]
			Cooldown = 15.0
			Health = 125
			Color = "255 200 200"
		}
		Witch = 
		{
			Chance = 50
			Amount = [1 2]
			Cooldown = 15.0
			Health = 100
		}
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("WeakBossSpawner/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Tank ="
				"{"
				"	Chance = 50"
				"	Amount = [1 2]"
				"	Cooldown = 15.0"
				"	Health = 125"
				"	Color = \"255 200 200\""
				"}"
				"Witch ="
				"{"
				"	Chance = 50"
				"	Amount = [1 2]"
				"	Cooldown = 15.0"
				"	Health = 100"
				"}"
			]
			HelperLib.SaveTable("WeakBossSpawner/Settings", {}, Array);
		}
		else
		{
			foreach(boss, settings in Table)
			{
				if (boss in WeakBossSpawner.Settings)
				{
					foreach(setting, val in settings)
					{
						if (setting in WeakBossSpawner.Settings[boss])
						{
							if(typeof(val) == "array")
							{
								foreach(idx, v in val)
								{
									if(idx in WeakBossSpawner.Settings[boss][setting])
										WeakBossSpawner.Settings[boss][setting][idx] = v.tointeger();
								}
							}
							else
							{
								if(setting == "Color")
									WeakBossSpawner.Settings[boss][setting] = val;
								else if(setting == "Cooldown")
									WeakBossSpawner.Settings[boss][setting] = val.tofloat();
								else
									WeakBossSpawner.Settings[boss][setting] = val.tointeger();
							}
						}
					}
				}
			}
		}
		
		if(!WeakBossSpawner.Settings.Tank.Color || WeakBossSpawner.Settings.Tank.Color == "")
			WeakBossSpawner.Settings.Tank.Color = null;
		
		if(WeakBossSpawner.Settings.Tank.Chance < 0)
			WeakBossSpawner.Settings.Tank.Chance = 0;
		else if(WeakBossSpawner.Settings.Tank.Chance > 1000)
			WeakBossSpawner.Settings.Tank.Chance = 1000;
			
		if(WeakBossSpawner.Settings.Witch.Chance < 0)
			WeakBossSpawner.Settings.Witch.Chance = 0;
		else if(WeakBossSpawner.Settings.Witch.Chance > 1000)
			WeakBossSpawner.Settings.Witch.Chance = 1000;
		
		if(!WeakBossSpawner.Settings.Tank.Chance)
			delete EventLib.OnSpawn.Specials.WeakBossSpawner_Tank;
			
		if(!WeakBossSpawner.Settings.Witch.Chance)
			delete EventLib.OnSpawn.Specials.WeakBossSpawner_Witch;
		
		if(WeakBossSpawner.Settings.Tank.Cooldown < 0.1)
			WeakBossSpawner.Settings.Tank.Cooldown = 0.1;
		if(WeakBossSpawner.Settings.Witch.Cooldown < 0.1)
			WeakBossSpawner.Settings.Witch.Cooldown = 0.1;
		
		local temp = 0;
		if(WeakBossSpawner.Settings.Tank.Amount[0] > WeakBossSpawner.Settings.Tank.Amount[1])
		{
			temp = WeakBossSpawner.Settings.Tank.Amount[0];
			WeakBossSpawner.Settings.Tank.Amount[0] = WeakBossSpawner.Settings.Tank.Amount[1];
			WeakBossSpawner.Settings.Tank.Amount[1] = temp;
		}
		if(WeakBossSpawner.Settings.Witch.Amount[0] > WeakBossSpawner.Settings.Witch.Amount[1])
		{
			temp = WeakBossSpawner.Settings.Witch.Amount[0];
			WeakBossSpawner.Settings.Witch.Amount[0] = WeakBossSpawner.Settings.Witch.Amount[1];
			WeakBossSpawner.Settings.Witch.Amount[1] = temp;
		}
		
		delete LoadSettings;
	}
	
	IsInCooldown = 
	{
		Tank = false
		Witch = false
	}
}

::WeakBossSpawnerEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		if(!("MaxPlayers" in WeakBossSpawnerCache))
		{
			local DelayGet = function()
			{
				local maxplayers = Convars.GetFloat("sv_maxplayers");
				if (maxplayers == null)
					WeakBossSpawnerCache.MaxPlayers <- 18;
				else if(maxplayers > 0)
					WeakBossSpawnerCache.MaxPlayers <- maxplayers.tointeger();
			}
			
			TimerLib.AddTimer(2.0, DelayGet);
			
			WeakBossSpawnerCache.MaxPlayers <- 18;
		}
		
		WeakBossSpawner.LoadSettings();
		
		WeakBossSpawnerEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::WeakBossSpawnerEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnSpawn::Specials::WeakBossSpawner_Tank (Player, PlayerID)
{
	if(WeakBossSpawner.IsInCooldown.Tank)
		return;
	if(RandomInt(1, 1000) > WeakBossSpawner.Settings.Tank.Chance)
		return;
		
	local amount = RandomInt(WeakBossSpawner.Settings.Tank.Amount[0], WeakBossSpawner.Settings.Tank.Amount[1]);
	
	local players = HelperLib.GetPlayers().len();
	
	if ((amount + players) > WeakBossSpawnerCache.MaxPlayers)
	{
		amount = WeakBossSpawnerCache.MaxPlayers - players;
	}
	
	if(amount <= 0)
		return;
		
	EventLib.OnSpawn.Tank.WeakBossSpawner <- function(Tank, TankID)
	{
		if(WeakBossSpawner.Settings.Tank.Color)
			DoEntFire("!self", "Color", WeakBossSpawner.Settings.Tank.Color, 0.01, null, Tank);
		
		local newhealth = Tank.GetHealth()*WeakBossSpawner.Settings.Tank.Health/1000;
		
		Tank.SetHealth(newhealth);
		
		local position = Tank.GetOrigin();
		
		local CheckVisible = function()
		{
			if(!Tank.IsValid())
				return false;
			if(!IsPlayerABot(Tank) || Tank.IsDead() || Tank.IsDying())
				return false;
			if (NetProps.GetPropInt(Tank, "m_hasVisibleThreats"))
			{
				CommandABot({bot = Tank, cmd = BOT_CMD_RESET});
				return false;
			}
			
			local sur = Director.GetHighestFlowSurvivor();
			
			if (!sur)
				return false;
			
			CommandABot({bot = Tank, cmd = BOT_CMD_MOVE, pos = sur.GetOrigin()});
			
			return true;
		}
		
		local CheckValid = function()
		{
			if(!Tank.IsValid())
			{
				local tank = Entities.FindByClassnameNearest("player", position, 50.0);
				
				if(!tank)
					return false;
				if(tank.GetZombieType() != 8)
					return false;
				
				Tank = tank;
				
				if(WeakBossSpawner.Settings.Tank.Color)
					DoEntFire("!self", "Color", WeakBossSpawner.Settings.Tank.Color, 0.01, null, Tank);
				
				Tank.SetHealth(newhealth);
				
				return false;
			}
		}
		
		TimerLib.AddTimer(0.1, CheckValid);//For Switch to Infected Team on Death and versus mode maybe.
		TimerLib.AddTimer(0.3, CheckVisible);
		TimerLib.AddTimer(2.0, CheckVisible, null, TIMER_REPEAT);
	}
	
	for(local i = 0; i < amount; i++)
		HelperLib.SpawnZombie(8);
	
	delete EventLib.OnSpawn.Tank.WeakBossSpawner;
	
	WeakBossSpawner.IsInCooldown.Tank = true;
	DoEntFire("!self", "RunScriptCode", "DirectorScript.WeakBossSpawner.IsInCooldown.Tank = false", WeakBossSpawner.Settings.Tank.Cooldown, null, Entities.First());
}

function EventLib::OnSpawn::Specials::WeakBossSpawner_Witch (Player, PlayerID)
{
	if(WeakBossSpawner.IsInCooldown.Witch)
		return;
	if(RandomInt(1, 1000) > WeakBossSpawner.Settings.Witch.Chance)
		return;
	
	local amount = RandomInt(WeakBossSpawner.Settings.Witch.Amount[0], WeakBossSpawner.Settings.Witch.Amount[1]);
	
	if(amount <= 0)
		return;
		
	EventLib.OnSpawn.Witch.WeakBossSpawner <- function(Witch, WitchID)
	{
		Witch.SetHealth(Witch.GetHealth()*WeakBossSpawner.Settings.Witch.Health/1000);
		
		DoEntFire("!self", "RunScriptCode", "local sur = Director.GetRandomSurvivor();if(sur){DirectorScript.HelperLib.ForceWitchAttackSurvivor(self, sur)}", 0.3, null, Witch);
		DoEntFire("!self", "Kill", "", 90.0, null, Witch);
	}
	
	for(local i = 0; i < amount; i++)
		HelperLib.SpawnZombie(7);
	
	delete EventLib.OnSpawn.Witch.WeakBossSpawner;
	
	WeakBossSpawner.IsInCooldown.Witch = true;
	DoEntFire("!self", "RunScriptCode", "DirectorScript.WeakBossSpawner.IsInCooldown.Witch = false", WeakBossSpawner.Settings.Witch.Cooldown, null, Entities.First());
}