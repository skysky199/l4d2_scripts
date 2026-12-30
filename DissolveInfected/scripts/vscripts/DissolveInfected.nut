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
			delete ::EventLib.OnDeath.Common.DissolveInfected;
		if (!(DissolveInfected.Settings.DissolveInfected & 2))
			delete ::EventLib.OnDeath.Witch.DissolveInfected;
		if (!(DissolveInfected.Settings.DissolveInfected & 4))
			delete ::EventLib.OnDeath.Smoker.DissolveInfected;
		if (!(DissolveInfected.Settings.DissolveInfected & 8))
			delete ::EventLib.OnDeath.Boomer.DissolveInfected;
		if (!(DissolveInfected.Settings.DissolveInfected & 16))
			delete ::EventLib.OnDeath.Hunter.DissolveInfected;
		if (!(DissolveInfected.Settings.DissolveInfected & 32))
			delete ::EventLib.OnDeath.Spitter.DissolveInfected;
		if (!(DissolveInfected.Settings.DissolveInfected & 64))
			delete ::EventLib.OnDeath.Jockey.DissolveInfected;
		if (!(DissolveInfected.Settings.DissolveInfected & 128))
			delete ::EventLib.OnDeath.Charger.DissolveInfected;
		if (!(DissolveInfected.Settings.DissolveInfected & 256))
			delete ::EventLib.OnDeath.Tank.DissolveInfected;
		
		if (DissolveInfected.Settings.DissolveFader == 1)
		{
			delete DissolveInfected.CreateFader;
		}
		else
		{
			DissolveInfected.Settings.DissolveFader = 0;
		}
		
		delete LoadSettings;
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
		return (RandomInt(1, 100) <= this.Settings.DissolveChance);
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
		foreach(i, ent in this.Dissolvers)
		{
			if(!ent)
				return i;
			else if (!ent.IsValid())
				return i;
		}
		return -1;
	}
	
	DissolveTarget = function(Index, TargetRagdoll, Original, IsPlayer)
	{
		local dissolver = SpawnEntityFromTable("env_entity_dissolver", {});
		if(!dissolver)
			return;
		
		local time;
		if(this.Settings.DissolveTimeMin && this.Settings.DissolveTimeMax)
			time = RandomFloat(this.Settings.DissolveTimeMin, this.Settings.DissolveTimeMax);
		else
			time = this.Settings.DissolveTime;
		
		if(time < 0.0)
			time = 0.0;
		
		if(!IsPlayer)
		{
			//Prevent common infected from crashing the server when taking damage from the dissolver.
			//Maybe no need for VScript ver., but just in case.
			NetProps.SetPropInt(Original, "m_takedamage", 0);
			
			DoEntFire("!self", "Kill", "", 2.5, null, Original);
		}
		
		this.Dissolvers[Index] = dissolver.weakref();
		
		DoEntFire("!self", "Dissolve", "!activator", 0.0, TargetRagdoll, dissolver);
		DoEntFire("!self", "Kill", "", 0.1, null, dissolver);
		DoEntFire("!self", "Kill", "", time, null, TargetRagdoll);
		
		if(this.Settings.DissolveFader == 1)
		{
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
}

::DissolveInfectedEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		DissolveInfected.LoadSettings();
		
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
		foreach(i, texture in textures)
		{
			if(!IsModelPrecached(texture))
				PrecacheModel(texture);
		}
		
		if(DissolveInfected.Settings.DissolveFader == 0)
			DoEntFire("!self", "RunScriptCode", "::DissolveInfected.CreateFader()", 2.0, null, Entities.First());
		
		DissolveInfectedEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
}

__CollectEventCallbacks(::DissolveInfectedEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnDeath.Smoker.DissolveInfected <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(this.HasChance())
	{
		local Index = this.GetDissolveIndex();
		if(Index == -1)
			return;
		
		local fake = this.AttachFakeRagdoll(Victim);
		if(!fake)
			return;
		
		::HelperLib.SetRenderMode(fake, RENDER_NONE);
		
		this.DissolveTarget(Index, fake, Victim, true);
	}
}.bindenv(::DissolveInfected)

::EventLib.OnDeath.Boomer.DissolveInfected <- ::EventLib.OnDeath.Smoker.DissolveInfected;
::EventLib.OnDeath.Hunter.DissolveInfected <- ::EventLib.OnDeath.Smoker.DissolveInfected;
::EventLib.OnDeath.Spitter.DissolveInfected <- ::EventLib.OnDeath.Smoker.DissolveInfected;
::EventLib.OnDeath.Jockey.DissolveInfected <- ::EventLib.OnDeath.Smoker.DissolveInfected;
::EventLib.OnDeath.Charger.DissolveInfected <- ::EventLib.OnDeath.Smoker.DissolveInfected;
::EventLib.OnDeath.Tank.DissolveInfected <- ::EventLib.OnDeath.Smoker.DissolveInfected;

::EventLib.OnDeath.Witch.DissolveInfected <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(this.HasChance())
	{
		local Index = this.GetDissolveIndex();
		if(Index == -1)
			return;
		
		local fake = this.AttachFakeRagdoll(Victim);
		if(!fake)
			return;
		
		::HelperLib.SetRenderFX(Victim, RENDERFX_FADE_FAST);
		::HelperLib.SetRenderMode(fake, RENDER_NONE);
		
		Victim.TakeDamage(1.0, DMG_BLAST, null);//Trick taht makes the infected become ragdolls quickly.
		
		this.DissolveTarget(Index, fake, Victim, false);
	}
}.bindenv(::DissolveInfected)

::EventLib.OnDeath.Common.DissolveInfected <- ::EventLib.OnDeath.Witch.DissolveInfected;