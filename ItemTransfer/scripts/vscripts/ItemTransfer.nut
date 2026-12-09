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
		
		if(ItemTransfer.Settings.TimerBotGive < 0)
			ItemTransfer.Settings.TimerBotGive = 0;
		if(ItemTransfer.Settings.TimerBotGrab < 0)
			ItemTransfer.Settings.TimerBotGrab = 0;
		if(ItemTransfer.Settings.TransferStartAuto < 0)
			ItemTransfer.Settings.TransferStartAuto = 0;
			
		if(ItemTransfer.Settings.TransferHoldButton)
		{
			EventLib.OnPlayerRunCmd.Scanner.ItemTransfer <- function(Player, PlayerID, Button)
			{
				if(Player.GetButtonMask() & ItemTransfer.Settings.TransferHoldButton)
				{
					if((Button & ItemTransfer.Settings.TransferButton && ItemTransfer.Settings.TransferMethod & 2) || (Button & BUTTON_SHOVE && ItemTransfer.Settings.TransferMethod & 1))
					{
						if (PlayerID in ItemTransfer.NextTransferTime)
						{
							if(Time() <= ItemTransfer.NextTransferTime[PlayerID])
								return;
						}
						
						local LookingPlayer = null;
						local pos = Player.GetOrigin();
						local vec = Player.GetForwardVector();
						local dot_saved = 0.0;
						
						foreach(i, survivorid in ItemTransfer.SurvivorTable)
						{
							if(survivorid == PlayerID)
								continue;
							
							local survivor = GetPlayerFromUserID(survivorid);
							if(survivor)
							{
								if(!survivor.IsSurvivor())
									continue;
								
								local vec2 = survivor.GetOrigin() - pos;
								local dot = vec.x*vec2.x + vec.y*vec2.y + vec.z*vec2.z;
								if(dot < 0.0)
									continue;
								
								local vec_len = (vec.LengthSqr())*(vec2.LengthSqr());
								if(vec_len == 0.0)
									continue;
									
								dot = dot*dot/vec_len;
								
								if(dot > 0.8 && dot > dot_saved)
								{
									dot_saved = dot;
									LookingPlayer = survivor;
								}
							}
						}
						
						//local LookingPlayer = HelperLib.GetLookingEntity(Player);
						if(!LookingPlayer)
							return;
						//if(!LookingPlayer.IsPlayer())
							//return;
						
						local delay = function(args)
						{
							if(args.Player.IsValid() && args.LookingPlayer.IsValid())
								ItemTransfer.TransferItem(args.Player, args.LookingPlayer, args.Button);
						}
						
						TimerLib.AddTimer(0.1, delay, {Player = Player, LookingPlayer = LookingPlayer, Button = Button & BUTTON_SHOVE});
						
						//ItemTransfer.TransferItem(Player, LookingPlayer, Button & BUTTON_SHOVE);
					}
				}
			}
		}
		
		if (!(ItemTransfer.Settings.TransferMethod))
		{
			EventLib.OnPlayerRunCmd.Scanner.ItemTransfer <- function(a,b,c){};
			delete EventLib.OnPlayerRunCmd.Scanner.ItemTransfer;
		}
		if (ItemTransfer.Settings.TransferVocalize)
			ItemTransfer.Settings.TransferVocalize = Time() + 60.0;
		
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
	
	TransferItem = function (Giver, Target, IsFromShove)
	{
		if(!Giver.IsSurvivor() || NetProps.GetPropEntity(Giver, "m_reviveTarget") || Giver.IsIncapacitated() || Giver.IsHangingFromLedge() || Giver.IsDominatedBySpecialInfected() || Giver.IsDead() || Giver.IsDying()
		|| !Target.IsSurvivor() || Target.IsIncapacitated() || Target.IsHangingFromLedge() || Target.IsDominatedBySpecialInfected() || Target.IsDead() || Target.IsDying())
			return;
			
		local ActiveWeapon = Target.GetActiveWeapon();
		if(ActiveWeapon && ActiveWeapon.GetClassname() == "weapon_chainsaw" && Target.GetButtonMask() & IN_ATTACK)
			return;

		local TransType = 6;//Swap or Give
		local ItemType = -1;
		local Item = Giver.GetActiveWeapon();
		local Slot = -1;
		
		if(Item)
		{
			local Classname = Item.GetClassname();
			
			if (Classname in ItemTransfer.ItemTable)
				ItemType = ItemTransfer.ItemTable[Classname];
		}

		if(ItemType == -1 || !(ItemType & ItemTransfer.Settings.TransferTypesHuman))
			TransType = 0;
		else 
		{
			Slot = ItemTransfer.GetItemSlot(ItemType);
			if(HelperLib.GetPlayerWeaponSlot(Target, Slot))
				TransType = 2;//Can not give
			else
				TransType = 4;//Can not swap
		}

		local IsFakeTarget = IsPlayerABot(Target) && (NetProps.GetPropInt(Target, "m_humanSpectatorUserID") < 1 || ItemTransfer.Settings.TransferIdle);
		if(TransType == 0 && IsFakeTarget)
			TransType = 1;
		
		if(TransType == 0 || (TransType != 4 && !IsFakeTarget))//Not give and not a valid bot
			return;
		
		//Don't give pills/adrenaline from shoves, the game already does this.
		//Don't allow medkits to be transferred from shoves, so they can heal others!
		if(IsFromShove && ((TransType == 4 && ItemType <= 2) ||(TransType == 4 || TransType == 2) && ItemType == 32))
		{
			ItemTransfer.NextTransferTime[Giver.GetPlayerUserId()] <- Time() + 0.5;
			return;
		}
		
		local Dist = (Giver.GetOrigin() - Target.GetOrigin()).Length();
		if((TransType == 2 || TransType == 4) && Dist <= ItemTransfer.Settings.GiveDistance)
			ItemTransfer.GivePlayerItem(Giver, Target, Item, Slot, ItemType, TransType);
		else if (TransType == 1 && Dist <= ItemTransfer.Settings.GrabDistance)
			ItemTransfer.GivePlayerItem(Giver, Target, Item, Slot, ItemType, TransType);
	}
	
	GivePlayerItem = function (Giver, Target, Item, Slot, ItemType, TransType)
	{
		local GiverID = Giver.GetPlayerUserId();
		local TargetID = Target.GetPlayerUserId();
		local CurrentTime = Time();
		
		if (GiverID in ItemTransfer.NextTransferTime)
		{
			if(CurrentTime <= ItemTransfer.NextTransferTime[GiverID])
				return;
		}
		
		ItemTransfer.NextTransferTime[GiverID] <- CurrentTime + 1.5;
		
		if(ItemTransfer.Settings.TimerBotGive && TransType != 1)
			ItemTransfer.NextTransferTime[TargetID] <- CurrentTime + ItemTransfer.Settings.TransferTimeout;
		else
			ItemTransfer.NextTransferTime[TargetID] <- CurrentTime + 1.2;
			
		if(TransType == 1)//Grab
		{
			local GiverInvTable = {};
			local TargetInvTable = {};
			local TargetItemName = "";
			local GrabAnyItem = false;
			
			GetInvTable(Giver, GiverInvTable);
			GetInvTable(Target, TargetInvTable);
			
			foreach(slotname, weaponarray in ItemTransfer.SlotTable)
			{
				if (slotname in TargetInvTable)
				{
					if (!(slotname in GiverInvTable))
					{
						TargetItemName = TargetInvTable[slotname].GetClassname();
						if(ItemTransfer.ItemTable[TargetItemName] & ItemTransfer.Settings.TransferTypesHuman)
						{
							GrabAnyItem = true;
							
							ItemTransfer.ItemDropTime[TargetInvTable[slotname].GetEntityIndex()] <- Time();
							HelperLib.DropItemNoFireEvents(Target, TargetItemName);
							
							//Giver.GiveItemWithSkin(TargetItemName, 0);
							
							if (ItemTransfer.Settings.TransferSwitch == 1)
							{
								TargetInvTable[slotname].Kill();
								Giver.GiveItemWithSkin(TargetItemName, 0);
								
								Giver.SwitchToItem(TargetItemName);
							}
							else if (ItemTransfer.Settings.TransferSwitch == 2)
							{
								local GiverActiveWeapon = Giver.GetActiveWeapon();
								
								TargetInvTable[slotname].Kill();
								Giver.GiveItemWithSkin(TargetItemName, 0);
								
								Giver.SwitchToItem(TargetItemName);
								
								if(GiverActiveWeapon)
									Giver.SwitchToItem(GiverActiveWeapon.GetClassname());
							}
							else
							{
								//TargetInvTable[slotname].SetOrigin(Giver.GetCenter());
								DoEntFire("!self", "Use", "", 0.0, Giver, TargetInvTable[slotname]);
							}
							
							break;
						}
					}
				}
			}
			
			if(!GrabAnyItem)
				return;
			
			if(ItemTransfer.Settings.TransferSounds)
			{
				Giver.PrecacheScriptSound("UI/LittleReward.wav");
				EmitSoundOn("UI/LittleReward.wav", Giver);
			}
			
			if(ItemTransfer.Settings.TransferVocalize)
			{
				ItemTransfer.Vocalize(Giver, ItemType);
			}
			
			if(ItemTransfer.Settings.TransferNotifies & 1 && Time() >= 60.0)
			{
				foreach(player in HelperLib.GetHumans())
				{
					local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
					local Text;
					
					if (UserLan in ItemTransfer.Phrases.Grabbed)
						Text = ItemTransfer.Phrases.Grabbed[UserLan];
					else 
						Text = ItemTransfer.Phrases.Grabbed.english;
						
					Text = HelperLib.StringReplace(Text, "{1}", Giver.GetPlayerName());
					Text = HelperLib.StringReplace(Text, "{3}", Target.GetPlayerName());
					
					if(UserLan in ItemTransfer.Phrases[TargetItemName])
						Text = HelperLib.StringReplace(Text, "{2}", ItemTransfer.Phrases[TargetItemName][UserLan]);
					else
						Text = HelperLib.StringReplace(Text, "{2}", ItemTransfer.Phrases[TargetItemName].english);
					
					ClientPrint(player, HUD_PRINTTALK, Text);
				}
			}
		}
		else if(TransType == 2)//Swap
		{
			local ItemClassname = Item.GetClassname();
			local TargetItem = HelperLib.GetPlayerWeaponSlot(Target, Slot);
			local TargetItemName = TargetItem.GetClassname();
			
			ItemTransfer.ItemDropTime[Item.GetEntityIndex()] <- Time();
			HelperLib.DropItemNoFireEvents(Giver, ItemClassname);
			//Item.SetOrigin(Giver.GetCenter());
			
			ItemTransfer.ItemDropTime[TargetItem.GetEntityIndex()] <- Time();
			HelperLib.DropItemNoFireEvents(Target, TargetItemName);
			//TargetItem.SetOrigin(Target.GetCenter());
			
			DoEntFire("!self", "Use", "", 0.0, Giver, TargetItem);
			DoEntFire("!self", "Use", "", 0.0, Target, Item);
			DoEntFire("!self", "RunScriptCode", format("self.SwitchToItem(\"%s\")", TargetItemName), 0.0, null, Giver);
			
			if(ItemTransfer.Settings.TransferSounds)
			{
				Giver.PrecacheScriptSound("UI/LittleReward.wav");
				EmitSoundOn("UI/LittleReward.wav", Giver);
			}
			
			if(ItemTransfer.Settings.TransferVocalize)
			{
				local TargetItemType = -1;
				if(TargetItem)
				{
					local Classname = TargetItem.GetClassname();
					
					if (Classname in ItemTransfer.ItemTable)
						TargetItemType = ItemTransfer.ItemTable[Classname];
				}
				
				ItemTransfer.Vocalize(Giver, TargetItemType);
				ItemTransfer.Vocalize(Target, ItemType);
			}
			
			if(ItemTransfer.Settings.TransferNotifies & 2 && Time() >= 60.0)
			{
				foreach(player in HelperLib.GetHumans())
				{
					local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
					local Text;
					
					if (UserLan in ItemTransfer.Phrases.Switched)
						Text = ItemTransfer.Phrases.Switched[UserLan];
					else 
						Text = ItemTransfer.Phrases.Switched.english;
						
					Text = HelperLib.StringReplace(Text, "{1}", Giver.GetPlayerName());
					Text = HelperLib.StringReplace(Text, "{3}", Target.GetPlayerName());
					
					if(UserLan in ItemTransfer.Phrases[ItemClassname])
						Text = HelperLib.StringReplace(Text, "{2}", ItemTransfer.Phrases[ItemClassname][UserLan]);
					else
						Text = HelperLib.StringReplace(Text, "{2}", ItemTransfer.Phrases[ItemClassname].english);
					
					ClientPrint(player, HUD_PRINTTALK, "\x01" + Text);
					
					if (UserLan in ItemTransfer.Phrases.Gave)
						Text = ItemTransfer.Phrases.Gave[UserLan];
					else 
						Text = ItemTransfer.Phrases.Gave.english;
						
					Text = HelperLib.StringReplace(Text, "{1}", Target.GetPlayerName());
					Text = HelperLib.StringReplace(Text, "{3}", Giver.GetPlayerName());
					
					if(UserLan in ItemTransfer.Phrases[TargetItemName])
						Text = HelperLib.StringReplace(Text, "{2}", ItemTransfer.Phrases[TargetItemName][UserLan]);
					else
						Text = HelperLib.StringReplace(Text, "{2}", ItemTransfer.Phrases[TargetItemName].english);
					
					ClientPrint(player, HUD_PRINTTALK, "\x01" + Text);
				}
			}
		}
		else if(TransType == 4)//Give
		{
			local ItemClassname = Item.GetClassname();
			
			ItemTransfer.ItemDropTime[Item.GetEntityIndex()] <- Time();
			HelperLib.DropItemNoFireEvents(Giver, ItemClassname);
			
			if (ItemTransfer.Settings.TransferSwitch == 1)
			{
				Item.Kill();
				Target.GiveItemWithSkin(ItemClassname, 0);
				
				Target.SwitchToItem(ItemClassname);
			}
			else if (ItemTransfer.Settings.TransferSwitch == 2)
			{
				local TargetActiveWeapon = Target.GetActiveWeapon();
				
				Item.Kill();
				Target.GiveItemWithSkin(ItemClassname, 0);
				
				Target.SwitchToItem(ItemClassname);
				
				if(TargetActiveWeapon)
					Target.SwitchToItem(TargetActiveWeapon.GetClassname());
			}
			else
			{
				//Item.SetOrigin(Target.GetCenter());
				DoEntFire("!self", "Use", "", 0.0, Target, Item);
			}
			
			if(ItemTransfer.Settings.TransferSounds)
			{
				Target.PrecacheScriptSound("UI/LittleReward.wav");
				Giver.PrecacheScriptSound("UI/BigReward.wav");
				EmitSoundOn("UI/LittleReward.wav", Target);
				EmitSoundOn("UI/BigReward.wav", Giver);
			}
			
			if(ItemTransfer.Settings.TransferVocalize)
			{
				ItemTransfer.Vocalize(Target, ItemType);
			}
			
			if(ItemTransfer.Settings.TransferNotifies & 4 && Time() >= 60.0)
			{
				foreach(player in HelperLib.GetHumans())
				{
					local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
					local Text;
					
					if (UserLan in ItemTransfer.Phrases.Gave)
						Text = ItemTransfer.Phrases.Gave[UserLan];
					else 
						Text = ItemTransfer.Phrases.Gave.english;
						
					Text = HelperLib.StringReplace(Text, "{1}", Giver.GetPlayerName());
					Text = HelperLib.StringReplace(Text, "{3}", Target.GetPlayerName());
					
					if(UserLan in ItemTransfer.Phrases[ItemClassname])
						Text = HelperLib.StringReplace(Text, "{2}", ItemTransfer.Phrases[ItemClassname][UserLan]);
					else
						Text = HelperLib.StringReplace(Text, "{2}", ItemTransfer.Phrases[ItemClassname].english);
					
					ClientPrint(player, HUD_PRINTTALK, "\x01" + Text);
				}
			}
		}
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
	
	GetItemSlot = function (itemtype)
	{
		if(itemtype <= 0)
			return -1;
		else if(itemtype <= 2)
			return 4;
		else if(itemtype <= 16)
			return 2;
		else if(itemtype <= 256)
			return 3;
		else
			return -1;
	}
	
	VocalizeTable =
	{
		Nick = 
		{
			Pipe = ["takepipebomb01", "takepipebomb02"]
			Molo = ["takemolotov01", "takemolotov02"]
			Kit = ["takefirstaid01", "takefirstaid02", "takefirstaid03", "takefirstaid04", "takefirstaid05"]
		}
		Coach = 
		{
			Pipe = ["takepipebomb01", "takepipebomb02", "takepipebomb03"]
			Molo = ["takemolotov01", "takemolotov02"]
			Kit = ["takefirstaid01", "takefirstaid02", "takefirstaid03"]
		}
		Ellis = 
		{
			Pipe = ["takepipebomb01", "takepipebomb02", "takepipebomb03"]
			Molo = ["takemolotov01", "takemolotov02", "takemolotov03", "takemolotov04", "takemolotov05", "takemolotov06", "takemolotov07", "takemolotov08"]
			Kit = ["takefirstaid01", "takefirstaid02", "takefirstaid03", "takefirstaid04"]
		}
		Rochelle =
		{
			Pipe = ["takepipebomb01", "takepipebomb02"]
			Molo = ["takemolotov01", "takemolotov02", "takemolotov03", "takemolotov04"]
			Kit = ["takefirstaid01", "takefirstaid02", "takefirstaid03"]
		}
		Bill = 
		{
			Pipe = ["TakePipeBomb01", "TakePipeBomb02", "TakePipeBomb03", "TakePipeBomb04"]
			Molo = ["TakeMolotov01", "TakeMolotov02", "TakeMolotov03"]
			Kit = ["TakeFirstAid01", "TakeFirstAid02", "TakeFirstAid03"]
		}
		Francis = 
		{
			Pipe = ["TakePipeBomb01", "TakePipeBomb02", "TakePipeBomb03", "TakePipeBomb04", "TakePipeBomb05"]
			Molo = ["TakeMolotov01", "TakeMolotov02", "TakeMolotov03"]
			Kit = ["TakeFirstAid01", "TakeFirstAid02", "TakeFirstAid03", "TakeFirstAid04"]
		}
		Louis = 
		{
			Pipe = ["TakePipeBomb01", "TakePipeBomb02", "TakePipeBomb03", "takepipebomb05"]
			Molo = ["TakeMolotov01", "TakeMolotov02", "TakeMolotov03"]
			Kit = ["TakeFirstAid01", "TakeFirstAid02", "TakeFirstAid03"]
		}
		Zoey = 
		{
			Pipe = ["TakePipeBomb02", "takepipebomb04"]
			Molo = ["TakeMolotov02", "takemolotov04", "takemolotov05", "takemolotov07"]
			Kit = ["TakeFirstAid01", "TakeFirstAid02", "TakeFirstAid03", "takefirstaid05"]
		}
	}
	
	CharNameToModelName =
	{
		Nick = "gambler"
		Rochelle = "producer"
		Coach = "coach"
		Ellis = "mechanic"
		Bill = "NamVet"
		Zoey = "TeenGirl"
		Francis = "Biker"
		Louis = "Manager"
	}
	
	Vocalize = function (Player, Type)
	{
		if(!ItemTransfer.Settings.TransferVocalize || Time() < ItemTransfer.Settings.TransferVocalize)
			return;
		
		if(Type != 4 && Type != 8 && Type != 32)//molotov, pipe, medkit
			return;

		local CharName = GetCharacterDisplayName(Player);
		local Vocal = "";
		local Model = "";
		if(CharName in ItemTransfer.VocalizeTable)
		{
			if(Type == 4)//molotov
				Vocal = ItemTransfer.VocalizeTable[CharName].Molo[RandomInt(0, ItemTransfer.VocalizeTable[CharName].Molo.len()-1)];
			else if (Type == 8)//pipe
				Vocal = ItemTransfer.VocalizeTable[CharName].Pipe[RandomInt(0, ItemTransfer.VocalizeTable[CharName].Pipe.len()-1)];
			else if (Type == 32)//medkit
				Vocal = ItemTransfer.VocalizeTable[CharName].Kit[RandomInt(0, ItemTransfer.VocalizeTable[CharName].Kit.len()-1)];
				
			Model = ItemTransfer.CharNameToModelName[CharName];
			
			Player.PlayScene(format("scenes/%s/%s.vcd", Model, Vocal), 0.1);
		}
	}
	
	UpdateSurvivorTable = function()
	{
		ItemTransfer.SurvivorTable <- {};
		
		local index = 0;
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsSurvivor())
			{
				ItemTransfer.SurvivorTable[index] <- player.GetPlayerUserId();
				index++;
			}
		}
		
		return false;
	}
	
	SurvivorTable = {}
	
	UpdateBotTable = function()
	{
		ItemTransfer.BotTable <- {};
		
		local index = 0;
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(IsPlayerABot(player) && player.IsSurvivor())
			{
				ItemTransfer.BotTable[index] <- player.GetPlayerUserId();
				index++;
			}
		}
		
		return false;
	}
	
	BotTable = {}
	BotCount =
	{
		Grab = 0
		Give = 0
	}
	
	BotGiveScanner = function()
	{
		if(Director.IsPlayingIntro() || !ItemTransfer.BotTable.len())
			return true;
			
		local BotID = 0;
		if(ItemTransfer.BotCount.Give in ItemTransfer.BotTable)
		{
			BotID = ItemTransfer.BotTable[ItemTransfer.BotCount.Give];
			ItemTransfer.BotCount.Give++;
		}
		else
		{
			BotID = ItemTransfer.BotTable[0];
			ItemTransfer.BotCount.Give = 0;
		}
		
		if(!BotID)
		{
			ItemTransfer.UpdateBotTable();
			return true;
		}	
			
		local CurrentTime = Time();
		
		if (BotID in ItemTransfer.NextTransferTime)
		{
			if(CurrentTime <= ItemTransfer.NextTransferTime[BotID])
				return true;
		}
		
		local Bot = GetPlayerFromUserID(BotID);
		if(!Bot)
		{
			ItemTransfer.UpdateBotTable();
			return true;
		}
		if(Bot.IsDying() || Bot.IsDead() || Bot.IsIncapacitated() || Bot.IsHangingFromLedge())
			return true;
		if(HelperLib.GetCurrentUseAction(Bot) == UseAction_Healing)
			return true;
		
		local InvTable = {};
		GetInvTable(Bot, InvTable);
		local HumanInvTable = {};
		local Item = null;
		local ItemType = 0;
		local ItemClassname = "";
		
		foreach(slotname, weaponarray in ItemTransfer.SlotTable)
		{
			if (!(slotname in InvTable))
				continue;
			
			Item = InvTable[slotname];
			ItemClassname = Item.GetClassname();
				
			if (ItemClassname in ItemTransfer.ItemTable)
				ItemType = ItemTransfer.ItemTable[ItemClassname];
			else 
				continue;
				
			if (!(ItemType & ItemTransfer.Settings.TransferTypesGive))
				continue;
			
			foreach(idx, PlayerID in ItemTransfer.SurvivorTable)
			{
				local player = GetPlayerFromUserID(PlayerID);
				if(!player)
					continue;
				if(IsPlayerABot(player) || !player.IsSurvivor() || player.IsDying() || player.IsDead() || player.IsIncapacitated() || player.IsHangingFromLedge())
					continue;
				
				local ActiveWeapon = player.GetActiveWeapon();
				if(ActiveWeapon && ActiveWeapon.GetClassname() == "weapon_chainsaw" && player.GetButtonMask() & IN_ATTACK)
					continue;
				
				if (PlayerID in ItemTransfer.NextTransferTime)
				{
					if(CurrentTime <= ItemTransfer.NextTransferTime[PlayerID])
						return true;
				}
				
				GetInvTable(player, HumanInvTable);
				
				if (slotname in HumanInvTable)
					continue;
				if((Bot.GetOrigin() - player.GetOrigin()).Length() > ItemTransfer.Settings.GiveDistance)
					continue;
					
				ItemTransfer.ItemDropTime[Item.GetEntityIndex()] <- Time();
				HelperLib.DropItemNoFireEvents(Bot, ItemClassname);
				
				if (ItemTransfer.Settings.TransferSwitch == 1)
				{
					Item.Kill();
					player.GiveItemWithSkin(ItemClassname, 0);
					
					player.SwitchToItem(ItemClassname);
				}
				else if (ItemTransfer.Settings.TransferSwitch == 2)
				{
					local TargetActiveWeapon = player.GetActiveWeapon();
					
					Item.Kill();
					player.GiveItemWithSkin(ItemClassname, 0);
					
					player.SwitchToItem(ItemClassname);
					
					if(TargetActiveWeapon)
						player.SwitchToItem(TargetActiveWeapon.GetClassname());
				}
				else
				{
					//Item.SetOrigin(player.GetCenter());
					DoEntFire("!self", "Use", "", 0.0, player, Item);
				}
				
				if(ItemTransfer.Settings.TransferSounds)
				{
					player.PrecacheScriptSound("UI/LittleReward.wav");
					Bot.PrecacheScriptSound("UI/BigReward.wav");
					EmitSoundOn("UI/LittleReward.wav", player);
					EmitSoundOn("UI/BigReward.wav", Bot);
				}
				
				if(ItemTransfer.Settings.TransferVocalize)
				{
					ItemTransfer.Vocalize(player, ItemType);
				}
				
				if(ItemTransfer.Settings.TransferNotifies & 4 && Time() >= 60.0)
				{
					foreach(human in HelperLib.GetHumans())
					{
						local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
						local Text;
						
						if (UserLan in ItemTransfer.Phrases.Gave)
							Text = ItemTransfer.Phrases.Gave[UserLan];
						else 
							Text = ItemTransfer.Phrases.Gave.english;
							
						Text = HelperLib.StringReplace(Text, "{1}", Bot.GetPlayerName());
						Text = HelperLib.StringReplace(Text, "{3}", player.GetPlayerName());
						
						if(UserLan in ItemTransfer.Phrases[ItemClassname])
							Text = HelperLib.StringReplace(Text, "{2}", ItemTransfer.Phrases[ItemClassname][UserLan]);
						else
							Text = HelperLib.StringReplace(Text, "{2}", ItemTransfer.Phrases[ItemClassname].english);
						
						ClientPrint(human, HUD_PRINTTALK, "\x01" + Text);
					}
				}
				
				ItemTransfer.NextTransferTime[BotID] <- CurrentTime + 1.5;
				break;
			}
		}
		
		return true;
	}
	
	BotGrabScanner = function()
	{
		if(Director.IsPlayingIntro() || !ItemTransfer.BotTable.len())
			return true;
			
		local BotID = 0;
		if(ItemTransfer.BotCount.Grab in ItemTransfer.BotTable)
		{
			BotID = ItemTransfer.BotTable[ItemTransfer.BotCount.Grab];
			ItemTransfer.BotCount.Grab++;
		}
		else
		{
			BotID = ItemTransfer.BotTable[0];
			ItemTransfer.BotCount.Grab = 0;
		}
		
		if(!BotID)
		{
			ItemTransfer.UpdateBotTable();
			return true;
		}	
		
		local CurrentTime = Time();
		
		if (BotID in ItemTransfer.NextTransferTime)
		{
			if(CurrentTime <= ItemTransfer.NextTransferTime[BotID])
				return true;
		}
		
		local Bot = GetPlayerFromUserID(BotID);
		if(!Bot)
		{
			ItemTransfer.UpdateBotTable();
			return true;
		}
		if(Bot.IsDying() || Bot.IsDead() || Bot.IsIncapacitated() || Bot.IsHangingFromLedge())
			return true;
		if(HelperLib.GetCurrentUseAction(Bot) == UseAction_Healing)
			return true;
		
		local InvTable = {};
		GetInvTable(Bot, InvTable);
		local Item = null;
		local ItemType = 0;
		local ItemIndex = 0;
		local ItemName = "";
		
		local NearItems = [];
		
		foreach(slotname, weaponarray in ItemTransfer.SlotTable)
		{
			if (slotname in InvTable)
				continue;
			
			foreach(idx, weaponname in weaponarray)
			{
				if (!(ItemTransfer.ItemTable[weaponname] & ItemTransfer.Settings.TransferTypesGrab))
					continue;
				
				if(!NearItems.len())
				{
					Item = null;
					while (Item = Entities.FindByClassnameWithin(Item, "weapon_*", Bot.GetOrigin(), ItemTransfer.Settings.GrabDistance))
					{
						if(HelperLib.GetOwner(Item) || !HelperLib.CanSeeOtherEntity(Bot, Item))
							continue;
						
						ItemIndex = Item.GetEntityIndex();
						if(ItemIndex in ItemTransfer.ItemDropTime)
						{
							if(CurrentTime - ItemTransfer.ItemDropTime[ItemIndex] <= ItemTransfer.Settings.TransferTimeout)
								continue;
						}
						
						if(NetProps.HasProp(Item, "m_itemCount"))
						{
							if(NetProps.GetPropInt(Item, "m_itemCount") <= 0)
							{
								if(NetProps.HasProp(Item, "m_spawnflags"))
								{
									if(!(NetProps.GetPropInt(Item, "m_spawnflags") & 8))
									{
										continue;
									}
								}
								else
									continue;
							}
						}
						
						ItemName = HelperLib.StringReplace(Item.GetClassname(), "_spawn", "");
						if (ItemName in ItemTransfer.ItemTable)
							ItemType = ItemTransfer.ItemTable[ItemName];
						else 
							continue;
						
						NearItems.append({item = Item, name = ItemName, type = ItemType});
					}
					
					if(!NearItems.len())
						return true;
				}
				
				foreach(idx, tbl in NearItems)
				{
					if(tbl.name != weaponname)
						continue;
					
					Item = tbl.item;
					ItemType = tbl.type;
					
					local ActiveWeapon = Bot.GetActiveWeapon();
					
					DoEntFire("!self", "Use", "", 0.0, Bot, Item);
					
					if(ActiveWeapon)
						Bot.SwitchToItem(ActiveWeapon.GetClassname());
					
					if(ItemTransfer.Settings.TransferVocalize)
					{
						ItemTransfer.Vocalize(Bot, ItemType);
					}
					
					if(ItemTransfer.Settings.TransferNotifies & 1 && Time() >= 60.0)
					{
						foreach(human in HelperLib.GetHumans())
						{
							local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
							local Text;
							
							if (UserLan in ItemTransfer.Phrases.BotGrabbed)
								Text = ItemTransfer.Phrases.BotGrabbed[UserLan];
							else 
								Text = ItemTransfer.Phrases.BotGrabbed.english;
								
							Text = HelperLib.StringReplace(Text, "{1}", Bot.GetPlayerName());
							
							if(UserLan in ItemTransfer.Phrases[weaponname])
								Text = HelperLib.StringReplace(Text, "{2}", ItemTransfer.Phrases[weaponname][UserLan]);
							else
								Text = HelperLib.StringReplace(Text, "{2}", ItemTransfer.Phrases[weaponname].english);
							
							ClientPrint(human, HUD_PRINTTALK, "\x01" + Text);
						}
					}
					
					break;
				}
				
				if(Item)
					return true;
			}
			
			if(Item)
				return true;
		}
		
		return true;
	}
}

::ItemTransferEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ItemTransfer.LoadSettings();
		
		if (ItemTransfer.Settings.TransferNotifies != 0)
			ItemTransfer.LoadPhrases();
		else
		{
			delete ItemTransfer.Phrases;
			delete ItemTransfer.LoadPhrases;
		}
		
		local StartAuto = function()
		{
			if (ItemTransfer.Settings.TimerBotGive)
				TimerLib.AddTimerByName("IT_AutoGive", ItemTransfer.Settings.TimerBotGive, ItemTransfer.BotGiveScanner, null, TIMER_REPEAT);
			if (ItemTransfer.Settings.TimerBotGrab)
				TimerLib.AddTimerByName("IT_AutoGrab", ItemTransfer.Settings.TimerBotGrab, ItemTransfer.BotGrabScanner, null, TIMER_REPEAT);
				
			return false;
		}
		
		if (ItemTransfer.Settings.TransferStartAuto)
			TimerLib.AddTimerByName("IT_StartAuto", ItemTransfer.Settings.TransferStartAuto, StartAuto);
		else
			StartAuto();
			
		TimerLib.AddTimer(1.0, ItemTransfer.UpdateBotTable);
		TimerLib.AddTimer(1.0, ItemTransfer.UpdateSurvivorTable);
		
		ItemTransferEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(params.team != 2)
			return;
		
		TimerLib.AddTimer(1.0, ItemTransfer.UpdateBotTable);
		TimerLib.AddTimer(1.0, ItemTransfer.UpdateSurvivorTable);
	}
	
	OnGameEvent_round_end = function (params)
	{
		TimerLib.KillTimer("IT_AutoGive");
		TimerLib.KillTimer("IT_AutoGrab");
		TimerLib.KillTimer("IT_StartAuto");
	}
	OnGameEvent_map_transition = function (params)
	{
		ItemTransferEvents.OnGameEvent_round_end({});
	}
	OnGameEvent_mission_lost = function (params)
	{
		ItemTransferEvents.OnGameEvent_round_end({});
	}
	OnGameEvent_finale_vehicle_leaving = function (params)
	{
		ItemTransferEvents.OnGameEvent_round_end({});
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
		//14 = pipe, 13 = molotov, 25 = vomitjar
		if(params.weaponid == 14 || params.weaponid == 13 || params.weaponid == 25)
		{
			local player = GetPlayerFromUserID(params.userid);
			if(!player)
				return;
			if(!player.IsSurvivor())
				return;
			
			ItemTransfer.NextTransferTime[params.userid] <- Time() + 2.0;
		}
	}
	
	OnGameEvent_weapon_given = function (params)
	{
		local Giver = GetPlayerFromUserID(params.giver);
		if(!Giver)
			return;
		if(!IsPlayerABot(Giver))
			ItemTransfer.NextTransferTime[params.giver] <- Time() + 2.0;

		local weapon = params.weapon;
		//15 = pills, 23 == adrenaline
		if(weapon == 15 || weapon == 23)
		{
			local Target = GetPlayerFromUserID(params.userid);
			local TargetID = params.userid;
			
			if (!(TargetID in ItemTransfer.NextTransferTime))
				ItemTransfer.NextTransferTime[TargetID] <- 0.0;
			
			if((ItemTransfer.Settings.TransferNotifies & 4) && ItemTransfer.NextTransferTime[TargetID] < Time() && Time() >= 60.0)
			{
				local ItemClassname;

				if(weapon == 23)
					ItemClassname = "weapon_adrenaline";
				else
					ItemClassname = "weapon_pain_pills";
					
				foreach(player in HelperLib.GetHumans())
				{
					local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
					local Text;
					
					if (UserLan in ItemTransfer.Phrases.Gave)
						Text = ItemTransfer.Phrases.Gave[UserLan];
					else 
						Text = ItemTransfer.Phrases.Gave.english;
						
					Text = HelperLib.StringReplace(Text, "{1}", Giver.GetPlayerName());
					Text = HelperLib.StringReplace(Text, "{3}", Target.GetPlayerName());
					
					if(UserLan in ItemTransfer.Phrases[ItemClassname])
						Text = HelperLib.StringReplace(Text, "{2}", ItemTransfer.Phrases[ItemClassname][UserLan]);
					else
						Text = HelperLib.StringReplace(Text, "{2}", ItemTransfer.Phrases[ItemClassname].english);
					
					ClientPrint(player, HUD_PRINTTALK, "\x01" + Text);
				}
			}
			
			if(ItemTransfer.Settings.TimerBotGive && IsPlayerABot(Target))
			{
				ItemTransfer.NextTransferTime[TargetID] <- Time() + 3.0;
			}
		}
	}
	
	OnGameEvent_weapon_drop = function (params)
	{
		if (!("propid" in params))
			return;
		
		ItemTransfer.ItemDropTime[params.propid] <- Time();
	}
	
	OnGameEvent_player_shoved = function (params)
	{
		if (!(ItemTransfer.Settings.TransferMethod & 1))
			return;
		if (!("userid" in params))
			return;
		
		local Victim = GetPlayerFromUserID(params.userid);
		if(!Victim)
			return;
		
		local Attacker = GetPlayerFromUserID(params.attacker);
		if(!Attacker)
			return;
		
		ItemTransfer.TransferItem(Attacker, Victim, true);
	}
	
	OnGameEvent_player_bot_replace = function (params)
	{
		if(params.player in ItemTransfer.NextTransferTime)
		{
			ItemTransfer.NextTransferTime[params.bot] <- ItemTransfer.NextTransferTime[params.player];
			delete ItemTransfer.NextTransferTime[params.player];
		}
	}
	OnGameEvent_player_bot_replace = function (params)
	{
		if(params.bot in ItemTransfer.NextTransferTime)
		{
			ItemTransfer.NextTransferTime[params.player] <- ItemTransfer.NextTransferTime[params.bot];
			delete ItemTransfer.NextTransferTime[params.bot];
		}
	}
}

