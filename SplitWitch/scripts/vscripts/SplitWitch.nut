/*
	Split Witch by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnChatTriggers");
IncludeScript("EventLib/OnGiveDamage");

::SplitWitch <-
{
	Phrases = 
	{
		AdminsOnly = //Copy from SourceMod
		{
			english = "{orange}Split Witch{default}: Only Admins have access to this command."
			tchinese = "{orange}Split Witch{default}: 你無權使用該指令"
			schinese = "{orange}Split Witch{default}: 你无权使用该指令"
			koreana = "{orange}Split Witch{default}: 당신은 이 명령을 사용할 권한이 없습니다"
			japanese = "{orange}Split Witch{default}: このコマンドにアクセスする権限がありません"
			russian = "{orange}Split Witch{default}: У вас нет доступа к этой команде"
			vietnamese = "{orange}Split Witch{default}: Bạn không có quyền sử dụng lệnh này"
		}
		Modify =
		{
			english = "{orange}Split Witch{default}: Modified \"%s\" to \"%s\"."
			tchinese = "{orange}Split Witch{default}: \"%s\" 已變更為 \"%s\""
			schinese = "{orange}Split Witch{default}: \"%s\" 已变更为 \"%s\""
		}
		NotFound =
		{
			english = "{orange}Split Witch{default}: Failed! Unable to find \"%s\" in settings."
			tchinese = "{orange}Split Witch{default}: 失敗! 在設定中找不到 \"%s\""
			schinese = "{orange}Split Witch{default}: 失败! 在设定中找不到 \"%s\""
		}
		LookUp =
		{
			english = "{orange}Split Witch{default}: Current setting value of \"%s\" is \"%s\"."
			tchinese = "{orange}Split Witch{default}: 目前 \"%s\" 的值為 \"%s\""
			schinese = "{orange}Split Witch{default}: 目前 \"%s\" 的值为 \"%s\""
		}
		List = 
		{
			english = "{orange}List of Split Witch settings{default}:"
			tchinese = "{orange}Split Witch 設定列表{default}:"
			schinese = "{orange}Split Witch 设定列表{default}:"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/SplitWitch");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/SplitWitch", Phrases);
		}
		else 
		{
			foreach(name, lan in Table)
			{
				if(name in SplitWitch.Phrases)
				{
					SplitWitch.Phrases[name].clear();
					
					foreach(lang, phrase in lan)
					{
						if(phrase == "")
							continue;
						else
							SplitWitch.Phrases[name][lang] <- phrase;
					}
				}
			}
		}
		
		local StringReplace = ::HelperLib.StringReplace.bindenv(::HelperLib);
		
		foreach(name, lan in SplitWitch.Phrases)
		{
			foreach(lang, phrase in lan)
			{
				phrase = StringReplace(phrase, "{default}", "\x01");
				phrase = StringReplace(phrase, "{lightgreen}", "\x03");
				phrase = StringReplace(phrase, "{orange}", "\x04");
				phrase = StringReplace(phrase, "{olive}", "\x05");
				lan[lang] = "\x01" + phrase;
			}
		}
		
		delete LoadPhrases;
	}
	
	AdminList = {}
	
	LoadAdmins = function ()
	{
		local table = HelperLib.LoadList("SplitWitch/admins.txt");
		
		if (table == null)
		{
			table = {};
			if(IsDedicatedServer())
			{
				StringToFile("SplitWitch/admins.txt", "\n");
			}
			else
			{
				TimerLib.AddTimer(1.0, function()
				{
					local player = GetListenServerHost();
					if(!player)
						return true;
					
					StringToFile("SplitWitch/admins.txt", player.GetNetworkIDString() + " //" + player.GetPlayerName());
					SplitWitch.LoadAdmins();
					
					return false;
				}, null, TIMER_REPEAT);
				
				return;
			}
		}
		
		SplitWitch.AdminList <- table;
		
		delete LoadAdmins;
	}
	
	Settings = 
	{
		Enable = true
		Finale = false
		WitchBride = 0
		InPlace = 0
		MaxTimes = 2
		MinTimes = 2
		Chance = 100
		MaxNums = 2
		MinNums = 2
		Health = [0.5,0.25]
		Damage = [0.5,0.25]
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("SplitWitch/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Enable = true"
				"Finale = false"
				"WitchBride = 0"
				"InPlace = 0"
				"MaxTimes = 2"
				"MinTimes = 2"
				"Chance = 100"
				"MaxNums = 2"
				"MinNums = 2"
				"Health = [0.5 0.25]"
				"Damage = [0.5 0.25]"
			]
			HelperLib.SaveTable("SplitWitch/Settings.tbl", {}, Array);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in SplitWitch.Settings)
				{
					SplitWitch.Settings[setting] = val;
				}
			}
		}
		
		if (SplitWitch.Settings.MaxTimes < SplitWitch.Settings.MinTimes)
			SplitWitch.Settings.MaxTimes = SplitWitch.Settings.MinTimes;
		
		if (SplitWitch.Settings.MaxNums < SplitWitch.Settings.MinNums)
			SplitWitch.Settings.MaxNums = SplitWitch.Settings.MinNums;
			
		SplitWitch.Settings.Chance = SplitWitch.Settings.Chance.tointeger();
		
		if (SplitWitch.Settings.Chance > 100)
			SplitWitch.Settings.Chance = 100;
		else if (SplitWitch.Settings.Chance < 0)
			SplitWitch.Settings.Chance = 0;
		
		local arrlen = SplitWitch.Settings.Damage.len();
		if (arrlen <= 0)
		{
			SplitWitch.Settings.Damage <- [0.5];
			for (local i = 0; i < SplitWitch.Settings.MaxTimes; i++)
			{
				SplitWitch.Settings.Damage.append(SplitWitch.Settings.Damage[i]/2.0);
			}
		}
		else
		{
			arrlen--;
			for (local i = arrlen+1; i < SplitWitch.Settings.MaxTimes; i++)
			{
				SplitWitch.Settings.Damage.append(SplitWitch.Settings.Damage[arrlen]);
			}
		}
		
		arrlen = SplitWitch.Settings.Health.len();
		if (arrlen <= 0)
		{
			SplitWitch.Settings.Health <- [0.5];
			for (local i = 0; i < SplitWitch.Settings.MaxTimes; i++)
			{
				SplitWitch.Settings.Health.append(SplitWitch.Settings.Health[i]/2.0);
			}
		}
		else
		{
			arrlen--;
			for (local i = arrlen+1; i < SplitWitch.Settings.MaxTimes; i++)
			{
				SplitWitch.Settings.Health.append(SplitWitch.Settings.Health[arrlen]);
			}
		}
		
		delete LoadSettings;
	}
	
	Command = 
	{
		List = function (player)
		{
			PrintLib.TPrintToChatEx(0.1, player, SplitWitch.Phrases.List);
			
			foreach (n, val in SplitWitch.Settings)
			{
				if (typeof (val) == "array")
				{
					local temp = "";
					foreach(i, num in val)
					{
						temp += num;
						temp += ",";
					}
					temp = temp.slice(0, temp.len()-1);
					val = temp;
				}
				
				PrintLib.PrintToChatEx(0.2, player, format("\"%s\" = \"%s\"", n, val.tostring()));
			}
		}
		
		LookUp = function (player, name)
		{
			foreach (n, val in SplitWitch.Settings)
			{
				if (name.tolower() == n.tolower())
				{
					if (typeof (val) == "array")
					{
						local temp = "";
						foreach(i, num in val)
						{
							temp += num;
							temp += ",";
						}
						temp = temp.slice(0, temp.len()-1);
						val = temp;
					}
					
					PrintLib.TPrintToChatEx(0.1, player, SplitWitch.Phrases.LookUp, n, val.tostring());
					return;
				}
			}
			
			PrintLib.TPrintToChatEx(0.1, player, SplitWitch.Phrases.NotFound, name);
		}
		
		Modify = function (player, name, value)
		{
			foreach (n, val in SplitWitch.Settings)
			{
				if (name.tolower() == n.tolower())
				{
					if (typeof (val) == "array")
					{
						SplitWitch.Settings[n] <- [];
						
						local temp = split(value, ",");
						foreach(i, num in temp)
						{
							if (num != "" || num != " ")
								SplitWitch.Settings[n].append(num.tofloat());
						}
					}
					else
					{
						local temp = value;
						
						if (temp == "true")
							temp = true;
						else if (temp == "false")
							temp = false;
						else
							temp = temp.tointeger();
						
						SplitWitch.Settings[n] = temp;
					}
					
					local Table = HelperLib.LoadTable("SplitWitch/Settings");
					Table[n] <- SplitWitch.Settings[n];
					
					local FileText = FileToString("SplitWitch/Settings.tbl");
					local NewText;
					
					if(FileText.find(n) == null)
					{
						FileText = FileText.slice(FileText.find("\n", FileText.find("{")), FileText.len());
						if (typeof (val) == "array")
							FileText = "{\n" + n + " = [" + HelperLib.StringReplace(value, ",", " ") + "]" + FileText;
						else
							FileText = "{\n" + n + " = " + value + FileText;
					}
					
					if (typeof (val) == "array")
						NewText = FileText.slice(0, FileText.find(n)) + n + " = [" + HelperLib.StringReplace(value, ",", " ") + FileText.slice(FileText.find("]", FileText.find(n)), FileText.len());
					else
						NewText = FileText.slice(0, FileText.find(n)) + n + " = " + value + FileText.slice(FileText.find("\n", FileText.find(n)), FileText.len());
					StringToFile("SplitWitch/Settings.tbl", NewText);
					
					PrintLib.TPrintToChatEx(0.1, player, SplitWitch.Phrases.Modify, n, value);
					
					if (SplitWitch.Settings.Enable)
					{
						local id;
						foreach(witch in ::HelperLib.GetEntities("witch"))
						{
							if(GetPropInt(witch, "m_lifeState") != 0)
								continue;
							
							id = witch.GetEntityIndex();
							if(id in SplitWitch.Data)
								continue;
							
							SplitWitch.Data[id] <- 
							{
								GenerationMax = this.Settings.MinTimes-1
								Generation = -1
							}
							
							for(local i = SplitWitch.Settings.MaxTimes - SplitWitch.Settings.MinTimes; i > 0; i--)
							{
								if(RandomInt(1, 100) <= SplitWitch.Settings.Chance)
								{
									SplitWitch.Data[id].GenerationMax++;
								}
							}
						}
					}
					
					if (SplitWitch.Settings.MaxTimes < SplitWitch.Settings.MinTimes)
						SplitWitch.Settings.MaxTimes = SplitWitch.Settings.MinTimes;
					
					if (SplitWitch.Settings.MaxNums < SplitWitch.Settings.MinNums)
						SplitWitch.Settings.MaxNums = SplitWitch.Settings.MinNums;
					
					SplitWitch.Settings.Chance = SplitWitch.Settings.Chance.tointeger();
					
					if (SplitWitch.Settings.Chance > 100)
						SplitWitch.Settings.Chance = 100;
					else if (SplitWitch.Settings.Chance < 0)
						SplitWitch.Settings.Chance = 0;
					
					local arrlen = SplitWitch.Settings.Damage.len();
					if (arrlen <= 0)
					{
						SplitWitch.Settings.Damage <- [0.5];
						for (local i = 0; i < SplitWitch.Settings.MaxTimes; i++)
						{
							SplitWitch.Settings.Damage.append(SplitWitch.Settings.Damage[i]/2.0);
						}
					}
					else
					{
						arrlen--;
						for (local i = arrlen+1; i < SplitWitch.Settings.MaxTimes; i++)
						{
							SplitWitch.Settings.Damage.append(SplitWitch.Settings.Damage[arrlen]);
						}
					}
					
					arrlen = SplitWitch.Settings.Health.len();
					if (arrlen <= 0)
					{
						SplitWitch.Settings.Health <- [0.5];
						for (local i = 0; i < SplitWitch.Settings.MaxTimes; i++)
						{
							SplitWitch.Settings.Health.append(SplitWitch.Settings.Health[i]/2.0);
						}
					}
					else
					{
						arrlen--;
						for (local i = arrlen+1; i < SplitWitch.Settings.MaxTimes; i++)
						{
							SplitWitch.Settings.Health.append(SplitWitch.Settings.Health[arrlen]);
						}
					}
					/*
					if ("SplitWitchModels" in getroottable())
					{
						foreach(gen, value in SplitWitch.Settings.Health)
						{
							if(gen >= SplitWitch.Settings.MaxTimes)
								continue;
								
							local sum = ceil((SplitWitch.Settings.Health[gen] + SplitWitch.Settings.Damage[gen])*5);
							
							if(sum < 1)
								sum = 1;
							else if (sum > 9)
								sum = 9;
								
							SplitWitch.ModelSize[gen] <- sum;
							
							local Size = format("models/infected/hulk0%d.mdl", sum);
							if(!IsModelPrecached(Size))
								PrecacheModel(Size);
						}
					}
					*/
					return;
				}
			}
			
			PrintLib.TPrintToChatEx(0.1, player, SplitWitch.Phrases.NotFound, name);
		}
	}
	
	//Models = false
	Data = {}
	
	OnWitchSpawn = null
}

::SplitWitchEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		SplitWitch.LoadSettings();
		SplitWitch.LoadAdmins();
		SplitWitch.LoadPhrases();
		
		if(!IsModelPrecached("models/infected/witch_bride.mdl"))
			PrecacheModel("models/infected/witch_bride.mdl");
		
		/*
		if ("SplitWitchModels" in getroottable())
		{
			SplitWitch.Models = true;
			SplitWitch.ModelSize <- {}
			foreach(gen, value in SplitWitch.Settings.Health)
			{
				if(gen >= SplitWitch.Settings.MaxTimes)
					continue;
					
				local sum = ceil((SplitWitch.Settings.Health[gen] + SplitWitch.Settings.Damage[gen])*5);
				
				if(sum < 1)
					sum = 1;
				else if (sum > 9)
					sum = 9;
					
				SplitWitch.ModelSize[gen] <- sum;
				
				local Size = format("models/infected/hulk0%d.mdl", sum);
				if(!IsModelPrecached(Size))
					PrecacheModel(Size);
			}
		}
		*/
		SplitWitchEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_witch_spawn = function (params)
	{
		if(!this.Settings.Enable)
			return;
		
		if (!this.Settings.Finale && Director.IsFinale())
			return;
		
		local witchid = params.witchid;
		local Witch = EntIndexToHScript(witchid);
		if(!Witch)
			return;
		
		if(this.OnWitchSpawn)
		{
			this.OnWitchSpawn(Witch, witchid);
		}
		else if(!(witchid in this.Data))
		{
			this.Data[witchid] <- 
			{
				GenerationMax = this.Settings.MinTimes-1
				Generation = -1
			}
			
			for(local i = this.Settings.MaxTimes - this.Settings.MinTimes; i > 0; i--)
			{
				if(RandomInt(1, 100) <= this.Settings.Chance)
				{
					this.Data[witchid].GenerationMax++;
				}
			}
		}
	}.bindenv(::SplitWitch)
	
	OnGameEvent_witch_killed = function (params)
	{
		if(!this.Settings.Enable)
			return;
		
		if(!this.Settings.Finale && Director.IsFinale())
			return;
		
		local witchid = params.witchid;
		if(!(witchid in this.Data))
			return;
			
		local gene = this.Data[witchid].Generation + 1;
		local max = this.Data[witchid].GenerationMax;
		delete this.Data[witchid];
		if(gene > max)
			return;
		
		local Witch = EntIndexToHScript(witchid);
		if(!Witch)
			return;
		
		local type = 7;
		if(params.bride)
		{
			switch(this.Settings.WitchBride)
			{
				case 1:
				{
					break;
				}
				case 2:
				{
					type = 11;
					break;
				}
				default:
				{
					return;
				}
			}
		}
		
		local Attacker = "userid" in params ? GetPlayerFromUserID(params.userid) : null;
		local IsSuicide = !Attacker;
		
		local DOTable = DirectorScript.GetDirectorOptions();
		
		local WitchLimit = null;
		local cm_WitchLimit = null;
		
		if("WitchLimit" in DOTable)
			WitchLimit = DOTable.WitchLimit;
		if("cm_WitchLimit" in DOTable)
			cm_WitchLimit = DOTable.cm_WitchLimit;
		
		DOTable.WitchLimit <- 753;
		DOTable.cm_WitchLimit <- 753;
		
		local number = RandomInt(this.Settings.MinNums, this.Settings.MaxNums);
		
		local health = ceil(Witch.GetMaxHealth()*this.Settings.Health[gene]);
		if(health < 1)
			health = 1;
		
		this.OnWitchSpawn = function(Witch, WitchID)
		{
			Witch.SetHealth(health);
			
			NetProps.SetPropInt(Witch, "m_takedamage", 0);
			
			DoEntFire("!self", "RunScriptCode", "NetProps.SetPropInt(self, \"m_takedamage\", 2)", 0.1, null, Witch);
			/*
			if(this.Models)
			{
				local Size = format("models/infected/hulk0%d.mdl", this.ModelSize[gene]);
				PrecacheModel(Size);
				Witch.SetModel(Size);
			}
			*/
			this.Data[WitchID] <- 
			{
				GenerationMax = max
				Generation = gene
			}
		}.bindenv(this)
		
		while(number > 0)
		{
			number--;
			if(this.Settings.InPlace)
			{
				if(IsSuicide)
					ZSpawn({type = type});
				else
					ZSpawn({type = type, pos = Witch.GetOrigin(), ang = Witch.GetAngles()});
			}
			else
			{
				ZSpawn({type = type});
			}
		}
		
		this.OnWitchSpawn = null;
		
		if(WitchLimit == null)
		{
			if("WitchLimit" in DOTable && DOTable.WitchLimit == 753)
				delete DOTable.WitchLimit;
		}
		else
		{
			if("WitchLimit" in DOTable)
			{
				if(DOTable.WitchLimit == 753)
					DOTable.WitchLimit <- WitchLimit;
			}
			else
			{
				DOTable.WitchLimit <- WitchLimit;
			}
		}
		
		if(cm_WitchLimit == null)
		{
			if("cm_WitchLimit" in DOTable && DOTable.cm_WitchLimit == 753)
				delete DOTable.cm_WitchLimit;
		}
		else
		{
			if("cm_WitchLimit" in DOTable)
			{
				if(DOTable.cm_WitchLimit == 753)
					DOTable.cm_WitchLimit <- cm_WitchLimit;
			}
			else
			{
				DOTable.cm_WitchLimit <- cm_WitchLimit;
			}
		}
	}.bindenv(::SplitWitch)
}

