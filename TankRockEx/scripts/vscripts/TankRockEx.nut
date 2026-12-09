/*
	Tank Rock Ex by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnSpawn");
IncludeScript("EventLib/OnAbilityUse");
IncludeScript("EventLib/OnTankRock");

enum RockType
{
	None = -1,
	Normal
	Molotov,
	Spit,
	Bile,
	Teleport,
	Invisible,
	Bomber, //Not Boomer!
	Witch,
	Frozen,
	SI,
	CI,
	Giant,
	Car,
	Explosive,
}

::TankRockEx <-
{
	Phrases = 
	{
		RockHint = 
		{
			english = "Current type of rock: %s"
			tchinese = "目前的石頭種類: %s"
			schinese = "目前的石头种类: %s"
		}
		RockHintRemain = 
		{
			english = " (Remain: {olive}%d{default})"
			tchinese = " (剩餘: {olive}%d{default})"
			schinese = " (剩余: {olive}%d{default})"
		}
		RockNone =
		{
			english = "{orange}None"
			tchinese = "{orange}沒有"
			schinese = "{orange}没有"
		}
		RockNormal =
		{
			english = "{orange}Normal Rock"
			tchinese = "{orange}普通石頭"
			schinese = "{orange}普通石头"
		}
		RockMolotov =
		{
			english = "{orange}Molotov Rock"
			tchinese = "{orange}燃燒瓶石頭"
			schinese = "{orange}燃烧瓶石头"
		}
		RockSpit =
		{
			english = "{orange}Spit Rock"
			tchinese = "{orange}酸液石頭"
			schinese = "{orange}胆汁石头"
		}
		RockBile =
		{
			english = "{orange}Bile Rock"
			tchinese = "{orange}膽汁石頭"
			schinese = "{orange}酸液石头"
		}
		RockTeleport =
		{
			english = "{orange}Teleport Rock"
			tchinese = "{orange}傳送石頭"
			schinese = "{orange}传送石头"
		}
		RockInvisible =
		{
			english = "{orange}Invisible Rock"
			tchinese = "{orange}透明石頭"
			schinese = "{orange}透明石头"
		}
		RockBomber =
		{
			english = "{orange}Tank Bomber"
			tchinese = "{orange}坦克飛彈"
			schinese = "{orange}坦克飞弹"
		}
		RockWitch =
		{
			english = "{orange}Witch Rock"
			tchinese = "{orange}女巫石頭"
			schinese = "{orange}女巫石头"
		}
		RockFrozen =
		{
			english = "{orange}Frozen Rock"
			tchinese = "{orange}凍結石頭"
			schinese = "{orange}冻结石头"
		}
		RockSI =
		{
			english = "{orange}SI Rock"
			tchinese = "{orange}特感石頭"
			schinese = "{orange}特感石头"
		}
		RockCI =
		{
			english = "{orange}CI Rock"
			tchinese = "{orange}普感石頭"
			schinese = "{orange}普感石头"
		}
		RockGiant =
		{
			english = "{orange}Giant Rock"
			tchinese = "{orange}巨大石頭"
			schinese = "{orange}巨大石头"
		}
		RockCar =
		{
			english = "{orange}Car Rock"
			tchinese = "{orange}車石頭"
			schinese = "{orange}车石头"
		}
		RockExplosive =
		{
			english = "{orange}Explosive Rock"
			tchinese = "{orange}爆炸石頭"
			schinese = "{orange}爆炸石头"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/TankRockEx");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/TankRockEx", Phrases);
		}
		else 
		{
			foreach(name, lan in Table)
			{
				if (name in Phrases)
				{
					Phrases[name] = {};
					
					foreach(lang, phrase in lan)
					{
						if(phrase && phrase != "")
							Phrases[name][lang] <- phrase;
					}
				}
			}
		}
		
		foreach(name, lan in Phrases)
		{
			foreach(lang, phrase in lan)
			{
				phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
				phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
				phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
				phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
				Phrases[name][lang] = "\x01" + phrase;
			}
		}
		
		delete LoadPhrases;
	}
	
	Settings = 
	{
		RockTypeLimit = 
		{
			Normal = 1
			Molotov = 1
			Spit = 1
			Bile = 1
			Teleport = 1
			Invisible = 1
			Bomber = 1 //Not Boomer!
			Witch = 1
			Frozen = 1
			SI = 1
			CI = 1
			Giant = 1
			Car = 1
			Explosive = 1
		}
		FrozenTime = 3.0
		CIRockAmount = 10
		GiantRockScale = 2.0
		FriendlyFire = 0
		NormalRockOnEmpty = 0
		PositionCheck = 0
		SelectMode = 0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("TankRockEx/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"RockTypeLimit = "
				"{"
				"	Normal = 1"
				"	Molotov = 1"
				"	Spit = 1"
				"	Bile = 1"
				"	Teleport = 1"
				"	Invisible = 1"
				"	Bomber = 1"
				"	Witch = 1"
				"	Frozen = 1"
				"	SI = 1"
				"	CI = 1"
				"	Giant = 1"
				"	Car = 1"
				"	Explosive = 1"
				"}"
				"FrozenTime = 3.0"
				"CIRockAmount = 10"
				"GiantRockScale = 2.0"
				"FriendlyFire = 0"
				"NormalRockOnEmpty = 0"
				"PositionCheck = 0"
				"SelectMode = 0"
			]
			HelperLib.SaveTable("TankRockEx/Settings", {}, Array);
		}
		else
		{
			foreach(setting, val in Table)
			{
				if (setting in TankRockEx.Settings)
				{
					TankRockEx.Settings[setting] = val;
				}
			}
		}
		
		TankRockEx.Settings.FrozenTime = TankRockEx.Settings.FrozenTime.tofloat();
		if(TankRockEx.Settings.FrozenTime < 0.1)
			TankRockEx.Settings.FrozenTime = 0.1;
		
		TankRockEx.Settings.GiantRockScale = TankRockEx.Settings.GiantRockScale.tofloat();
		if(TankRockEx.Settings.GiantRockScale < 0.0)
			TankRockEx.Settings.GiantRockScale = 0.0;
		
		TankRockEx.Settings.CIRockAmount = TankRockEx.Settings.CIRockAmount.tointeger();
		if(TankRockEx.Settings.CIRockAmount < 0)
			TankRockEx.Settings.CIRockAmount = 0;
		
		TankRockEx.Settings.PositionCheck = !!TankRockEx.Settings.PositionCheck;
		
		TankRockEx.Settings.NormalRockOnEmpty = !!TankRockEx.Settings.NormalRockOnEmpty;
		
		TankRockEx.Settings.SelectMode = TankRockEx.Settings.SelectMode.tointeger();
		if(TankRockEx.Settings.SelectMode < 0)
			TankRockEx.Settings.SelectMode = 0;
		else if (TankRockEx.Settings.SelectMode > 2)
			TankRockEx.Settings.SelectMode = 2;
		
		local Array = 
		[
			"Normal",
			"Molotov",
			"Spit",
			"Bile",
			"Teleport",
			"Invisible",
			"Bomber",
			"Witch",
			"Frozen",
			"SI",
			"CI",
			"Giant",
			"Car",
			"Explosive",
		]
		
		foreach (idx, name in Array)
		{
			if(name in TankRockEx.Settings.RockTypeLimit)
				RockLimit.append(TankRockEx.Settings.RockTypeLimit[name]);
			else
				RockLimit.append(0);
		}
		
		TankRockEx.Settings.FriendlyFire = TankRockEx.Settings.FriendlyFire.tointeger();
		
		delete LoadSettings;
	}
	
	RockLimit = []
	UseRockType = {}
	ValidRockType = {}
	RockUsedTimes = {}
	StopRockSelect = {}
	
	ShowRockTypeHint = function (player, id)
	{
		local type = this.UseRockType[id];
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text;
		local TypeText;
		
		switch(type)
		{
			case RockType.None:
			{
				if(this.Settings.NormalRockOnEmpty)
					TypeText = ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockNormal);
				else
					TypeText = ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockNone);
				break;
			}
			case RockType.Normal:
			{
				TypeText = ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockNormal);
				break;
			}
			case RockType.Molotov:
			{
				TypeText = ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockMolotov);
				break;
			}
			case RockType.Spit:
			{
				TypeText = ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockSpit);
				break;
			}
			case RockType.Bile:
			{
				TypeText = ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockBile);
				break;
			}
			case RockType.Teleport:
			{
				TypeText = ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockTeleport);
				break;
			}
			case RockType.Invisible:
			{
				TypeText = ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockInvisible);
				break;
			}
			case RockType.Bomber:
			{
				TypeText = ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockBomber);
				break;
			}
			case RockType.Witch:
			{
				TypeText = ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockWitch);
				break;
			}
			case RockType.Frozen:
			{
				TypeText = ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockFrozen);
				break;
			}
			case RockType.SI:
			{
				TypeText = ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockSI);
				break;
			}
			case RockType.CI:
			{
				TypeText = ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockCI);
				break;
			}
			case RockType.Giant:
			{
				TypeText = ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockGiant);
				break;
			}
			case RockType.Car:
			{
				TypeText = ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockCar);
				break;
			}
			case RockType.Explosive:
			{
				TypeText = ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockExplosive);
				break;
			}
			default:
			{
				break;
			}
		}
		
		Text = ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockHint, TypeText);
		
		if(type > -1 && !(type == RockType.Normal && this.Settings.NormalRockOnEmpty))
		{
			Text += ::PrintLib.FormatPhrase(UserLan, this.Phrases.RockHintRemain, (this.RockLimit[this.UseRockType[id]] - this.RockUsedTimes[id][this.UseRockType[id]]).tointeger());
		}
		
		ClientPrint(player, HUD_PRINTTALK, "\x01" + Text);
	}
	
	DisableDamage = function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		
	}
}

::EventLib.OnTankRock.Grab.TankRockEx <- function(Tank, TankID, Rock, RockIndex, Position)
{
	if(TankID in this.UseRockType)
	{
		if(this.UseRockType[TankID] < RockType.Normal)
		{
			if(!this.Settings.NormalRockOnEmpty)
				Rock.Kill();
		}
	}
}.bindenv(::TankRockEx)

::EventLib.OnTankRock.Release.TankRockEx <- function(Tank, TankID, Rock, RockIndex, Position)
{
	this.StopRockSelect[TankID] <- true;
	
	switch(this.UseRockType[TankID])
	{
		case RockType.Invisible:
		{
			if(Rock.IsValid())
			{
				NetProps.SetPropInt(Rock, "m_nRenderMode", RENDER_NONE);
				if(TankID in this.RockUsedTimes)
					this.RockUsedTimes[TankID][RockType.Invisible]++;
			}
			break;
		}
		case RockType.Bomber:
		{
			if(Rock.IsValid() && Tank.IsValid())
			{
				local vel = Rock.GetVelocity();
				local pos = Rock.GetOrigin();
				Rock.Kill();
				
				HelperLib.RequestFrame(function()
				{
					if(Tank.IsValid())
					{
						Tank.SetOrigin(pos);
						Tank.SetVelocity(vel);
					}
				});
				
				if(this.Settings.PositionCheck)
				{
					TimerLib.AddTimer(1.0, function()
					{
						if(!Tank.IsValid())
							return false;
						
						if((Tank.GetOrigin() - Position).LengthSqr() <= 0.01)
						{
							local nav = NavMesh.GetNearestNavArea(Position, 1000.0, false, false);
							if(nav)
							{
								Tank.SetOrigin(nav.FindRandomSpot());
							}
						}
						
						return false;
					});
				}
				
				if(TankID in this.RockUsedTimes)
					this.RockUsedTimes[TankID][RockType.Bomber]++;
			}
			break;
		}
		case RockType.SI:
		{
			if(Rock.IsValid())
			{
				local vel = Rock.GetVelocity();
				local pos = Rock.GetOrigin();
				Rock.Kill();
				
				HelperLib.RequestFrame(function()
				{
					local si = HelperLib.SpawnSpecial(RandomInt(1, 6), pos);
					if(si)
					{
						si.SetOrigin(pos);
						si.SetVelocity(vel);
					}
				});
					
				if(TankID in this.RockUsedTimes)
					this.RockUsedTimes[TankID][RockType.SI]++;
			}
			break;
		}
		case RockType.Giant:
		{
			if(Rock.IsValid())
			{
				Rock.SetModelScale(this.Settings.GiantRockScale, 0.0);
				if(TankID in this.RockUsedTimes)
					this.RockUsedTimes[TankID][RockType.Giant]++;
			}
			break;
		}
		case RockType.Car:
		{
			if(Rock.IsValid())
			{
				local vel = Rock.GetVelocity();
				local pos = Rock.GetOrigin();
				local ang = Rock.GetAngles();
				Rock.Kill();
				
				HelperLib.RequestFrame(function()
				{
					if(!IsModelPrecached("models/props_vehicles/cara_69sedan.mdl"))
						PrecacheModel("models/props_vehicles/cara_69sedan.mdl");
					
					local car = SpawnEntityFromTable("prop_physics_override", 
					{
						origin = pos
						angles = ang.ToKVString()
						model = "models/props_vehicles/cara_69sedan.mdl"
					});
					
					if(car)
					{
						car.ApplyAbsVelocityImpulse(vel);
						car.ApplyLocalAngularVelocityImpulse(Vector(RandomFloat(0.0, 100.0), 0.0, RandomFloat(0.0, 800.0)));
					}
				});
					
				if(TankID in this.RockUsedTimes)
					this.RockUsedTimes[TankID][RockType.Car]++;
			}
			break;
		}
		default:
		{
			break;
		}
	}
}.bindenv(::TankRockEx)

::EventLib.OnTankRock.Hit.TankRockEx <- function(Tank, TankID, Victim, VictimID, Position)
{
	switch(this.UseRockType[TankID])
	{
		case RockType.Normal:
		{
			if(TankID in this.RockUsedTimes)
				this.RockUsedTimes[TankID][RockType.Normal]++;
			break;
		}
		case RockType.Molotov:
		{
			if(Tank.IsValid())
			{
				local molotov = Tank;
				local last_molotov = Tank;
				while(molotov = Entities.FindByClassname(molotov, "molotov_projectile"))
				{
					last_molotov = molotov;
				}
				
				DropFire(Position);
				
				molotov = Entities.FindByClassname(last_molotov, "molotov_projectile");
				if(molotov)
				{
					NetProps.SetPropEntity(molotov, "m_hThrower", Tank);
				}
			}
			else
			{
				DropFire(Position);
			}
			
			if(TankID in this.RockUsedTimes)
				this.RockUsedTimes[TankID][RockType.Molotov]++;
			break;
		}
		case RockType.Spit:
		{
			if(Tank.IsValid())
			{
				local spit = Tank;
				local last_spit = Tank;
				while(spit = Entities.FindByClassname(spit, "spitter_projectile"))
				{
					last_spit = spit;
				}
				
				DropSpit(Position);
				
				spit = Entities.FindByClassname(last_spit, "spitter_projectile");
				if(spit)
				{
					NetProps.SetPropEntity(spit, "m_hThrower", Tank);
				}
			}
			else
			{
				DropSpit(Position);
			}
			
			if(TankID in this.RockUsedTimes)
				this.RockUsedTimes[TankID][RockType.Spit]++; 
			break;
		}
		case RockType.Bile:
		{
			foreach(player in HelperLib.GetAliveSurvivors())
			{
				if((player.GetOrigin() - Position).LengthSqr() <= 62500.0)
				{
					if(player.IsSurvivor() && !(player.IsDead() || player.IsDying()))
					{
						player.HitWithVomit();
					}
				}
			}
			
			if(TankID in this.RockUsedTimes)
				this.RockUsedTimes[TankID][RockType.Bile]++; 
			break;
		}
		case RockType.Teleport:
		{
			if(Tank.IsValid())
			{
				Tank.SetOrigin(Position);
				
				if(this.Settings.PositionCheck)
				{
					TimerLib.AddTimer(1.0, function()
					{
						if(!Tank.IsValid())
							return false;
						
						if((Tank.GetOrigin() - Position).LengthSqr() <= 0.01)
						{
							local nav = NavMesh.GetNearestNavArea(Position, 1000.0, false, false);
							if(nav)
							{
								Tank.SetOrigin(nav.FindRandomSpot());
							}
						}
						
						return false;
					});
				}
			}
			
			if(TankID in this.RockUsedTimes)
				this.RockUsedTimes[TankID][RockType.Teleport]++; 
			break;
		}
		case RockType.Witch:
		{
			if(!Victim)
			{
				HelperLib.SpawnWitch(Position);
			}
			
			if(TankID in this.RockUsedTimes)
				this.RockUsedTimes[TankID][RockType.Witch]++; 
			break;
		}
		case RockType.Frozen:
		{
			foreach(survivor in HelperLib.GetAliveSurvivors())
			{
				if((survivor.GetOrigin() - Position).LengthSqr() <= 62500.0)
				{
					NetProps.SetPropInt(survivor, "movetype", MOVETYPE_NONE);
					
					local character = NetProps.GetPropInt(survivor, "m_survivorCharacter");
					
					TimerLib.AddTimer(this.Settings.FrozenTime, function(sur)
					{
						if(sur.IsValid())
						{
							NetProps.SetPropInt(sur, "movetype", MOVETYPE_WALK);
							
							if(!sur.IsSurvivor())
							{
								sur = GetPlayerFromCharacter(character);
								if(sur)
								{
									NetProps.SetPropInt(sur, "movetype", MOVETYPE_WALK);
								}
							}
						}
						else
						{
							sur = GetPlayerFromCharacter(character);
							if(sur)
							{
								NetProps.SetPropInt(sur, "movetype", MOVETYPE_WALK);
							}
						}
						
						return false;
					}, survivor);
				}
			}
			
			if(TankID in this.RockUsedTimes)
				this.RockUsedTimes[TankID][RockType.Frozen]++; 
			break;
		}
		case RockType.CI:
		{
			if(!Tank.IsValid())
				Tank = null;
			
			local amount = this.Settings.CIRockAmount;
			local inf = Tank;
			local last_inf = Tank;
			
			local SpawnInf = function(count)
			{
				while(inf = Entities.FindByClassname(inf, "infected"))
				{
					last_inf = inf;
				}
				
				for(local i = 0; i < count; i++)
				{
					ZSpawn({type = 0, pos = Position});
				}
				
				inf = last_inf;
				while(inf = Entities.FindByClassname(inf, "infected"))
				{
					NetProps.SetPropInt(inf, "m_mobRush", 1);
				}
			}
			
			if(amount > 10)
			{
				SpawnInf(10);
				amount -= 10;
				
				::TimerLib.AddTimer(0.2, function()
				{
					if(amount > 10)
					{
						SpawnInf(10);
						amount -= 10;
						return true;
					}
					else
					{
						SpawnInf(amount);
					}
					
					return false;
				}, null, TIMER_REPEAT);
			}
			else
			{
				SpawnInf(amount);
			}
			
			if(TankID in this.RockUsedTimes)
				this.RockUsedTimes[TankID][RockType.CI]++;
			break;
		}
		case RockType.Explosive:
		{
			Position.z += 10.0;
			
			local bomb = SpawnEntityFromTable("prop_physics",
			{
				origin = Position
				solid = 0
				model = "models/props_junk/PropaneCanister001a.mdl"
				spawnflags = 2097164
				effects = 32
			});
			
			if(bomb && bomb.ValidateScriptScope())
			{
				if(!Tank.IsValid())
					Tank = null;
				
				DoEntFire("!self", "RunScriptCode", "self.TakeDamage(99999.9, 0, activator);", 0.01, Tank, bomb);
				DoEntFire("!self", "Break", "", 0.01, null, bomb);//In case somehow not break.
			}
			
			if(TankID in this.RockUsedTimes)
				this.RockUsedTimes[TankID][RockType.Explosive]++;
			break;
		}
		default:
		{
			break;
		}
	}
}.bindenv(::TankRockEx)

::TankRockExEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		TankRockEx.LoadPhrases();
		TankRockEx.LoadSettings();
		
		TankRockEx.UseRockTypeMax <- TankRockEx.RockLimit.len();
		
		if(TankRockEx.Settings.FriendlyFire == 1)
		{
			IncludeScript("EventLib/OnTakeDamage");
			
			EventLib.OnTakeDamage.Tank.TankRockEx <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
			{
				::TankRockEx.DisableDamage(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
			}
			
			TankRockEx.DisableDamage <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
			{
				if(Inflictor && (DamageType & DMG_BURN))
				{
					if(Inflictor.GetClassname() == "inferno")
					{
						if(Inflictor.GetOwnerEntity() == Victim)
							damagetable.DamageDone = -1.0;
					}
				}
			}
		}
		else if(TankRockEx.Settings.FriendlyFire == 2)
		{
			IncludeScript("EventLib/OnTakeDamage");
			
			EventLib.OnTakeDamage.Specials_Tank.TankRockEx <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
			{
				::TankRockEx.DisableDamage(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
			}
			
			EventLib.OnTakeDamage.Witch.TankRockEx <- EventLib.OnTakeDamage.Specials_Tank.TankRockEx;
			EventLib.OnTakeDamage.Common.TankRockEx <- EventLib.OnTakeDamage.Specials_Tank.TankRockEx;
			
			TankRockEx.DisableDamage <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
			{
				if(Inflictor && (DamageType & DMG_BURN))
				{
					if(Inflictor.GetClassname() == "inferno")
					{
						local Owner = Inflictor.GetOwnerEntity();
						if(Owner)
						{
							if(!Owner.IsSurvivor())
								damagetable.DamageDone = -1.0;
						}
					}
				}
			}
		}
		
		TankRockExEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::TankRockExEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnSpawn.Tank.TankRockEx <- function(Tank, TankID)
{
	local Array = 
	[
		"RockUsedTimes",
		"UseRockType",
		"ValidRockType",
		"StopRockSelect"
	]
	
	foreach(idx, name in Array)
	{
		if(TankID in this[name])
			delete this[name][TankID];
	}
}.bindenv(::TankRockEx)

::EventLib.OnAbilityUse.Tank.TankRockEx <- function(Tank, TankID)
{
	if(IsPlayerABot(Tank))
	{
		if(!(TankID in this.UseRockType))
		{
			this.ValidRockType[TankID] <- {};
			for (local i = 0; i < this.UseRockTypeMax; i++)
			{
				if(this.RockLimit[i])
					this.ValidRockType[TankID][i] <- true;
			}
			
			local Array = [];
			foreach(Type, a in this.ValidRockType[TankID])
				Array.append(Type);
				
			if(Array.len())
				this.UseRockType[TankID] <- Array[RandomInt(0, Array.len()-1)];
			else
				this.UseRockType[TankID] <- -1;
		}
		if(!(TankID in this.RockUsedTimes))
		{
			this.RockUsedTimes[TankID] <- [];
			for (local i = 0; i < this.UseRockTypeMax; i++)
				this.RockUsedTimes[TankID].append(0);
		}
		
		if(this.UseRockType[TankID] >= 0)
		{
			if(this.RockUsedTimes[TankID][this.UseRockType[TankID]] >= this.RockLimit[this.UseRockType[TankID]])
				delete this.ValidRockType[TankID][this.UseRockType[TankID]];
			
			local Array = [];
			foreach(Type, a in this.ValidRockType[TankID])
				Array.append(Type);
				
			if(Array.len())
				this.UseRockType[TankID] = Array[RandomInt(0, Array.len()-1)];
			else
				this.UseRockType[TankID] = -1;
		}
	}
	else
	{
		if(!(TankID in this.UseRockType))
		{
			this.ValidRockType[TankID] <- {};
			for (local i = 0; i < this.UseRockTypeMax; i++)
			{
				if(this.RockLimit[i])
					this.ValidRockType[TankID][i] <- true;
			}
			
			local Array = [];
			foreach(Type, a in this.ValidRockType[TankID])
				Array.append(Type);
				
			if(Array.len())
				this.UseRockType[TankID] <- Array[RandomInt(0, Array.len()-1)];
			else
				this.UseRockType[TankID] <- -1;
		}
		if(!(TankID in this.RockUsedTimes))
		{
			this.RockUsedTimes[TankID] <- [];
			for (local i = 0; i < this.UseRockTypeMax; i++)
				this.RockUsedTimes[TankID].append(0);
		}
		
		if(this.UseRockType[TankID] >= 0)
		{
			if(this.RockUsedTimes[TankID][this.UseRockType[TankID]] >= this.RockLimit[this.UseRockType[TankID]])
			{
				delete this.ValidRockType[TankID][this.UseRockType[TankID]];
				
				local Array = [];
				foreach(Type, a in this.ValidRockType[TankID])
					Array.append(Type);
					
				if(Array.len())
					this.UseRockType[TankID] = Array[RandomInt(0, Array.len()-1)];
				else
					this.UseRockType[TankID] = -1;
			}
			else if(this.Settings.SelectMode == 1 || this.Settings.SelectMode == 2)
			{
				local Array = [];
				foreach(Type, a in this.ValidRockType[TankID])
					Array.append(Type);
					
				if(Array.len())
					this.UseRockType[TankID] <- Array[RandomInt(0, Array.len()-1)];
				else
					this.UseRockType[TankID] <- -1;
			}
		}
		
		this.ShowRockTypeHint(Tank, TankID);
		
		if(this.Settings.SelectMode == 2)
			return;
		
		if(this.UseRockType[TankID] >= 0)
		{
			local scope = this;
			local SelectRock = function(args)
			{
				if(!Tank.IsValid())
					return false;
				else if(Tank.IsDead() || Tank.IsDying() || Tank.IsIncapacitated() || Tank.GetZombieType() != 8)
					return false;
				else if (TankID in scope.StopRockSelect)
				{
					delete scope.StopRockSelect[TankID];
					return false;
				}
				else
				{
					local Button = Tank.GetButtonMask();
					
					if(args.HasReleasedAttack && Button & BUTTON_ATTACK)
					{
						args.HasReleasedAttack = false;
						
						if(scope.RockUsedTimes[TankID][scope.UseRockType[TankID]] >= scope.RockLimit[scope.UseRockType[TankID]])
						{
							delete scope.ValidRockType[TankID][scope.UseRockType[TankID]];
							
							local Array = [];
							foreach(Type, a in scope.ValidRockType[TankID])
								Array.append(Type);
								
							if(Array.len())
								scope.UseRockType[TankID] = Array[RandomInt(0, Array.len()-1)];
							else
								scope.UseRockType[TankID] = -1;
						}
						
						if(scope.ValidRockType[TankID].len())
						{
							while((scope.UseRockType[TankID]++) <= scope.UseRockTypeMax)
							{
								if(scope.UseRockType[TankID] in scope.ValidRockType[TankID])
									break;
							}
							
							if(scope.UseRockType[TankID] > scope.UseRockTypeMax)
							{
								scope.UseRockType[TankID] = -1;
								
								while((scope.UseRockType[TankID]++) <= scope.UseRockTypeMax)
								{
									if(scope.UseRockType[TankID] in scope.ValidRockType[TankID])
										break;
								}
							}
						}
						else
							scope.UseRockType[TankID] = -1;
						
						scope.ShowRockTypeHint(Tank, TankID);
					}
					else if (args.HasReleasedShove && Tank.GetButtonMask() & BUTTON_SHOVE)
					{
						args.HasReleasedShove = false;
						
						if(scope.RockUsedTimes[TankID][scope.UseRockType[TankID]] >= scope.RockLimit[scope.UseRockType[TankID]])
						{
							delete scope.ValidRockType[TankID][scope.UseRockType[TankID]];
							
							local Array = [];
							foreach(Type, a in scope.ValidRockType[TankID])
								Array.append(Type);
								
							if(Array.len())
								scope.UseRockType[TankID] = Array[RandomInt(0, Array.len()-1)];
							else
								scope.UseRockType[TankID] = -1;
						}
						
						if(scope.ValidRockType[TankID].len())
						{
							while((scope.UseRockType[TankID]--) >= 0)
							{
								if(scope.UseRockType[TankID] in scope.ValidRockType[TankID])
									break;
							}
							
							if(scope.UseRockType[TankID] < 0)
							{
								scope.UseRockType[TankID] = scope.UseRockTypeMax+1;
								
								while((scope.UseRockType[TankID]--) >= 0)
								{
									if(scope.UseRockType[TankID] in scope.ValidRockType[TankID])
										break;
								}
							}
						}
						else
							scope.UseRockType[TankID] = -1;
							
						scope.ShowRockTypeHint(Tank, TankID);
					}
					
					args.HasReleasedAttack = !(Button & BUTTON_ATTACK);
					args.HasReleasedShove = !(Button & BUTTON_SHOVE);
					
					return true;
				}
			}
			
			TimerLib.CreateTimer(0.01, SelectRock, {HasReleasedAttack = !(Tank.GetButtonMask() & BUTTON_ATTACK), HasReleasedShove = !(Tank.GetButtonMask() & BUTTON_SHOVE)}, TIMER_REPEAT);
		}
	}
}.bindenv(::TankRockEx)