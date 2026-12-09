/*
	Split Spitter by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnChatTriggers");
IncludeScript("EventLib/OnGiveDamage");

::SplitSpitter <-
{
	Phrases = 
	{
		AdminsOnly = //Copy from SourceMod
		{
			english = "{orange}Split Spitter{default}: Only Admins have access to this command."
			tchinese = "{orange}Split Spitter{default}: 你無權使用該指令"
			schinese = "{orange}Split Spitter{default}: 你无权使用该指令"
			koreana = "{orange}Split Spitter{default}: 당신은 이 명령을 사용할 권한이 없습니다"
			japanese = "{orange}Split Spitter{default}: このコマンドにアクセスする権限がありません"
			russian = "{orange}Split Spitter{default}: У вас нет доступа к этой команде"
			vietnamese = "{orange}Split Spitter{default}: Bạn không có quyền sử dụng lệnh này"
		}
		Modify =
		{
			english = "{orange}Split Spitter{default}: Modified \"%s\" to \"%s\"."
			tchinese = "{orange}Split Spitter{default}: \"%s\" 已變更為 \"%s\""
			schinese = "{orange}Split Spitter{default}: \"%s\" 已变更为 \"%s\""
		}
		NotFound =
		{
			english = "{orange}Split Spitter{default}: Failed! Unable to find \"%s\" in settings."
			tchinese = "{orange}Split Spitter{default}: 失敗! 在設定中找不到 \"%s\""
			schinese = "{orange}Split Spitter{default}: 失败! 在设定中找不到 \"%s\""
		}
		LookUp =
		{
			english = "{orange}Split Spitter{default}: Current setting value of \"%s\" is \"%s\"."
			tchinese = "{orange}Split Spitter{default}: 目前 \"%s\" 的值為 \"%s\""
			schinese = "{orange}Split Spitter{default}: 目前 \"%s\" 的值为 \"%s\""
		}
		List = 
		{
			english = "{orange}List of Split Spitter settings{default}:"
			tchinese = "{orange}Split Spitter 設定列表{default}:"
			schinese = "{orange}Split Spitter 设定列表{default}:"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/SplitSpitter");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/SplitSpitter", Phrases);
		}
		else 
		{
			foreach(name, lan in Table)
			{
				if(name in SplitSpitter.Phrases)
				{
					SplitSpitter.Phrases[name].clear();
					
					foreach(lang, phrase in lan)
					{
						if(phrase == "")
							continue;
						else
							SplitSpitter.Phrases[name][lang] <- phrase;
					}
				}
			}
		}
		
		local StringReplace = ::HelperLib.StringReplace.bindenv(::HelperLib);
		
		foreach(name, lan in SplitSpitter.Phrases)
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
		local table = HelperLib.LoadList("SplitSpitter/admins.txt");
		
		if (table == null)
		{
			table = {};
			if(IsDedicatedServer())
			{
				StringToFile("SplitSpitter/admins.txt", "\n");
			}
			else
			{
				TimerLib.AddTimer(1.0, function()
				{
					local player = GetListenServerHost();
					if(!player)
						return true;
					
					StringToFile("SplitSpitter/admins.txt", player.GetNetworkIDString() + " //" + player.GetPlayerName());
					SplitSpitter.LoadAdmins();
					
					return false;
				}, null, TIMER_REPEAT);
				
				return;
			}
		}
		
		SplitSpitter.AdminList <- table;
		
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
		local Table = HelperLib.LoadTable("SplitSpitter/Settings");
		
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
			HelperLib.SaveTable("SplitSpitter/Settings.tbl", {}, Array);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in SplitSpitter.Settings)
				{
					SplitSpitter.Settings[setting] = val;
				}
			}
		}
		
		if (SplitSpitter.Settings.MaxTimes < SplitSpitter.Settings.MinTimes)
			SplitSpitter.Settings.MaxTimes = SplitSpitter.Settings.MinTimes;
		
		if (SplitSpitter.Settings.MaxNums < SplitSpitter.Settings.MinNums)
			SplitSpitter.Settings.MaxNums = SplitSpitter.Settings.MinNums;
			
		SplitSpitter.Settings.Chance = SplitSpitter.Settings.Chance.tointeger();
		
		if (SplitSpitter.Settings.Chance > 100)
			SplitSpitter.Settings.Chance = 100;
		else if (SplitSpitter.Settings.Chance < 0)
			SplitSpitter.Settings.Chance = 0;
		
		local arrlen = SplitSpitter.Settings.Damage.len();
		if (arrlen <= 0)
		{
			SplitSpitter.Settings.Damage <- [0.5];
			for (local i = 0; i < SplitSpitter.Settings.MaxTimes; i++)
			{
				SplitSpitter.Settings.Damage.append(SplitSpitter.Settings.Damage[i]/2.0);
			}
		}
		else
		{
			arrlen--;
			for (local i = arrlen+1; i < SplitSpitter.Settings.MaxTimes; i++)
			{
				SplitSpitter.Settings.Damage.append(SplitSpitter.Settings.Damage[arrlen]);
			}
		}
		
		arrlen = SplitSpitter.Settings.Health.len();
		if (arrlen <= 0)
		{
			SplitSpitter.Settings.Health <- [0.5];
			for (local i = 0; i < SplitSpitter.Settings.MaxTimes; i++)
			{
				SplitSpitter.Settings.Health.append(SplitSpitter.Settings.Health[i]/2.0);
			}
		}
		else
		{
			arrlen--;
			for (local i = arrlen+1; i < SplitSpitter.Settings.MaxTimes; i++)
			{
				SplitSpitter.Settings.Health.append(SplitSpitter.Settings.Health[arrlen]);
			}
		}
		
		delete LoadSettings;
	}
	
	Command = 
	{
		List = function (player)
		{
			PrintLib.TPrintToChatEx(0.1, player, SplitSpitter.Phrases.List);
			
			foreach (n, val in SplitSpitter.Settings)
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
			foreach (n, val in SplitSpitter.Settings)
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
					
					PrintLib.TPrintToChatEx(0.1, player, SplitSpitter.Phrases.LookUp, n, val.tostring());
					return;
				}
			}
			
			PrintLib.TPrintToChatEx(0.1, player, SplitSpitter.Phrases.NotFound, name);
		}
		
		Modify = function (player, name, value)
		{
			foreach (n, val in SplitSpitter.Settings)
			{
				if (name.tolower() == n.tolower())
				{
					if (typeof (val) == "array")
					{
						SplitSpitter.Settings[n] <- [];
						
						local temp = split(value, ",");
						foreach(i, num in temp)
						{
							if (num != "" || num != " ")
								SplitSpitter.Settings[n].append(num.tofloat());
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
						
						SplitSpitter.Settings[n] = temp;
					}
					
					local Table = HelperLib.LoadTable("SplitSpitter/Settings");
					Table[n] <- SplitSpitter.Settings[n];
					
					local FileText = FileToString("SplitSpitter/Settings.tbl");
					local NewText;
					if (typeof (val) == "array")
						NewText = FileText.slice(0, FileText.find(n)) + n + " = [" + HelperLib.StringReplace(value, ",", " ") + FileText.slice(FileText.find("]", FileText.find(n)), FileText.len());
					else
						NewText = FileText.slice(0, FileText.find(n)) + n + " = " + value + FileText.slice(FileText.find("\n", FileText.find(n)), FileText.len());
					StringToFile("SplitSpitter/Settings.tbl", NewText);
					
					PrintLib.TPrintToChatEx(0.1, player, SplitSpitter.Phrases.Modify, n, value);
					
					if (SplitSpitter.Settings.Enable)
					{
						local id;
						foreach(player in ::HelperLib.GetSpitters())
						{
							if(player.IsDead() || player.IsDying())
								continue;
							
							id = player.GetPlayerUserId();
							if(id in SplitSpitter.Data)
								continue;
							
							SplitSpitter.Data[id] <- 
							{
								GenerationMax = this.Settings.MinTimes-1
								Generation = -1
							}
							
							for(local i = SplitSpitter.Settings.MaxTimes - SplitSpitter.Settings.MinTimes; i > 0; i--)
							{
								if(RandomInt(1, 100) <= SplitSpitter.Settings.Chance)
								{
									SplitSpitter.Data[id].GenerationMax++;
								}
							}
						}
					}
					
					if (SplitSpitter.Settings.MaxTimes < SplitSpitter.Settings.MinTimes)
						SplitSpitter.Settings.MaxTimes = SplitSpitter.Settings.MinTimes;
					
					if (SplitSpitter.Settings.MaxNums < SplitSpitter.Settings.MinNums)
						SplitSpitter.Settings.MaxNums = SplitSpitter.Settings.MinNums;
						
					SplitSpitter.Settings.Chance = SplitSpitter.Settings.Chance.tointeger();
					
					if (SplitSpitter.Settings.Chance > 100)
						SplitSpitter.Settings.Chance = 100;
					else if (SplitSpitter.Settings.Chance < 0)
						SplitSpitter.Settings.Chance = 0;
					
					local arrlen = SplitSpitter.Settings.Damage.len();
					if (arrlen <= 0)
					{
						SplitSpitter.Settings.Damage <- [0.5];
						for (local i = 0; i < SplitSpitter.Settings.MaxTimes; i++)
						{
							SplitSpitter.Settings.Damage.append(SplitSpitter.Settings.Damage[i]/2.0);
						}
					}
					else
					{
						arrlen--;
						for (local i = arrlen+1; i < SplitSpitter.Settings.MaxTimes; i++)
						{
							SplitSpitter.Settings.Damage.append(SplitSpitter.Settings.Damage[arrlen]);
						}
					}
					
					arrlen = SplitSpitter.Settings.Health.len();
					if (arrlen <= 0)
					{
						SplitSpitter.Settings.Health <- [0.5];
						for (local i = 0; i < SplitSpitter.Settings.MaxTimes; i++)
						{
							SplitSpitter.Settings.Health.append(SplitSpitter.Settings.Health[i]/2.0);
						}
					}
					else
					{
						arrlen--;
						for (local i = arrlen+1; i < SplitSpitter.Settings.MaxTimes; i++)
						{
							SplitSpitter.Settings.Health.append(SplitSpitter.Settings.Health[arrlen]);
						}
					}
					/*
					if ("SplitSpitterModels" in getroottable())
					{
						foreach(gen, value in SplitSpitter.Settings.Health)
						{
							if(gen >= SplitSpitter.Settings.MaxTimes)
								continue;
								
							local sum = ceil((SplitSpitter.Settings.Health[gen] + SplitSpitter.Settings.Damage[gen])*5);
							
							if(sum < 1)
								sum = 1;
							else if (sum > 9)
								sum = 9;
								
							SplitSpitter.ModelSize[gen] <- sum;
							
							local Size = format("models/infected/hulk0%d.mdl", sum);
							if(!IsModelPrecached(Size))
								PrecacheModel(Size);
						}
					}
					*/
					return;
				}
			}
			
			PrintLib.TPrintToChatEx(0.1, player, SplitSpitter.Phrases.NotFound, name);
		}
	}
	
	//Models = false
	Data = {}
	
	OnSpitterSpawn = null
}

::SplitSpitterEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		SplitSpitter.LoadSettings();
		SplitSpitter.LoadAdmins();
		SplitSpitter.LoadPhrases();
		
		/*
		if ("SplitSpitterModels" in getroottable())
		{
			SplitSpitter.Models = true;
			SplitSpitter.ModelSize <- {}
			foreach(gen, value in SplitSpitter.Settings.Health)
			{
				if(gen >= SplitSpitter.Settings.MaxTimes)
					continue;
					
				local sum = ceil((SplitSpitter.Settings.Health[gen] + SplitSpitter.Settings.Damage[gen])*5);
				
				if(sum < 1)
					sum = 1;
				else if (sum > 9)
					sum = 9;
					
				SplitSpitter.ModelSize[gen] <- sum;
				
				local Size = format("models/infected/hulk0%d.mdl", sum);
				if(!IsModelPrecached(Size))
					PrecacheModel(Size);
			}
		}
		*/
		SplitSpitterEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_player_spawn = function (params)
	{
		if(!this.Settings.Enable)
			return;
		
		if (!this.Settings.Finale && Director.IsFinale())
			return;
		
		local userid = params.userid;
		local Player = GetPlayerFromUserID(userid);
		if(!Player)
			return;
		if(Player.GetZombieType() != 4)
			return;
		
		if(this.OnSpitterSpawn)
		{
			this.OnSpitterSpawn(Player, userid);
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
	}.bindenv(::SplitSpitter)
	
	OnGameEvent_player_death = function (params)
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
		if(Player.GetZombieType() != 4)
			return;
		
		local Attacker = "attacker" in params ? GetPlayerFromUserID(params.attacker) : null;
		local IsSuicide = !Attacker || Attacker == Player;
		
		local DOTable = DirectorScript.GetDirectorOptions();
		
		local MaxSpecials = null;
		local cm_MaxSpecials = null;
		
		if("MaxSpecials" in DOTable)
			MaxSpecials = DOTable.MaxSpecials;
		if("cm_MaxSpecials" in DOTable)
			cm_MaxSpecials = DOTable.cm_MaxSpecials;
		
		DOTable.MaxSpecials <- 753;
		DOTable.cm_MaxSpecials <- 753;
		
		local number = RandomInt(this.Settings.MinNums, this.Settings.MaxNums);
		local maxnumber = MaxClients - ::HelperLib.GetPlayers().len();
		if(number > maxnumber)
			number = maxnumber;
		
		local health = ceil(Player.GetMaxHealth()*this.Settings.Health[gene]);
		if(health < 1)
			health = 1;
		
		this.OnSpitterSpawn = function(Spitter, SpitterID)
		{
			Spitter.SetHealth(health);
			/*
			if(this.Models)
			{
				local Size = format("models/infected/hulk0%d.mdl", this.ModelSize[gene]);
				PrecacheModel(Size);
				Spitter.SetModel(Size);
			}
			*/
			this.Data[SpitterID] <- 
			{
				GenerationMax = max
				Generation = gene
			}
		}.bindenv(this)
		
		while(number > 0)
		{
			number--;
			if(IsSuicide)
				ZSpawn({type = 4});
			else
				ZSpawn({type = 4, pos = Player.GetOrigin(), ang = Player.GetAngles()});
		}
		
		this.OnSpitterSpawn = null;
		
		if(MaxSpecials == null)
		{
			if("MaxSpecials" in DOTable && DOTable.MaxSpecials == 753)
				delete DOTable.MaxSpecials;
		}
		else
		{
			if("MaxSpecials" in DOTable)
			{
				if(DOTable.MaxSpecials == 753)
					DOTable.MaxSpecials <- MaxSpecials;
			}
			else
			{
				DOTable.MaxSpecials <- MaxSpecials;
			}
		}
		
		if(cm_MaxSpecials == null)
		{
			if("cm_MaxSpecials" in DOTable && DOTable.cm_MaxSpecials == 753)
				delete DOTable.cm_MaxSpecials;
		}
		else
		{
			if("cm_MaxSpecials" in DOTable)
			{
				if(DOTable.cm_MaxSpecials == 753)
					DOTable.cm_MaxSpecials <- cm_MaxSpecials;
			}
			else
			{
				DOTable.cm_MaxSpecials <- cm_MaxSpecials;
			}
		}
	}.bindenv(::SplitSpitter)
}

__CollectEventCallbacks(::SplitSpitterEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnGiveDamage.Boomer.SplitSpitter <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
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
}.bindenv(::SplitSpitter)

::EventLib.OnChatTriggers.Player.SplitSpitter <- function(Player, PlayerID, args, length, text)
{
	if (args[0].tolower() == "ssp" || args[0].tolower() == "spsp")
	{
		if (!HelperLib.IsIDInList(Player, SplitSpitter.AdminList))
		{
			PrintLib.TPrintToChatEx(0.1, Player, SplitSpitter.Phrases.AdminsOnly);
			return;
		}
			
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Split Spitter" + "\x01" + ": Usage: ssp <setting's name> <new value>");
				break;
			}
			case 2:
			{
				if (args[1].tolower() == "list")
					SplitSpitter.Command.List(Player);
				else
					SplitSpitter.Command.LookUp(Player, args[1]);
				break;
			}
			default:
			{
				SplitSpitter.Command.Modify(Player, args[1], args[2]);
				break;
			}
		}
	}
}