__CollectEventCallbacks(::ItemTransferEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnPlayerRunCmd::Scanner::ItemTransfer (Player, PlayerID, Button)
{
	if((Button & ItemTransfer.Settings.TransferButton && ItemTransfer.Settings.TransferMethod & 2) || (Button & BUTTON_SHOVE && ItemTransfer.Settings.TransferMethod & 1))
	{
		if (PlayerID in ItemTransfer.NextTransferTime)
		{
			if(Time() <= ItemTransfer.NextTransferTime[PlayerID])
				return;
		}
		
		local LookingPlayer = null;
		local pos = Player.EyePosition();
		local vec = Player.GetForwardVector();
		local dot_saved = 0.0;
		vec.z = 0.0;
		
		foreach(i, survivorid in ItemTransfer.SurvivorTable)
		{
			if(survivorid == PlayerID)
				continue;
			
			local survivor = GetPlayerFromUserID(survivorid);
			if(survivor)
			{
				if(!survivor.IsSurvivor())
					continue;
				
				local vec2 = survivor.GetOrigin() - pos;
				vec2.z = 0.0;
				local dot = vec.x*vec2.x + vec.y*vec2.y;
				if(dot < 0.0)
					continue;
				
				local vec_len = (vec.LengthSqr())*(vec2.LengthSqr());
				if(vec_len == 0.0)
					continue;
					
				dot = dot*dot/vec_len;
				
				if(dot > 0.8 && dot > dot_saved)
				{
					dot_saved = dot;
					LookingPlayer = survivor;
				}
			}
		}
		
		//local LookingPlayer = HelperLib.GetLookingEntity(Player);
		if(!LookingPlayer)
			return;
		//if(!LookingPlayer.IsPlayer())
			//return;
		if(LookingPlayer.IsDominatedBySpecialInfected())
			return;
		
		local delay = function(args)
		{
			if(args.Player.IsValid() && args.LookingPlayer.IsValid())
				ItemTransfer.TransferItem(args.Player, args.LookingPlayer, args.Button);
		}
		
		TimerLib.AddTimer(0.1, delay, {Player = Player, LookingPlayer = LookingPlayer, Button = Button & BUTTON_SHOVE});
		
		//ItemTransfer.TransferItem(Player, LookingPlayer, Button & BUTTON_SHOVE);
	}
}