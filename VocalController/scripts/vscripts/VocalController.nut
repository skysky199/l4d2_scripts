/*
	Vocalization Controller by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnScenePlayed");
IncludeScript("EventLib/OnResponse");

::VocalController <-
{
	Settings = 
	{
		MuteAll = false
		WhitelistMode = false
		Disable = []
		AutoMuteTimes = 15
		AutoMuteSeconds = 10.0
		AutoUnmuteSeconds = 0.0
		PrintConcept = false
	}
	
	SceneDisabled = {/*PlayerDeath = true*/}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("VocalController/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"MuteAll = false"
				"WhitelistMode = false"
				"Disable = "
				"["
				"	//\"PlayerDeath\""
				"]"
				"AutoMuteTimes = 15"
				"AutoMuteSeconds = 10.0"
				"AutoUnmuteSeconds = 0.0"
				"PrintConcept = false"
			]
			HelperLib.SaveTable("VocalController/Settings", {}, Array);
			
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in VocalController.Settings)
				{
					VocalController.Settings[setting] = val;
				}
			}
		}
		
		VocalController.Settings.AutoMuteTimes = VocalController.Settings.AutoMuteTimes.tointeger();
		VocalController.Settings.AutoMuteSeconds = VocalController.Settings.AutoMuteSeconds.tofloat();
		VocalController.Settings.AutoUnmuteSeconds = VocalController.Settings.AutoUnmuteSeconds.tofloat();
		
		foreach(idx, concept in VocalController.Settings.Disable)
		{
			VocalController.SceneDisabled[concept] <- true;
		}
		
		delete LoadSettings;
	}
	
	Admins = {}
	
	function LoadAdmins()
	{
		local table = HelperLib.LoadTable("VocalController/Admins");
		
		if (table == null)
		{
			table = {};
			if(IsDedicatedServer())
			{
				StringToFile("VocalController/Admins.tbl", "{\n//[\"STEAM_x:x:xxxxxxx\"] = \"z\",\n}\n");
			}
			else
			{
				local SearchHost = function()
				{
					foreach(player in HelperLib.GetHumans())
					{
						if(player == GetListenServerHost() || Director.IsSinglePlayerGame())
						{
							StringToFile("VocalController/Admins.tbl", "{\n[\"" + player.GetNetworkIDString() + "\"] = \"z\", //" + player.GetPlayerName() + "\n}\n");
							VocalController.LoadAdmins();
							return false;
						}
					}
					
					return true;
				}
				TimerLib.AddTimer(1.0, SearchHost);
				
				return;
			}
		}
		
		foreach(id, flag in table)
		{
			table[id] = flag.tolower();
		}
		
		VocalController.Admins = table;
		
		delete LoadAdmins;
	}
	
	HasAdminFlags = function(player, flags = "z")
	{
		if(flags == "")
			return true;
		
		local steamid = player.GetNetworkIDString();
		flags = flags.tostring();
		if(steamid in VocalController.Admins)
		{
			for(local i = 0; i < flags.len(); i++)
			{
				if(VocalController.Admins[steamid].find(flags[i].tochar().tolower()) != null)
					return true;
			}
		}
		
		return false;
	}
	
	Mute = {}
	Record = {}
}

::VocalControllerEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		VocalController.LoadSettings();
		VocalController.LoadAdmins();
		
		VocalControllerEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
}

__CollectEventCallbacks(::VocalControllerEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnScenePlayed::Scanner::VocalController (Player, PlayerID, Scene, SceneIndex)
{
	if(Scene.ValidateScriptScope())
	{
		if ("VC_Concept" in Scene.GetScriptScope())
		{
			DoEntFire("!self", "CancelCurrentScene", "", 0, null, Player);
			return;
		}
	}
	
	if(!IsPlayerABot(Player))
	{
		if(VocalController.HasAdminFlags(Player, "za"))
			return;
	}
	
	if(PlayerID in VocalController.Mute || VocalController.Settings.MuteAll)
	{
		DoEntFire("!self", "CancelCurrentScene", "", 0, null, Player);
		return;
	}
	
	if(PlayerID in VocalController.Record)
		VocalController.Record[PlayerID]++;
	else
		VocalController.Record[PlayerID] <- 0;
		
	if(VocalController.Record[PlayerID] > VocalController.Settings.AutoMuteTimes)
	{
		VocalController.Mute[PlayerID] <- true;
		DoEntFire("!self", "CancelCurrentScene", "", 0, null, Player);
		
		if(VocalController.Settings.AutoUnmuteSeconds >= 0.1)
		{
			local Unmute = function ()
			{
				if(PlayerID in VocalController.Mute)
					delete VocalController.Mute[PlayerID];
				return false;
			}
			TimerLib.AddTimer(VocalController.Settings.AutoUnmuteSeconds, Unmute);
		}
		
		return;
	}
	
	local DecOne = function ()
	{
		VocalController.Record[PlayerID]--;
		return false;
	}
	
	TimerLib.AddTimer(VocalController.Settings.AutoMuteSeconds, DecOne);
}

function EventLib::OnResponse::Entity::VocalController (Player, PlayerID, Concept, params)
{
	if (VocalController.Settings.PrintConcept)
	{
		if(Player)
			printl("Who: " + GetCharacterDisplayName(Player) + " Concept: " + Concept);
		else
			printl("Who: " + "null" + " Concept: " + Concept);
	}
	
	if(Concept == "SceneCancelled" || Concept == "TLK_IDLE")
		return;
	
	if(!IsPlayerABot(Player))
	{
		if(VocalController.HasAdminFlags(Player, "zb"))
			return;
	}
	
	if(VocalController.Settings.WhitelistMode)
	{
		if (!(Concept in VocalController.SceneDisabled))
		{
			local SetConcept = function()
			{
				local ent = null;
				while (ent = Entities.FindByClassname(ent, "instanced_scripted_scene"))
				{
					local owner = NetProps.GetPropEntity(ent, "m_hOwner");
					if(owner)
					{
						if(owner == Player)
						{
							if(ent.ValidateScriptScope())
							{
								if ("VC_Concept" in ent.GetScriptScope())
									continue;
								ent.GetScriptScope().VC_Concept <- Concept;
							}
							DoEntFire("!self", "Cancel", "", 0, null, ent);
						}
					}
				}
			}
			HelperLib.RequestFrame(SetConcept);
		}
	}
	else
	{
		if (Concept in VocalController.SceneDisabled)
		{
			local SetConcept = function()
			{
				local ent = null;
				while (ent = Entities.FindByClassname(ent, "instanced_scripted_scene"))
				{
					local owner = NetProps.GetPropEntity(ent, "m_hOwner");
					if(owner)
					{
						if(owner == Player)
						{
							if(ent.ValidateScriptScope())
							{
								if ("VC_Concept" in ent.GetScriptScope())
									continue;
								ent.GetScriptScope().VC_Concept <- Concept;
							}
							DoEntFire("!self", "Cancel", "", 0, null, ent);
						}
					}
				}
			}
			HelperLib.RequestFrame(SetConcept);
		}
	}
}