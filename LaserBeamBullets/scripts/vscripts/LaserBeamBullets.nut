/*
	Laser Beam Bullets by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D(2)] Laser Tag
*	Author	:	KrX/Whosat, HarryPotter (fbef0102)
*	Descrp	:	Shows a laser for straight-flying fired projectiles.
*	Link	:	http://forums.alliedmods.net/showthread.php?p=1203196, https://github.com/fbef0102/L4D1_2-Plugins/blob/master/l4d_lasertag/scripting/l4d_lasertag.sp
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("CacheLib/Beams");

::LaserBeamBullets <-
{
	Settings = 
	{
		MaxCount = 32
		ColorRandom = 1
		Color = [0 125 255]
		ColorAlpha = 0.39
		
		MaxCountBot = 32
		ColorRandomBot = 1
		ColorBot = [0 255 75]
		ColorAlphaBot = 0.27
		
		LaserLife = 0.8
		LaserWidth = 1.0
		LaserOffset = 36.0
		
		BlackList = 1
		List = 
		[
			//"weapon_smg"
			//"weapon_smg_silenced"
			//"weapon_smg_mp5"
			//"weapon_shotgun_chrome"
			//"weapon_pumpshotgun"
			//"weapon_shotgun_spas"
			//"weapon_autoshotgun"
			//"weapon_rifle"
			//"weapon_rifle_ak47"
			//"weapon_rifle_desert"
			//"weapon_rifle_sg552"
			//"weapon_hunting_rifle"
			//"weapon_sniper_military"
			//"weapon_sniper_scout"
			//"weapon_sniper_awp"
			//"weapon_rifle_m60"
			//"weapon_pistol"
			//"weapon_pistol_magnum"
		]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("LaserBeamBullets/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"MaxCount = 32"
				"ColorRandom = 1"
				"Color = [0 125 255]"
				"ColorAlpha = 100"
				""
				"MaxCountBot = 32"
				"ColorRandomBot = 1"
				"ColorBot = [0 255 75]"
				"ColorAlphaBot = 70"
				""
				"LaserLife = 0.8"
				"LaserWidth = 1.0"
				"LaserOffset = 36.0"
				""
				"BlackList = 1"
				"List = "
				"["
				"	//\"weapon_smg\""
				"	//\"weapon_smg_silenced\""
				"	//\"weapon_smg_mp5\""
				"	//\"weapon_shotgun_chrome\""
				"	//\"weapon_pumpshotgun\""
				"	//\"weapon_shotgun_spas\""
				"	//\"weapon_autoshotgun\""
				"	//\"weapon_rifle\""
				"	//\"weapon_rifle_ak47\""
				"	//\"weapon_rifle_desert\""
				"	//\"weapon_rifle_sg552\""
				"	//\"weapon_hunting_rifle\""
				"	//\"weapon_sniper_military\""
				"	//\"weapon_sniper_scout\""
				"	//\"weapon_sniper_awp\""
				"	//\"weapon_rifle_m60\""
				"	//\"weapon_pistol\""
				"	//\"weapon_pistol_magnum\""
				"]"
			]
			HelperLib.SaveTable("LaserBeamBullets/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in LaserBeamBullets.Settings)
				{
					LaserBeamBullets.Settings[name] = val;
				}
			}
		}
		
		LaserBeamBullets.Settings.MaxCount = LaserBeamBullets.Settings.MaxCount.tointeger();
		LaserBeamBullets.Settings.MaxCountBot = LaserBeamBullets.Settings.MaxCountBot.tointeger();
		if(LaserBeamBullets.Settings.MaxCount < 0)
			LaserBeamBullets.Settings.MaxCount = 0;
		if(LaserBeamBullets.Settings.MaxCountBot < 0)
			LaserBeamBullets.Settings.MaxCount = 0;
		
		LaserBeamBullets.Settings.ColorRandom = !!LaserBeamBullets.Settings.ColorRandom;
		LaserBeamBullets.Settings.ColorRandomBot = !!LaserBeamBullets.Settings.ColorRandomBot;
		
		LaserBeamBullets.Settings.ColorAlpha = LaserBeamBullets.Settings.ColorAlpha.tointeger();
		LaserBeamBullets.Settings.ColorAlphaBot = LaserBeamBullets.Settings.ColorAlphaBot.tointeger();
		if(LaserBeamBullets.Settings.ColorAlpha < 0)
			LaserBeamBullets.Settings.ColorAlpha = 0;
		else if(LaserBeamBullets.Settings.ColorAlpha > 255)
			LaserBeamBullets.Settings.ColorAlpha = 255;
		if(LaserBeamBullets.Settings.ColorAlphaBot < 0)
			LaserBeamBullets.Settings.ColorAlphaBot = 0;
		else if(LaserBeamBullets.Settings.ColorAlphaBot > 255)
			LaserBeamBullets.Settings.ColorAlphaBot = 255;
		
		if(typeof(LaserBeamBullets.Settings.ColorAlpha) != "float")
			LaserBeamBullets.Settings.ColorAlpha = LaserBeamBullets.Settings.ColorAlpha.tofloat() / 255.0;
		
		if(typeof(LaserBeamBullets.Settings.ColorAlphaBot) != "float")
			LaserBeamBullets.Settings.ColorAlphaBot = LaserBeamBullets.Settings.ColorAlphaBot.tofloat() / 255.0;
		
		
		
		if(typeof(LaserBeamBullets.Settings.Color) != "array")
		{
			LaserBeamBullets.Settings.Color = [0 125 255];
		}
		else if(LaserBeamBullets.Settings.Color.len() < 3)
		{
			LaserBeamBullets.Settings.Color = [0 125 255];
		}
		else
		{
			foreach(i, v in LaserBeamBullets.Settings.Color)
			{
				v = v.tointeger();
				if(v < 0)
					v = 0;
				else if (v > 255)
					v = 255;
				LaserBeamBullets.Settings.Color[i] = v;
			}
		}
		
		if(typeof(LaserBeamBullets.Settings.ColorBot) != "array")
		{
			LaserBeamBullets.Settings.ColorBot = [0 125 255];
		}
		else if(LaserBeamBullets.Settings.ColorBot.len() < 3)
		{
			LaserBeamBullets.Settings.ColorBot = [0 125 255];
		}
		else
		{
			foreach(i, v in LaserBeamBullets.Settings.ColorBot)
			{
				v = v.tointeger();
				if(v < 0)
					v = 0;
				else if (v > 255)
					v = 255;
				LaserBeamBullets.Settings.ColorBot[i] = v;
			}
		}
		
		LaserBeamBullets.Settings.LaserLife = LaserBeamBullets.Settings.LaserLife.tofloat();
		if(LaserBeamBullets.Settings.LaserLife < 0.1)
			LaserBeamBullets.Settings.LaserLife = 0.1;
		
		LaserBeamBullets.Settings.LaserWidth = LaserBeamBullets.Settings.LaserWidth.tofloat();
		if(LaserBeamBullets.Settings.LaserWidth < 0.1)
			LaserBeamBullets.Settings.LaserWidth = 0.1;
		
		LaserBeamBullets.Settings.LaserOffset = LaserBeamBullets.Settings.LaserOffset.tofloat();
		
		LaserBeamBullets.Settings.BlackList = !!LaserBeamBullets.Settings.BlackList;
		
		if(typeof(LaserBeamBullets.Settings.List) != "array")
		{
			LaserBeamBullets.Settings.List = [];
		}
		else
		{
			foreach(i, v in LaserBeamBullets.Settings.List)
			{
				LaserBeamBullets.Settings.List = v.tostring();
			}
		}
		
		if(LaserBeamBullets.Settings.ColorAlpha == 0.0)
			LaserBeamBullets.Settings.MaxCount = 0;
		
		if(LaserBeamBullets.Settings.ColorAlphaBot == 0.0)
			LaserBeamBullets.Settings.MaxCountBot = 0;
		
		delete LoadSettings;
	}
	
	LaserCache = {}
	
	CreateLaser = function(start, end, width, life, color, cache, max_count)
	{
		if(cache.len() >= max_count)
			TimerLib.TriggerTimer(cache[0], false, true);
		
		local ent_laser = CacheLib.GetBeam();
		if(!ent_laser)
			return;
		
		ent_laser.SetOrigin(start);
		ent_laser.SetModel("materials/sprites/laserbeam.vmt");
		NetProps.SetPropVector(ent_laser, "m_vecEndPos", end);
		NetProps.SetPropFloat(ent_laser, "m_fWidth", width);
		NetProps.SetPropFloat(ent_laser, "m_fEndWidth", width);
		NetProps.SetPropInt(ent_laser, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
		
		cache.append(
		TimerLib.AddTimer(life, function()
		{
			if(cache.len())
				cache.remove(0);
			
			if(ent_laser.IsValid())
			{
				NetProps.SetPropVector(ent_laser, "m_vecEndPos", ent_laser.GetOrigin());
				ent_laser.SetModel("");
				CacheLib.Beams.append(ent_laser);
			}
			return false;
		})
		);
	}
}

::LaserBeamBulletsEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		LaserBeamBullets.LoadSettings();
		
		if(!IsModelPrecached("materials/sprites/laserbeam.vmt"))
			PrecacheModel("materials/sprites/laserbeam.vmt");
		
		LaserBeamBulletsEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_bullet_impact = function (params)
	{
		local PlayerID = params.userid;
		local Player = GetPlayerFromUserID(PlayerID);
		if(!Player)
			return;
		if(NetProps.GetPropInt(Player, "m_usingMountedWeapon"))
			return;
		
		local IsBot = IsPlayerABot(Player);
		
		local max = IsBot ? LaserBeamBullets.Settings.MaxCountBot : LaserBeamBullets.Settings.MaxCount;
		if(max <= 0)
			return;
		
		if(LaserBeamBullets.Settings.List.len())
		{
			local Weapon = Player.GetActiveWeapon();
			if(Weapon)
			{
				if(LaserBeamBullets.Settings.BlackList)
				{
					if(LaserBeamBullets.Settings.List.find(Weapon.GetClassname()) != null)
						return;
				}
				else
				{
					if(LaserBeamBullets.Settings.List.find(Weapon.GetClassname()) == null)
						return;
				}
			}
		}
		
		if(!(PlayerID in LaserBeamBullets.LaserCache))
			LaserBeamBullets.LaserCache[PlayerID] <- [];
		
		local start = Player.EyePosition();
		local end = Vector(params.x, params.y, params.z);
		local line = start - end;
		local length = line.Length();
		if(length <= 0.0)
			return;
		line = line.Scale(LaserBeamBullets.Settings.LaserOffset/length);
		start = start - line;
		
		local color = IsBot 
		? (LaserBeamBullets.Settings.ColorRandomBot
			? [RandomInt(0, 255), RandomInt(0, 255), RandomInt(0, 255)]
			: LaserBeamBullets.Settings.ColorBot)
		: (LaserBeamBullets.Settings.ColorRandom
			? [RandomInt(0, 255), RandomInt(0, 255), RandomInt(0, 255)]
			: LaserBeamBullets.Settings.Color);
		
		local alpha = IsBot ? LaserBeamBullets.Settings.ColorAlphaBot : LaserBeamBullets.Settings.ColorAlpha;
		
		color[0] = (color[0].tofloat() * alpha).tointeger();
		color[1] = (color[1].tofloat() * alpha).tointeger();
		color[2] = (color[2].tofloat() * alpha).tointeger();
		
		LaserBeamBullets.CreateLaser(
		start,
		end,
		LaserBeamBullets.Settings.LaserWidth, 
		LaserBeamBullets.Settings.LaserLife, 
		color,
		LaserBeamBullets.LaserCache[PlayerID],
		max
		);
	}
}

__CollectEventCallbacks(::LaserBeamBulletsEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);