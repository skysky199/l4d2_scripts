
::__LIB_COLLECTIONS_VERSION__ <- 20261220

IncludeScript("EventLib/EventLib_OnBeginCustomFinaleStage");

local root = getroottable();

if ("ConstantLib" in root)
{
	local ent = Entities.FindByClassname(null, "cs_team_manager");
	getconsttable().MaxClients <- ent ? ent.GetEntityIndex()-1 : 18;
}

//Reset Timers
if ("TimerLib" in root)
{
	::TimerLib.World <- Entities.First();
	
	if(::TimerLib.World && ::TimerLib.World.ValidateScriptScope())
	{
		::TimerLib.World.GetScriptScope()._TimerLib_main <- ::TimerLib.ExecFunction.bindenv(::TimerLib);
	}
		
	local table = clone(::TimerLib.Timers);
	local CurTime = Time();
	
	foreach(index, timer in table)
	{
		if(timer.lasttime == CurTime)
			continue;
		
		if(timer.flags & 4)//TIMER_MAP_CHANGE
		{
			if(timer.self.IsValid())
				DoEntFire("!self", "RunScriptCode", timer.exec_code, timer.delay - CurTime + timer.lasttime, null, timer.self);
			else
			{
				timer.self = Entities.First();
				
				DoEntFire("!self", "RunScriptCode", timer.exec_code, timer.delay - CurTime + timer.lasttime, null, timer.self);
			}
		}
		else
		{
			delete ::TimerLib.Timers[index];
		}
	}
	
	if(::TimerLib.Timers.len() == 0)
		::TimerLib.Index = 0;
}

if("HelperLib" in root)
{
	::HelperLib._MaxClients <- getconsttable().MaxClients;
	
	::HelperLib._AnimationScope <- {Index = 0};
	
	::HelperLib._FakeVomitHitScope <- {infecteds = [], count = 0};
	
	local s = Entities.First().GetScriptScope();
	if(s != null && "HelperLib_FakeVomitHit" in s)
	{
		delete s.HelperLib_FakeVomitHit;
	}
	
	::HelperLib._ent_point_clientcommand <- null;
}

if("PrintLib" in root)
{
	::PrintLib._MaxClients <- getconsttable().MaxClients;
}

