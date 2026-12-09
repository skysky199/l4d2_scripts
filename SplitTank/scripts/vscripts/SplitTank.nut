/*
	Split Tank by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnChatTriggers");
IncludeScript("EventLib/OnGiveDamage");

::SplitTank <-
{
	Phrases = 
	{
		AdminsOnly = //Copy from SourceMod
		{
			english = "{orange}Split Tank{default}: Only Admins have access to this command."
			tchinese = "{orange}Split Tank{default}: 你無權使用該指令"
			schinese = "{orange}Split Tank{default}: 你无权使用该指令"
			koreana = "{orange}Split Tank{default}: 당신은 이 명령을 사용할 권한이 없습니다"
			japanese = "{orange}Split Tank{default}: このコマンドにアクセスする権限がありません"
			russian = "{orange}Split Tank{default}: У вас нет доступа к этой команде"
			vietnamese = "{orange}Split Tank{default}: Bạn không có quyền sử dụng lệnh này"
		}
		Modify =
		{
			english = "{orange}Split Tank{default}: Modified \"%s\" to \"%s\"."
			tchinese = "{orange}Split Tank{default}: \"%s\" 已變更為 \"%s\""
			schinese = "{orange}Split Tank{default}: \"%s\" 已变更为 \"%s\""
		}
		NotFound =
		{
			english = "{orange}Split Tank{default}: Failed! Unable to find \"%s\" in settings."
			tchinese = "{orange}Split Tank{default}: 失敗! 在設定中找不到 \"%s\""
			schinese = "{orange}Split Tank{default}: 失败! 在设定中找不到 \"%s\""
		}
		LookUp =
		{
			english = "{orange}Split Tank{default}: Current setting value of \"%s\" is \"%s\"."
			tchinese = "{orange}Split Tank{default}: 目前 \"%s\" 的值為 \"%s\""
			schinese = "{orange}Split Tank{default}: 目前 \"%s\" 的值为 \"%s\""
		}
		List = 
		{
			english = "{orange}List of Split Tank settings{default}:"
			tchinese = "{orange}Split Tank 設定列表{default}:"
			schinese = "{orange}Split Tank 设定列表{default}:"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/SplitTank");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/SplitTank", Phrases);
		}
		else 
		{
			foreach(name, lan in Table)
			{
				if(name in SplitTank.Phrases)
				{
					SplitTank.Phrases[name].clear();
					
					foreach(lang, phrase in lan)
					{
						if(phrase == "")
							continue;
						else
							SplitTank.Phrases[name][lang] <- phrase;
					}
				}
			}
		}
		
		local StringReplace = ::HelperLib.StringReplace.bindenv(::HelperLib);
		
		foreach(name, lan in SplitTank.Phrases)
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
		local table = HelperLib.LoadList("SplitTank/admins.txt");
		
		if(table == null)
		{
			table = {};
			if(IsDedicatedServer())
			{
				StringToFile("SplitTank/admins.txt", "\n");
			}
			else
			{
				TimerLib.AddTimer(1.0, function()
				{
					local player = GetListenServerHost();
					if(!player)
						return true;
					
					StringToFile("SplitTank/admins.txt", player.GetNetworkIDString() + " //" + player.GetPlayerName());
					SplitTank.LoadAdmins();
					
					return false;
				}, null, TIMER_REPEAT);
				
				return;
			}
		}
		
		SplitTank.AdminList <- table;
		
		delete LoadAdmins;
	}
	
	Settings = 
	{
		Enable = true
		Finale = false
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
		local Table = HelperLib.LoadTable("SplitTank/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Enable = true"
				"Finale = false"
				"MaxTimes = 2"
				"MinTimes = 2"
				"Chance = 100"
				"MaxNums = 2"
				"MinNums = 2"
				"Health = [0.5 0.25]"
				"Damage = [0.5 0.25]"
			]
			HelperLib.SaveTable("SplitTank/Settings.tbl", {}, Array);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in SplitTank.Settings)
				{
					SplitTank.Settings[setting] = val;
				}
			}
		}
		
		if (SplitTank.Settings.MaxTimes < SplitTank.Settings.MinTimes)
			SplitTank.Settings.MaxTimes = SplitTank.Settings.MinTimes;
		
		if (SplitTank.Settings.MaxNums < SplitTank.Settings.MinNums)
			SplitTank.Settings.MaxNums = SplitTank.Settings.MinNums;
			
		SplitTank.Settings.Chance = SplitTank.Settings.Chance.tointeger();
		
		if (SplitTank.Settings.Chance > 100)
			SplitTank.Settings.Chance = 100;
		else if (SplitTank.Settings.Chance < 0)
			SplitTank.Settings.Chance = 0;
		
		local arrlen = SplitTank.Settings.Damage.len();
		if (arrlen <= 0)
		{
			SplitTank.Settings.Damage <- [0.5];
			for (local i = 0; i < SplitTank.Settings.MaxTimes; i++)
			{
				SplitTank.Settings.Damage.append(SplitTank.Settings.Damage[i]/2.0);
			}
		}
		else
		{
			arrlen--;
			for (local i = arrlen+1; i < SplitTank.Settings.MaxTimes; i++)
			{
				SplitTank.Settings.Damage.append(SplitTank.Settings.Damage[arrlen]);
			}
		}
		
		arrlen = SplitTank.Settings.Health.len();
		if (arrlen <= 0)
		{
			SplitTank.Settings.Health <- [0.5];
			for (local i = 0; i < SplitTank.Settings.MaxTimes; i++)
			{
				SplitTank.Settings.Health.append(SplitTank.Settings.Health[i]/2.0);
			}
		}
		else
		{
			arrlen--;
			for (local i = arrlen+1; i < SplitTank.Settings.MaxTimes; i++)
			{
				SplitTank.Settings.Health.append(SplitTank.Settings.Health[arrlen]);
			}
		}
		
		delete LoadSettings;
	}
	
	Command = 
	{
		List = function (player)
		{
			PrintLib.TPrintToChatEx(0.1, player, SplitTank.Phrases.List);
			
			foreach (n, val in SplitTank.Settings)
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
			foreach (n, val in SplitTank.Settings)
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
					
					PrintLib.TPrintToChatEx(0.1, player, SplitTank.Phrases.LookUp, n, val.tostring());
					return;
				}
			}
			
			PrintLib.TPrintToChatEx(0.1, player, SplitTank.Phrases.NotFound, name);
		}
		
		Modify = function (player, name, value)
		{
			foreach (n, val in SplitTank.Settings)
			{
				if (name.tolower() == n.tolower())
				{
					if (typeof (val) == "array")
					{
						SplitTank.Settings[n] <- [];
						
						local temp = split(value, ",");
						foreach(i, num in temp)
						{
							if (num != "" || num != " ")
								SplitTank.Settings[n].append(num.tofloat());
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
						
						SplitTank.Settings[n] = temp;
					}
					
					local Table = HelperLib.LoadTable("SplitTank/Settings");
					Table[n] <- SplitTank.Settings[n];
					
					local FileText = FileToString("SplitTank/Settings.tbl");
					local NewText;
					if (typeof (val) == "array")
						NewText = FileText.slice(0, FileText.find(n)) + n + " = [" + HelperLib.StringReplace(value, ",", " ") + FileText.slice(FileText.find("]", FileText.find(n)), FileText.len());
					else
						NewText = FileText.slice(0, FileText.find(n)) + n + " = " + value + FileText.slice(FileText.find("\n", FileText.find(n)), FileText.len());
					StringToFile("SplitTank/Settings.tbl", NewText);
					
					PrintLib.TPrintToChatEx(0.1, player, SplitTank.Phrases.Modify, n, value);
					
					if(SplitTank.Settings.Enable)
					{
						local id;
						foreach(player in ::HelperLib.GetTanks())
						{
							if(player.IsDead() || player.IsDying())
								continue;
							
							id = player.GetPlayerUserId();
							if(id in SplitTank.Data)
								continue;
							
							SplitTank.Data[id] <- 
							{
								GenerationMax = this.Settings.MinTimes-1
								Generation = -1
							}
							
							for(local i = SplitTank.Settings.MaxTimes - SplitTank.Settings.MinTimes; i > 0; i--)
							{
								if(RandomInt(1, 100) <= SplitTank.Settings.Chance)
								{
									SplitTank.Data[id].GenerationMax++;
								}
							}
						}
					}
					
					if(SplitTank.Settings.MaxTimes < SplitTank.Settings.MinTimes)
						SplitTank.Settings.MaxTimes = SplitTank.Settings.MinTimes;
					
					if(SplitTank.Settings.MaxNums < SplitTank.Settings.MinNums)
						SplitTank.Settings.MaxNums = SplitTank.Settings.MinNums;
						
					SplitTank.Settings.Chance = SplitTank.Settings.Chance.tointeger();
					
					if(SplitTank.Settings.Chance > 100)
						SplitTank.Settings.Chance = 100;
					else if (SplitTank.Settings.Chance < 0)
						SplitTank.Settings.Chance = 0;
					
					local arrlen = SplitTank.Settings.Damage.len();
					if(arrlen <= 0)
					{
						SplitTank.Settings.Damage <- [0.5];
						for(local i = 0; i < SplitTank.Settings.MaxTimes; i++)
						{
							SplitTank.Settings.Damage.append(SplitTank.Settings.Damage[i]/2.0);
						}
					}
					else
					{
						arrlen--;
						for(local i = arrlen+1; i < SplitTank.Settings.MaxTimes; i++)
						{
							SplitTank.Settings.Damage.append(SplitTank.Settings.Damage[arrlen]);
						}
					}
					
					arrlen = SplitTank.Settings.Health.len();
					if(arrlen <= 0)
					{
						SplitTank.Settings.Health <- [0.5];
						for (local i = 0; i < SplitTank.Settings.MaxTimes; i++)
						{
							SplitTank.Settings.Health.append(SplitTank.Settings.Health[i]/2.0);
						}
					}
					else
					{
						arrlen--;
						for (local i = arrlen+1; i < SplitTank.Settings.MaxTimes; i++)
						{
							SplitTank.Settings.Health.append(SplitTank.Settings.Health[arrlen]);
						}
					}
					
					if("SplitTankModels" in getroottable())
					{
						foreach(gen, value in SplitTank.Settings.Health)
						{
							if(gen >= SplitTank.Settings.MaxTimes)
								continue;
								
							local sum = ceil((SplitTank.Settings.Health[gen] + SplitTank.Settings.Damage[gen])*5);
							
							if(sum < 1)
								sum = 1;
							else if (sum > 9)
								sum = 9;
								
							SplitTank.ModelSize[gen] <- sum;
							
							local Size = format("models/infected/hulk0%d.mdl", sum);
							if(!IsModelPrecached(Size))
								PrecacheModel(Size);
						}
					}
					
					return;
				}
			}
			
			PrintLib.TPrintToChatEx(0.1, player, SplitTank.Phrases.NotFound, name);
		}
	}
	
	Models = false
	Data = {}
	
	OnTankSpawn = null
}

::SplitTankEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		SplitTank.LoadSettings();
		SplitTank.LoadAdmins();
		SplitTank.LoadPhrases();
		
		if("SplitTankModels" in getroottable())
		{
			SplitTank.Models = true;
			SplitTank.ModelSize <- {}
			foreach(gen, value in SplitTank.Settings.Health)
			{
				if(gen >= SplitTank.Settings.MaxTimes)
					continue;
					
				local sum = ceil((SplitTank.Settings.Health[gen] + SplitTank.Settings.Damage[gen])*5);
				
				if(sum < 1)
					sum = 1;
				else if (sum > 9)
					sum = 9;
					
				SplitTank.ModelSize[gen] <- sum;
				
				local Size = format("models/infected/hulk0%d.mdl", sum);
				if(!IsModelPrecached(Size))
					PrecacheModel(Size);
			}
		}
		
		SplitTankEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_tank_spawn = function (params)
	{
		if(!this.Settings.Enable)
			return;
		
		if (!this.Settings.Finale && Director.IsFinale())
			return;
		
		local userid = params.userid;
		local Player = GetPlayerFromUserID(userid);
		if (!Player)
			return;
		
		if(this.OnTankSpawn)
		{
			this.OnTankSpawn(Player, userid);
		}
		else if(!(userid in this.Data))
		{
			this.Data[userid] <- 
			{
				GenerationMax = this.Settings.MinTimes-1
				Generation = -1
			}
			
			for(local i = this.Settings.MaxTimes - this.Settings.MinTimes; i > 0; i--)
			{
				if(RandomInt(1, 100) <= this.Settings.Chance)
				{
					this.Data[userid].GenerationMax++;
				}
			}
		}
	}.bindenv(::SplitTank)
	
	OnGameEvent_tank_killed = function (params)
	{
		if(!this.Settings.Enable)
			return;
		
		if(!this.Settings.Finale && Director.IsFinale())
			return;
		if(!("userid" in params))
			return;
		
		local userid = params.userid;
		if(!(userid in this.Data))
			return;
			
		local gene = this.Data[userid].Generation + 1;
		local max = this.Data[userid].GenerationMax;
		delete this.Data[userid];
		if(gene > max)
			return;
		
		local Player = GetPlayerFromUserID(userid);
		if(!Player)
			return;
		
		local Attacker = "attacker" in params ? GetPlayerFromUserID(params.attacker) : null;
		local IsSuicide = !Attacker || Attacker == Player;
		
		local DOTable = DirectorScript.GetDirectorOptions();
		
		local TankLimit = null;
		local cm_TankLimit = null;
		
		if("TankLimit" in DOTable)
			TankLimit = DOTable.TankLimit;
		if("cm_TankLimit" in DOTable)
			cm_TankLimit = DOTable.cm_TankLimit;
		
		DOTable.TankLimit <- 753;
		DOTable.cm_TankLimit <- 753;
		
		local number = RandomInt(this.Settings.MinNums, this.Settings.MaxNums);
		local maxnumber = MaxClients - ::HelperLib.GetPlayers().len();
		if(number > maxnumber)
			number = maxnumber;
		
		local health = ceil(Player.GetMaxHealth()*this.Settings.Health[gene]);
		if(health < 1)
			health = 1;
		
		this.OnTankSpawn = function(Tank, TankID)
		{
			Tank.SetHealth(health);
			if(this.Models)
			{
				local Size = format("models/infected/hulk0%d.mdl", this.ModelSize[gene]);
				PrecacheModel(Size);
				Tank.SetModel(Size);
			}
			
			this.Data[TankID] <- 
			{
				GenerationMax = max
				Generation = gene
			}
		}.bindenv(this)
		
		while(number > 0)
		{
			number--;
			if(IsSuicide)
				ZSpawn({type = 8});
			else
				ZSpawn({type = 8, pos = Player.GetOrigin(), ang = Player.GetAngles()});
		}
		
		this.OnTankSpawn = null;
		
		if(TankLimit == null)
		{
			if("TankLimit" in DOTable && DOTable.TankLimit == 753)
				delete DOTable.TankLimit;
		}
		else
		{
			if("TankLimit" in DOTable)
			{
				if(DOTable.TankLimit == 753)
					DOTable.TankLimit <- TankLimit;
			}
			else
			{
				DOTable.TankLimit <- TankLimit;
			}
		}
		
		if(cm_TankLimit == null)
		{
			if("cm_TankLimit" in DOTable && DOTable.cm_TankLimit == 753)
				delete DOTable.cm_TankLimit;
		}
		else
		{
			if("cm_TankLimit" in DOTable)
			{
				if(DOTable.cm_TankLimit == 753)
					DOTable.cm_TankLimit <- cm_TankLimit;
			}
			else
			{
				DOTable.cm_TankLimit <- cm_TankLimit;
			}
		}
	}.bindenv(::SplitTank)
}

__CollectEventCallbacks(::SplitTankEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnGiveDamage.Tank.SplitTank <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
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
}.bindenv(::SplitTank)

::EventLib.OnChatTriggers.Player.SplitTank <- function(Player, PlayerID, args, length, text)
{
	if (args[0].tolower() == "st" || args[0].tolower() == "spt")
	{
		if (!HelperLib.IsIDInList(Player, SplitTank.AdminList))
		{
			PrintLib.TPrintToChatEx(0.1, Player, SplitTank.Phrases.AdminsOnly);
			return;
		}
			
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Split Tank" + "\x01" + ": Usage: st <setting's name> <new value>");
				break;
			}
			case 2:
			{
				if (args[1].tolower() == "list")
					SplitTank.Command.List(Player);
				else
					SplitTank.Command.LookUp(Player, args[1]);
				break;
			}
			default:
			{
				SplitTank.Command.Modify(Player, args[1], args[2]);
				break;
			}
		}
	}
}