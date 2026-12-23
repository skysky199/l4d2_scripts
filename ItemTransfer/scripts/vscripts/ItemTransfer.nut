/*
	Item Transfer by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D & L4D2] Gear Transfer
*	Author	:	SilverShot
*	Descrp	:	Survivor bots can automatically pickup and give items. Players can switch, grab or give items.
*	Link	:	https://forums.alliedmods.net/showthread.php?t=137616
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=Silvers
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("WeaponLib/WeaponLib");
IncludeScript("EventLib/OnPlayerRunCmd");

/*
	TransferType:
	1 - Grab
	2 - Swap
	4 - Give
	
	ItemType:
	1 - adrenaline
	2 - pain_pills
	4 - molotov
	8 - pipe_bomb
	16 - vomitjar
	32 - first_aid_kit
	64 - upgradepack_explosive
	128 - upgradepack_incendiary
	256 - defibrillator
*/

::ItemTransfer <-
{
	Phrases = //All copy form Gear Transfer
	{
		Gave = 
		{
			english 	= "{lightgreen}{1}{default} gave {orange}{2}{default} to {lightgreen}{3}{default}"
			tchinese 	= "{lightgreen}{1}{default} 給了 {lightgreen}{3}{default} {orange}{2}{default}"
			schinese 	= "{lightgreen}{1}{default} 给了 {lightgreen}{3}{default} {orange}{2}{default}"
			danish 		= "{lightgreen}{1}{default} gav {orange}{2}{default} til {lightgreen}{3}{default}"
			german 		= "{lightgreen}{1}{default} gibt {orange}{2}{default} an {lightgreen}{3}{default}"
			spanish 	= "{lightgreen}{1}{default} dió {orange}{2}{default} a {lightgreen}{3}{default}"
			hungarian	= "{lightgreen}{1}{default} adott {orange}{2}{default} neki: {lightgreen}{3}{default}"
			portuguese 	= "{lightgreen}{1}{default} deu {orange}{2}{default} para {lightgreen}{3}{default}"
			russian		= "{lightgreen}{1}{default} отдал {orange}{2}{default} {lightgreen}{3}{default}"
		}
		Grabbed =
		{
			english		= "{lightgreen}{1}{default} grabbed {orange}{2}{default} from {lightgreen}{3}{default}"
			tchinese	= "{lightgreen}{1}{default} 拿了 {lightgreen}{3}{default} 的 {orange}{2}{default}"
			schinese	= "{lightgreen}{1}{default} 拿了 {lightgreen}{3}{default} 的 {orange}{2}{default}"
			danish		= "{lightgreen}{1}{default} tog {orange}{2}{default} fra {lightgreen}{3}{default}"
			german		= "{lightgreen}{1}{default} nimmt {orange}{2}{default} von {lightgreen}{3}{default}"
			spanish 	= "{lightgreen}{1}{default} cogió {orange}{2}{default} de {lightgreen}{3}{default}"
			hungarian	= "{lightgreen}{1}{default} felvett {orange}{2}{default} tőle: {lightgreen}{3}{default}"
			portuguese	= "{lightgreen}{1}{default} levou {orange}{2}{default} de {lightgreen}{3}{default}"
			russian		= "{lightgreen}{1}{default} grabbed {orange}{2}{default} от {lightgreen}{3}{default}"
		}
		BotGrabbed =
		{
			english		= "{lightgreen}{1}{default} grabbed {orange}{2}{default}"
			tchinese	= "{lightgreen}{1}{default} 拿了 {orange}{2}{default}"
			schinese 	= "{lightgreen}{1}{default} 拿了 {orange}{2}{default}"
			danish 		= "{lightgreen}{1}{default} tog {orange}{2}{default}"
			german 		= "{lightgreen}{1}{default} nimmt {orange}{2}{default}"
			spanish 	= "{lightgreen}{1}{default} cogió {orange}{2}{default}"
			hungarian 	= "{lightgreen}{1}{default} felvett {orange}{2}{default}"
			portuguese 	= "{lightgreen}{1}{default} levou {orange}{2}{default}"
			russian 	= "{lightgreen}{1}{default} получил {orange}{2}{default}"
		}
		Switched =
		{
			english 	= "{lightgreen}{1}{default} switched {orange}{2}{default} with {lightgreen}{3}{default}"
			tchinese 	= "{lightgreen}{1}{default} 拿 {orange}{2}{default} 與 {lightgreen}{3}{default} 交換"
			schinese 	= "{lightgreen}{1}{default} 将 {orange}{2}{default} 与 {lightgreen}{3}{default} 交换"
			danish 		= "{lightgreen}{1}{default} skiftede {orange}{2}{default} med {lightgreen}{3}{default}"
			german 		= "{lightgreen}{1}{default} wechselt {orange}{2}{default} mit {lightgreen}{3}{default}"
			spanish 	= "{lightgreen}{1}{default} cambió {orange}{2}{default} con {lightgreen}{3}{default}"
			hungarian 	= "{lightgreen}{1}{default} cserélt {orange}{2}{default} vele: {lightgreen}{3}{default}"
			portuguese 	= "{lightgreen}{1}{default} trocou {orange}{2}{default} com {lightgreen}{3}{default}"
			russian 	= "{lightgreen}{1}{default} обменял {orange}{2}{default} у {lightgreen}{3}{default}"
		}
		weapon_molotov =
		{
			english = "a molotov"
			tchinese = "燃燒瓶"
			schinese = "燃烧瓶"
			danish = "en molotov cocktail"
			german = "ein Molotowcocktail"
			spanish = "un molotov"
			hungarian = "egy molotovot"
			portuguese = "um molotov"
			russian = "молотов"
		}
		weapon_pipe_bomb =
		{
			english = "a pipebomb"
			tchinese = "土制炸彈"
			schinese = "土质炸弹"
			danish = "en rørbombe"
			german = "eine Rohrbombe"
			spanish = "una bomba"
			hungarian = "egy csőbombát"
			portuguese = "um pipebomb"
			russian = "бомбу"
		}
		weapon_vomitjar =
		{
			english = "a vomitjar"
			tchinese = "膽汁罐"
			schinese = "胆汁"
			danish = "et brækglas"
			german = "einen Behälter mit Galle"
			spanish = "vómito"
			hungarian = "egy epetartályt"
			portuguese = "um vomitjar"
			russian = "желчь толстяка"
		}
		weapon_first_aid_kit =
		{
			english = "a medkit"
			tchinese = "急救包"
			schinese = "急救包"
			danish = "et førstehjælps sæt"
			german = "das Verbandszeug"
			spanish = "un kit médico"
			hungarian = "egy elsősegély csomagot"
			portuguese = "um medkit"
			russian = "аптечку"
		}
		weapon_pain_pills =
		{
			english = "pain pills"
			tchinese = "止痛藥"
			schinese = "止痛药"
			danish = "smertestillende piller"
			german = "Schmerzmittel"
			spanish = "pastillas"
			hungarian = "egy doboz fájdalomcsillapítót"
			portuguese = "pain pills"
			russian = "таблетки"
		}
		weapon_adrenaline =
		{
			english = "adrenaline"
			tchinese = "腎上腺素"
			schinese = "肾上腺素"
			danish = "adrenalin"
			german = "Adrenalin"
			spanish = "adrenalina"
			hungarian = "egy adrenalin injekciót"
			portuguese = "adrenaline"
			russian = "адреналин"
		}
		weapon_upgradepack_explosive =
		{
			english = "explosive ammo"
			tchinese = "高爆彈藥包"
			schinese = "高爆弹药包"
			danish = "explosivt ammunition"
			german = "Explosivmunition"
			spanish = "munición explosiva"
			hungarian = "egy doboz robbanólövedéket"
			portuguese = "explosive ammo"
			russian = "разрывные патроны"
		}
		weapon_upgradepack_incendiary =
		{
			english = "incendiary ammo"
			tchinese = "燃燒彈藥包"
			schinese = "燃烧弹药包"
			danish = "brændbar ammunition"
			german = "Brandmunition"
			spanish = "munición incendiaria"
			hungarian = "egy doboz gyújtólövedéket"
			portuguese = "incendiary ammo"
			russian = "зажигательные патроны"
		}
		weapon_defibrillator =
		{
			english = "a defibrillator"
			tchinese = "電擊器"
			schinese = "电击器"
			danish = "en hjertestarter"
			german = "ein Defibrillator"
			spanish = "un desfibrilador"
			hungarian = "egy defibrillátort"
			portuguese = "um defibrillator"
			russian = "дефибриллятор"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/ItemTransfer");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/ItemTransfer", Phrases);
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
				if(name[0] != 'w')
					Phrases[name][lang] = "\x01" + phrase;
			}
		}
		
		delete LoadPhrases;
	}
	
	Settings =
	{
		GiveDistance = 150.0
		GrabDistance = 150.0
		TransferIdle = 1
		TransferSwitch = 0
		TransferMethod = 3
		TransferHoldButton = 0
		TransferButton = 8192
		TransferNotifies = 7
		TransferSounds = 1
		TransferVocalize = 1
		TransferStartAuto = 0.0
		TransferTimeout = 5.0
		TransferTypesGive = 511
		TransferTypesGrab = 511
		TransferTypesHuman = 511
		TimerBotGive = 1.0
		TimerBotGrab = 0.5
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("ItemTransfer/Settings", ItemTransfer.Settings.len());
		
		if (Table == null)
		{
			local Array =
			[
				"GiveDistance = 150.0"
				"GrabDistance = 150.0"
				"TransferIdle = 1"
				"TransferSwitch = 0"
				"TransferMethod = 3"
				"TransferHoldButton = 0"
				"TransferButton = 8192"
				"TransferNotifies = 7"
				"TransferSounds = true"
				"TransferVocalize = true"
				"TransferStartAuto = 0.0"
				"TransferTimeout = 5.0"
				"TransferTypesGive = 511"
				"TransferTypesGrab = 511"
				"TransferTypesHuman = 511"
				"TimerBotGive = 1.0"
				"TimerBotGrab = 0.5"
			]
			
			HelperLib.SaveTable("ItemTransfer/Settings", {}, Array);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in ItemTransfer.Settings)
				{
					ItemTransfer.Settings[name] = value;
				}
			}
		}
		
		ItemTransfer.Settings.GiveDistance = ItemTransfer.Settings.GiveDistance.tofloat();
		
		ItemTransfer.Settings.GrabDistance = ItemTransfer.Settings.GrabDistance.tofloat();
		
		ItemTransfer.Settings.TransferIdle = !!ItemTransfer.Settings.TransferIdle;
		
		ItemTransfer.Settings.TransferSwitch = ItemTransfer.Settings.TransferSwitch.tointeger();
		
		ItemTransfer.Settings.TransferMethod = ItemTransfer.Settings.TransferMethod.tointeger();
		
		ItemTransfer.Settings.TransferHoldButton = ItemTransfer.Settings.TransferHoldButton.tointeger();
		
		ItemTransfer.Settings.TransferButton = ItemTransfer.Settings.TransferButton.tointeger();
		
		ItemTransfer.Settings.TransferNotifies = ItemTransfer.Settings.TransferNotifies.tointeger();
		
		ItemTransfer.Settings.TransferSounds = !!ItemTransfer.Settings.TransferSounds;
		
		ItemTransfer.Settings.TransferVocalize = !!ItemTransfer.Settings.TransferVocalize;
		
		ItemTransfer.Settings.TransferStartAuto = ItemTransfer.Settings.TransferStartAuto.tofloat();
		if(ItemTransfer.Settings.TransferStartAuto < 0.0)
			ItemTransfer.Settings.TransferStartAuto = 0.0;
		
		ItemTransfer.Settings.TransferTimeout = ItemTransfer.Settings.TransferTimeout.tofloat();
		
		ItemTransfer.Settings.TransferTypesGive = ItemTransfer.Settings.TransferTypesGive.tointeger();
		
		ItemTransfer.Settings.TransferTypesGrab = ItemTransfer.Settings.TransferTypesGrab.tointeger();
		
		ItemTransfer.Settings.TransferTypesHuman = ItemTransfer.Settings.TransferTypesHuman.tointeger();
		
		ItemTransfer.Settings.TimerBotGive = ItemTransfer.Settings.TimerBotGive.tofloat();
		if(ItemTransfer.Settings.TimerBotGive < 0.0)
			ItemTransfer.Settings.TimerBotGive = 0.0;
		
		ItemTransfer.Settings.TimerBotGrab = ItemTransfer.Settings.TimerBotGrab.tofloat();
		if(ItemTransfer.Settings.TimerBotGrab < 0.0)
			ItemTransfer.Settings.TimerBotGrab = 0.0;
		
		delete LoadSettings;
	}
	
	NextTransferTime = {}
	ItemDropTime = {}
	SlotTable = 
	{
		slot2 = ["weapon_molotov", "weapon_pipe_bomb", "weapon_vomitjar"]
		slot3 = ["weapon_first_aid_kit", "weapon_upgradepack_explosive", "weapon_upgradepack_incendiary", "weapon_defibrillator"]
		slot4 = ["weapon_adrenaline", "weapon_pain_pills"]
	}
	
	ItemTable = 
	{
		weapon_adrenaline				= 1
		weapon_pain_pills				= 2
		weapon_molotov					= 4
		weapon_pipe_bomb				= 8
		weapon_vomitjar					= 16
		weapon_first_aid_kit			= 32
		weapon_upgradepack_explosive	= 64
		weapon_upgradepack_incendiary	= 128
		weapon_defibrillator			= 256
	}
	
	ItemToSlot = 
	{
		weapon_adrenaline				= 4
		weapon_pain_pills				= 4
		weapon_molotov					= 2
		weapon_pipe_bomb				= 2
		weapon_vomitjar					= 2
		weapon_first_aid_kit			= 3
		weapon_upgradepack_explosive	= 3
		weapon_upgradepack_incendiary	= 3
		weapon_defibrillator			= 3
	}
	
	TransferItem = function (Giver, Target, IsFromShove)
	{
		if(!Giver.IsSurvivor()  || Giver.IsIncapacitated()  || Giver.IsDead()  || Giver.IsDying()  || Giver.IsDominatedBySpecialInfected()  
		|| !Target.IsSurvivor() || Target.IsIncapacitated() || Target.IsDead() || Target.IsDying() || Target.IsDominatedBySpecialInfected())
			return;
		
		local ActiveWeapon = Target.GetActiveWeapon();
		if(ActiveWeapon && ActiveWeapon.GetClassname() == "weapon_chainsaw" && Target.GetButtonMask() & IN_ATTACK)
			return;

		local TransType = 6;//Swap or Give
		local ItemType = -1;
		local Item = Giver.GetActiveWeapon();
		local ItemName = Item ? Item.GetClassname() : null
		local Slot = -1;
		
		if(ItemName && (ItemName in this.ItemTable))
			ItemType = this.ItemTable[ItemName];

		if(ItemType == -1 || !(ItemType & this.Settings.TransferTypesHuman))
		{
			TransType = 0;
		}
		else 
		{
			Slot = (ItemName && (ItemName in this.ItemToSlot)) ? this.ItemToSlot[ItemName] : -1;
			if(::HelperLib.GetPlayerWeaponSlot(Target, Slot))
				TransType = 2;//Can not give
			else
				TransType = 4;//Can not swap
		}

		local IsFakeTarget = IsPlayerABot(Target) && (this.Settings.TransferIdle || NetProps.GetPropInt(Target, "m_humanSpectatorUserID") < 1);
		if(TransType == 0 && IsFakeTarget)
			TransType = 1;
		
		if(TransType == 0 || (TransType != 4 && !IsFakeTarget))//Not give and not a valid bot
			return;
		
		//Don't give pills/adrenaline from shoves, the game already does this.
		//Don't allow medkits to be transferred from shoves, so they can heal others!
		if(IsFromShove && ((TransType == 4 && ItemType <= 2) ||(TransType == 4 || TransType == 2) && ItemType == 32))
		{
			this.NextTransferTime[Giver.GetPlayerUserId()] <- Time() + 0.5;
			return;
		}
		
		local Dist = (Giver.GetOrigin() - Target.GetOrigin()).Length();
		if((TransType == 2 || TransType == 4) && Dist <= this.Settings.GiveDistance)
			this.GivePlayerItem(Giver, Target, Item, Slot, ItemType, TransType);
		else if (TransType == 1 && Dist <= this.Settings.GrabDistance)
			this.GivePlayerItem(Giver, Target, Item, Slot, ItemType, TransType);
	}
	
	GivePlayerItem = function (Giver, Target, GiverItem, Slot, ItemType, TransType)
	{
		local GiverID = Giver.GetPlayerUserId();
		local TargetID = Target.GetPlayerUserId();
		local t = Time();
		
		if (GiverID in this.NextTransferTime)
		{
			if(t <= this.NextTransferTime[GiverID])
				return;
		}
		
		this.NextTransferTime[GiverID] <- t + 1.5;
		
		if(this.Settings.TimerBotGive && TransType != 1)
			this.NextTransferTime[TargetID] <- t + this.Settings.TransferTimeout;
		else
			this.NextTransferTime[TargetID] <- t + 1.2;
			
		if(TransType == 1)//Grab
		{
			local GiverInvTable = {};
			local TargetInvTable = {};
			local TargetItem;
			local TargetItemName = "";
			local GrabAnyItem = false;
			
			GetInvTable(Giver, GiverInvTable);
			GetInvTable(Target, TargetInvTable);
			
			foreach(slotname, arr in this.SlotTable)
			{
				if(!(slotname in TargetInvTable))
					continue;
				if(slotname in GiverInvTable)
					continue;
				
				TargetItem = TargetInvTable[slotname];
				TargetItemName = TargetItem.GetClassname();
				
				if(!(TargetItemName in this.ItemTable))
					continue;
				
				if(!(this.ItemTable[TargetItemName] & this.Settings.TransferTypesHuman))
					continue;
				
				GrabAnyItem = true;
				
				this.ItemDropTime[TargetItem.GetEntityIndex()] <- t;
				::HelperLib.DropItemNoFireEvents(Target, TargetItemName);
				
				if (this.Settings.TransferSwitch == 1)
				{
					TargetItem.Kill();
					
					Giver.GiveItemWithSkin(TargetItemName, 0);
					Giver.SwitchToItem(TargetItemName);
					
					local w = Giver.GetActiveWeapon();
					FireGameEvent("weapon_given",
					{
						userid = Giver.GetPlayerUserId()
						giver = Target.GetPlayerUserId()
						weapon = ::WeaponLib.GetWeaponIDFromName(TargetItemName)
						weaponentid = w ? w.GetEntityIndex() : 0
					});
				}
				else if (this.Settings.TransferSwitch == 2)
				{
					local Weapon = Giver.GetActiveWeapon();
					
					TargetItem.Kill();
					Giver.GiveItemWithSkin(TargetItemName, 0);
					Giver.SwitchToItem(TargetItemName);
					
					local w = Giver.GetActiveWeapon();
					FireGameEvent("weapon_given",
					{
						userid = Giver.GetPlayerUserId()
						giver = Target.GetPlayerUserId()
						weapon = ::WeaponLib.GetWeaponIDFromName(TargetItemName)
						weaponentid = w ? w.GetEntityIndex() : 0
					});
					
					if(Weapon)
					{
						NetProps.SetPropEntity(Giver, "m_hActiveWeapon", null);
						Giver.SwitchToItem(Weapon.GetClassname());
					}
				}
				else
				{
					DoEntFire("!self", "Use", "", 0.0, Giver, TargetItem);
					
					::TimerLib.AddTimer(0.0, function()
					{
						if(TargetItem.IsValid() && Target.IsValid() && TargetItem.GetOwnerEntity() == Giver)
						{
							FireGameEvent("weapon_given",
							{
								userid = Giver.GetPlayerUserId()
								giver = Target.GetPlayerUserId()
								weapon = ::WeaponLib.GetWeaponIDFromName(TargetItemName)
								weaponentid = TargetItem.GetEntityIndex()
							});
						}
						
						return false;
					});
				}
				
				break;
			}
			
			if(!GrabAnyItem)
				return;
			
			if(this.Settings.TransferSounds)
			{
				EmitSoundOn("UI/LittleReward.wav", Giver);
			}
			
			if(this.Settings.TransferVocalize)
			{
				this.Vocalize(Giver, ItemType);
			}
			
			if(this.Settings.TransferNotifies & 1)
			{
				local UserLan, Text;
				local GiverName = Giver.GetPlayerName();
				local TargetName = Target.GetPlayerName();
				local ItemNameText; 
				
				local FormatPhraseEx = ::PrintLib.FormatPhraseEx.bindenv(::PrintLib);
				
				foreach(player in ::HelperLib.GetHumans())
				{
					UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
					
					ItemNameText = (TargetItemName in this.Phrases) ? FormatPhraseEx(UserLan, this.Phrases[TargetItemName]) : TargetItemName;
					
					Text = FormatPhraseEx(UserLan, this.Phrases.Grabbed, GiverName, ItemNameText, TargetName);
					
					if(Text != "")
					{
						ClientPrint(player, HUD_PRINTTALK, Text);
					}
				}
			}
		}
		else if(TransType == 2)//Swap
		{
			local GiverItemName = GiverItem.GetClassname();
			local TargetItem = ::HelperLib.GetPlayerWeaponSlot(Target, Slot);
			local TargetItemName = TargetItem.GetClassname();
			
			this.ItemDropTime[GiverItem.GetEntityIndex()] <- Time();
			::HelperLib.DropItemNoFireEvents(Giver, GiverItemName);
			
			this.ItemDropTime[TargetItem.GetEntityIndex()] <- Time();
			::HelperLib.DropItemNoFireEvents(Target, TargetItemName);
			
			DoEntFire("!self", "Use", "", 0.0, Giver, TargetItem);
			DoEntFire("!self", "Use", "", 0.0, Target, GiverItem);
			DoEntFire("!self", "RunScriptCode", format("self.SwitchToItem(\"%s\")", TargetItemName), 0.0, null, Giver);
			
			::TimerLib.AddTimer(0.0, function()
			{
				if(TargetItem.IsValid() && Target.IsValid() && TargetItem.GetOwnerEntity() == Giver)
				{
					FireGameEvent("weapon_given",
					{
						userid = Giver.GetPlayerUserId()
						giver = Target.GetPlayerUserId()
						weapon = ::WeaponLib.GetWeaponIDFromName(TargetItemName)
						weaponentid = TargetItem.GetEntityIndex()
					});
				}
				
				if(GiverItem.IsValid() && Giver.IsValid() && GiverItem.GetOwnerEntity() == Target)
				{
					FireGameEvent("weapon_given",
					{
						userid = Target.GetPlayerUserId()
						giver = Giver.GetPlayerUserId()
						weapon = ::WeaponLib.GetWeaponIDFromName(GiverItemName)
						weaponentid = GiverItem.GetEntityIndex()
					});
				}
				
				return false;
			});
			
			if(this.Settings.TransferSounds)
			{
				EmitSoundOn("UI/LittleReward.wav", Giver);
			}
			
			if(this.Settings.TransferVocalize)
			{
				local TargetItemType = -1;
				if(TargetItem)
				{
					if(TargetItemName in this.ItemTable)
						TargetItemType = this.ItemTable[TargetItemName];
				}
				
				this.Vocalize(Giver, TargetItemType);
				this.Vocalize(Target, ItemType);
			}
			
			if(this.Settings.TransferNotifies & 2)
			{
				local UserLan, Text;
				local GiverName = Giver.GetPlayerName();
				local TargetName = Target.GetPlayerName();
				local ItemNameText; 
				
				local FormatPhraseEx = ::PrintLib.FormatPhraseEx.bindenv(::PrintLib);
				
				foreach(player in ::HelperLib.GetHumans())
				{
					UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
					
					ItemNameText = (GiverItemName in this.Phrases) ? FormatPhraseEx(UserLan, this.Phrases[GiverItemName]) : GiverItemName;
					
					Text = FormatPhraseEx(UserLan, this.Phrases.Switched, GiverName, ItemNameText, TargetName);
					
					if(Text != "")
					{
						ClientPrint(player, HUD_PRINTTALK, Text);
					}
					
					ItemNameText = (TargetItemName in this.Phrases) ? FormatPhraseEx(UserLan, this.Phrases[TargetItemName]) : TargetItemName;
					
					Text = FormatPhraseEx(UserLan, this.Phrases.Gave, TargetName, ItemNameText, GiverName);
					
					if(Text != "")
					{
						ClientPrint(player, HUD_PRINTTALK, Text);
					}
				}
			}
		}
		else if(TransType == 4)//Give
		{
			local GiverItemName = GiverItem.GetClassname();
			
			this.ItemDropTime[GiverItem.GetEntityIndex()] <- Time();
			::HelperLib.DropItemNoFireEvents(Giver, GiverItemName);
			
			if (this.Settings.TransferSwitch == 1)
			{
				GiverItem.Kill();
				
				Target.GiveItemWithSkin(GiverItemName, 0);
				Target.SwitchToItem(GiverItemName);
				
				local w = Target.GetActiveWeapon();
				FireGameEvent("weapon_given",
				{
					userid = Target.GetPlayerUserId()
					giver = Giver.GetPlayerUserId()
					weapon = ::WeaponLib.GetWeaponIDFromName(GiverItemName)
					weaponentid = w.GetEntityIndex()
				});
			}
			else if (this.Settings.TransferSwitch == 2)
			{
				local Weapon = Target.GetActiveWeapon();
				
				GiverItem.Kill();
				
				Target.GiveItemWithSkin(GiverItemName, 0);
				Target.SwitchToItem(GiverItemName);
				
				local w = Target.GetActiveWeapon();
				FireGameEvent("weapon_given",
				{
					userid = Target.GetPlayerUserId()
					giver = Giver.GetPlayerUserId()
					weapon = ::WeaponLib.GetWeaponIDFromName(GiverItemName)
					weaponentid = w.GetEntityIndex()
				});
				
				if(Weapon)
				{
					NetProps.SetPropEntity(Target, "m_hActiveWeapon", null);
					Target.SwitchToItem(Weapon.GetClassname());
				}
			}
			else
			{
				DoEntFire("!self", "Use", "", 0.0, Target, GiverItem);
				
				::TimerLib.AddTimer(0.0, function()
				{
					if(GiverItem.IsValid() && Giver.IsValid() && GiverItem.GetOwnerEntity() == Target)
					{
						FireGameEvent("weapon_given",
						{
							userid = Target.GetPlayerUserId()
							giver = Giver.GetPlayerUserId()
							weapon = ::WeaponLib.GetWeaponIDFromName(GiverItemName)
							weaponentid = GiverItem.GetEntityIndex()
						});
					}
					
					return false;
				});
			}
			
			if(this.Settings.TransferSounds)
			{
				EmitSoundOn("UI/LittleReward.wav", Target);
				EmitSoundOn("UI/BigReward.wav", Giver);
			}
			
			if(this.Settings.TransferVocalize)
			{
				this.Vocalize(Target, ItemType);
			}
			
			if(this.Settings.TransferNotifies & 4)
			{
				local UserLan, Text;
				local GiverName = Giver.GetPlayerName();
				local TargetName = Target.GetPlayerName();
				local ItemNameText; 
				
				local FormatPhraseEx = ::PrintLib.FormatPhraseEx.bindenv(::PrintLib);
				
				foreach(player in ::HelperLib.GetHumans())
				{
					UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
					
					ItemNameText = (GiverItemName in this.Phrases) ? FormatPhraseEx(UserLan, this.Phrases[GiverItemName]) : GiverItemName;
					
					Text = FormatPhraseEx(UserLan, this.Phrases.Gave, GiverName, ItemNameText, TargetName);
					
					if(Text != "")
					{
						ClientPrint(player, HUD_PRINTTALK, Text);
					}
				}
			}
		}
	}
	
	/*
	weapon_adrenaline				= 1
	weapon_pain_pills				= 2
	weapon_molotov					= 4
	weapon_pipe_bomb				= 8
	weapon_vomitjar					= 16
	weapon_first_aid_kit			= 32
	weapon_upgradepack_explosive	= 64
	weapon_upgradepack_incendiary	= 128
	weapon_defibrillator			= 256
	*/
	VocalizeTable =
	{
		Nick = 
		{
			[1] = ["Adrenaline02"],
			[2] = ["TakePills01", "TakePills02", "TakePills03", "TakePills04"],
			[4] = ["TakeMolotov01", "TakeMolotov02"],
			[8] = ["TakePipeBomb01", "TakePipeBomb02"],
			[16] = ["BoomerJar04", "BoomerJar07"],
			[32] = ["TakeFirstAid01", "TakeFirstAid02", "TakeFirstAid03", "TakeFirstAid04", "TakeFirstAid05"],
			[64] = ["ExplosiveAmmo03"],
			[128] = ["IncendAmmo02"],
			[256] = ["Defibrillator03", "Defibrillator05"],
		}
		Coach = 
		{
			[1] = ["Adrenaline02"],
			[2] = ["TakePills01", "TakePills02", "TakePills03", "TakePills04", "TakePills05", "TakePills06"],
			[4] = ["TakeMolotov01", "TakeMolotov02"],
			[8] = ["TakePipeBomb01", "TakePipeBomb02", "TakePipeBomb03"],
			[16] = ["BoomerJar02", "BoomerJar03", "BoomerJar06", "BoomerJar08"],
			[32] = ["TakeFirstAid01", "TakeFirstAid02", "TakeFirstAid03"],
			[64] = ["ExplosiveAmmo03"],
			[128] = ["IncendAmmo02"],
			[256] = ["Defibrillator03", "Defibrillator04"],
		}
		Ellis = 
		{
			[1] = ["Adrenaline02"],
			[2] = ["TakePills01", "TakePills02", "TakePills03"],
			[4] = ["TakeMolotov01", "TakeMolotov02", "TakeMolotov03", "TakeMolotov04", "TakeMolotov05", "TakeMolotov06", "TakeMolotov07", "TakeMolotov08"],
			[8] = ["TakePipeBomb01", "TakePipeBomb02", "TakePipeBomb03"],
			[16] = ["BoomerJar06", "BoomerJar07", "BoomerJar16", "BoomerJar17", "BoomerJar25"],
			[32] = ["TakeFirstAid01", "TakeFirstAid02", "TakeFirstAid03", "TakeFirstAid04"],
			[64] = ["ExplosiveAmmo05", "ExplosiveAmmo06"],
			[128] = ["IncendAmmo04", "IncendAmmo05"],
			[256] = ["Defibrillator05", "Defibrillator06"],
		}
		Rochelle =
		{
			[1] = ["Adrenaline02"],
			[2] = ["TakePills01", "TakePills02", "TakePills03",  "TakePills04"],
			[4] = ["TakeMolotov01", "TakeMolotov02", "TakeMolotov03", "TakeMolotov04"],
			[8] = ["TakePipeBomb01", "TakePipeBomb02"],
			[16] = ["BoomerJar05", "BoomerJar06"],
			[32] = ["TakeFirstAid01", "TakeFirstAid02", "TakeFirstAid03"],
			[64] = ["ExplosiveAmmo06"],
			[128] = ["IncendAmmo04"],
			[256] = ["Defibrillator04", "Defibrillator05"],
		}
		Bill = 
		{
			[1] = ["TakePills01", "TakePills03"],
			[2] = ["TakePills01", "TakePills02", "TakePills03"],
			[4] = ["TakeMolotov01", "TakeMolotov02", "TakeMolotov03"],
			[8] = ["TakePipeBomb01", "TakePipeBomb02", "TakePipeBomb03", "TakePipeBomb04"],
			[16] = ["TakePipeBomb04"],
			[32] = ["TakeFirstAid01", "TakeFirstAid02", "TakeFirstAid03"],
			[64] = ["TakeMolotov03"],
			[128] = ["GnericWeaponPickup03", "NiceJob08", "NiceShot14", "Yes03", "Yes04"],
			[256] = ["TakePills01", "TakePills03"],
		}
		Francis = 
		{
			[1] = ["TakePills01"],
			[2] = ["TakePills01", "TakePills02", "TakePills03"],
			[4] = ["TakeMolotov01", "TakeMolotov02", "TakeMolotov03"],
			[8] = ["TakePipeBomb01", "TakePipeBomb02", "TakePipeBomb03", "TakePipeBomb04", "TakePipeBomb05"],
			//[16] = [],
			[32] = ["TakeFirstAid01", "TakeFirstAid02", "TakeFirstAid03", "TakeFirstAid04"],
			[64] = ["TakePipeBomb04", "TakePipeBomb05"],
			[256] = ["TakePills01"],
			[128] = ["NiceJob01", "NiceJob02", "NiceJob07", "NiceJob14", "NiceJob17"],
		}
		Louis = 
		{
			[1] = ["TakePills01"],
			[2] = ["TakePills01", "TakePills02"],
			[4] = ["TakeMolotov01", "TakeMolotov02", "TakeMolotov03"],
			[8] = ["TakePipeBomb01", "TakePipeBomb02", "TakePipeBomb03", "TakePipeBomb05"],
			[16] = ["GenericResponses23"],
			[32] = ["TakeFirstAid01", "TakeFirstAid02", "TakeFirstAid03"],
			[64] = ["TakePipeBomb01"],
			[128] = ["ReactionPositive05", "ReactionPositive06", "ReactionPositive07", "ReactionPositive09", "ReactionPositive10"],
			[256] = ["TakePills01"],
		}
		Zoey = 
		{
			[1] = ["TakePills03", "TakePills06"],
			[2] = ["Generic20", "TakePills01", "TakePills03", "TakePills05", "TakePills06"],
			[4] = ["TakeMolotov02", "TakeMolotov04", "TakeMolotov05", "TakeMolotov07"],
			[8] = ["TakePipeBomb02", "TakePipeBomb04"],
			[16] = ["TakePipeBomb04"],
			[32] = ["TakeFirstAid01", "TakeFirstAid02", "TakeFirstAid03", "TakeFirstAid05"],
			[24] = ["TakePipeBomb04"],
			[128] = ["Hurrah04", "Hurrah08", "Hurrah11", "NiceJob01", "NiceJob18", "NiceJob36", "NiceJob48", "NiceJob51", "NiceJob57", "NiceShot08", "NiceShot16", "PositiveNoise14", "ReactionNegativeSpecial11", "YouAreWelcome16"],
			[256] = ["TakePills03", "TakePills06"],
		}
	}
	
	CharNameToTalkerName =
	{
		Nick = "Gambler"
		Rochelle = "Producer"
		Coach = "Coach"
		Ellis = "Mechanic"
		Bill = "NamVet"
		Zoey = "TeenGirl"
		Francis = "Biker"
		Louis = "Manager"
	}
	
	Vocalize = function (Player, Type)
	{
		local CharName = GetCharacterDisplayName(Player);
		if(!(CharName in this.VocalizeTable) || !(CharName in this.CharNameToTalkerName))
			return;
		if(!(Type in this.VocalizeTable[CharName]))
			return;
		
		local scenes = this.VocalizeTable[CharName][Type];
		local vocal = scenes[RandomInt(0, scenes.len()-1)];
		local name = this.CharNameToTalkerName[CharName];
		
		Player.PlayScene(format("scenes/%s/%s.vcd", name, vocal), 0.1);
	}
	
	Humans = []
	Bots = []
	GiveIndex = 0
	GrabIndex = 0
	
	UpdateSurvivors = function()
	{
		this.Humans.clear();
		this.Bots.clear();
		
		local player;
		for(local i = 1; i <= MaxClients; i++)
		{
			player = PlayerInstanceFromIndex(i);
			if(player && player.IsSurvivor())
			{
				if(IsPlayerABot(player))
				{
					this.Bots.append(player.GetPlayerUserId());
				}
				else
				{
					this.Humans.append(player.GetPlayerUserId());
				}
			}
		}
		
		return false;
	}
	
	BotGiveScanner = function()
	{
		if(Director.IsPlayingIntro() || !(0 in this.Bots))
			return true;
			
		local BotID = 0;
		if(this.GiveIndex in this.Bots)
		{
			BotID = this.Bots[this.GiveIndex];
			this.GiveIndex++;
		}
		else
		{
			BotID = this.Bots[0];
			this.GiveIndex = 0;
		}
		
		local Bot = GetPlayerFromUserID(BotID);
		if(!Bot)
		{
			this.UpdateSurvivors();
			return true;
		}	
			
		local t = Time();
		
		if(BotID in this.NextTransferTime)
		{
			if(t <= this.NextTransferTime[BotID])
				return true;
		}
		
		if(!Bot.IsSurvivor() || Bot.IsDead() || Bot.IsDying() || Bot.IsIncapacitated() || Bot.IsImmobilized() || Bot.IsDominatedBySpecialInfected())
			return true;
		
		local BotInvTable = {};
		GetInvTable(Bot, BotInvTable);
		
		local player, weapon;
		local HumanInvTable = {};
		
		local Item;
		local ItemType;
		local ItemClassname;
		
		local humans = null;
		
		foreach(slotname, arr in this.SlotTable)
		{
			if (!(slotname in BotInvTable))
				continue;
			
			Item = BotInvTable[slotname];
			ItemClassname = Item.GetClassname();
				
			if (ItemClassname in this.ItemTable)
				ItemType = this.ItemTable[ItemClassname];
			else 
				continue;
				
			if (!(ItemType & this.Settings.TransferTypesGive))
				continue;
			
			if(humans == null)
			{
				humans = [];
				foreach(idx, userid in this.Humans)
				{
					player = GetPlayerFromUserID(userid);
					if(!player)
						continue;
					if(IsPlayerABot(player) || !player.IsSurvivor() || player.IsDead() || player.IsDying() || player.IsIncapacitated() || player.IsImmobilized() || player.IsDominatedBySpecialInfected())
						continue;
					
					weapon = player.GetActiveWeapon();
					if(weapon && weapon.GetClassname() == "weapon_chainsaw" && player.GetButtonMask() & IN_ATTACK)
						continue;
					
					if(userid in this.NextTransferTime)
					{
						if(t <= this.NextTransferTime[userid])
							return true;
					}
					
					humans.append(player);
				}
			}
			
			foreach(idx, player in humans)
			{
				HumanInvTable.clear();
				GetInvTable(player, HumanInvTable);
				
				if(slotname in HumanInvTable)
					continue;
				if((Bot.GetOrigin() - player.GetOrigin()).Length() > this.Settings.GiveDistance)
					continue;
					
				this.ItemDropTime[Item.GetEntityIndex()] <- Time();
				::HelperLib.DropItemNoFireEvents(Bot, ItemClassname);
				
				if (ItemTransfer.Settings.TransferSwitch == 1)
				{
					Item.Kill();
					
					player.GiveItemWithSkin(ItemClassname, 0);
					player.SwitchToItem(ItemClassname);
					
					local w = player.GetActiveWeapon();
					FireGameEvent("weapon_given",
					{
						userid = player.GetPlayerUserId()
						giver = Bot.GetPlayerUserId()
						weapon = ::WeaponLib.GetWeaponIDFromName(ItemClassname)
						weaponentid = w.GetEntityIndex()
					});
				}
				else if (ItemTransfer.Settings.TransferSwitch == 2)
				{
					Item.Kill();
					
					player.GiveItemWithSkin(ItemClassname, 0);
					player.SwitchToItem(ItemClassname);
					
					local w = player.GetActiveWeapon();
					FireGameEvent("weapon_given",
					{
						userid = player.GetPlayerUserId()
						giver = Bot.GetPlayerUserId()
						weapon = ::WeaponLib.GetWeaponIDFromName(ItemClassname)
						weaponentid = w.GetEntityIndex()
					});
					
					if(weapon)
					{
						NetProps.SetPropEntity(player, "m_hActiveWeapon", null);
						player.SwitchToItem(weapon.GetClassname());
					}
				}
				else
				{
					DoEntFire("!self", "Use", "", 0.0, player, Item);
					
					::TimerLib.AddTimer(0.0, function(args)
					{
						if(args.item.IsValid() && args.bot.IsValid() && args.item.GetOwnerEntity() == args.player)
						{
							FireGameEvent("weapon_given",
							{
								userid = args.player.GetPlayerUserId()
								giver = args.bot.GetPlayerUserId()
								weapon = ::WeaponLib.GetWeaponIDFromName(args.name)
								weaponentid = args.item.GetEntityIndex()
							});
						}
						
						return false;
					}, {bot = Bot, player = player, item = Item, name = ItemClassname});
				}
				
				if(this.Settings.TransferSounds)
				{
					EmitSoundOn("UI/LittleReward.wav", player);
					EmitSoundOn("UI/BigReward.wav", Bot);
				}
				
				if(this.Settings.TransferVocalize)
				{
					this.Vocalize(player, ItemType);
				}
				
				if(this.Settings.TransferNotifies & 4)
				{
					local UserLan, Text;
					local GiverName = Bot.GetPlayerName();
					local TargetName = player.GetPlayerName();
					local ItemNameText;
					
					local FormatPhraseEx = ::PrintLib.FormatPhraseEx.bindenv(::PrintLib);
					
					foreach(player in ::HelperLib.GetHumans())
					{
						UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
						
						ItemNameText = (ItemClassname in this.Phrases) ? FormatPhraseEx(UserLan, this.Phrases[ItemClassname]) : ItemClassname;
						
						Text = FormatPhraseEx(UserLan, this.Phrases.Gave, GiverName, ItemNameText, TargetName);
						
						if(Text != "")
						{
							ClientPrint(player, HUD_PRINTTALK, Text);
						}
					}
				}
				
				this.NextTransferTime[player.GetPlayerUserId()] <- t + 0.5;
				this.NextTransferTime[BotID] <- t + 3.0;
				break;
			}
		}
		
		return true;
	}
	
	BotGrabScanner = function()
	{
		if(Director.IsPlayingIntro() || !(0 in this.Bots))
			return true;
			
		local BotID = 0;
		if(this.GrabIndex in this.Bots)
		{
			BotID = this.Bots[this.GrabIndex];
			this.GrabIndex++;
		}
		else
		{
			BotID = this.Bots[0];
			this.GrabIndex = 0;
		}
		
		local Bot = GetPlayerFromUserID(BotID);
		if(!Bot)
		{
			this.UpdateSurvivors();
			return true;
		}	
		
		local t = Time();
		
		if(BotID in this.NextTransferTime)
		{
			if(t <= this.NextTransferTime[BotID])
				return true;
		}
		
		if(!Bot.IsSurvivor() || Bot.IsDead() || Bot.IsDying() || Bot.IsIncapacitated() || Bot.IsImmobilized() || Bot.IsDominatedBySpecialInfected())
			return true;
		
		local pos = Bot.GetOrigin();
		local InvTable = {};
		GetInvTable(Bot, InvTable);
		local Item = null;
		local ItemIndex;
		local ItemType;
		local ItemName;
		
		local Count = 0;
		local WeaponNames = {};
		local NearItems = {};
		
		local GetWeaponNameFromID = ::WeaponLib.GetWeaponNameFromID.bindenv(::WeaponLib);
		local CanSeeOtherEntity = ::HelperLib.CanSeeOtherEntity.bindenv(::HelperLib);
		local slot;
		
		foreach(slotname, weaponarray in this.SlotTable)
		{
			if(slotname in InvTable)
				continue;
			
			foreach(i, w in weaponarray)
			{
				WeaponNames[w] <- slotname;
				Count++;
			}
		}
		
		if(Count <= 0)
			return true;
		
		Count = 0;
		
		while(Item = Entities.FindByClassnameWithin(Item, "weapon_*", pos, this.Settings.GrabDistance))
		{
			if(Item.GetOwnerEntity())
				continue;
			
			ItemIndex = Item.GetEntityIndex();
			if(ItemIndex in this.ItemDropTime)
			{
				if(t - this.ItemDropTime[ItemIndex] <= this.Settings.TransferTimeout)
					continue;
			}
			
			if(NetProps.HasProp(Item, "m_weaponID"))
			{
				if(NetProps.GetPropInt(Item, "m_itemCount") <= 0)
				{
					if(!(NetProps.GetPropInt(Item, "m_spawnflags") & 8))
					{
						continue;
					}
				}
				
				ItemName = GetWeaponNameFromID(NetProps.GetPropInt(Item, "m_weaponID"));
			}
			else
			{
				ItemName = Item.GetClassname();
			}
			
			if(!(ItemName in WeaponNames))
				continue;
			
			slot = WeaponNames[ItemName];
			if(slot in NearItems)
				continue;
			
			if(ItemName in this.ItemTable)
				ItemType = this.ItemTable[ItemName];
			else 
				continue;
			
			if(!CanSeeOtherEntity(Bot, Item))
				continue;
			
			NearItems[slot] <- {item = Item, name = ItemName, type = ItemType};
			Count++;
		}
		
		if(Count <= 0)
			return true;
		
		this.NextTransferTime[BotID] <- t + 1.5;
		
		local humans;
		if(this.Settings.TransferNotifies & 1)
			humans = ::HelperLib.GetHumans();
		
		foreach(slotname, tbl in NearItems)
		{
			Item = tbl.item;
			ItemName = tbl.name;
			ItemType = tbl.type;
			
			DoEntFire("!self", "Use", "", 0.0, Bot, Item);
			
			if(this.Settings.TransferVocalize)
			{
				this.Vocalize(Bot, ItemType);
			}
			
			if(this.Settings.TransferNotifies & 1)
			{
				local UserLan, Text;
				local TargetName = Bot.GetPlayerName();
				local ItemNameText; 
				
				local FormatPhraseEx = ::PrintLib.FormatPhraseEx.bindenv(::PrintLib);
				
				foreach(player in humans)
				{
					UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
					
					ItemNameText = (ItemName in this.Phrases) ? FormatPhraseEx(UserLan, this.Phrases[ItemName]) : ItemName;
					
					Text = FormatPhraseEx(UserLan, this.Phrases.BotGrabbed, TargetName, ItemNameText);
					
					if(Text != "")
					{
						ClientPrint(player, HUD_PRINTTALK, Text);
					}
				}
			}
		}
		
		return true;
	}
}

::ItemTransferEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ItemTransfer.LoadSettings();
	
		if(!(ItemTransfer.Settings.TransferMethod))
		{
			::EventLib.OnPlayerRunCmd.Scanner.ItemTransfer <- function(a,b,c){};
			delete ::EventLib.OnPlayerRunCmd.Scanner.ItemTransfer;
		}
		
		local weaponname;
		foreach(slotname, weaponarray in ItemTransfer.SlotTable)
		{
			for(local i = weaponarray.len()-1; i >= 0; i--)
			{
				weaponname = weaponarray[i];
				if((!(weaponname in ItemTransfer.ItemTable)) || !(ItemTransfer.ItemTable[weaponname] & ItemTransfer.Settings.TransferTypesGrab))
					weaponarray.remove(i);
			}
		}
		
		if(ItemTransfer.Settings.TransferVocalize)
		{
			TimerLib.AddTimer(60.0, function()
			{
				ItemTransfer.Settings.TransferVocalize = true;
				return false;
			});
			
			ItemTransfer.Settings.TransferVocalize = false;
		}
		
		if (ItemTransfer.Settings.TransferNotifies != 0)
		{
			ItemTransfer.LoadPhrases();
			
			TimerLib.AddTimer(60.0, function(n)
			{
				ItemTransfer.Settings.TransferNotifies = n;
				return false;
			}, ItemTransfer.Settings.TransferNotifies);
			
			ItemTransfer.Settings.TransferNotifies = 0;
		}
		else
		{
			delete ItemTransfer.Phrases;
			delete ItemTransfer.LoadPhrases;
		}
		
		TimerLib.AddTimerByName("IT_StartAuto", ItemTransfer.Settings.TransferStartAuto, function()
		{
			if(this.Settings.TimerBotGive)
				::TimerLib.AddTimerByName("IT_AutoGive", this.Settings.TimerBotGive, this.BotGiveScanner.bindenv(::ItemTransfer), null, TIMER_REPEAT);
			if(this.Settings.TimerBotGrab)
				::TimerLib.AddTimerByName("IT_AutoGrab", this.Settings.TimerBotGrab, this.BotGrabScanner.bindenv(::ItemTransfer), null, TIMER_REPEAT);
			return false;
		}.bindenv(::ItemTransfer));
			
		DoEntFire("!self", "RunScriptCode", "::ItemTransfer.UpdateSurvivors();", 1.0, null, Entities.First());
		
		if(!("ItemTransferCache" in getroottable()))
		{
			::ItemTransferCache <- true;
			
			Entities.First().PrecacheScriptSound("UI/BigReward.wav");
			Entities.First().PrecacheScriptSound("UI/LittleReward.wav");
			Entities.First().PrecacheScriptSound("Hint.BigReward");
			Entities.First().PrecacheScriptSound("Hint.LittleReward");
			
			PrecacheSound("UI/BigReward.wav");
			PrecacheSound("UI/LittleReward.wav");
			PrecacheSound("Hint.BigReward");
			PrecacheSound("Hint.LittleReward");
		}
		
		ItemTransferEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(params.team != 2)
			return;
		
		DoEntFire("!self", "RunScriptCode", "::ItemTransfer.UpdateSurvivors();", 0.01, null, Entities.First());
	}
	
	OnGameEvent_round_end = function (params)
	{
		::TimerLib.KillTimer("IT_AutoGive");
		::TimerLib.KillTimer("IT_AutoGrab");
		::TimerLib.KillTimer("IT_StartAuto");
	}
	OnGameEvent_map_transition = function (params)
	{
		this.OnGameEvent_round_end({});
	}
	OnGameEvent_mission_lost = function (params)
	{
		this.OnGameEvent_round_end({});
	}
	OnGameEvent_finale_vehicle_leaving = function (params)
	{
		this.OnGameEvent_round_end({});
	}
	/*
	OnGameEvent_spawner_give_item = function (params)
	{
		if (!ItemTransfer.Settings.TimerBotGrab)
			return;
		if (!("spawner" in params))
			return;
		
		local ent = EntIndexToHScript(params.spawner);
		if(!ent)
			return;
		
		if(params.spawner <= 32 || params.spawner > 2048)
			return;

		local flag = NetProps.GetPropInt(ent, "m_spawnflags");
		
		if( flag & (1<<3) )// Infinite ammo
			return;
		local value = NetProps.GetPropInt(ent, "m_itemCount");
		if(value > 1) // We only need to delete if theres 1 item at the spawn
			return;
			
		local classname = ent.GetClassname(); // Item name
		
		if (classname in ItemTransfer.ItemTable) // Item must be a grenade
			ent.Kill()
	}
	*/
	OnGameEvent_weapon_fire = function (params)
	{	
		switch(params.weaponid)
		{
			case 13: //molotov
			case 14: //pipe
			case 25: //vomitjar
			{
				local player = GetPlayerFromUserID(params.userid);
				if(!player)
					return;
				if(!player.IsSurvivor())
					return;
				
				this.NextTransferTime[params.userid] <- Time() + 2.0;
				break;
			}
		}
	}.bindenv(::ItemTransfer)
	
	OnGameEvent_weapon_given = function (params)
	{
		local t = Time();
		local GiverID = params.giver;
		local Giver = GetPlayerFromUserID(GiverID);
		if(!Giver)
			return;
		if(!IsPlayerABot(Giver))
			this.NextTransferTime[GiverID] <- t + 2.0;
		
		local weaponid = params.weapon;
		//15 = pills, 23 == adrenaline
		if(weaponid != 15 && weaponid != 23)
			return;
		
		local TargetID = params.userid;
		local Target = GetPlayerFromUserID(TargetID);
		if(!Target)
			return;
		
		if (!(TargetID in this.NextTransferTime))
			this.NextTransferTime[TargetID] <- 0.0;
		
		if((this.Settings.TransferNotifies & 4))
		{
			if(this.NextTransferTime[TargetID] < t)
			{
				local ItemClassname = (weaponid == 23) ? "weapon_adrenaline" : "weapon_pain_pills";
				local UserLan, Text;
				local GiverName = Giver.GetPlayerName();
				local TargetName = Target.GetPlayerName();
				local ItemNameText;
				
				local FormatPhraseEx = ::PrintLib.FormatPhraseEx.bindenv(::PrintLib);
				
				foreach(player in ::HelperLib.GetHumans())
				{
					UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
					
					ItemNameText = (ItemClassname in this.Phrases) ? FormatPhraseEx(UserLan, this.Phrases[ItemClassname]) : ItemClassname;
					
					Text = FormatPhraseEx(UserLan, this.Phrases.Gave, GiverName, ItemNameText, TargetName);
					
					if(Text != "")
					{
						ClientPrint(player, HUD_PRINTTALK, "\x01" + Text);
					}
				}
			}
		}
	}.bindenv(::ItemTransfer)
	
	OnGameEvent_weapon_drop = function (params)
	{
		if (!("propid" in params))
			return;
		
		this.ItemDropTime[params.propid] <- Time();
	}.bindenv(::ItemTransfer)
	
	OnGameEvent_player_shoved = function (params)
	{
		if(!(this.Settings.TransferMethod & 1))
			return;
		
		local Victim = "userid" in params ? GetPlayerFromUserID(params.userid) : null;
		if(!Victim)
			return;
		
		local Attacker = "attacker" in params ? GetPlayerFromUserID(params.attacker) : null;
		if(!Attacker)
			return;
		
		this.TransferItem(Attacker, Victim, true);
	}.bindenv(::ItemTransfer)
	
	OnGameEvent_player_bot_replace = function (params)
	{
		local player = params.player;
		local bot = params.player;
		
		if(player in this.NextTransferTime)
		{
			this.NextTransferTime[bot] <- this.NextTransferTime[player];
			delete this.NextTransferTime[player];
		}
	}.bindenv(::ItemTransfer)
	
	OnGameEvent_player_bot_replace = function (params)
	{
		local player = params.player;
		local bot = params.player;
		
		if(bot in this.NextTransferTime)
		{
			this.NextTransferTime[player] <- this.NextTransferTime[bot];
			delete this.NextTransferTime[bot];
		}
	}.bindenv(::ItemTransfer)
}

