/*
	Finale Tank Amount Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::FinaleTank <-
{
	Settings = 
	{
		Enable = true
		IsLeastMode = true
	}
	
	Amount = {}
	
	MusicOverride = {}
	
	Current  =
	{
		StageNum = -1
		StageType = -1
		StageValue = 0
		FinaleStage = 18
		SpawnedTankAmount = 0
		TankWave = 0
	}
	
	function LoadSettings()
	{
		if(FileToString("FinaleTank/maps/templet") == null)
		{
			local Array = 
			[
				"Enable = true"
				""
				"Wave1 = 1"
				"Wave2 = 1"
				"Wave3 = 1"
				"//..."
				"WaveGauntlet = 1"
				"WaveEscape = 1"
				""
				"Music1 = -1"
				"Music2 = -1"
				"Music3 = -1"
				"//..."
			]
			HelperLib.SaveTable("FinaleTank/maps/templet", {}, Array);
		}
		
		local Table = HelperLib.LoadTable("FinaleTank/maps/" + Director.GetMapName());
		if(Table == null)
		{
			Table = HelperLib.LoadTable("FinaleTank/Settings");
			
			if (Table == null)
			{
				local Array = 
				[
					"Enable = true"
					"IsLeastMode = true"
				]
				HelperLib.SaveTable("FinaleTank/Settings", {}, Array);
			}
			else
			{
				foreach(setting, val in Table)
				{
					if (setting in FinaleTank.Settings)
					{
						FinaleTank.Settings[setting] = !!val;
					}
				}
			}
			
			if(FinaleTank.Settings.Enable)
			{
				Table = HelperLib.LoadTable("FinaleTank/TankAmount");
				if (Table == null)
				{
					local Array = 
					[
						"Wave1 = 1"
						"Wave2 = 1"
						"Wave3 = 1"
						"//..."
						"WaveGauntlet = 1"
						"WaveEscape = 1"
					]
					HelperLib.SaveTable("FinaleTank/TankAmount", {}, Array);
				}
				else
				{
					foreach(wave, num in Table)
					{
						if (wave.find("Wave") != null)
						{
							num = num.tointeger();
							if(num >= 0)
								FinaleTank.Amount[wave] <- num;
						}
					}
				}
				
				Table = HelperLib.LoadTable("FinaleTank/Music");
				if (Table == null)
				{
					local Array = 
					[
						"Music1 = -1"
						"Music2 = -1"
						"Music3 = -1"
						"//..."
					]
					HelperLib.SaveTable("FinaleTank/Music", {}, Array);
				}
				else
				{
					foreach(wave, num in Table)
					{
						if (wave.find("Music") != null)
						{
							num = num.tointeger();
							FinaleTank.MusicOverride[wave] <- num;
						}
					}
				}
				
				Table = HelperLib.LoadTable("FinaleTank/Maps");
				if (Table != null && Table.len())
				{
					local t = {Enable = true};
					foreach(a, b in FinaleTank.Amount)
						t[a] <- b;
					foreach(a, b in FinaleTank.MusicOverride)
						t[a] <- b;
					
					foreach(map, val in Table)
					{
						if(val)
							HelperLib.SaveTable("FinaleTank/maps/" + map, t);
					}
					
					HelperLib.SaveTable("FinaleTank/Maps", {}, ["//Removed, use maps/(map name) instead.", "//Removed, use maps/(map name) instead.", "//Removed, use maps/(map name) instead.", ]);
				}
			}
		}
		else
		{
			if(!("Enable" in Table))
				Table.Enable <- false;
			
			FinaleTank.Settings.Enable = Table.Enable;
			FinaleTank.Settings.IsLeastMode = false;
			
			if(FinaleTank.Settings.Enable)
			{
				foreach(wave, num in Table)
				{
					if (wave.find("Wave") != null)
					{
						num = num.tointeger();
						if(num < 0)
							num = 0;
						FinaleTank.Amount[wave] <- num;
					}
					
					if (wave.find("Music") != null)
					{
						num = num.tointeger();
						FinaleTank.MusicOverride[wave] <- num;
					}
				}
			}
		}
		
		delete LoadSettings;
	}
	
	SpawnTank = function(args)
	{
		local tanklimit = "TankLimit" in g_MapScript.DirectorOptions ? g_MapScript.DirectorOptions.TankLimit : null;
		if(tanklimit != null && ::FinaleTank.Current.StageValue > tanklimit)
		{
			g_MapScript.DirectorOptions.TankLimit <- ::FinaleTank.Current.StageValue;
			if(!("Saved" in::FinaleTank))
				::FinaleTank.Saved <- tanklimit;
			
			args.wait++;
		}
		
		if(args.wait > 0)
		{
			if(::FinaleTank.Current.StageValue <= 0)
			{
				args.wait--;
				return true;
			}
			if(::FinaleTank.Current.StageValue > ::FinaleTank.Current.SpawnedTankAmount)
			{
				args.wait--;
				return true;
			}
		}
		
		if("FinaleTank" in ::EventLib.OnSpawn.Tank)
			delete ::EventLib.OnSpawn.Tank.FinaleTank;
		
		if(args.wave in ::FinaleTank.Amount)
		{
			if(::FinaleTank.Current.SpawnedTankAmount >= ::FinaleTank.Amount[args.wave])
			{
				return false;
			}
			
			args.wait = 0;
			::FinaleTank.Current.SpawnedTankAmount++;
			
			HelperLib.SpawnZombie(8);
		}
		else
		{
			return false;
		}
		
		return true;
	}
}

::FinaleTank.LoadSettings();

if(::FinaleTank.Settings.Enable && HelperLib.IsFinalMap())
{
	IncludeScript("EventLib/OnSpawn", getroottable());
	IncludeScript("EventLib/OnFinaleStart", getroottable());
	IncludeScript("EventLib/OnChangeFinaleStage", getroottable());
	IncludeScript("EventLib/OnBeginCustomFinaleStage", getroottable());
}
else
{
	delete ::FinaleTank;
	try
	{
		delete ::EventLib.OnChangeFinaleStage.Finale.FinaleTank;
		delete ::EventLib.OnBeginCustomFinaleStage.Finale.FinaleTank;
		delete ::EventLib.OnFinaleStart.Finale.FinaleTank;
	}
	catch(a)
	{
		
	}
	
	return;
}

::EventLib.OnChangeFinaleStage.Finale.FinaleTank <- function(finale_type, stage_type)
{
	this.Current.FinaleStage = stage_type;
	this.Current.SpawnedTankAmount = 0;
	this.Current.StageValue = 0;
	
	if("Saved" in::FinaleTank)
	{
		g_MapScript.DirectorOptions.TankLimit <- ::FinaleTank.Saved;
		delete ::FinaleTank.Saved;
	}
	
	switch(stage_type)
	{
		case FINALE_HALFTIME_BOSS: case FINALE_FINAL_BOSS: case FINALE_CUSTOM_TANK:
		{
			this.Current.TankWave++;
			::EventLib.OnSpawn.Tank.FinaleTank <- function(Player, PlayerID)
			{
				DoEntFire("!self", "RunScriptCode", "::FinaleTank.Current.SpawnedTankAmount++", 0.2, null, Player);
				
				TimerLib.AddTimerByName("FTA_SpawnTank", 5.0, ::FinaleTank.SpawnTank, {wait = 3, wave = format("Wave%d", ::FinaleTank.Current.TankWave)}, TIMER_REPEAT);
			}
			
			break;
		}
		case FINALE_HORDE_ESCAPE: case FINALE_GAUNTLET_ESCAPE:
		{
			//this.Current.TankWave++;
			::EventLib.OnSpawn.Tank.FinaleTank <- function(Player, PlayerID)
			{
				DoEntFire("!self", "RunScriptCode", "::FinaleTank.Current.SpawnedTankAmount++", 0.2, null, Player);
				
				TimerLib.AddTimerByName("FTA_SpawnTank", 5.0, ::FinaleTank.SpawnTank, {wait = 0, wave = "WaveEscape"}, TIMER_REPEAT);
			}
			
			break;
		}
		case FINALE_GAUNTLET_BOSS:
		{
			//this.Current.TankWave++;
			::EventLib.OnSpawn.Tank.FinaleTank <- function(Player, PlayerID)
			{
				DoEntFire("!self", "RunScriptCode", "::FinaleTank.Current.SpawnedTankAmount++", 0.2, null, Player);
				
				TimerLib.AddTimerByName("FTA_SpawnTank", 5.0, ::FinaleTank.SpawnTank, {wait = 0, wave = "WaveGauntlet"}, TIMER_REPEAT);
			}
			
			break;
		}
	}
}.bindenv(::FinaleTank)

::EventLib.OnBeginCustomFinaleStage.Scanner.FinaleTank <- function(stage_num, stage_type)
{
	if("Saved" in::FinaleTank)
	{
		g_MapScript.DirectorOptions.TankLimit <- ::FinaleTank.Saved;
		delete ::FinaleTank.Saved;
	}
	
	if(stage_type != 1) //TANK
		return;
	if(!Director.IsFinale())
		return;
	
	this.Current.StageNum = stage_num;
	this.Current.StageType = stage_type;
	
	if(!("FinaleTank" in ::EventLib.OnSpawn.Tank))
	{
		this.Current.FinaleStage = FINALE_CUSTOM_TANK;
		this.Current.SpawnedTankAmount = 0;
		this.Current.TankWave++;
		::EventLib.OnSpawn.Tank.FinaleTank <- function(Player, PlayerID)
		{
			DoEntFire("!self", "RunScriptCode", "::FinaleTank.Current.SpawnedTankAmount++", 0.2, null, Player);
			
			TimerLib.AddTimerByName("FTA_SpawnTank", 5.0, ::FinaleTank.SpawnTank, {wait = 3, wave = format("Wave%d", ::FinaleTank.Current.TankWave)}, TIMER_REPEAT);
		}
	}
	
	local type_name = format("_CustomFinale%d", stage_num);
	local type_valuename = format("_CustomFinaleValue%d", stage_num);
	local stage_value = 0;
	local DOTable = g_MapScript.DirectorOptions;
	
	foreach(n, v in DOTable)
	{
		if(n[1] == '_')
		{
			if(typeof(v) == "integer" && v == 1)
			{
				local name = format("%s%s", n.slice(0,1), type_name);
				if(n == name)
				{
					local valuename = format("%s%s", n.slice(0,1), type_valuename);
					if(valuename in DOTable)
					{
						stage_value = DOTable[valuename];
						break;
					}
				}
			}
		}
	}
	
	this.Current.StageValue = stage_value;
	
}.bindenv(::FinaleTank)

function EventLib::OnFinaleStart::Scanner::FinaleTank ()
{
	local FinaleTank = ::FinaleTank;
	
	local delay = function()
	{
		local DOTable = "SharedOptions" in g_MapScript ? g_MapScript.SharedOptions : g_MapScript.DirectorOptions;
		local type_name = "_CustomFinale";
		local type_valuename = "_CustomFinaleValue";
		local type_musicname = "_CustomFinaleMusic";
		
		local result = {};
		local start;
		local name;
		foreach(n, v in DOTable)
		{
			if(1 in n && n[1] == '_')
			{
				if(typeof(v) == "integer" && v == 1)
				{
					start = n.slice(0,1);
					name = format("%s%s", start, type_name);
					if(n.find(name) != null)
					{
						if(n.find("Value") == null && n.find("_", 5) == null)
						{
							if(start in result)
								result[start].append(n);
							else
							{
								result[start] <- [];
								result[start].append(n);
							}
						}
					}
				}
			}
		}
		
		local GetNum = function(str)
		{
			local i = str.len() - 1;
			local j = i;
			while (i >= 0 && str[i] >= '0' && str[i] <= '9')
				i--;
			if (i == j)
				return 0;
			return str.slice(i + 1).tointeger();
		}
		
		local len;
		local wave;
		local music;
		local valuename;
		local musicname;
		local amount;
		local num;
		foreach(start_str, res in result)
		{
			res.sort(function(a, b){return GetNum(a) <=> GetNum(b);});
			len = res.len();
			
			foreach(idx, name in res)
			{
				num = GetNum(name);
				wave = format("Wave%d", idx+1);
				music = format("Music%d", idx+1);
				
				if(wave in FinaleTank.Amount)
				{
					valuename = format("%s%s%d", name.slice(0,1), type_valuename, num);
					
					if(valuename in DOTable)
					{
						amount = FinaleTank.Amount[wave];
						
						if (FinaleTank.Settings.IsLeastMode)
						{
							if (amount >= DOTable[valuename])
							{
								printl(format("FTA Modifier: Overrode %d/%d amount from %d to %d in finale type %s.", idx+1, len, DOTable[valuename], amount, start_str));
								DOTable[valuename] <- amount;
								g_MapScript.DirectorOptions[valuename] <- amount;
							}
							else
							{
								printl(format("FTA Modifier: Stop overriding %d/%d amount since %d is higher than %d in finale type %s.", idx+1, len, DOTable[valuename], amount, start_str));
							}
						}
						else
						{
							printl(format("FTA Modifier: Overrode %d/%d amount from %d to %d in finale type %s.", idx+1, len, DOTable[valuename], amount, start_str));
							DOTable[valuename] <- amount;
							g_MapScript.DirectorOptions[valuename] <- amount;
						}
						
					}
				}
				
				if(music in FinaleTank.MusicOverride)
				{
					switch(FinaleTank.MusicOverride[music])
					{
						case 1:
						{
							printl(format("FTA Modifier: Overrode %d/%d wave metal music in finale type %s.", idx+1, len, start_str));
							musicname = format("%s%s%d", name.slice(0,1), type_musicname, num);
							DOTable[musicname] <- "Event.TankMidpoint_Metal";
							
							if(!IsSoundPrecached("@#music/tank/Tank_Metal.wav"))
								PrecacheSound("@#music/tank/Tank_Metal.wav");
							
							break;
						}
						case 2:
						{
							printl(format("FTA Modifier: Overrode %d/%d wave c2m5_1 music in finale type %s.", idx+1, len, start_str));
							musicname = format("%s%s%d", name.slice(0,1), type_musicname, num);
							DOTable[musicname] <- "C2M5.RidinTank1";
							
							if(!IsSoundPrecached("@#music/tank/MidNightTank.wav"))
								PrecacheSound("@#music/tank/MidNightTank.wav");
							
							break;
						}
						case 3:
						{
							printl(format("FTA Modifier: Overrode %d/%d wave c2m5_2 music in finale type %s.", idx+1, len, start_str));
							musicname = format("%s%s%d", name.slice(0,1), type_musicname, num);
							DOTable[musicname] <- "C2M5.BadManTank1";
							
							if(!IsSoundPrecached("@#music/tank/OneBadTank.wav"))
								PrecacheSound("@#music/tank/OneBadTank.wav");
							
							break;
						}
						case 0:
						{
							musicname = format("%s%s%d", name.slice(0,1), type_musicname, num);
							if(musicname in DOTable)
							{
								printl(format("FTA Modifier: Removed %d/%d wave metal music in finale type %s.", idx+1, len, start_str));
								DOTable[musicname] <- "";
							}
							
							break;
						}
					}
				}
			}
		}
	}
	TimerLib.AddTimer(0.01, delay);
}