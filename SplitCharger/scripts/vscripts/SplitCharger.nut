/*
	Split Charger by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnChatTriggers");
IncludeScript("EventLib/OnGiveDamage");

::SplitCharger <-
{
	Phrases = 
	{
		AdminsOnly = //Copy from SourceMod
		{
			english = "{orange}Split Charger{default}: Only Admins have access to this command."
			tchinese = "{orange}Split Charger{default}: 你無權使用該指令"
			schinese = "{orange}Split Charger{default}: 你无权使用该指令"
			koreana = "{orange}Split Charger{default}: 당신은 이 명령을 사용할 권한이 없습니다"
			japanese = "{orange}Split Charger{default}: このコマンドにアクセスする権限がありません"
			russian = "{orange}Split Charger{default}: У вас нет доступа к этой команде"
			vietnamese = "{orange}Split Charger{default}: Bạn không có quyền sử dụng lệnh này"
		}
		Modify =
		{
			english = "{orange}Split Charger{default}: Modified \"%s\" to \"%s\"."
			tchinese = "{orange}Split Charger{default}: \"%s\" 已變更為 \"%s\""
			schinese = "{orange}Split Charger{default}: \"%s\" 已变更为 \"%s\""
		}
		NotFound =
		{
			english = "{orange}Split Charger{default}: Failed! Unable to find \"%s\" in settings."
			tchinese = "{orange}Split Charger{default}: 失敗! 在設定中找不到 \"%s\""
			schinese = "{orange}Split Charger{default}: 失败! 在设定中找不到 \"%s\""
		}
		LookUp =
		{
			english = "{orange}Split Charger{default}: Current setting value of \"%s\" is \"%s\"."
			tchinese = "{orange}Split Charger{default}: 目前 \"%s\" 的值為 \"%s\""
			schinese = "{orange}Split Charger{default}: 目前 \"%s\" 的值为 \"%s\""
		}
		List = 
		{
			english = "{orange}List of Split Charger settings{default}:"
			tchinese = "{orange}Split Charger 設定列表{default}:"
			schinese = "{orange}Split Charger 设定列表{default}:"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/SplitCharger");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/SplitCharger", Phrases);
		}
		else 
		{
			foreach(name, lan in Table)
			{
				if(name in SplitCharger.Phrases)
				{
					SplitCharger.Phrases[name].clear();
					
					foreach(lang, phrase in lan)
					{
						if(phrase == "")
							continue;
						else
							SplitCharger.Phrases[name][lang] <- phrase;
					}
				}
			}
		}
		
		local StringReplace = ::HelperLib.StringReplace.bindenv(::HelperLib);
		
		foreach(name, lan in SplitCharger.Phrases)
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
		local table = HelperLib.LoadList("SplitCharger/admins.txt");
		
		if (table == null)
		{
			table = {};
			if(IsDedicatedServer())
			{
				StringToFile("SplitCharger/admins.txt", "\n");
			}
			else
			{
				TimerLib.AddTimer(1.0, function()
				{
					local player = GetListenServerHost();
					if(!player)
						return true;
					
					StringToFile("SplitCharger/admins.txt", player.GetNetworkIDString() + " //" + player.GetPlayerName());
					SplitCharger.LoadAdmins();
					
					return false;
				}, null, TIMER_REPEAT);
				
				return;
			}
		}
		
		SplitCharger.AdminList <- table;
		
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
		local Table = HelperLib.LoadTable("SplitCharger/Settings");
		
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
			HelperLib.SaveTable("SplitCharger/Settings.tbl", {}, Array);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in SplitCharger.Settings)
				{
					SplitCharger.Settings[setting] = val;
				}
			}
		}
		
		if (SplitCharger.Settings.MaxTimes < SplitCharger.Settings.MinTimes)
			SplitCharger.Settings.MaxTimes = SplitCharger.Settings.MinTimes;
		
		if (SplitCharger.Settings.MaxNums < SplitCharger.Settings.MinNums)
			SplitCharger.Settings.MaxNums = SplitCharger.Settings.MinNums;
		
		SplitCharger.Settings.Chance = SplitCharger.Settings.Chance.tointeger();
		
		if (SplitCharger.Settings.Chance > 100)
			SplitCharger.Settings.Chance = 100;
		else if (SplitCharger.Settings.Chance < 0)
			SplitCharger.Settings.Chance = 0;
		
		local arrlen = SplitCharger.Settings.Damage.len();
		if (arrlen <= 0)
		{
			SplitCharger.Settings.Damage <- [0.5];
			for (local i = 0; i < SplitCharger.Settings.MaxTimes; i++)
			{
				SplitCharger.Settings.Damage.append(SplitCharger.Settings.Damage[i]/2.0);
			}
		}
		else
		{
			arrlen--;
			for (local i = arrlen+1; i < SplitCharger.Settings.MaxTimes; i++)
			{
				SplitCharger.Settings.Damage.append(SplitCharger.Settings.Damage[arrlen]);
			}
		}
		
		arrlen = SplitCharger.Settings.Health.len();
		if (arrlen <= 0)
		{
			SplitCharger.Settings.Health <- [0.5];
			for (local i = 0; i < SplitCharger.Settings.MaxTimes; i++)
			{
				SplitCharger.Settings.Health.append(SplitCharger.Settings.Health[i]/2.0);
			}
		}
		else
		{
			arrlen--;
			for (local i = arrlen+1; i < SplitCharger.Settings.MaxTimes; i++)
			{
				SplitCharger.Settings.Health.append(SplitCharger.Settings.Health[arrlen]);
			}
		}
		
		delete LoadSettings;
	}
	
	Command = 
	{
		List = function (player)
		{
			PrintLib.TPrintToChatEx(0.1, player, SplitCharger.Phrases.List);
			
			foreach (n, val in SplitCharger.Settings)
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
			foreach (n, val in SplitCharger.Settings)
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
					
					PrintLib.TPrintToChatEx(0.1, player, SplitCharger.Phrases.LookUp, n, val.tostring());
					return;
				}
			}
			
			PrintLib.TPrintToChatEx(0.1, player, SplitCharger.Phrases.NotFound, name);
		}
		
		Modify = function (player, name, value)
		{
			foreach (n, val in SplitCharger.Settings)
			{
				if (name.tolower() == n.tolower())
				{
					if (typeof (val) == "array")
					{
						SplitCharger.Settings[n] <- [];
						
						local temp = split(value, ",");
						foreach(i, num in temp)
						{
							if (num != "" || num != " ")
								SplitCharger.Settings[n].append(num.tofloat());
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
						
						SplitCharger.Settings[n] = temp;
					}
					
					local Table = HelperLib.LoadTable("SplitCharger/Settings");
					Table[n] <- SplitCharger.Settings[n];
					
					local FileText = FileToString("SplitCharger/Settings.tbl");
					local NewText;
					if (typeof (val) == "array")
						NewText = FileText.slice(0, FileText.find(n)) + n + " = [" + HelperLib.StringReplace(value, ",", " ") + FileText.slice(FileText.find("]", FileText.find(n)), FileText.len());
					else
						NewText = FileText.slice(0, FileText.find(n)) + n + " = " + value + FileText.slice(FileText.find("\n", FileText.find(n)), FileText.len());
					StringToFile("SplitCharger/Settings.tbl", NewText);
					
					PrintLib.TPrintToChatEx(0.1, player, SplitCharger.Phrases.Modify, n, value);
					
					if (SplitCharger.Settings.Enable)
					{
						local id;
						foreach(player in ::HelperLib.GetChargers())
						{
							if(player.IsDead() || player.IsDying())
								continue;
							
							id = player.GetPlayerUserId();
							if(id in SplitCharger.Data)
								continue;
							
							SplitCharger.Data[id] <- 
							{
								GenerationMax = this.Settings.MinTimes-1
								Generation = -1
							}
							
							for(local i = SplitCharger.Settings.MaxTimes - SplitCharger.Settings.MinTimes; i > 0; i--)
							{
								if(RandomInt(1, 100) <= SplitCharger.Settings.Chance)
								{
									SplitCharger.Data[id].GenerationMax++;
								}
							}
						}
					}
					
					if (SplitCharger.Settings.MaxTimes < SplitCharger.Settings.MinTimes)
						SplitCharger.Settings.MaxTimes = SplitCharger.Settings.MinTimes;
					
					if (SplitCharger.Settings.MaxNums < SplitCharger.Settings.MinNums)
						SplitCharger.Settings.MaxNums = SplitCharger.Settings.MinNums;
					
					SplitCharger.Settings.Chance = SplitCharger.Settings.Chance.tointeger();
					
					if (SplitCharger.Settings.Chance > 100)
						SplitCharger.Settings.Chance = 100;
					else if (SplitCharger.Settings.Chance < 0)
						SplitCharger.Settings.Chance = 0;
					
					local arrlen = SplitCharger.Settings.Damage.len();
					if (arrlen <= 0)
					{
						SplitCharger.Settings.Damage <- [0.5];
						for (local i = 0; i < SplitCharger.Settings.MaxTimes; i++)
						{
							SplitCharger.Settings.Damage.append(SplitCharger.Settings.Damage[i]/2.0);
						}
					}
					else
					{
						arrlen--;
						for (local i = arrlen+1; i < SplitCharger.Settings.MaxTimes; i++)
						{
							SplitCharger.Settings.Damage.append(SplitCharger.Settings.Damage[arrlen]);
						}
					}
					
					arrlen = SplitCharger.Settings.Health.len();
					if (arrlen <= 0)
					{
						SplitCharger.Settings.Health <- [0.5];
						for (local i = 0; i < SplitCharger.Settings.MaxTimes; i++)
						{
							SplitCharger.Settings.Health.append(SplitCharger.Settings.Health[i]/2.0);
						}
					}
					else
					{
						arrlen--;
						for (local i = arrlen+1; i < SplitCharger.Settings.MaxTimes; i++)
						{
							SplitCharger.Settings.Health.append(SplitCharger.Settings.Health[arrlen]);
						}
					}
					/*
					if ("SplitChargerModels" in getroottable())
					{
						foreach(gen, value in SplitCharger.Settings.Health)
						{
							if(gen >= SplitCharger.Settings.MaxTimes)
								continue;
								
							local sum = ceil((SplitCharger.Settings.Health[gen] + SplitCharger.Settings.Damage[gen])*5);
							
							if(sum < 1)
								sum = 1;
							else if (sum > 9)
								sum = 9;
								
							SplitCharger.ModelSize[gen] <- sum;
							
							local Size = format("models/infected/hulk0%d.mdl", sum);
							if(!IsModelPrecached(Size))
								PrecacheModel(Size);
						}
					}
					*/
					return;
				}
			}
			
			PrintLib.TPrintToChatEx(0.1, player, SplitCharger.Phrases.NotFound, name);
		}
	}
	
	//Models = false
	Data = {}
	
	OnChargerSpawn = null
}

::SplitChargerEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		SplitCharger.LoadSettings();
		SplitCharger.LoadAdmins();
		SplitCharger.LoadPhrases();
		
		/*
		if ("SplitChargerModels" in getroottable())
		{
			SplitCharger.Models = true;
			SplitCharger.ModelSize <- {}
			foreach(gen, value in SplitCharger.Settings.Health)
			{
				if(gen >= SplitCharger.Settings.MaxTimes)
					continue;
					
				local sum = ceil((SplitCharger.Settings.Health[gen] + SplitCharger.Settings.Damage[gen])*5);
				
				if(sum < 1)
					sum = 1;
				else if (sum > 9)
					sum = 9;
					
				SplitCharger.ModelSize[gen] <- sum;
				
				local Size = format("models/infected/hulk0%d.mdl", sum);
				if(!IsModelPrecached(Size))
					PrecacheModel(Size);
			}
		}
		*/
		SplitChargerEvents.OnGameEvent_round_start_post_nav = function (params) {}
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
		if(Player.GetZombieType() != 6)
			return;
		
		if(this.OnChargerSpawn)
		{
			this.OnChargerSpawn(Player, userid);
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
	}.bindenv(::SplitCharger)
	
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
		if(Player.GetZombieType() != 6)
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
		
		this.OnChargerSpawn = function(Charger, ChargerID)
		{
			Charger.SetHealth(health);
			/*
			if(this.Models)
			{
				local Size = format("models/infected/hulk0%d.mdl", this.ModelSize[gene]);
				PrecacheModel(Size);
				Charger.SetModel(Size);
			}
			*/
			this.Data[ChargerID] <- 
			{
				GenerationMax = max
				Generation = gene
			}
		}.bindenv(this)
		
		while(number > 0)
		{
			number--;
			if(IsSuicide)
				ZSpawn({type = 6});
			else
				ZSpawn({type = 6, pos = Player.GetOrigin(), ang = Player.GetAngles()});
		}
		
		this.OnChargerSpawn = null;
		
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
	}.bindenv(::SplitCharger)
}

__CollectEventCallbacks(::SplitChargerEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnGiveDamage.Charger.SplitCharger <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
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
}.bindenv(::SplitCharger)

::EventLib.OnChatTriggers.Player.SplitCharger <- function(Player, PlayerID, args, length, text)
{
	if (args[0].tolower() == "sch" || args[0].tolower() == "spch")
	{
		if (!HelperLib.IsIDInList(Player, SplitCharger.AdminList))
		{
			PrintLib.TPrintToChatEx(0.1, Player, SplitCharger.Phrases.AdminsOnly);
			return;
		}
			
		switch (length)
		{
			case 1:
			{
				PrintLib.PrintToChatEx(0.1, Player, "\x04" + "Split Charger" + "\x01" + ": Usage: sch <setting's name> <new value>");
				break;
			}
			case 2:
			{
				if (args[1].tolower() == "list")
					SplitCharger.Command.List(Player);
				else
					SplitCharger.Command.LookUp(Player, args[1]);
				break;
			}
			default:
			{
				SplitCharger.Command.Modify(Player, args[1], args[2]);
				break;
			}
		}
	}
}