__CollectEventCallbacks(::ItemTransferEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnPlayerRunCmd.Scanner.ItemTransfer <- function(Player, PlayerID, Button)
{
	switch(this.Settings.TransferMethod & 3)
	{
		case 3:
		{
			if(Button & BUTTON_SHOVE)
				break;
			if(Button & this.Settings.TransferButton)
			{
				if(!this.Settings.TransferHoldButton || (Player.GetButtonMask() & this.Settings.TransferHoldButton))
					break;
			}
			
			return;
		}
		case 1:
		{
			if(!(Button & BUTTON_SHOVE))
				return;
			
			break;
		}
		case 2:
		{
			if(!(Button & this.Settings.TransferButton))
				return;
			if(this.Settings.TransferHoldButton && !(Player.GetButtonMask() & this.Settings.TransferHoldButton))
				return;
			
			break;
		}
		default:
		{
			return;
		}
	}
	
	if(PlayerID in this.NextTransferTime)
	{
		if(Time() <= this.NextTransferTime[PlayerID])
			return;
	}
	
	local max = (this.Settings.GiveDistance > this.Settings.GrabDistance) ? this.Settings.GiveDistance : this.Settings.GrabDistance;
	local LookingPlayer = ::HelperLib.GetLookingEntityEx(Player, ["player"], max);
	if(!LookingPlayer)
		return;
	
	::TimerLib.AddTimer(0.1, function()
	{
		if(Player.IsValid() && LookingPlayer.IsValid())
			this.TransferItem(Player, LookingPlayer, ((Button & BUTTON_SHOVE) != 0));
		return false;
	}.bindenv(this));
}.bindenv(::ItemTransfer)