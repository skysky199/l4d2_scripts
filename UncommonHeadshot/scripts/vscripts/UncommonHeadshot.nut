/*
	Uncommon Infected Headshot Instant Kill by skysky199 (STEAM_1:0:56199937)
*/

/*
m_Gender = 
-1: Unknow         0: Tank/Unknow            1: L4D2 male CI/male SI     2: L4D2 female CI/female SI/Witch
 3: Bill           4: Zoey                   5: Francis                  6: Louis
 7: Nick           8: Rochelle               9: Coach                   10: Ellis     
11: Ceda          12: Mudman                13: Roadcrew                14: Fallen Survivor       
15: Riot          16: Clown                 17: Jimmy                   19: Witch bride
20:	L4D1 police   21: L4D1 male CI          22: L4D1 female CI
*/

IncludeScript("HelperLib/HelperLib");

local UseOnTakeDamage;
try
{
	SessionOptions;
	::ScriptedModeHooksLoader;
	UseOnTakeDamage = true;
}
catch(a)
{
	UseOnTakeDamage = false;
}

if(UseOnTakeDamage)
{
	IncludeScript("EventLib/OnTakeDamage");
	
	::UncommonHeadshot <-
	{
		Settings = 
		{
			Riot = true
			FallenSurvivor = true
			Jimmy = true
		}
		
		function LoadSettings()
		{
			local Table = HelperLib.LoadTable("UncommonHeadshot/Settings");
			
			if (Table == null)
			{
				HelperLib.SaveTable("UncommonHeadshot/Settings", Settings);
			}
			else 
			{
				foreach(name, value in Table)
				{
					if (name in UncommonHeadshot.Settings)
					{
						UncommonHeadshot.Settings[name] = value;
					}
				}
			}
			
			if(UncommonHeadshot.Settings.FallenSurvivor)
				UncommonHeadshot.Targets.append(14);
			if(UncommonHeadshot.Settings.Jimmy)
				UncommonHeadshot.Targets.append(17);
			if(UncommonHeadshot.Settings.Riot)
				UncommonHeadshot.Targets.append(15);
			
			delete LoadSettings;
		}
		
		Targets = []
	}

	::UncommonHeadshotEvents <-
	{
		OnGameEvent_round_start_post_nav = function (params)
		{
			UncommonHeadshot.LoadSettings();
			
			delete UncommonHeadshot.Settings;
			
			if(!UncommonHeadshot.Targets.len())
			{
				delete ::EventLib.OnTakeDamage.Common.UncommonHeadshot;
				delete ::UncommonHeadshot;
			}
			
			delete ::UncommonHeadshotEvents;
		}
	}

	__CollectEventCallbacks(::UncommonHeadshotEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

	::EventLib.OnTakeDamage.Common.UncommonHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		if (!(DamageType & DMG_HEADSHOT) || Damage < 1.0)
			return;
		
		local Gender = NetProps.GetPropInt(Victim, "m_Gender");
		if(this.Targets.find(Gender) == null)
			return;
		
		local events = ::EventLib.OnTakeDamage.Common;
		local func = events.UncommonHeadshot;
		events.UncommonHeadshot = function(a,b,c,d,e,f,g,h,i,j,k){};
		::HelperLib.KillInfected(Victim, DamageType, AttackerPlayer ? AttackerPlayer : AttackerEntity);
		events.UncommonHeadshot = func;
	}.bindenv(::UncommonHeadshot)
}
else
{
	::UncommonHeadshot <-
	{
		Settings = 
		{
			Riot = true
			FallenSurvivor = true
			Jimmy = true
		}
		
		function LoadSettings()
		{
			local Table = HelperLib.LoadTable("UncommonHeadshot/Settings");
			
			if (Table == null)
			{
				HelperLib.SaveTable("UncommonHeadshot/Settings", Settings);
			}
			else 
			{
				foreach(name, value in Table)
				{
					if (name in UncommonHeadshot.Settings)
					{
						UncommonHeadshot.Settings[name] = value;
					}
				}
			}
			
			if(UncommonHeadshot.Settings.FallenSurvivor)
				UncommonHeadshot.Targets.append(14);
			if(UncommonHeadshot.Settings.Jimmy)
				UncommonHeadshot.Targets.append(17);
			
			delete LoadSettings;
		}
		
		Targets = []
	}

	::UncommonHeadshotEvents <-
	{
		OnGameEvent_round_start_post_nav = function (params)
		{
			UncommonHeadshot.LoadSettings();
			
			if(!UncommonHeadshot.Settings.Riot)
			{
				delete UncommonHeadshot.Settings;
				
				delete ::UncommonHeadshotEvents;
				
				if(!UncommonHeadshot.Targets.len())
				{
					delete EventLib.OnTakeDamage_Post.Common.UncommonHeadshot;
					delete ::UncommonHeadshot;
				}
			}
			else
			{
				delete UncommonHeadshot.Settings;
				
				UncommonHeadshotEvents.OnGameEvent_round_start_post_nav = function(params){};
				
				if(!UncommonHeadshot.Targets.len())
					delete EventLib.OnTakeDamage_Post.Common.UncommonHeadshot;
			}
		}
		OnGameEvent_bullet_impact = function (params)
		{
			local infected = Entities.FindByClassnameNearest("infected", Vector(params.x, params.y, params.z), 100.0);
			if(!infected)
				return;
			
			if(NetProps.GetPropInt(infected, "m_Gender") == 15)
			{
				::HelperLib.RequestFrame(function(id)
				{
					if(NetProps.GetPropInt(infected, "m_LastHitGroup") == 1)
					{
						local Player = GetPlayerFromUserID(id);
						if(!Player)
							Player = Entities.First();
						::HelperLib.KillInfected(infected, DMG_BULLET|DMG_HEADSHOT, Player);
					}
				}, params.userid, infected);
			}
		}
		
		OnGameEvent_infected_hurt = function (params)
		{
			local infected = EntIndexToHScript(params.entityid);
			if(!infected)
				return;
			if(infected.GetClassname() != "infected")
				return;
			
			local type = "type" in params ? params.type : 0;
			if(!(type & DMG_HEADSHOT))
				return;
			
			local damage = "amount" in params ? params.amount : 0;
			if(damage <= 0)
				return;
			
			local Gender = NetProps.GetPropInt(infected, "m_Gender");
			if(this.Targets.find(Gender) == null)
				return;
			
			local Attacker = "attacker" in params ? GetPlayerFromUserID(params.attacker) : Entities.First();
			if(!Attacker)
				Attacker = Entities.First();
			
			local events = ::UncommonHeadshotEvents;
			local func = events.OnGameEvent_infected_hurt;
			events.OnGameEvent_infected_hurt = function(a){};
			::HelperLib.KillInfected(infected, type, Attacker);
			events.OnGameEvent_infected_hurt = func;
		}.bindenv(::UncommonHeadshot)
	}

	__CollectEventCallbacks(::UncommonHeadshotEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
	
	try
	{
		delete ::EventLib.OnTakeDamage.Common.UncommonHeadshot;
	}
	catch(a)
	{
	}
}