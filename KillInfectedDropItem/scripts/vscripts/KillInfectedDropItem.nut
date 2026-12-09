/*
	Kill Infected Drop Item by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnDeath");

/*
	SpecialType:
	//Medkit
	1			= Fully heal (to 100%)
	2			= Extra health
	4			= Use Adrenaline
	8			= Decrease
	16			= Delay
	//Defibrillator
	32			= Fully revive (to 100%)
	64			= Extra revive health
	128			= Use Adrenaline
	256			= Decrease
	512			= Delay
	//Pills
	1024		= Extra temp health
	2048		= Use Adrenaline
	4096		= Decrease
	8192		= Delay
	16384		= Reset incap times
	//Adrenaline
	32768		= Extra temp health
	65536		= Use Adrenaline (accumulation)
	131072		= Decrease
	262144		= Delay
	524288		= Reset incap times
	1048576		= 
	2097152		= 
	4194304		= 
	8388608		= 
	16777216	= 
	33554432	= 
	67108864	= 
	134217728	= 
	268435456	= 
	536870912	= 
	1073741824	= 
	※sum = 2147483647
*/

::KillInfectedDropItem <-
{
	Settings = 
	{
		HeadshotBonus = 0
		SpecialItem = true
		SpecialType = 2147483647
		SpecialChance = 1
		MaxDropAmount = 50
		MaxHealth = 500
		MaxTempHealth = 500
		ExtraHealthMedkit = [1 50]
		ExtraHealthDefib = [1 50]
		ExtraTempPills = [1 50]
		ExtraTempAdren = [1 50]
		AdrenalineDuration = [15.0 30.0]
		DecreaseValue = [1 20]
		DelayTime = [1.0 10.0]
	}
	
	Items =
	{
		Smoker	= {}
		Boomer	= {}
		Hunter	= {}
		Spitter	= {}
		Jockey	= {}
		Charger	= {}
		Witch	= {}
		Tank	= {}
		Common	= {}
	}
	
	SpecialTypeTable =
	{
		Medkit = []
		Defib = []
		Pills = []
		Adren = []
	}
	
	
	function LoadItems()
	{
		local Table = HelperLib.LoadTable("KillInfectedDropItem/Items");
		
		if (Table == null)
		{
			local Array1 = 
			[
				"Smoker	="
				"Boomer	="
				"Hunter	="
				"Spitter	="
				"Jockey	="
				"Charger	="
				"Witch	="
				"Tank	="
				"Common	="
			]
			local Array2 = 
			[
				"{"
				"	weapon_pipe_bomb				= 0"
				"	weapon_molotov					= 0"
				"	weapon_vomitjar					= 0"
				"	weapon_first_aid_kit			= 0"
				"	weapon_defibrillator			= 0"
				"	weapon_upgradepack_explosive	= 0"
				"	weapon_upgradepack_incendiary	= 0"
				"	weapon_pain_pills				= 0"
				"	weapon_adrenaline				= 0"
				"}"
			]
			
			local FileText = "{";
			
			foreach(a, b in Array1)
			{
				FileText += "\n" + b;
				foreach(c, d in Array2)
				{
					FileText += "\n" + d;
				}
			}
			
			FileText += "\n}\n";
			
			StringToFile("KillInfectedDropItem/Items.tbl", FileText);
			
			Table = HelperLib.LoadTable("KillInfectedDropItem/Items");
		}
		
		foreach(name, tbl in Table)
		{
			if (name in KillInfectedDropItem.Items)
			{
				foreach(item, chance in tbl)
				{
					chance = chance.tointeger();
					if(chance <= 0)
						continue;
					else if (chance > 100)
						chance = 100;
					
					KillInfectedDropItem.Items[name][item] <- chance;
				}
			}
		}
		
		if(!KillInfectedDropItem.Items.Smoker.len())
			delete EventLib.OnDeath.Smoker.KillInfectedDropItem;
		if(!KillInfectedDropItem.Items.Boomer.len())
			delete EventLib.OnDeath.Boomer.KillInfectedDropItem;
		if(!KillInfectedDropItem.Items.Hunter.len())
			delete EventLib.OnDeath.Hunter.KillInfectedDropItem;
		if(!KillInfectedDropItem.Items.Spitter.len())
			delete EventLib.OnDeath.Spitter.KillInfectedDropItem;
		if(!KillInfectedDropItem.Items.Jockey.len())
			delete EventLib.OnDeath.Jockey.KillInfectedDropItem;
		if(!KillInfectedDropItem.Items.Charger.len())
			delete EventLib.OnDeath.Charger.KillInfectedDropItem;
		if(!KillInfectedDropItem.Items.Witch.len())
			delete EventLib.OnDeath.Witch.KillInfectedDropItem;
		if(!KillInfectedDropItem.Items.Tank.len())
			delete EventLib.OnDeath.Tank.KillInfectedDropItem;
		if(!KillInfectedDropItem.Items.Common.len())
			delete EventLib.OnDeath.Common.KillInfectedDropItem;
		
		delete LoadItems;
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("KillInfectedDropItem/Settings");
		
		if (Table == null)
		{

			local Array = 
			[
				"HeadshotBonus		= 0"
				"SpecialItem			= true"
				"SpecialType			= 2147483647"
				"SpecialChance		= 1"
				"MaxDropAmount		= 50"
				"MaxHealth			= 500"
				"MaxTempHealth		= 500"
				"ExtraHealthMedkit	= [1 50]"
				"ExtraHealthDefib	= [1 50]"
				"ExtraTempPills		= [1 50]"
				"ExtraTempAdren		= [1 50]"
				"AdrenalineDuration	= [15.0 30.0]"
				"DecreaseValue		= [1 20]"
				"DelayTime			= [1.0 10.0]"
			]
			
			HelperLib.SaveTable("KillInfectedDropItem/Settings", {}, Array);
		}
		else 
		{
			foreach(setting, value in Table)
			{
				if (setting in KillInfectedDropItem.Settings)
				{
					KillInfectedDropItem.Settings[setting] <- value;
				}
			}
		}
		
		KillInfectedDropItem.Settings.HeadshotBonus = KillInfectedDropItem.Settings.HeadshotBonus.tointeger();
		KillInfectedDropItem.Settings.SpecialType = KillInfectedDropItem.Settings.SpecialType.tointeger();
		KillInfectedDropItem.Settings.SpecialChance = KillInfectedDropItem.Settings.SpecialChance.tointeger();
		
		for(local i = 1; i <= 1073741824; i = i << 1)
		{
			if(i <= 16)
			{
				if(KillInfectedDropItem.Settings.SpecialType & i)
					SpecialTypeTable.Medkit.append(i);
			}
			else if(i <= 512)
			{
				if(KillInfectedDropItem.Settings.SpecialType & i)
					SpecialTypeTable.Defib.append(i);
			}
			else if(i <= 16384)
			{
				if(KillInfectedDropItem.Settings.SpecialType & i)
					SpecialTypeTable.Pills.append(i);
			}
			else if(i <= 524288)
			{
				if(KillInfectedDropItem.Settings.SpecialType & i)
					SpecialTypeTable.Adren.append(i);
			}
			else
				break;
		}
		
		if(!SpecialTypeTable.Medkit.len())
		{
			KillInfectedDropItemEvents.OnGameEvent_heal_begin = function (params) {};
			KillInfectedDropItemEvents.OnGameEvent_heal_success = function (params) {};
		}
		if(!SpecialTypeTable.Defib.len())
		{
			KillInfectedDropItemEvents.OnGameEvent_defibrillator_begin = function (params) {};
			KillInfectedDropItemEvents.OnGameEvent_defibrillator_used = function (params) {};
		}
		if(!SpecialTypeTable.Pills.len())
		{
			KillInfectedDropItemEvents.OnGameEvent_pills_used = function (params) {};
		}
		if(!SpecialTypeTable.Adren.len())
		{
			KillInfectedDropItemEvents.OnGameEvent_adrenaline_used = function (params) {};
		}
		if(!SpecialTypeTable.Pills.len() && !SpecialTypeTable.Adren.len())
		{
			KillInfectedDropItemEvents.OnGameEvent_weapon_fire = function (params) {};
		}
		
		delete LoadSettings;
	}
	
	ItemFromDrop = {}
	UsingItem = {}
	ItemDropAmount = 0
	Temp = {}
}

::KillInfectedDropItemEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		KillInfectedDropItem.LoadSettings();
		KillInfectedDropItem.LoadItems();
		
		if(KillInfectedDropItem.Settings.SpecialItem)
			KillInfectedDropItemEvents.OnGameEvent_round_start_post_nav = function (params) {};
		else
			delete ::KillInfectedDropItemEvents;
	}
	
	OnGameEvent_heal_begin = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Target = GetPlayerFromUserID(params.subject);
		if(!Target)
			return;
			
		local Item = Player.GetActiveWeapon();
		local ItemIndex = Item ? Item.GetEntityIndex() : 0;
		
		if(ItemIndex in KillInfectedDropItem.ItemFromDrop)
		{
			KillInfectedDropItem.UsingItem[params.userid] <- ItemIndex;
			if("GetHealthBuffer" in Target)
				KillInfectedDropItem.Temp[params.subject] <- Target.GetHealthBuffer();
		}
	}
	OnGameEvent_heal_success = function (params)
	{
		if (KillInfectedDropItem.Settings.SpecialChance <= RandomInt(0, 99))
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
			
		local Target = GetPlayerFromUserID(params.subject);
		if(!Target)
			return;
		
		local PlayerID = params.userid;
		local TargetID = params.subject;
		
		local ItemIndex = PlayerID in KillInfectedDropItem.UsingItem ? KillInfectedDropItem.UsingItem[PlayerID] : 0;
		
		if(!ItemIndex)
			return;
			
		local ItemName = ItemIndex in KillInfectedDropItem.ItemFromDrop ? KillInfectedDropItem.ItemFromDrop[ItemIndex] : "( ﾉ ﾟｰﾟ)ﾉ";
		if(ItemName.len() != 20) //weapon_first_aid_kit
			return;
			
		delete KillInfectedDropItem.ItemFromDrop[ItemIndex];
		
		local Type = KillInfectedDropItem.SpecialTypeTable.Medkit[RandomInt(0, KillInfectedDropItem.SpecialTypeTable.Medkit.len()-1)];
		
		if(Type & 1)
			Target.SetHealth(Target.GetMaxHealth());
		if (Type & 2)
		{
			local extra = Target.GetHealth() + RandomInt(KillInfectedDropItem.Settings.ExtraHealthMedkit[0], KillInfectedDropItem.Settings.ExtraHealthMedkit[1]);
			if(extra > KillInfectedDropItem.Settings.MaxHealth)
				extra = KillInfectedDropItem.Settings.MaxHealth;
			Target.SetHealth(extra);
		}
		if (Type & 4)
		{
			local duration = RandomFloat(KillInfectedDropItem.Settings.AdrenalineDuration[0], KillInfectedDropItem.Settings.AdrenalineDuration[1]);
			Target.UseAdrenaline(duration);
		}
		if (Type & 8)
		{
			local dec = RandomInt(KillInfectedDropItem.Settings.DecreaseValue[0], KillInfectedDropItem.Settings.DecreaseValue[1]);
			if(dec > params.health_restored)
				dec = params.health_restored;
				
			Target.SetHealth(Target.GetHealth() - dec);
		}
		if (Type & 16)
		{
			local delay = RandomFloat(KillInfectedDropItem.Settings.DelayTime[0], KillInfectedDropItem.Settings.DelayTime[1]);
			if(delay > 0.0 && delay < 0.1)
				delay = 0.1;
			if(delay <= 0.0)
				return;
				
			local CurHealth = Target.GetHealth();
			Target.SetHealth(CurHealth - params.health_restored);
			if(TargetID in KillInfectedDropItem.Temp)
				Target.SetHealthBuffer(KillInfectedDropItem.Temp[TargetID]-0.5);
			
			local DelayGive = function ()
			{
				if(Target.IsIncapacitated() || Target.IsHangingFromLedge() || Target.IsDead() || Target.IsDying())
					return false;
				Target.SetHealth(CurHealth);
				Target.SetHealthBuffer(0.0);
				
				return false;
			}
			TimerLib.AddTimer(delay, DelayGive);
		}
	}
	
	OnGameEvent_defibrillator_begin = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
			
		local Item = Player.GetActiveWeapon();
		local ItemIndex = Item ? Item.GetEntityIndex() : 0;
		
		if(ItemIndex in KillInfectedDropItem.ItemFromDrop)
			KillInfectedDropItem.UsingItem[params.userid] <- ItemIndex;
	}
	OnGameEvent_defibrillator_used = function (params)
	{
		if (KillInfectedDropItem.Settings.SpecialChance <= RandomInt(0, 99))
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
			
		local Target = GetPlayerFromUserID(params.subject);
		if(!Target)
			return;
		
		local PlayerID = params.userid;
		
		local ItemIndex = PlayerID in KillInfectedDropItem.UsingItem ? KillInfectedDropItem.UsingItem[PlayerID] : 0;
		
		if(!ItemIndex)
			return;
			
		local ItemName = ItemIndex in KillInfectedDropItem.ItemFromDrop ? KillInfectedDropItem.ItemFromDrop[ItemIndex] : "( ﾉ ﾟｰﾟ)ﾉ";
		if(ItemName.len() != 20) //weapon_defibrillator
			return;
		
		delete KillInfectedDropItem.ItemFromDrop[ItemIndex];
		
		local Type = KillInfectedDropItem.SpecialTypeTable.Defib[RandomInt(0, KillInfectedDropItem.SpecialTypeTable.Defib.len()-1)];
		
		if(Type & 32)
			Target.SetHealth(Target.GetMaxHealth());
		if (Type & 64)
		{
			local extra = Target.GetHealth() + RandomInt(KillInfectedDropItem.Settings.ExtraHealthDefib[0], KillInfectedDropItem.Settings.ExtraHealthDefib[1]);
			if(extra > KillInfectedDropItem.Settings.MaxHealth)
				extra = KillInfectedDropItem.Settings.MaxHealth;
			Target.SetHealth(extra);
		}
		if (Type & 128)
		{
			local duration = RandomFloat(KillInfectedDropItem.Settings.AdrenalineDuration[0], KillInfectedDropItem.Settings.AdrenalineDuration[1]);
			Target.UseAdrenaline(duration);
		}
		if (Type & 256)
		{
			local dec = RandomInt(KillInfectedDropItem.Settings.DecreaseValue[0], KillInfectedDropItem.Settings.DecreaseValue[1]);
			local CurHealth = Target.GetHealth();
			if(dec >= CurHealth)
				dec = CurHealth-1;
				
			Target.SetHealth(CurHealth - dec);
		}
		if (Type & 512)
		{
			local delay = RandomFloat(KillInfectedDropItem.Settings.DelayTime[0], KillInfectedDropItem.Settings.DelayTime[1]);
			if(delay > 0.0 && delay < 0.1)
				delay = 0.1;
			if(delay <= 0.0)
				return;
				
			local CurHealth = Target.GetHealth();
			local CurTempHealth = Target.GetHealthBuffer();
			Target.SetHealth(1);
			Target.SetHealthBuffer(0.0);
			
			local DelayGive = function ()
			{
				if(Target.IsIncapacitated() || Target.IsHangingFromLedge() || Target.IsDead() || Target.IsDying())
					return false;
				Target.SetHealth(CurHealth);
				Target.SetHealthBuffer(CurTempHealth);
				
				return false;
			}
			TimerLib.AddTimer(delay, DelayGive);
		}
	}
	OnGameEvent_weapon_fire = function (params)
	{
		if (params.weaponid != 15 && params.weaponid != 23)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
			
		local Item = Player.GetActiveWeapon();
		local ItemIndex = Item ? Item.GetEntityIndex() : 0;
		
		if(ItemIndex in KillInfectedDropItem.ItemFromDrop && "GetHealthBuffer" in Player)
			KillInfectedDropItem.Temp[params.userid] <- Player.GetHealthBuffer();
	}
	
	OnGameEvent_pills_used = function (params)
	{
		if (KillInfectedDropItem.Settings.SpecialChance <= RandomInt(0, 99))
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
			
		local PlayerID = params.userid;
			
		local Item = Player.GetActiveWeapon();
		local ItemIndex = Item ? Item.GetEntityIndex() : 0;
		
		if(!ItemIndex)
			return;
			
		local ItemName = ItemIndex in KillInfectedDropItem.ItemFromDrop ? KillInfectedDropItem.ItemFromDrop[ItemIndex] : "＼(ﾟｰﾟ＼)...";
		if(ItemName.len() != 17) //weapon_pain_pills
			return;
		
		delete KillInfectedDropItem.ItemFromDrop[ItemIndex];
		
		local Type = KillInfectedDropItem.SpecialTypeTable.Pills[RandomInt(0, KillInfectedDropItem.SpecialTypeTable.Pills.len()-1)];
		
		if(Type & 1024)
		{
			local extra = Player.GetHealthBuffer() + RandomInt(KillInfectedDropItem.Settings.ExtraTempPills[0], KillInfectedDropItem.Settings.ExtraTempPills[1]) + 0.5;
			if(extra > KillInfectedDropItem.Settings.MaxTempHealth)
				extra = KillInfectedDropItem.Settings.MaxTempHealth;
			Player.SetHealthBuffer(extra);
		}
		if (Type & 2048)
		{
			local duration = RandomFloat(KillInfectedDropItem.Settings.AdrenalineDuration[0], KillInfectedDropItem.Settings.AdrenalineDuration[1]);
			Player.UseAdrenaline(duration);
		}
		if (Type & 4096)
		{
			local dec = RandomInt(KillInfectedDropItem.Settings.DecreaseValue[0], KillInfectedDropItem.Settings.DecreaseValue[1]);
			local CurTempHealth = Player.GetHealthBuffer();
			if(dec > CurTempHealth)
				dec = CurTempHealth;
			if(!dec)
				return;
				
			if(PlayerID in KillInfectedDropItem.Temp)
			{
				local give = CurTempHealth - KillInfectedDropItem.Temp[PlayerID];
				if (dec > give)
					dec = give;
			}
			else
			{
				local give = Convars.GetFloat("pain_pills_health_value");
				if (dec > give)
					dec = give;
			}
			
			Player.SetHealthBuffer(CurTempHealth - dec);
		}
		if (Type & 8192)
		{
			local delay = RandomFloat(KillInfectedDropItem.Settings.DelayTime[0], KillInfectedDropItem.Settings.DelayTime[1]);
			if(delay > 0.0 && delay < 0.1)
				delay = 0.1;
			if(delay <= 0.0)
				return;
				
			local CurTempHealth = Player.GetHealthBuffer();
			if(!CurTempHealth)
				return;
			local OriTempHealth;
			if(PlayerID in KillInfectedDropItem.Temp)
				OriTempHealth = KillInfectedDropItem.Temp[PlayerID];
			else
				OriTempHealth = CurTempHealth - Convars.GetFloat("pain_pills_health_value");
			
			if(OriTempHealth < 0.0)
				OriTempHealth = 0.0;
			
			Player.SetHealthBuffer(OriTempHealth-0.5);
			
			local DelayGive = function ()
			{
				if(Player.IsIncapacitated() || Player.IsHangingFromLedge() || Player.IsDead() || Player.IsDying())
					return false;
				Player.SetHealthBuffer(CurTempHealth);
				
				return false;
			}
			TimerLib.AddTimer(delay, DelayGive);
		}
		if (Type & 16384)
		{
			Player.SetReviveCount(0);
			NetProps.SetPropInt(Player, "m_isGoingToDie", 0);
		}
	}
	
	OnGameEvent_adrenaline_used = function (params)
	{
		if (KillInfectedDropItem.Settings.SpecialChance <= RandomInt(0, 99))
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
			
		local PlayerID = params.userid;
		
		local Item = Player.GetActiveWeapon();
		local ItemIndex = Item ? Item.GetEntityIndex() : 0;
		
		if(!ItemIndex)
			return;
			
		local ItemName = ItemIndex in KillInfectedDropItem.ItemFromDrop ? KillInfectedDropItem.ItemFromDrop[ItemIndex] : "＼(ﾟｰﾟ＼)...";
		if(ItemName.len() != 17) //weapon_adrenaline
			return;
		
		delete KillInfectedDropItem.ItemFromDrop[ItemIndex];
		
		local Type = KillInfectedDropItem.SpecialTypeTable.Adren[RandomInt(0, KillInfectedDropItem.SpecialTypeTable.Adren.len()-1)];
		
		if(Type & 32768)
		{
			local extra = Player.GetHealthBuffer() + RandomInt(KillInfectedDropItem.Settings.ExtraTempAdren[0], KillInfectedDropItem.Settings.ExtraTempAdren[1]) + 0.5;
			if(extra > KillInfectedDropItem.Settings.MaxTempHealth)
				extra = KillInfectedDropItem.Settings.MaxTempHealth;
			Player.SetHealthBuffer(extra);
		}
		if (Type & 65536)
		{    
			local duration = Convars.GetFloat("adrenaline_duration") + RandomFloat(KillInfectedDropItem.Settings.AdrenalineDuration[0], KillInfectedDropItem.Settings.AdrenalineDuration[1]);
			Player.UseAdrenaline(duration);
		}
		if (Type & 131072)
		{
			local dec = RandomInt(KillInfectedDropItem.Settings.DecreaseValue[0], KillInfectedDropItem.Settings.DecreaseValue[1]);
			local CurTempHealth = Player.GetHealthBuffer();
			if(dec > CurTempHealth)
				dec = CurTempHealth;
			if(PlayerID in KillInfectedDropItem.Temp)
			{
				local give = CurTempHealth - KillInfectedDropItem.Temp[PlayerID];
				if (dec > give)
					dec = give;
			}
			else
			{
				local give = Convars.GetFloat("pain_pills_health_value");
				if (dec > give)
					dec = give;
			}
			
			Player.SetHealthBuffer(CurTempHealth - dec);
		}
		if (Type & 262144)
		{
			local delay = RandomFloat(KillInfectedDropItem.Settings.DelayTime[0], KillInfectedDropItem.Settings.DelayTime[1]);
			if(delay > 0.0 && delay < 0.1)
				delay = 0.1;
			if(delay <= 0.0)
				return;
				
			local CurTempHealth = Player.GetHealthBuffer();
			if(!CurTempHealth)
				return;
				
			local OriTempHealth;
			if(PlayerID in KillInfectedDropItem.Temp)
				OriTempHealth = KillInfectedDropItem.Temp[PlayerID];
			else
				OriTempHealth = CurTempHealth - Convars.GetFloat("adrenaline_health_buffer");
				
			if(OriTempHealth < 0.0)
				OriTempHealth = 0.0;
			
			Player.SetHealthBuffer(OriTempHealth-0.5);
			
			local DelayGive = function ()
			{
				if(Player.IsIncapacitated() || Player.IsHangingFromLedge() || Player.IsDead() || Player.IsDying())
					return false;
				Player.SetHealthBuffer(CurTempHealth);
				
				return false;
			}
			TimerLib.AddTimer(delay, DelayGive);
		}
		if (Type & 524288)
		{
			Player.SetReviveCount(0);
			NetProps.SetPropInt(Player, "m_isGoingToDie", 0);
		}
	}
}

