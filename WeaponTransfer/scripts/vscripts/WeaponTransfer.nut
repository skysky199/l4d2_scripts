/*
	Weapon Transfer by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("WeaponLib/WeaponLib");
IncludeScript("EventLib/OnPlayerRunCmd");

::WeaponTransfer <-
{
	Phrases = //Some copy form Item Transfer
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
		
		weapon_smg =
		{
			english = "smg"
			tchinese = "衝鋒槍"
			schinese = "冲锋枪"
		}
		weapon_smg_silenced =
		{
			english = "silenced smg"
			tchinese = "消音衝鋒槍"
			schinese = "消音冲锋枪"
		}
		weapon_smg_mp5 =
		{
			english = "MP5"
			tchinese = "MP5衝鋒槍"
			schinese = "MP5冲锋枪"
		}
		weapon_shotgun_chrome =
		{
			english = "chrome shotgun"
			tchinese = "鉻合金霰彈槍"
			schinese = "铬合金霰弹枪"
		}
		weapon_pumpshotgun =
		{
			english = "pump shotgun"
			tchinese = "泵動式霰彈槍"
			schinese = "泵动式霰弹枪"
		}
		weapon_shotgun_spas =
		{
			english = "SPAS shotgun"
			tchinese = "SPAS霰彈槍"
			schinese = "SPAS霰弹枪"
		}
		weapon_autoshotgun =
		{
			english = "auto shotgun"
			tchinese = "自動霰彈槍"
			schinese = "自动霰弹枪"
		}
		weapon_rifle =
		{
			english = "M-16 assault rifle"
			tchinese = "M-16 突擊步槍"
			schinese = "M-16 突击步枪"
		}
		weapon_rifle_ak47 =
		{
			english = "AK-47"
			tchinese = "AK-47"
			schinese = "AK-47"
		}
		weapon_rifle_desert =
		{
			english = "combat assault rifle"
			tchinese = "戰鬥突擊步槍"
			schinese = "战斗突击步枪"
		}
		weapon_rifle_sg552 =
		{
			english = "SG 552"
			tchinese = "SG 552"
			schinese = "SG 552"
		}
		weapon_hunting_rifle =
		{
			english = "hunting rifle"
			tchinese = "獵槍"
			schinese = "猎枪"
		}
		weapon_sniper_military =
		{
			english = "military sniper rifle"
			tchinese = "軍用狙擊槍"
			schinese = "军用狙击枪"
		}
		weapon_sniper_scout =
		{
			english = "scout sniper rifle"
			tchinese = "偵察狙擊槍"
			schinese = "侦察狙击枪"
		}
		weapon_sniper_awp =
		{
			english = "AWP sniper rifle"
			tchinese = "AWP狙擊槍"
			schinese = "AWP狙击枪"
		}
		weapon_grenade_launcher =
		{
			english = "grenade launcher"
			tchinese = "榴彈發射器"
			schinese = "榴弹发射器"
		}
		weapon_rifle_m60 =
		{
			english = "M60 machine gun"
			tchinese = "M60機槍"
			schinese = "M60机枪"
		}
		weapon_pistol =
		{
			english = "pistol"
			tchinese = "手槍"
			schinese = "手枪"
		}
		weapon_pistol_magnum =
		{
			english = "magnum pistol"
			tchinese = "麥格農手槍"
			schinese = "马格南手枪"
		}
		weapon_chainsaw =
		{
			english = "chainsaw"
			tchinese = "電鋸"
			schinese = "电锯"
		}
		weapon_melee =
		{
			english = "melee weapon"
			tchinese = "近戰武器"
			schinese = "近战武器"
		}
		baseball_bat =
		{
			english = "baseball bat"
			tchinese = "棒球棍"
			schinese = "棒球棍"
		}
		cricket_bat =
		{
			english = "cricket bat"
			tchinese = "板球棍"
			schinese = "板球棍"
		}
		crowbar =
		{
			english = "crowbar"
			tchinese = "撬棍"
			schinese = "撬棍"
		}
		electric_guitar =
		{
			english = "guitar"
			tchinese = "吉他"
			schinese = "吉他"
		}
		fireaxe =
		{
			english = "fireaxe"
			tchinese = "消防斧"
			schinese = "消防斧"
		}
		frying_pan =
		{
			english = "frying pan"
			tchinese = "平底鍋"
			schinese = "平底锅"
		}
		golfclub =
		{
			english = "golf club"
			tchinese = "高爾夫球杆"
			schinese = "高尔夫球杆"
		}
		katana =
		{
			english = "katana"
			tchinese = "武士刀"
			schinese = "武士刀"
		}
		knife =
		{
			english = "knife"
			tchinese = "小刀"
			schinese = "小刀"
		}
		machete =
		{
			english = "machete"
			tchinese = "開山刀"
			schinese = "开山刀"
		}
		pitchfork =
		{
			english = "pitchfork"
			tchinese = "乾草叉"
			schinese = "干草叉"
		}
		shovel =
		{
			english = "shovel"
			tchinese = "鏟子"
			schinese = "铲子"
		}
		tonfa =
		{
			english = "tonfa"
			tchinese = "警棍"
			schinese = "警棍"
		}
		riotshield =
		{
			english = "riot shield"
			tchinese = "防暴盾"
			schinese = "防暴盾"
		}
		weapon_morgenstern =
		{
			english = "morgenstern"
			tchinese = "晨曦之星"
			schinese = "晨曦之星"
		}
		weapon_shadowhand =
		{
			english = "shadow hand"
			tchinese = "暗影之手"
			schinese = "暗影之手"
		}
		weapon_sof =
		{
			english = "sword of fire"
			tchinese = "火焰之劍"
			schinese = "火焰之剑"
		}
		weapon_chalice =
		{
			english = "chalice"
			tchinese = "聖杯"
			schinese = "圣杯"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/WeaponTransfer");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/WeaponTransfer", Phrases);
		}
		else 
		{
			foreach(name, lan in Table)
			{
				if (name in Phrases)
				{
					foreach(lang, phrase in lan)
					{
						if(phrase == "")
						{
							Phrases[name][lang] <- "(o゜▽゜)o☆";
							delete Phrases[name][lang];
						}
						else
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
				if(name[0] == 'G' || name[0] == 'S')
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
		TransferMethod = 2
		TransferHoldButton = 131072
		TransferButton = 65536
		TransferNotifies = 7
		TransferSounds = 1
		TransferTypes = 3
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("WeaponTransfer/Settings");
		
		if (Table == null)
		{
			local Array =
			[
				"GiveDistance = 150.0"
				"GrabDistance = 150.0"
				"TransferIdle = 1"
				"TransferMethod = 2"
				"TransferHoldButton = 131072"
				"TransferButton = 65536"
				"TransferNotifies = 7"
				"TransferSounds = 1"
				"TransferTypes = 3"
			]
			
			HelperLib.SaveTable("WeaponTransfer/Settings", {}, Array);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in WeaponTransfer.Settings)
				{
					WeaponTransfer.Settings[name] = value;
				}
			}
		}
		
		if(WeaponTransfer.Settings.TransferHoldButton)
		{
			EventLib.OnPlayerRunCmd.Scanner.WeaponTransfer <- function(Player, PlayerID, Button)
			{
				if(Player.GetButtonMask() & WeaponTransfer.Settings.TransferHoldButton)
				{
					if((Button & WeaponTransfer.Settings.TransferButton && WeaponTransfer.Settings.TransferMethod & 2) || (Button & BUTTON_SHOVE && WeaponTransfer.Settings.TransferMethod & 1))
					{
						if (PlayerID in WeaponTransfer.NextTransferTime)
						{
							if(Time() <= WeaponTransfer.NextTransferTime[PlayerID])
								return;
						}
						
						local LookingPlayer = null;
						local pos = Player.EyePosition();
						local vec = Player.GetForwardVector();
						local dot_saved = 0.0;
						vec.z = 0.0;
						
						foreach(i, botid in WeaponTransfer.BotTable)
						{
							local bot = GetPlayerFromUserID(botid);
							if(bot)
							{
								local vec2 = bot.GetOrigin() - pos;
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
									LookingPlayer = bot;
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
								WeaponTransfer.TransferWeapon(args.Player, args.LookingPlayer);
						}
						
						TimerLib.AddTimer(0.1, delay, {Player = Player, LookingPlayer = LookingPlayer});
						
						//WeaponTransfer.TransferWeapon(Player, LookingPlayer);
					}
				}
			}
		}
		
		if (!(WeaponTransfer.Settings.TransferMethod))
		{
			EventLib.OnPlayerRunCmd.Scanner.WeaponTransfer <- function(a,b,c){};
			delete EventLib.OnPlayerRunCmd.Scanner.WeaponTransfer;
		}
		
		delete LoadSettings;
	}
	
	NextTransferTime = {}
	SlotTable = 
	{
		slot0 = ["weapon_smg", "weapon_smg_silenced", "weapon_smg_mp5", "weapon_shotgun_chrome", 
		"weapon_pumpshotgun", "weapon_shotgun_spas", "weapon_autoshotgun", "weapon_rifle", 
		"weapon_rifle_ak47", "weapon_rifle_desert", "weapon_rifle_sg552", "weapon_hunting_rifle", 
		"weapon_sniper_military", "weapon_sniper_scout", "weapon_sniper_awp", "weapon_grenade_launcher", 
		"weapon_rifle_m60"]
		slot1 = ["weapon_pistol", "weapon_pistol_magnum", "weapon_chainsaw", "weapon_melee"]
	}
	
	ValidateMelee = function(args)
	{
		if(args.Player.IsValid())
		{
			if(!args.Weapon)
			{
				if(!(Player.IsDead() || Player.IsDying()))
				{
					Player.GiveItemWithSkin(args.WeaponName, 0);
				}
			}
			else if(!args.Weapon.IsValid())
			{
				if(!(Player.IsDead() || Player.IsDying()))
				{
					Player.GiveItemWithSkin(args.WeaponName, 0);
				}
			}
		}
	}
	
	UpdateBotTable = function()
	{
		WeaponTransfer.BotTable <- {};
		
		local index = 0;
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(IsPlayerABot(player) && player.IsSurvivor())
			{
				WeaponTransfer.BotTable[index] <- player.GetPlayerUserId();
				index++;
			}
		}
		
		return false;
	}
	
	BotTable = {}
	
	TransferWeapon = function (Giver, Target)
	{
		if(!Giver.IsSurvivor() || NetProps.GetPropEntity(Giver, "m_reviveTarget") || Giver.IsIncapacitated() || Giver.IsHangingFromLedge() || Giver.IsDominatedBySpecialInfected() || Giver.IsDead() || Giver.IsDying()
		|| !Target.IsSurvivor() || Target.IsIncapacitated() || Target.IsHangingFromLedge() || Target.IsDominatedBySpecialInfected() || Target.IsDead() || Target.IsDying())
			return;
		
		local IsFakeTarget = IsPlayerABot(Target) && (NetProps.GetPropInt(Target, "m_humanSpectatorUserID") < 1 || WeaponTransfer.Settings.TransferIdle);
		if(!IsFakeTarget)
			return;

		local TransType = 6;//Swap or Give
		local ItemType = -1;
		local Item = Giver.GetActiveWeapon();
		local Slot = -1;
		
		local Inv = {};
		GetInvTable(Giver, Inv);
		
		local wep0 = "slot0" in Inv ? Inv.slot0 : null;
		if(wep0)
		{
			if(wep0.Clip1() <= 0 && HelperLib.GetReserveAmmo(wep0, Giver) <= 0)
			{
				local target_wep0 = HelperLib.GetPlayerWeaponSlot(Target, 0);
				if(target_wep0)
				{
					if(target_wep0.Clip1() > 0 || HelperLib.GetReserveAmmo(target_wep0, Target) > 0)
						Item = wep0;
				}
			}
		}
		local wep1 = "slot1" in Inv ? Inv.slot1 : null;
		
		if(!wep0 && HelperLib.GetPlayerWeaponSlot(Target, 0))
		{
			TransType = 1;
			ItemType = 3;
		}
		else if (!wep1 && HelperLib.GetPlayerWeaponSlot(Target, 1))
		{
			TransType = 1;
			ItemType = 3;
		}
		else if(Item)
		{
			if(wep0 == Item)
			{
				Slot = 0;
				ItemType = 1;
			}
			else if(wep1 == Item)
			{
				Slot = 1;
				ItemType = 2;
			}
			else
			{
				TransType = 1;
				ItemType = 3;
			}
		}
		if(ItemType == -1 || !(ItemType & WeaponTransfer.Settings.TransferTypes))
		{
			return;
		}
		else if(TransType > 1)
		{
			if(HelperLib.GetPlayerWeaponSlot(Target, Slot))
				TransType = 2;//Can not give
			else
				TransType = 4;//Can not swap
		}
		
		local Dist = (Giver.GetOrigin() - Target.GetOrigin()).Length();
		if((TransType == 2 || TransType == 4) && Dist <= WeaponTransfer.Settings.GiveDistance)
			WeaponTransfer.GivePlayerWeapon(Giver, Target, Item, Slot, ItemType, TransType);
		else if (TransType == 1 && Dist <= WeaponTransfer.Settings.GrabDistance)
			WeaponTransfer.GivePlayerWeapon(Giver, Target, Item, Slot, ItemType, TransType);
	}
	
	GivePlayerWeapon = function (Giver, Target, Item, Slot, ItemType, TransType)
	{
		local GiverIndex = Giver.GetEntityIndex();
		local TargetIndex = Target.GetEntityIndex();
		local CurrentTime = Time();
		
		if (GiverIndex in WeaponTransfer.NextTransferTime)
		{
			if(CurrentTime <= WeaponTransfer.NextTransferTime[GiverIndex])
				return;
		}
		
		WeaponTransfer.NextTransferTime[GiverIndex] <- CurrentTime + 1.5;
		WeaponTransfer.NextTransferTime[TargetIndex] <- CurrentTime + 1.2;
			
		if(TransType == 1)//Grab
		{
			local GiverInvTable = {};
			local TargetInvTable = {};
			local TargetItemName = "";
			local GrabAnyItem = false;
			
			GetInvTable(Giver, GiverInvTable);
			GetInvTable(Target, TargetInvTable);
			
			foreach(slotname, weaponarray in WeaponTransfer.SlotTable)
			{
				if (slotname in TargetInvTable)
				{
					if (slotname in GiverInvTable)
					{
						if((WeaponTransfer.Settings.TransferTypes & 2) && GiverInvTable[slotname].GetClassname() == "weapon_pistol" && TargetInvTable[slotname].GetClassname() == "weapon_pistol")
						{
							if(NetProps.GetPropInt(GiverInvTable[slotname], "m_isDualWielding") == 0)
							{
								TargetItemName = "weapon_pistol";
								GrabAnyItem = true;
								
								if(NetProps.GetPropInt(TargetInvTable[slotname], "m_isDualWielding") > 0)
								{
									NetProps.SetPropInt(TargetInvTable[slotname], "m_isDualWielding", 0);
									
									HelperLib.DropItemNoFireEvents(Target, TargetItemName);
									
									//TargetInvTable[slotname].SetOrigin(Giver.GetCenter());
									DoEntFire("!self", "Use", "", 0.0, Giver, TargetInvTable[slotname]);
									
									local skin = HelperLib.GetSkin(TargetInvTable[slotname]);
									Giver.GiveItemWithSkin("weapon_pistol", skin);
									Target.GiveItemWithSkin("weapon_pistol", skin);
								}
								else 
								{
									HelperLib.DropItemNoFireEvents(Target, TargetItemName);
									
									//TargetInvTable[slotname].SetOrigin(Giver.GetCenter());
									DoEntFire("!self", "Use", "", 0.0, Giver, TargetInvTable[slotname]);
								}
								break;
							}
						}
					}
					else if((slotname == "slot0" && (WeaponTransfer.Settings.TransferTypes & 1)) || (slotname == "slot1" && (WeaponTransfer.Settings.TransferTypes & 2)))
					{
						TargetItemName = TargetInvTable[slotname].GetClassname();
						GrabAnyItem = true;
						
						if(TargetItemName == "weapon_pistol")
						{
							if(NetProps.GetPropInt(TargetInvTable[slotname], "m_isDualWielding") > 0)
							{
								NetProps.SetPropInt(TargetInvTable[slotname], "m_isDualWielding", 0);
								
								Giver.GiveItemWithSkin("weapon_pistol", HelperLib.GetSkin(TargetInvTable[slotname]));
							}
						}
						else if (TargetItemName == "weapon_melee")
							TimerLib.AddTimer(0.1, WeaponTransfer.ValidateMelee, {Player = Giver, Weapon = TargetInvTable[slotname], WeaponName = WeaponLib.GetMeleeName(TargetInvTable[slotname])});
						
						local ammo = HelperLib.GetReserveAmmo(TargetInvTable[slotname], Target);
						HelperLib.DropItemNoFireEvents(Target, TargetItemName);
						
						HelperLib.RequestFrame(function(){HelperLib.SetReserveAmmo(TargetInvTable[slotname], ammo, Giver);});
						
						//Giver.GiveItemWithSkin(TargetItemName, 0);
						
						//TargetInvTable[slotname].SetOrigin(Giver.GetCenter());
						DoEntFire("!self", "Use", "", 0.0, Giver, TargetInvTable[slotname]);
						
						break;
					}
				}
			}
			
			if(!GrabAnyItem)
				return;
			
			if(WeaponTransfer.Settings.TransferSounds)
			{
				Giver.PrecacheScriptSound("UI/LittleReward.wav");
				EmitSoundOn("UI/LittleReward.wav", Giver);
			}
			
			if(WeaponTransfer.Settings.TransferNotifies & 1)
			{
				foreach(player in HelperLib.GetHumans())
				{
					local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
					local Text;
					
					if (UserLan in WeaponTransfer.Phrases.Grabbed)
						Text = WeaponTransfer.Phrases.Grabbed[UserLan];
					else 
						Text = WeaponTransfer.Phrases.Grabbed.english;
						
					Text = HelperLib.StringReplace(Text, "{1}", Giver.GetPlayerName());
					Text = HelperLib.StringReplace(Text, "{3}", Target.GetPlayerName());
					
					if(TargetItemName == "weapon_melee")
					{
						TargetItemName = WeaponLib.GetMeleeName(TargetInvTable.slot1);
						if(!TargetItemName)
						{
							TargetItemName = "weapon_melee";
						}
					}
					if(TargetItemName in WeaponTransfer.Phrases)
					{
						if(UserLan in WeaponTransfer.Phrases[TargetItemName])
							Text = HelperLib.StringReplace(Text, "{2}", WeaponTransfer.Phrases[TargetItemName][UserLan]);
						else
							Text = HelperLib.StringReplace(Text, "{2}", WeaponTransfer.Phrases[TargetItemName].english);
					}
					else
					{
						Text = HelperLib.StringReplace(Text, "{2}", TargetItemName);
					}
					ClientPrint(player, HUD_PRINTTALK, Text);
				}
			}
		}
		else if(TransType == 2)//Swap
		{
			local ItemClassname = Item.GetClassname();
			local TargetItem = HelperLib.GetPlayerWeaponSlot(Target, Slot);
			local TargetItemName = TargetItem.GetClassname();
			local DualItem = 0;
			local DualTargetItem = 0;
			
			if(ItemClassname == "weapon_pistol")
			{
				DualItem = NetProps.GetPropInt(Item, "m_isDualWielding");
				if(DualItem)
					NetProps.SetPropInt(Item, "m_isDualWielding", 0);
			}
			if(TargetItemName == "weapon_pistol")
			{
				DualTargetItem = NetProps.GetPropInt(TargetItem, "m_isDualWielding");
				if(DualTargetItem)
					NetProps.SetPropInt(TargetItem, "m_isDualWielding", 0);
			}
			
			local ammo = HelperLib.GetReserveAmmo(Item, Giver);
			local ammo1 = HelperLib.GetReserveAmmo(TargetItem, Target);
			
			if(TargetItemName == "weapon_melee")
				TimerLib.AddTimer(0.1, WeaponTransfer.ValidateMelee, {Player = Giver, Weapon = TargetItem, WeaponName = WeaponLib.GetMeleeName(TargetItem)});
			if(ItemClassname == "weapon_melee")
				TimerLib.AddTimer(0.1, WeaponTransfer.ValidateMelee, {Player = Target, Weapon = Item, WeaponName = WeaponLib.GetMeleeName(Item)});
			
			HelperLib.DropItemNoFireEvents(Giver, ItemClassname);
			//Item.SetOrigin(Giver.GetCenter());
			
			HelperLib.RequestFrame(function(){HelperLib.SetReserveAmmo(TargetItem, ammo1, Giver);});
			
			HelperLib.DropItemNoFireEvents(Target, TargetItemName);
			//TargetItem.SetOrigin(Target.GetCenter());
			
			HelperLib.RequestFrame(function(){HelperLib.SetReserveAmmo(Item, ammo, Target);});
			
			DoEntFire("!self", "Use", "", 0.0, Giver, TargetItem);
			DoEntFire("!self", "Use", "", 0.0, Target, Item);
			
			if(DualItem > 0)
				Target.GiveItemWithSkin("weapon_pistol", HelperLib.GetSkin(Item));
			if(DualTargetItem > 0)
				Giver.GiveItemWithSkin("weapon_pistol", HelperLib.GetSkin(TargetItem));
			
			if(WeaponTransfer.Settings.TransferSounds)
			{
				Giver.PrecacheScriptSound("UI/LittleReward.wav");
				EmitSoundOn("UI/LittleReward.wav", Giver);
			}
			
			if(WeaponTransfer.Settings.TransferNotifies & 2)
			{
				foreach(player in HelperLib.GetHumans())
				{
					local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
					local Text;
					
					if (UserLan in WeaponTransfer.Phrases.Switched)
						Text = WeaponTransfer.Phrases.Switched[UserLan];
					else 
						Text = WeaponTransfer.Phrases.Switched.english;
						
					Text = HelperLib.StringReplace(Text, "{1}", Giver.GetPlayerName());
					Text = HelperLib.StringReplace(Text, "{3}", Target.GetPlayerName());
					
					if(ItemClassname == "weapon_melee")
					{
						ItemClassname = WeaponLib.GetMeleeName(Item);
						if(!ItemClassname)
						{
							ItemClassname = "weapon_melee";
						}
					}
					
					if(ItemClassname in WeaponTransfer.Phrases)
					{
						if(UserLan in WeaponTransfer.Phrases[ItemClassname])
							Text = HelperLib.StringReplace(Text, "{2}", WeaponTransfer.Phrases[ItemClassname][UserLan]);
						else
							Text = HelperLib.StringReplace(Text, "{2}", WeaponTransfer.Phrases[ItemClassname].english);
					}
					else
					{
						Text = HelperLib.StringReplace(Text, "{2}", ItemClassname);
					}
					
					ClientPrint(player, HUD_PRINTTALK, "\x01" + Text);
					
					if (UserLan in WeaponTransfer.Phrases.Gave)
						Text = WeaponTransfer.Phrases.Gave[UserLan];
					else 
						Text = WeaponTransfer.Phrases.Gave.english;
						
					Text = HelperLib.StringReplace(Text, "{1}", Target.GetPlayerName());
					Text = HelperLib.StringReplace(Text, "{3}", Giver.GetPlayerName());
					
					if(TargetItemName == "weapon_melee")
					{
						TargetItemName = WeaponLib.GetMeleeName(TargetItem);
						if(!TargetItemName)
						{
							TargetItemName = "weapon_melee";
						}
					}
					
					if(TargetItemName in WeaponTransfer.Phrases)
					{
						if(UserLan in WeaponTransfer.Phrases[TargetItemName])
							Text = HelperLib.StringReplace(Text, "{2}", WeaponTransfer.Phrases[TargetItemName][UserLan]);
						else
							Text = HelperLib.StringReplace(Text, "{2}", WeaponTransfer.Phrases[TargetItemName].english);
					}
					else
					{
						Text = HelperLib.StringReplace(Text, "{2}", TargetItemName);
					}
					ClientPrint(player, HUD_PRINTTALK, "\x01" + Text);
				}
			}
		}
		else if(TransType == 4)//Give
		{
			local ItemClassname = Item.GetClassname();
			local ammo = HelperLib.GetReserveAmmo(Item, Giver);
			local DualItem = 0;
			
			if(ItemClassname == "weapon_pistol")
			{
				DualItem = NetProps.GetPropInt(Item, "m_isDualWielding");
				if(DualItem)
					NetProps.SetPropInt(Item, "m_isDualWielding", 0);
			}
			else if (ItemClassname == "weapon_melee")
				TimerLib.AddTimer(0.1, WeaponTransfer.ValidateMelee, {Player = Target, Weapon = Item, WeaponName = WeaponLib.GetMeleeName(Item)});
			
			HelperLib.DropItemNoFireEvents(Giver, ItemClassname);
			
			HelperLib.RequestFrame(function(){HelperLib.SetReserveAmmo(Item, ammo, Target);});
			
			//Item.SetOrigin(Target.GetCenter());
			
			DoEntFire("!self", "Use", "", 0.0, Target, Item);
			
			if(DualItem > 0)
				Target.GiveItemWithSkin("weapon_pistol", HelperLib.GetSkin(Item));
			
			if(WeaponTransfer.Settings.TransferSounds)
			{
				Target.PrecacheScriptSound("UI/LittleReward.wav");
				Giver.PrecacheScriptSound("UI/BigReward.wav");
				EmitSoundOn("UI/LittleReward.wav", Target);
				EmitSoundOn("UI/BigReward.wav", Giver);
			}
			
			if(WeaponTransfer.Settings.TransferNotifies & 4)
			{
				foreach(player in HelperLib.GetHumans())
				{
					local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
					local Text;
					
					if (UserLan in WeaponTransfer.Phrases.Gave)
						Text = WeaponTransfer.Phrases.Gave[UserLan];
					else 
						Text = WeaponTransfer.Phrases.Gave.english;
						
					Text = HelperLib.StringReplace(Text, "{1}", Giver.GetPlayerName());
					Text = HelperLib.StringReplace(Text, "{3}", Target.GetPlayerName());
					
					if(ItemClassname in WeaponTransfer.Phrases)
					{
						if(ItemClassname == "weapon_melee")
						{
							ItemClassname = WeaponLib.GetMeleeName(Item);
							if(!ItemClassname)
							{
								ItemClassname = "weapon_melee";
							}
						}
						
						if(ItemClassname in WeaponTransfer.Phrases)
						{
							if(UserLan in WeaponTransfer.Phrases[ItemClassname])
								Text = HelperLib.StringReplace(Text, "{2}", WeaponTransfer.Phrases[ItemClassname][UserLan]);
							else
								Text = HelperLib.StringReplace(Text, "{2}", WeaponTransfer.Phrases[ItemClassname].english);
						}
						else
						{
							Text = HelperLib.StringReplace(Text, "{2}", ItemClassname);
						}
					}
					else
					{
						Text = HelperLib.StringReplace(Text, "{2}", ItemClassname);
					}
					
					ClientPrint(player, HUD_PRINTTALK, "\x01" + Text);
				}
			}
		}
	}
}

::WeaponTransferEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		WeaponTransfer.LoadSettings();
		
		if (WeaponTransfer.Settings.TransferNotifies != 0)
			WeaponTransfer.LoadPhrases();
		else
		{
			delete WeaponTransfer.Phrases;
			delete WeaponTransfer.LoadPhrases;
		}
		
		TimerLib.AddTimer(1.0, WeaponTransfer.UpdateBotTable);
		
		WeaponTransferEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(params.team != 2)
			return;
		
		TimerLib.AddTimer(1.0, WeaponTransfer.UpdateBotTable);
	}
	
	OnGameEvent_player_shoved = function (params)
	{
		if (!(WeaponTransfer.Settings.TransferMethod & 1))
			return;
		if (!("userid" in params))
			return;
		
		local Victim = GetPlayerFromUserID(params.userid);
		if(!Victim)
			return;
		
		local Attacker = GetPlayerFromUserID(params.attacker);
		if(!Attacker)
			return;
		
		WeaponTransfer.TransferWeapon(Attacker, Victim);
	}
}

__CollectEventCallbacks(::WeaponTransferEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnPlayerRunCmd::Scanner::WeaponTransfer (Player, PlayerID, Button)
{
	if((Button & WeaponTransfer.Settings.TransferButton && WeaponTransfer.Settings.TransferMethod & 2) || (Button & BUTTON_SHOVE && WeaponTransfer.Settings.TransferMethod & 1))
	{
		if (PlayerID in WeaponTransfer.NextTransferTime)
		{
			if(Time() <= WeaponTransfer.NextTransferTime[PlayerID])
				return;
		}
		
		local LookingPlayer = null;
		local pos = Player.EyePosition();
		local vec = Player.GetForwardVector();
		local dot_saved = 0.0;
		vec.z = 0.0;
		
		foreach(i, botid in WeaponTransfer.BotTable)
		{
			local bot = GetPlayerFromUserID(botid);
			if(bot)
			{
				local vec2 = bot.GetOrigin() - pos;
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
					LookingPlayer = bot;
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
				WeaponTransfer.TransferWeapon(args.Player, args.LookingPlayer);
		}
		
		TimerLib.AddTimer(0.1, delay, {Player = Player, LookingPlayer = LookingPlayer});
		
		//WeaponTransfer.TransferWeapon(Player, LookingPlayer);
	}
}