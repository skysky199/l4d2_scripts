/*
	Deploy Mine by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D2] Mine
*	Author	:	kazya3 (CD意识STEAM_1:0:211123334)
*	Descrp	:	plant a mine instead of deploy the upgrade ammo pack.
*	Link	:	https://forums.alliedmods.net/showthread.php?p=2795791
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=kazya3
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("PrintLib/PrintLib");

if(!IsModelPrecached("models/props_buildables/mine_02.mdl"))
	PrecacheModel("models/props_buildables/mine_02.mdl");

::DeployMine <-
{
	Phrases = 
	{
		RemoveMine = 
		{
			english = "Removing mine..."
			tchinese = "移除地雷中..."
			schinese = "移除地雷中..."
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/DeployMine");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/DeployMine", Phrases);
		}
		else 
		{
			foreach(name, lan in Table)
			{
				if (name in Phrases)
				{
					foreach(lang, phrase in lan)
					{
						if(phrase == "")
						{
							Phrases[name][lang] <- "(o゜▽゜)o☆";
							delete Phrases[name][lang];
						}
						else
							Phrases[name][lang] <- phrase;
					}
				}
			}
		}
		
		foreach(name, lan in Phrases)
		{
			if(name == "RemoveMine")
			{
				foreach(lang, phrase in lan)
				{
					phrase = HelperLib.StringReplace(phrase, "{default}", "");
					phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "");
					phrase = HelperLib.StringReplace(phrase, "{orange}", "");
					phrase = HelperLib.StringReplace(phrase, "{olive}", "");
					phrase = HelperLib.StringReplace2(phrase, "\x01", "");
					phrase = HelperLib.StringReplace2(phrase, "\x03", "");
					phrase = HelperLib.StringReplace2(phrase, "\x04", "");
					phrase = HelperLib.StringReplace2(phrase, "\x05", "");
					Phrases[name][lang] = phrase;
				}
			}
			else
			{
				foreach(lang, phrase in lan)
				{
					phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
					phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
					phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
					phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
					Phrases[name][lang] = phrase;
				}
			}
		}
		
		delete LoadPhrases;
	}
	
	Settings = 
	{
		Type = 3
		Infinity = 0
		AllowRemove = 0
		RemoveDuration = 1.0
		GlowColor = "255 0 0"
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("DeployMine/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Type = 3"
				"Infinity = 0"
				"AllowRemove = 0"
				"RemoveDuration = 1.0"
				"GlowColor = \"255 0 0\""
			]
			HelperLib.SaveTable("DeployMine/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in DeployMine.Settings)
				{
					DeployMine.Settings[name] = val;
				}
			}
		}
		
		DeployMine.Settings.Type = DeployMine.Settings.Type.tointeger();
		DeployMine.Settings.Infinity = !!DeployMine.Settings.Infinity;
		DeployMine.Settings.AllowRemove = DeployMine.Settings.AllowRemove.tointeger();
		DeployMine.Settings.RemoveDuration = DeployMine.Settings.RemoveDuration.tofloat();
		
		if(DeployMine.Settings.GlowColor != null)
			DeployMine.Settings.GlowColor = DeployMine.Settings.GlowColor.tostring();
		else
			DeployMine.Settings.GlowColor = "";
		
		
		if(DeployMine.Settings.AllowRemove < 0 || DeployMine.Settings.AllowRemove > 2)
			DeployMine.Settings.AllowRemove = 0;
		
		if(DeployMine.Settings.Infinity && DeployMine.Settings.AllowRemove == 2)
			DeployMine.Settings.AllowRemove = 1;
		
		delete LoadSettings;
	}
}

::DeployMineEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		DeployMine.LoadSettings();
		
		if(DeployMine.Settings.AllowRemove)
			DeployMine.LoadPhrases();
		
		DeployMineEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_upgrade_pack_used = function (params)
    {
		local upgrade = EntIndexToHScript(params.upgradeid);
		if(!upgrade)
			return;
		
		local IsIncendiary = upgrade.GetClassname() == "upgrade_ammo_incendiary";
		
		if(IsIncendiary)
		{
			if(!(DeployMine.Settings.Type & 1))
				return;
		}
		else
		{
			if(!(DeployMine.Settings.Type & 2))
				return;
		}
			
		local pos = upgrade.GetOrigin();
		local name = UniqueString();
		local mine_name = name + "mine_prop";
		local explosion_name = name + "mine_explosion";
		local touch_name = name + "mine_touch";
		
		local Mine = SpawnEntityFromTable("prop_dynamic_override", 
		{
			targetname = mine_name
			origin = pos
			model = "models/props_buildables/mine_02.mdl"
			solid = 6
			glowstate = DeployMine.Settings.GlowColor.len() > 0 ? 2 : 0
			glowrange = 320
			glowrangemin = 0
			glowcolor = DeployMine.Settings.GlowColor
			ExplodeDamage = 1.0
			ExplodeRadius = 10.0
		});
		if(!Mine)
			return;
		
		NetProps.SetPropInt(Mine, "m_CollisionGroup", 1);
		NetProps.SetPropInt(Mine, "movetype", 0);
		NetProps.SetPropInt(Mine, "m_MoveCollide", 0);
		NetProps.SetPropInt(Mine, "m_takedamage", 2);
		
		local Explosion = SpawnEntityFromTable("env_explosion", 
		{
			targetname = explosion_name
			origin = pos
			iMagnitude = 1000
			iRadiusOverride = 500
			spawnflags = 1916
		});
		if(!Explosion)
		{
			Mine.Kill();
			return;
		}
		
		local Touch = SpawnEntityFromTable("script_trigger_multiple", 
		{
			targetname = touch_name
			origin = pos
			extent = Vector(0.0,0.0,0.0)
			StartDisabled = 0
			allowghost = 0
			allowincap = 1
			entireteam = 0
			spawnflags = 64
		});
		if(!Touch)
		{
			Mine.Kill();
			Explosion.Kill();
			return;
		}
		
		DoEntFire("!self", "SetParent", "!activator", 0.0, Mine, Touch);
		DoEntFire("!self", "SetParent", "!activator", 0.0, Mine, Explosion);
		
		EntityOutputs.AddOutput(Touch, "OnStartTouch", mine_name, "Break", "", 0.0, -1);
		EntityOutputs.AddOutput(Mine, "OnBreak", explosion_name, "Explode", "", 0.0, -1);
		EntityOutputs.AddOutput(Mine, "OnBreak", "!self", "RunScriptCode", @"
		local pos = self.GetOrigin();
		local player = null;
		while(player = Entities.FindByClassnameWithin(player, ""player"", pos, 50.0))
		{
			if(player.IsSurvivor())
				continue;
			player.TakeDamage(2000.0, 134217792, self);
		}
		", 0.0, -1);
		
		if(DeployMine.Settings.AllowRemove)
		{
			local use_name = name + "mine_use";
			
			local UseTarget = SpawnEntityFromTable("point_script_use_target", 
			{
				targetname = use_name
				model = mine_name
			});
			if(UseTarget)
			{
				DoEntFire("!self", "SetParent", "!activator", 0.0, Mine, UseTarget);
				
				UseTarget.CanShowBuildPanel(false);
				UseTarget.SetProgressBarFinishTime(DeployMine.Settings.RemoveDuration);
				
				if(UseTarget.ValidateScriptScope())
				{
					UseTarget.GetScriptScope().OnUseStarted <- function()
					{
						local text = PrintLib.FormatPhrase(Convars.GetClientConvarValue("cl_language", activator.GetEntityIndex()), DeployMine.Phrases.RemoveMine);
						if(!text)
							text = "";
						self.SetProgressBarText(text);
					}
					UseTarget.ConnectOutput("OnUseStarted", "OnUseStarted");
				}
				else
				{
					EntityOutputs.AddOutput(UseTarget, "OnUseStarted", "!activator", "RunScriptCode", @"
					local text = ::PrintLib.FormatPhrase(Convars.GetClientConvarValue(""cl_language"", self.GetEntityIndex()), ::DeployMine.Phrases.RemoveMine);
					if(!text)
						text = """";
					local target = NetProps.GetPropEntity(self, ""m_useActionTarget"");
					if(target)
						target = NetProps.GetPropEntity(target, ""m_hScriptUseTarget"");
					if(target)
						target.SetProgressBarText(text);
					", 0.0, -1);
				}
				
				if(DeployMine.Settings.AllowRemove == 2)
				{
					if(IsIncendiary)
					{
						EntityOutputs.AddOutput(UseTarget, "OnUseFinished", "!activator", "RunScriptCode", @"
						self.GiveItemWithSkin(""weapon_upgradepack_incendiary"", 0);
						self.SwitchToItem(""weapon_upgradepack_incendiary"");
						", 0.0, -1);
					}
					else
					{
						EntityOutputs.AddOutput(UseTarget, "OnUseFinished", "!activator", "RunScriptCode", @"
						self.GiveItemWithSkin(""weapon_upgradepack_explosive"", 0);
						self.SwitchToItem(""weapon_upgradepack_explosive"");
						", 0.0, -1);
					}
				}
				
				EntityOutputs.AddOutput(UseTarget, "OnUseFinished", mine_name, "Kill", "", 0.0, -1);
			}
		}
		
		upgrade.Kill();
		
		if(DeployMine.Settings.Infinity)
		{
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			
			if(IsIncendiary)
			{
				Player.GiveItemWithSkin("weapon_upgradepack_incendiary", 0);
				Player.SwitchToItem("weapon_upgradepack_incendiary");
			}
			else
			{
				Player.GiveItemWithSkin("weapon_upgradepack_explosive", 0);
				Player.SwitchToItem("weapon_upgradepack_explosive");
			}
		}
    }
}

__CollectEventCallbacks(::DeployMineEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);