__CollectEventCallbacks(::KillInfectedDropItemEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnDeath::Smoker::KillInfectedDropItem (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	local items = [];
	local index = -1;
	foreach(item, chance in KillInfectedDropItem.Items.Smoker)
	{
		if (chance >= 100)
		{
			items.append(item);
			index++;
		}
		else if (DamageType & DMG_HEADSHOT)
		{
			if ((chance + KillInfectedDropItem.Settings.HeadshotBonus) > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
		else
		{
			if (chance > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
	}
	
	if(index < 0)
		return;
		
	local name = items[RandomInt(0, index)];
	local ent = SpawnEntityFromTable(name, {});
	if(!ent)
		return;
	
	local pos = Victim.GetOrigin();
	pos.z += 20.0;
	ent.SetOrigin(pos);
	
	KillInfectedDropItem.ItemFromDrop[ent.GetEntityIndex()] <- name;
	KillInfectedDropItem.ItemDropAmount++;
	
	if(KillInfectedDropItem.ItemDropAmount >= KillInfectedDropItem.Settings.MaxDropAmount)
	{
		EventLib.OnDeath.Smoker.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Boomer.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Hunter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Spitter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Jockey.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Charger.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Witch.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Tank.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Common.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		delete EventLib.OnDeath.Smoker.KillInfectedDropItem;
		delete EventLib.OnDeath.Boomer.KillInfectedDropItem;
		delete EventLib.OnDeath.Hunter.KillInfectedDropItem;
		delete EventLib.OnDeath.Spitter.KillInfectedDropItem;
		delete EventLib.OnDeath.Jockey.KillInfectedDropItem;
		delete EventLib.OnDeath.Charger.KillInfectedDropItem;
		delete EventLib.OnDeath.Witch.KillInfectedDropItem;
		delete EventLib.OnDeath.Tank.KillInfectedDropItem;
		delete EventLib.OnDeath.Common.KillInfectedDropItem;
	}
}

function EventLib::OnDeath::Boomer::KillInfectedDropItem (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	local items = [];
	local index = -1;
	foreach(item, chance in KillInfectedDropItem.Items.Boomer)
	{
		if (chance >= 100)
		{
			items.append(item);
			index++;
		}
		else if (DamageType & DMG_HEADSHOT)
		{
			if ((chance + KillInfectedDropItem.Settings.HeadshotBonus) > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
		else
		{
			if (chance > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
	}
	
	if(index < 0)
		return;
		
	local name = items[RandomInt(0, index)];
	local ent = SpawnEntityFromTable(name, {});
	if(!ent)
		return;
	
	local pos = Victim.GetOrigin();
	pos.z += 20.0;
	ent.SetOrigin(pos);
	
	KillInfectedDropItem.ItemFromDrop[ent.GetEntityIndex()] <- name;
	KillInfectedDropItem.ItemDropAmount++;
	
	if(KillInfectedDropItem.ItemDropAmount >= KillInfectedDropItem.Settings.MaxDropAmount)
	{
		EventLib.OnDeath.Smoker.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Boomer.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Hunter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Spitter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Jockey.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Charger.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Witch.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Tank.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Common.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		delete EventLib.OnDeath.Smoker.KillInfectedDropItem;
		delete EventLib.OnDeath.Boomer.KillInfectedDropItem;
		delete EventLib.OnDeath.Hunter.KillInfectedDropItem;
		delete EventLib.OnDeath.Spitter.KillInfectedDropItem;
		delete EventLib.OnDeath.Jockey.KillInfectedDropItem;
		delete EventLib.OnDeath.Charger.KillInfectedDropItem;
		delete EventLib.OnDeath.Witch.KillInfectedDropItem;
		delete EventLib.OnDeath.Tank.KillInfectedDropItem;
		delete EventLib.OnDeath.Common.KillInfectedDropItem;
	}
}

function EventLib::OnDeath::Hunter::KillInfectedDropItem (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	local items = [];
	local index = -1;
	foreach(item, chance in KillInfectedDropItem.Items.Hunter)
	{
		if (chance >= 100)
		{
			items.append(item);
			index++;
		}
		else if (DamageType & DMG_HEADSHOT)
		{
			if ((chance + KillInfectedDropItem.Settings.HeadshotBonus) > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
		else
		{
			if (chance > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
	}
	
	if(index < 0)
		return;
		
	local name = items[RandomInt(0, index)];
	local ent = SpawnEntityFromTable(name, {});
	if(!ent)
		return;
	
	local pos = Victim.GetOrigin();
	pos.z += 20.0;
	ent.SetOrigin(pos);
	
	KillInfectedDropItem.ItemFromDrop[ent.GetEntityIndex()] <- name;
	KillInfectedDropItem.ItemDropAmount++;
	
	if(KillInfectedDropItem.ItemDropAmount >= KillInfectedDropItem.Settings.MaxDropAmount)
	{
		EventLib.OnDeath.Smoker.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Boomer.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Hunter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Spitter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Jockey.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Charger.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Witch.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Tank.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Common.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		delete EventLib.OnDeath.Smoker.KillInfectedDropItem;
		delete EventLib.OnDeath.Boomer.KillInfectedDropItem;
		delete EventLib.OnDeath.Hunter.KillInfectedDropItem;
		delete EventLib.OnDeath.Spitter.KillInfectedDropItem;
		delete EventLib.OnDeath.Jockey.KillInfectedDropItem;
		delete EventLib.OnDeath.Charger.KillInfectedDropItem;
		delete EventLib.OnDeath.Witch.KillInfectedDropItem;
		delete EventLib.OnDeath.Tank.KillInfectedDropItem;
		delete EventLib.OnDeath.Common.KillInfectedDropItem;
	}
}

function EventLib::OnDeath::Spitter::KillInfectedDropItem (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	local items = [];
	local index = -1;
	foreach(item, chance in KillInfectedDropItem.Items.Spitter)
	{
		if (chance >= 100)
		{
			items.append(item);
			index++;
		}
		else if (DamageType & DMG_HEADSHOT)
		{
			if ((chance + KillInfectedDropItem.Settings.HeadshotBonus) > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
		else
		{
			if (chance > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
	}
	
	if(index < 0)
		return;
		
	local name = items[RandomInt(0, index)];
	local ent = SpawnEntityFromTable(name, {});
	if(!ent)
		return;
	
	local pos = Victim.GetOrigin();
	pos.z += 20.0;
	ent.SetOrigin(pos);
	
	KillInfectedDropItem.ItemFromDrop[ent.GetEntityIndex()] <- name;
	KillInfectedDropItem.ItemDropAmount++;
	
	if(KillInfectedDropItem.ItemDropAmount >= KillInfectedDropItem.Settings.MaxDropAmount)
	{
		EventLib.OnDeath.Smoker.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Boomer.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Hunter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Spitter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Jockey.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Charger.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Witch.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Tank.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Common.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		delete EventLib.OnDeath.Smoker.KillInfectedDropItem;
		delete EventLib.OnDeath.Boomer.KillInfectedDropItem;
		delete EventLib.OnDeath.Hunter.KillInfectedDropItem;
		delete EventLib.OnDeath.Spitter.KillInfectedDropItem;
		delete EventLib.OnDeath.Jockey.KillInfectedDropItem;
		delete EventLib.OnDeath.Charger.KillInfectedDropItem;
		delete EventLib.OnDeath.Witch.KillInfectedDropItem;
		delete EventLib.OnDeath.Tank.KillInfectedDropItem;
		delete EventLib.OnDeath.Common.KillInfectedDropItem;
	}
}

function EventLib::OnDeath::Jockey::KillInfectedDropItem (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	local items = [];
	local index = -1;
	foreach(item, chance in KillInfectedDropItem.Items.Jockey)
	{
		if (chance >= 100)
		{
			items.append(item);
			index++;
		}
		else if (DamageType & DMG_HEADSHOT)
		{
			if ((chance + KillInfectedDropItem.Settings.HeadshotBonus) > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
		else
		{
			if (chance > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
	}
	
	if(index < 0)
		return;
		
	local name = items[RandomInt(0, index)];
	local ent = SpawnEntityFromTable(name, {});
	if(!ent)
		return;
	
	local pos = Victim.GetOrigin();
	pos.z += 20.0;
	ent.SetOrigin(pos);
	
	KillInfectedDropItem.ItemFromDrop[ent.GetEntityIndex()] <- name;
	KillInfectedDropItem.ItemDropAmount++;
	
	if(KillInfectedDropItem.ItemDropAmount >= KillInfectedDropItem.Settings.MaxDropAmount)
	{
		EventLib.OnDeath.Smoker.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Boomer.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Hunter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Spitter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Jockey.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Charger.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Witch.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Tank.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Common.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		delete EventLib.OnDeath.Smoker.KillInfectedDropItem;
		delete EventLib.OnDeath.Boomer.KillInfectedDropItem;
		delete EventLib.OnDeath.Hunter.KillInfectedDropItem;
		delete EventLib.OnDeath.Spitter.KillInfectedDropItem;
		delete EventLib.OnDeath.Jockey.KillInfectedDropItem;
		delete EventLib.OnDeath.Charger.KillInfectedDropItem;
		delete EventLib.OnDeath.Witch.KillInfectedDropItem;
		delete EventLib.OnDeath.Tank.KillInfectedDropItem;
		delete EventLib.OnDeath.Common.KillInfectedDropItem;
	}
}

function EventLib::OnDeath::Charger::KillInfectedDropItem (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	local items = [];
	local index = -1;
	foreach(item, chance in KillInfectedDropItem.Items.Charger)
	{
		if (chance >= 100)
		{
			items.append(item);
			index++;
		}
		else if (DamageType & DMG_HEADSHOT)
		{
			if ((chance + KillInfectedDropItem.Settings.HeadshotBonus) > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
		else
		{
			if (chance > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
	}
	
	if(index < 0)
		return;
		
	local name = items[RandomInt(0, index)];
	local ent = SpawnEntityFromTable(name, {});
	if(!ent)
		return;
	
	local pos = Victim.GetOrigin();
	pos.z += 20.0;
	ent.SetOrigin(pos);
	
	KillInfectedDropItem.ItemFromDrop[ent.GetEntityIndex()] <- name;
	KillInfectedDropItem.ItemDropAmount++;
	
	if(KillInfectedDropItem.ItemDropAmount >= KillInfectedDropItem.Settings.MaxDropAmount)
	{
		EventLib.OnDeath.Smoker.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Boomer.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Hunter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Spitter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Jockey.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Charger.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Witch.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Tank.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Common.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		delete EventLib.OnDeath.Smoker.KillInfectedDropItem;
		delete EventLib.OnDeath.Boomer.KillInfectedDropItem;
		delete EventLib.OnDeath.Hunter.KillInfectedDropItem;
		delete EventLib.OnDeath.Spitter.KillInfectedDropItem;
		delete EventLib.OnDeath.Jockey.KillInfectedDropItem;
		delete EventLib.OnDeath.Charger.KillInfectedDropItem;
		delete EventLib.OnDeath.Witch.KillInfectedDropItem;
		delete EventLib.OnDeath.Tank.KillInfectedDropItem;
		delete EventLib.OnDeath.Common.KillInfectedDropItem;
	}
}

function EventLib::OnDeath::Tank::KillInfectedDropItem (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	local items = [];
	local index = -1;
	foreach(item, chance in KillInfectedDropItem.Items.Tank)
	{
		if (chance >= 100)
		{
			items.append(item);
			index++;
		}
		else if (DamageType & DMG_HEADSHOT)
		{
			if ((chance + KillInfectedDropItem.Settings.HeadshotBonus) > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
		else
		{
			if (chance > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
	}
	
	if(index < 0)
		return;
		
	local name = items[RandomInt(0, index)];
	local ent = SpawnEntityFromTable(name, {});
	if(!ent)
		return;
	
	local pos = Victim.GetOrigin();
	pos.z += 20.0;
	ent.SetOrigin(pos);
	
	KillInfectedDropItem.ItemFromDrop[ent.GetEntityIndex()] <- name;
	KillInfectedDropItem.ItemDropAmount++;
	
	if(KillInfectedDropItem.ItemDropAmount >= KillInfectedDropItem.Settings.MaxDropAmount)
	{
		EventLib.OnDeath.Smoker.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Boomer.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Hunter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Spitter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Jockey.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Charger.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Witch.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Tank.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Common.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		delete EventLib.OnDeath.Smoker.KillInfectedDropItem;
		delete EventLib.OnDeath.Boomer.KillInfectedDropItem;
		delete EventLib.OnDeath.Hunter.KillInfectedDropItem;
		delete EventLib.OnDeath.Spitter.KillInfectedDropItem;
		delete EventLib.OnDeath.Jockey.KillInfectedDropItem;
		delete EventLib.OnDeath.Charger.KillInfectedDropItem;
		delete EventLib.OnDeath.Witch.KillInfectedDropItem;
		delete EventLib.OnDeath.Tank.KillInfectedDropItem;
		delete EventLib.OnDeath.Common.KillInfectedDropItem;
	}
}

function EventLib::OnDeath::Witch::KillInfectedDropItem (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	local items = [];
	local index = -1;
	foreach(item, chance in KillInfectedDropItem.Items.Witch)
	{
		if (chance >= 100)
		{
			items.append(item);
			index++;
		}
		else if (DamageType & DMG_HEADSHOT)
		{
			if ((chance + KillInfectedDropItem.Settings.HeadshotBonus) > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
		else
		{
			if (chance > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
	}
	
	if(index < 0)
		return;
		
	local name = items[RandomInt(0, index)];
	local ent = SpawnEntityFromTable(name, {});
	if(!ent)
		return;
	
	local pos = Victim.GetOrigin();
	pos.z += 20.0;
	ent.SetOrigin(pos);
	
	KillInfectedDropItem.ItemFromDrop[ent.GetEntityIndex()] <- name;
	KillInfectedDropItem.ItemDropAmount++;
	
	if(KillInfectedDropItem.ItemDropAmount >= KillInfectedDropItem.Settings.MaxDropAmount)
	{
		EventLib.OnDeath.Smoker.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Boomer.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Hunter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Spitter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Jockey.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Charger.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Witch.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Tank.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Common.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		delete EventLib.OnDeath.Smoker.KillInfectedDropItem;
		delete EventLib.OnDeath.Boomer.KillInfectedDropItem;
		delete EventLib.OnDeath.Hunter.KillInfectedDropItem;
		delete EventLib.OnDeath.Spitter.KillInfectedDropItem;
		delete EventLib.OnDeath.Jockey.KillInfectedDropItem;
		delete EventLib.OnDeath.Charger.KillInfectedDropItem;
		delete EventLib.OnDeath.Witch.KillInfectedDropItem;
		delete EventLib.OnDeath.Tank.KillInfectedDropItem;
		delete EventLib.OnDeath.Common.KillInfectedDropItem;
	}
}

function EventLib::OnDeath::Common::KillInfectedDropItem (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	local items = [];
	local index = -1;
	foreach(item, chance in KillInfectedDropItem.Items.Common)
	{
		if (chance >= 100)
		{
			items.append(item);
			index++;
		}
		else if (DamageType & DMG_HEADSHOT)
		{
			if ((chance + KillInfectedDropItem.Settings.HeadshotBonus) > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
		else
		{
			if (chance > RandomInt(0, 99))
			{
				items.append(item);
				index++;
			}
		}
	}
	
	if(index < 0)
		return;
		
	local name = items[RandomInt(0, index)];
	local ent = SpawnEntityFromTable(name, {});
	if(!ent)
		return;
	
	local pos = Victim.GetOrigin();
	pos.z += 20.0;
	ent.SetOrigin(pos);
	
	KillInfectedDropItem.ItemFromDrop[ent.GetEntityIndex()] <- name;
	KillInfectedDropItem.ItemDropAmount++;
	
	if(KillInfectedDropItem.ItemDropAmount >= KillInfectedDropItem.Settings.MaxDropAmount)
	{
		EventLib.OnDeath.Smoker.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Boomer.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Hunter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Spitter.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Jockey.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Charger.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Witch.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Tank.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		EventLib.OnDeath.Common.KillInfectedDropItem <- function (a,b,c,d,e,f,g,h) {};
		delete EventLib.OnDeath.Smoker.KillInfectedDropItem;
		delete EventLib.OnDeath.Boomer.KillInfectedDropItem;
		delete EventLib.OnDeath.Hunter.KillInfectedDropItem;
		delete EventLib.OnDeath.Spitter.KillInfectedDropItem;
		delete EventLib.OnDeath.Jockey.KillInfectedDropItem;
		delete EventLib.OnDeath.Charger.KillInfectedDropItem;
		delete EventLib.OnDeath.Witch.KillInfectedDropItem;
		delete EventLib.OnDeath.Tank.KillInfectedDropItem;
		delete EventLib.OnDeath.Common.KillInfectedDropItem;
	}
}