if("CacheLib" in root)
{
	if("IsFirstRound" in ::CacheLib)
	{
		__CollectEventCallbacks(::CacheLib.IsFirstRoundEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
	}
	
	if("Inventory" in ::CacheLib)
	{
		__CollectEventCallbacks(::CacheLib.InventoryEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
	}
	
	if("Players" in ::CacheLib)
	{
		__CollectEventCallbacks(::CacheLib.PlayersEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
	}
	
	if("Beams" in ::CacheLib)
	{
		::CacheLib._BeamCount <- 0;
		
		for(local i = ::CacheLib.Beams.len()-1; i >= 0; i--)
		{
			if(!::CacheLib.Beams[i].IsValid())
				::CacheLib.Beams.remove(i);
		}
		
		if(::CacheLib.Beams.len() == 0)
			::CacheLib._BeamIndex <- 0;
	}
	
	if("_HUDTable" in ::CacheLib)
	{
		//Left 4 Lib
		if("Left4Hud" in root)
		{
			foreach(n, v in ::CacheLib._HUDTable.Fields)
				::Left4Hud.Hud.Fields[n] <- v;
				
			::CacheLib._HUDTable = ::Left4Hud.Hud;
			HUDSetLayout(::Left4Hud.Hud);
		}
		//VSLib
		else if("VSLib" in root && "HUD" in ::VSLib)
		{
			foreach(n, v in ::CacheLib._HUDTable.Fields)
				::VSLib.HUD._hud.Fields[n] <- v;
			
			::CacheLib._HUDTable = ::VSLib.HUD._hud;
		}
		else
		{
			HUDSetLayout(::CacheLib._HUDTable);
		}
		
		//for mutations
		if("SetupModeHUD" in g_ModeScript)
		{
			::CacheLib._MergeModeHUD();
			
			local funcs = [];
			funcs.append(g_ModeScript.SetupModeHUD);
			funcs.append(function()
			{
				::CacheLib._MergeModeHUD();
			});
			
			g_ModeScript.SetupModeHUD = function()
			{
				foreach(i, f in funcs)
					f();
			}
		}
	}
}

if("SoundLib" in root)
{
	__CollectEventCallbacks(::SoundLib.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
}

if("EventLib" in root)
{
	foreach(name, tbl in ::EventLib)
	{
		if(typeof(tbl) == "table")
		{
			if("GameEvents" in tbl)
			{
				__CollectEventCallbacks(tbl.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
			}
		}
	}
	
	if ("OnChangeFinaleStage" in ::EventLib)
	{
		if("OnChangeFinaleStage" in DirectorScript.GetDirectorOptions())
		{
			if(DirectorScript.GetDirectorOptions().OnChangeFinaleStage != EventLib.OnChangeFinaleStage.RootFunc)
			{
				local funcs = [];
				
				if ("OnChangeFinaleStage" in DirectorScript.MapScript.ChallengeScript.DirectorOptions && typeof(DirectorScript.MapScript.ChallengeScript.DirectorOptions.OnChangeFinaleStage) == "function")
					funcs.append(DirectorScript.MapScript.ChallengeScript.DirectorOptions.OnChangeFinaleStage);
				else if ("OnChangeFinaleStage" in DirectorScript.MapScript.LocalScript.DirectorOptions && typeof(DirectorScript.MapScript.LocalScript.DirectorOptions.OnChangeFinaleStage) == "function")
					funcs.append(DirectorScript.MapScript.LocalScript.DirectorOptions.OnChangeFinaleStage);
				else if ("OnChangeFinaleStage" in DirectorScript.MapScript.DirectorOptions && typeof(DirectorScript.MapScript.DirectorOptions.OnChangeFinaleStage) == "function")
					funcs.append(DirectorScript.MapScript.DirectorOptions.OnChangeFinaleStage);
				else if ("OnChangeFinaleStage" in DirectorScript.DirectorOptions && typeof(DirectorScript.DirectorOptions.OnChangeFinaleStage) == "function")
					funcs.append(DirectorScript.DirectorOptions.OnChangeFinaleStage);
				
				funcs.append(EventLib.OnChangeFinaleStage.RootFunc);
				
				DirectorScript.GetDirectorOptions().OnChangeFinaleStage <- function(num, type)
				{
					foreach(idx, func in funcs)
						func(num, type);
				}
			}
		}
		else
		{
			local funcs = [];
			
			if ("OnChangeFinaleStage" in DirectorScript.MapScript.ChallengeScript.DirectorOptions && typeof(DirectorScript.MapScript.ChallengeScript.DirectorOptions.OnChangeFinaleStage) == "function")
				funcs.append(DirectorScript.MapScript.ChallengeScript.DirectorOptions.OnChangeFinaleStage);
			else if ("OnChangeFinaleStage" in DirectorScript.MapScript.LocalScript.DirectorOptions && typeof(DirectorScript.MapScript.LocalScript.DirectorOptions.OnChangeFinaleStage) == "function")
				funcs.append(DirectorScript.MapScript.LocalScript.DirectorOptions.OnChangeFinaleStage);
			else if ("OnChangeFinaleStage" in DirectorScript.MapScript.DirectorOptions && typeof(DirectorScript.MapScript.DirectorOptions.OnChangeFinaleStage) == "function")
				funcs.append(DirectorScript.MapScript.DirectorOptions.OnChangeFinaleStage);
			else if ("OnChangeFinaleStage" in DirectorScript.DirectorOptions && typeof(DirectorScript.DirectorOptions.OnChangeFinaleStage) == "function")
				funcs.append(DirectorScript.DirectorOptions.OnChangeFinaleStage);
			
			funcs.append(EventLib.OnChangeFinaleStage.RootFunc);
			
			DirectorScript.GetDirectorOptions().OnChangeFinaleStage <- function(num, type)
			{
				foreach(idx, func in funcs)
					func(num, type);
			}
		}
	}
	
	if ("OnEntitySpawned" in ::EventLib)
	{
		if(::EventLib.OnEntitySpawned._IsLoaded == false)
			::EventLib.OnEntitySpawned._Initialize();
	}
	
	if ("OnThink" in ::EventLib)
	{
		if(::EventLib.OnThink._IsLoaded == false)
			::EventLib.OnThink._Initialize();
	}
}

//▲ = More likely to cause the game to lag
//◆ = Scripted Mode required.
//General Events
//IncludeScript("EventLib/OnSpawn");
//IncludeScript("EventLib/OnTakeDamage");				//(▲◆)
//IncludeScript("EventLib/OnTakeDamage2");				//Including: OnTakeDamage (▲◆)
//IncludeScript("EventLib/OnTakeDamage_Post_Player");
//IncludeScript("EventLib/OnTakeDamage_Post_Infected");	//(▲)
//IncludeScript("EventLib/OnDeath");
//IncludeScript("EventLib/OnDeath_Pre_Player");			// Including: OnTakeDamage_Post_Player (▲)
//IncludeScript("EventLib/OnDeath_Pre_Infected");		// Including: OnTakeDamage_Post_Infected (▲)
//IncludeScript("EventLib/OnAbilityUse");
//IncludeScript("EventLib/OnShoved");
//IncludeScript("EventLib/OnGiveDamage");				//(▲◆)
//IncludeScript("EventLib/OnGiveDamage2");				//Including: OnGiveDamage (▲◆)
//IncludeScript("EventLib/OnGiveDamage_Post");			//(▲)
//IncludeScript("EventLib/OnChatTriggers");
//IncludeScript("EventLib/OnJoined");
//IncludeScript("EventLib/OnConnected");
//IncludeScript("EventLib/OnDisconnected");
//IncludeScript("EventLib/OnConsoleCommand");			//(◆)
//IncludeScript("EventLib/OnBash");						//(◆)
//IncludeScript("EventLib/OnBotQuery");					//(◆)
//IncludeScript("EventLib/CanPickupObject");			//(◆)
//IncludeScript("EventLib/InterceptChat");				//(◆)
//IncludeScript("EventLib/OnChangeFinaleStage");

//Skill Events (Some of them ▲)
//IncludeScript("EventLib/OnSkeet");			// Including: OnSpawn, OnTakeDamage_Post_Player, OnDeath, OnAbilityUse
//IncludeScript("EventLib/OnDeadstop");			// Including: OnAbilityUse, OnShoved
//IncludeScript("EventLib/OnPounce");			// Including: OnSpawn, OnAbilityUse
//IncludeScript("EventLib/OnLevel");			// Including: OnSpawn, OnAbilityUse, OnTakeDamage_Post_Player, OnDeath
//IncludeScript("EventLib/OnTongueRelease");	// Including: OnSpawn, OnDeath_Pre_Player
//IncludeScript("EventLib/OnHelp");				// Including: OnSpawn, OnPounce, OnTongueRelease, OnTakeDamage_Post_Player, OnDeath, OnDeath_Pre_Player
//IncludeScript("EventLib/OnDeathCharge");		// Including: OnSpawn, OnAbilityUse, OnDeath_Pre_Player
//IncludeScript("EventLib/OnTriggerCarAlarm");	// Including: OnTakeDamage (◆)
//IncludeScript("EventLib/OnStop");				// Including: OnSpawn, OnAbilityUse, OnShoved, OnTakeDamage_Post_Player
//IncludeScript("EventLib/OnRockKilled");		// Including: OnTakeDamage (◆)
//IncludeScript("EventLib/OnWitchDeathEx");		// Including: OnSpawn, OnTakeDamage_Post_Infected, OnDeath (▲)

//Scan-Based Events (▲)
//IncludeScript("EventLib/OnThink");
//IncludeScript("EventLib/OnPlayerRunCmd");				// Including: OnThink 
//IncludeScript("EventLib/OnTankRock");					// Including: OnAbilityUse (▲)
//IncludeScript("EventLib/OnScenePlayed");				// Including: OnThink
//IncludeScript("EventLib/OnFinaleStart");
//IncludeScript("EventLib/OnBeginCustomFinaleStage");	// Including: OnFinaleStart
//IncludeScript("EventLib/OnWeaponSwitch");				// Including: OnThink
//IncludeScript("EventLib/OnEntitySpawned");			// Including: OnThink (▲)
//IncludeScript("EventLib/OnInfectedSpawned");			// Including: OnThink, OnEntitySpawned (▲)
//IncludeScript("EventLib/OnReloadFinished");			
//IncludeScript("EventLib/OnFlashlight");				// Including: OnThink
//IncludeScript("EventLib/OnPlayerButton");				// Including: OnThink (▲)
//IncludeScript("EventLib/OnGrenadeThrown");

//Response-Based Events (▲)
//IncludeScript("EventLib/OnResponse");
//IncludeScript("EventLib/OnLook");				// Including: OnResponse

//Debug, should remain comment out
//IncludeScript("EventLib/Debug/General");
//IncludeScript("EventLib/Debug/Skill");
//IncludeScript("EventLib/Debug/Scanner");
//IncludeScript("EventLib/Debug/Response");