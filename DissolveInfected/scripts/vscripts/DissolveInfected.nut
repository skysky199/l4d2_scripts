/*
	Dissolve Infected by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D & L4D2] Dissolve Infected
*	Author	:	SilverShot
*	Descrp	:	Dissolves the witch, common or special infected when killed.
*	Link	:	https://forums.alliedmods.net/showthread.php?t=306789
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=Silvers
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnDeath");

::DissolveInfected <-
{
	Settings = 
	{
		DissolveChance = 100
		DissolveInfected = 511
		DissolveTime = 0.2
		DissolveTimeMin = 0.0
		DissolveTimeMax = 0.0
		DissolveFader = 0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("DissolveInfected/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"DissolveChance = 100"
				"DissolveInfected = 511"
				"DissolveTime = 0.2"
				"DissolveTimeMin = 0.0"
				"DissolveTimeMax = 0.0"
				"DissolveFader = 0"
			]
			
			HelperLib.SaveTable("DissolveInfected/Settings", {}, Array);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in DissolveInfected.Settings)
				{
					DissolveInfected.Settings[setting] = val;
				}
			}
		}
		
		DissolveInfected.Settings.DissolveChance = DissolveInfected.Settings.DissolveChance.tointeger();
		DissolveInfected.Settings.DissolveInfected = DissolveInfected.Settings.DissolveInfected.tointeger();
		DissolveInfected.Settings.DissolveTime = DissolveInfected.Settings.DissolveTime.tofloat();
		DissolveInfected.Settings.DissolveTimeMin = DissolveInfected.Settings.DissolveTimeMin.tofloat();
		DissolveInfected.Settings.DissolveTimeMax = DissolveInfected.Settings.DissolveTimeMax.tofloat();
		DissolveInfected.Settings.DissolveFader = DissolveInfected.Settings.DissolveFader.tointeger();
		
		if(DissolveInfected.Settings.DissolveTimeMax < DissolveInfected.Settings.DissolveTimeMin)
		{
			local temp = DissolveInfected.Settings.DissolveTimeMax;
			DissolveInfected.Settings.DissolveTimeMax = DissolveInfected.Settings.DissolveTimeMin;
			DissolveInfected.Settings.DissolveTimeMin = temp;
		}
		
		if(DissolveInfected.Settings.DissolveChance <= 0)
		{
			DissolveInfected.HasChance = function()
			{
				return false;
			}
		}
		else if (DissolveInfected.Settings.DissolveChance >= 100)
		{
			DissolveInfected.HasChance = function()
			{
				return true;
			}
		}
		
		if (!(DissolveInfected.Settings.DissolveInfected & 1))
			delete EventLib.OnDeath.Common.DissolveInfected;
		if (!(DissolveInfected.Settings.DissolveInfected & 2))
			delete EventLib.OnDeath.Witch.DissolveInfected;
		if (!(DissolveInfected.Settings.DissolveInfected & 4))
			delete EventLib.OnDeath.Smoker.DissolveInfected;
		if (!(DissolveInfected.Settings.DissolveInfected & 8))
			delete EventLib.OnDeath.Boomer.DissolveInfected;
		if (!(DissolveInfected.Settings.DissolveInfected & 16))
			delete EventLib.OnDeath.Hunter.DissolveInfected;
		if (!(DissolveInfected.Settings.DissolveInfected & 32))
			delete EventLib.OnDeath.Spitter.DissolveInfected;
		if (!(DissolveInfected.Settings.DissolveInfected & 64))
			delete EventLib.OnDeath.Jockey.DissolveInfected;
		if (!(DissolveInfected.Settings.DissolveInfected & 128))
			delete EventLib.OnDeath.Charger.DissolveInfected;
		if (!(DissolveInfected.Settings.DissolveInfected & 256))
			delete EventLib.OnDeath.Tank.DissolveInfected;
		
		if (DissolveInfected.Settings.DissolveFader == 1)
		{
			delete DissolveInfected.CreateFader;
			
			DissolveInfected.DissolveTarget = function(Index, Target, Original, IsPlayer)
			{
				local dissolver = SpawnEntityFromTable("env_entity_dissolver", {dissolvetype = 2, magnitude = 1});
				if(!dissolver)
					return;
				
				local time = DissolveInfected.Settings.DissolveTime;
				if(DissolveInfected.Settings.DissolveTimeMin && DissolveInfected.Settings.DissolveTimeMax)
					time = RandomFloat(DissolveInfected.Settings.DissolveTimeMin, DissolveInfected.Settings.DissolveTimeMax);
				
				if(!IsPlayer)
				{
					//Prevent common infected from crashing the server when taking damage from the dissolver.
					//Maybe no need for VScript ver., but just in case.
					NetProps.SetPropInt(Original, "m_takedamage", 0);
					
					DoEntFire("!self", "Kill", "", 2.5, null, Original);
				}
				
				//No need, since all textures are patched.
				//NetProps.SetPropFloat(dissolver, "m_flFadeOutStart", 0.0);//Fixes broken particles
				
				DissolveInfected.Dissolvers[Index] = dissolver;
				
				DoEntFire("!self", "Dissolve", "!activator", 0.0, Target, dissolver);
				DoEntFire("!self", "Kill", "", 0.1, null, dissolver);
				DoEntFire("!self", "Kill", "", time, null, Target);
				
				local ent = SpawnEntityFromTable("func_ragdoll_fader", {})
				if(ent)
				{
					ent.SetOrigin(Original.GetOrigin());
					NetProps.SetPropVector(ent, "m_Collision.m_vecMaxs", Vector(50.0, 50.0, 50.0));
					NetProps.SetPropVector(ent, "m_Collision.m_vecMins", Vector(-50.0, -50.0, -50.0));
					NetProps.SetPropInt(ent, "m_Collision.m_nSolidType", 2);
					
					DoEntFire("!self", "Kill", "", 0.1, null, ent);
				}
			}
		}
		else
		{
			DissolveInfected.Settings.DissolveFader = 0;
		}
		
		delete LoadSettings;
	}
	
	PrecacheTextures = function(player = null)
	{
		local textures = 
		[
			"sprites/blueglow1.vmt",
			"effects/combinemuzzle1_nocull.vmt",
			"effects/combinemuzzle2.vmt",
			"effects/combinemuzzle2_nocull.vmt",
			"effects/fire_embers3.vmt",
			"effects/spark.vmt",
			"effects/tesla_glow_noz.vmt"
		];
		
		if(player)
		{
			foreach(i, tex in textures)
			{
				player.PrecacheModel(tex);
			}
		}
		else
		{
			local players = HelperLib.GetHumans();
			
			foreach(i, tex in textures)
			{
				foreach(player in players)
					player.PrecacheModel(tex);
			}
		}
	}
	
	Dissolvers = array(25, null) //MAX_DISSOLVE = 25
	
	CreateFader = function()
	{
		if(Entities.FindByName(null, "RagdollFader"))
			return;
		
		local ent = SpawnEntityFromTable("func_ragdoll_fader", {targetname = "RagdollFader"})
		
		if(ent)
		{
			NetProps.SetPropVector(ent, "m_Collision.m_vecMaxs", Vector(999999.0, 999999.0, 999999.0));
			NetProps.SetPropVector(ent, "m_Collision.m_vecMins", Vector(-999999.0, -999999.0, -999999.0));
			NetProps.SetPropInt(ent, "m_Collision.m_nSolidType", 2);
		}
	}
	
	HasChance = function()
	{
		return (RandomInt(1, 100) <= DissolveInfected.Settings.DissolveChance);
	}
	
	AttachFakeRagdoll = function(target)
	{
		local entity = SpawnEntityFromTable("prop_dynamic_ornament", {model = target.GetModelName()});
		if(entity)
		{
			DoEntFire("!self", "SetAttached", "!activator", 0.0, target, entity);
			
			return entity;
		}
		return null;
	}
	
	GetDissolveIndex = function()
	{
		foreach(i, ent in DissolveInfected.Dissolvers)
		{
			if(!ent)
				return i;
			else if (!ent.IsValid())
				return i;
		}
		return -1;
	}
	
	DissolveTarget = function(Index, Target, Original, IsPlayer)
	{
		local dissolver = SpawnEntityFromTable("env_entity_dissolver", {dissolvetype = 2, magnitude = 1});
		if(!dissolver)
			return;
		
		local time = DissolveInfected.Settings.DissolveTime;
		if(DissolveInfected.Settings.DissolveTimeMin && DissolveInfected.Settings.DissolveTimeMax)
			time = RandomFloat(DissolveInfected.Settings.DissolveTimeMin, DissolveInfected.Settings.DissolveTimeMax);
		
		if(!IsPlayer)
		{
			//Prevent common infected from crashing the server when taking damage from the dissolver.
			//Maybe no need for VScript ver., but just in case.
			NetProps.SetPropInt(Original, "m_takedamage", 0);
			
			DoEntFire("!self", "Kill", "", 2.5, null, Original);
		}
		
		//No need, since all textures are patched.
		//NetProps.SetPropFloat(dissolver, "m_flFadeOutStart", 0.0);//Fixes broken particles
		
		DissolveInfected.Dissolvers[Index] = dissolver;
		
		DoEntFire("!self", "Dissolve", "!activator", 0.0, Target, dissolver);
		DoEntFire("!self", "Kill", "", 0.1, null, dissolver);
		DoEntFire("!self", "Kill", "", time, null, Target);
	}
}

::DissolveInfectedEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		DissolveInfected.LoadSettings();
		
		if(IsModelPrecached("sprites/blueglow1.vmt"))
			PrecacheModel("sprites/blueglow1.vmt");
		if(IsModelPrecached("effects/spark.vmt"))
			PrecacheModel("effects/spark.vmt");
			
		if(DissolveInfected.Settings.DissolveFader == 0)
			DoEntFire("!self", "RunScriptCode", "DirectorScript.DissolveInfected.CreateFader()", 2.0, null, Entities.First());
		
		DoEntFire("!self", "RunScriptCode", "DirectorScript.DissolveInfected.PrecacheTextures()", 0.5, null, Entities.First());
		
		DissolveInfectedEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_player_spawn = function (params)
	{
		if(!("LoadSettings" in DissolveInfected) && DissolveInfected.Settings.DissolveFader == 0)
			DoEntFire("!self", "RunScriptCode", "DirectorScript.DissolveInfected.CreateFader()", 2.0, null, Entities.First());
		
		DissolveInfectedEvents.OnGameEvent_player_spawn = function (params){};
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(params.isbot || params.disconnect)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(Player)
			DoEntFire("!self", "RunScriptCode", "DirectorScript.DissolveInfected.PrecacheTextures(self)", 0.01, null, Player);
	}
	
	OnGameEvent_round_end = function (params)
	{
		local ent = Entities.FindByName(null, "RagdollFader");
		if(ent)
			ent.Kill();
	}
	OnGameEvent_map_transition = function (params)
	{
		DissolveInfectedEvents.OnGameEvent_round_end({});
	}
	OnGameEvent_mission_lost = function (params)
	{
		DissolveInfectedEvents.OnGameEvent_round_end({});
	}
	OnGameEvent_finale_vehicle_leaving = function (params)
	{
		DissolveInfectedEvents.OnGameEvent_round_end({});
	}
}

__CollectEventCallbacks(::DissolveInfectedEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);


function EventLib::OnDeath::Smoker::DissolveInfected (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(DissolveInfected.HasChance())
	{
		local Index = DissolveInfected.GetDissolveIndex();
		
		if(Index == -1)
			return;
		
		local fake = DissolveInfected.AttachFakeRagdoll(Victim);
		
		if(!fake)
			return;
		
		HelperLib.SetRenderMode(fake, RENDER_NONE);
		
		DissolveInfected.DissolveTarget(Index, fake, Victim, true);
	}
}

EventLib.OnDeath.Boomer.DissolveInfected <- EventLib.OnDeath.Smoker.DissolveInfected;
EventLib.OnDeath.Hunter.DissolveInfected <- EventLib.OnDeath.Smoker.DissolveInfected;
EventLib.OnDeath.Spitter.DissolveInfected <- EventLib.OnDeath.Smoker.DissolveInfected;
EventLib.OnDeath.Jockey.DissolveInfected <- EventLib.OnDeath.Smoker.DissolveInfected;
EventLib.OnDeath.Charger.DissolveInfected <- EventLib.OnDeath.Smoker.DissolveInfected;
EventLib.OnDeath.Tank.DissolveInfected <- EventLib.OnDeath.Smoker.DissolveInfected;

function EventLib::OnDeath::Witch::DissolveInfected (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(DissolveInfected.HasChance())
	{
		local Index = DissolveInfected.GetDissolveIndex();
		
		if(Index == -1)
			return;
		
		local fake = DissolveInfected.AttachFakeRagdoll(Victim);
		
		if(!fake)
			return;
		
		HelperLib.SetRenderFX(Victim, RENDERFX_FADE_FAST);
		HelperLib.SetRenderMode(fake, RENDER_NONE);
		
		Victim.TakeDamage(1.0, DMG_BLAST, null);//Trick taht makes the infected become ragdolls quickly.
		
		DissolveInfected.DissolveTarget(Index, fake, Victim, false);
	}
}

EventLib.OnDeath.Common.DissolveInfected <- EventLib.OnDeath.Witch.DissolveInfected;