__CollectEventCallbacks(::SplitWitchEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnGiveDamage.Witch.SplitWitch <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!this.Settings.Enable)
		return;
	
	if(!Damage)
		return;
	if(!DamageType)
		return;
		
	if(AttackerID in this.Data)
	{
		local gene = this.Data[AttackerID].Generation;
		if(gene in this.Settings.Damage)
		{
			damagetable.DamageDone *= this.Settings.Damage[gene];
		}
	}
}.bindenv(::SplitWitch)

::EventLib.OnChatTriggers.Player.SplitWitch <- function(Player, PlayerID, args, length, text)
{
	if (args[0].tolower() == "sw" || args[0].tolower() == "spw")
	{
		if (!HelperLib.IsIDInList(Player, SplitWitch.AdminList))
		{
			PrintLib.TPrintToChatEx(0.1, Player, SplitWitch.Phrases.AdminsOnly);
			return;
		}
			
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Split Witch" + "\x01" + ": Usage: sw <setting's name> <new value>");
				break;
			}
			case 2:
			{
				if (args[1].tolower() == "list")
					SplitWitch.Command.List(Player);
				else
					SplitWitch.Command.LookUp(Player, args[1]);
				break;
			}
			default:
			{
				SplitWitch.Command.Modify(Player, args[1], args[2]);
				break;
			}
		}
	}
}