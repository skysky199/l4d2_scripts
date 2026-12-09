/*
	Allow Chainsaw Refuel by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::AllowChainsawRefuel <-
{
	Pharses = 
	{
		Pouring = 
		{
			brazilian = "DESPEJANDO GASOLINA"
			bulgarian = "Наливане на гориво"
			czech = "NALÉVÁNÍ BENZÍNU"
			danish = "HÆLDER BENZIN"
			dutch = "BENZINE GIETEN"
			english = "POURING FUEL"
			finnish = "KAADETAAN BENSIINIÄ"
			french = "VERSEMENT D'ESSENCE"
			german = "TREIBSTOFF EINFÜLLEN"
			greek = "ΓΕΜΙΣΜΑ"
			hungarian = "BENZINT TÖLTESZ"
			italian = "RIFORNIMENTO DI CARBURANTE"
			japanese = "給油しています"
			korean = "연료를 넣는 중"
			koreana = "연료를 넣는 중"
			latam = "VERTIENDO GASOLINA"
			norwegian = "TØMMER DRIVSTOFF"
			polish = "WLEWANIE PALIWA"
			portuguese = "A VERTER COMBUSTÍVEL"
			romanian = "TORNI COMBUSTIBIL"
			russian = "ВЫЛИВАНИЕ ТОПЛИВА"
			schinese = "正在添加燃料"
			spanish = "VERTIENDO GASOLINA"
			swedish = "HÄLLER BRÄNSLE"
			tchinese = "倒燃料"
			thai = "กำลังเติมเชื้อเพลิง"
			turkish = "YAKIT DÖKÜLÜYOR"
			ukrainian = "ЗАЛИВАННЯ ПАЛЬНОГО"
			vietnamese = "ĐANG ĐỔ NHIÊN LIỆU"
		}
	}
	
	Settings = 
	{
		Method = 0
		HoldButton = 0
		Items = 
		{
			weapon_gascan = {amount = 100, duration = 2.0}
			weapon_molotov = {amount = 10, duration = 2.0}
		}
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("AllowChainsawRefuel/Settings", AllowChainsawRefuel.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"Method = 0"
				"HoldButton = 0"
				"Items ="
				"{"
				"	weapon_gascan = {amount = 100, duration = 2.0}"
				"	weapon_molotov = {amount = 10, duration = 2.0}"
				"}"
			]
			
			HelperLib.SaveTable("AllowChainsawRefuel/Settings", {}, Array);
		}
		else
		{
			AllowChainsawRefuel.Settings.Items <- {};
			foreach(setting, val in Table)
			{
				if (setting in AllowChainsawRefuel.Settings)
				{
					if(typeof(val) == "table")
					{
						foreach(s, v in val)
						{
							AllowChainsawRefuel.Settings[setting][s] <- v;
						}
					}
					else
					{
						AllowChainsawRefuel.Settings[setting] = val;
					}
				}
			}
		}
		
		AllowChainsawRefuel.Settings.Method = AllowChainsawRefuel.Settings.Method.tointeger();
		
		AllowChainsawRefuel.Settings.HoldButton = AllowChainsawRefuel.Settings.HoldButton.tointeger();
		
		Table = clone(AllowChainsawRefuel.Settings.Items)
		foreach(item, tbl in Table)
		{
			if("amount" in tbl)
				AllowChainsawRefuel.Settings.Items[item].amount = tbl.amount.tointeger();
			else
				AllowChainsawRefuel.Settings.Items[item].amount <- 100;
			
			if("duration" in tbl)
			{
				AllowChainsawRefuel.Settings.Items[item].duration = tbl.duration.tofloat();
				if(AllowChainsawRefuel.Settings.Items[item].duration < 0.0)
					AllowChainsawRefuel.Settings.Items[item].duration = 0.0;
			}
			else
				AllowChainsawRefuel.Settings.Items[item].duration <- 2.0;
		}
		
		delete LoadSettings;
	}
	
	OnChainsawUse = function()
	{
		if("ACR_IsRefueling" in this)
			return false;
		
		if(self.GetOwnerEntity() || self.Clip1() >= self.GetMaxClip1() || !activator.IsSurvivor() || activator.IsImmobilized() || activator.IsStaggering())
			return true;
		
		if(AllowChainsawRefuel.Settings.HoldButton && !(activator.GetButtonMask() & AllowChainsawRefuel.Settings.HoldButton))
			return true;
		
		local Item = activator.GetActiveWeapon();
		if(Item == self)
			return true;
		local RefuelVars = AllowChainsawRefuel.GetRefuelVars(Item);
		if(RefuelVars.amount <= 0)
			return true;
		
		local name = UniqueString();
		local FakeButton = SpawnEntityFromTable("prop_dynamic", {targetname = name, origin = self.GetOrigin(), model = activator.GetModelName(), solid = 0, rendermode = 10});
		if(!FakeButton)
			return true;
		if(!FakeButton.ValidateScriptScope())
			return true;
		//NetProps.SetPropInt(FakeButton, "m_Collision.m_nSolidType", 0);
		//NetProps.SetPropInt(FakeButton, "m_fEffects", NetProps.GetPropInt(FakeButton, "m_fEffects") | 32);
		
		local UseTarget = SpawnEntityFromTable("point_script_use_target", {model = name});
		if(!UseTarget)
		{
			FakeButton.Kill();
			return true;
		}
		if(!UseTarget.ValidateScriptScope())
		{
			FakeButton.Kill();
			return true;
		}
		
		local Chainsaw = self;
		local ChainsawScope = this;
		local Player = activator;
		
		local old = "CDP_ZeroClip" in this ? 0 : self.Clip1();
		local max = self.GetMaxClip1();
		local new = old + max*RefuelVars.amount/100;
		if(new > max)
			new = max;
		
		local Scope = UseTarget.GetScriptScope();
		Scope.OnUseStarted <- function()
		{
			if(!Player.IsValid())
				return;
			
			ChainsawScope.ACR_IsRefueling <- true;
			
			EmitSoundOn("Player.UsingGasCan", Player);
			
			DoEntFire("!self", "SpeakResponseConcept", "AllowChainsawRefuel", 0.0, null, Player);
			
			HelperLib.PlayAnimation(Player, "ACT_TERROR_USE_GAS_CAN", true, true, true, false, false, false, false, false, false, -1, 0.0);
			
			local ValidCheck = function()
			{
				if(!UseTarget.IsValid())
					return false;
				
				local isvalid = true;
				if(!Chainsaw.IsValid() || !Item.IsValid() || !Player.IsValid())
					isvalid = false;
				if(isvalid)
				{
					if(Chainsaw.GetOwnerEntity() || Player.GetActiveWeapon() != Item)
						isvalid = false;
				}
				
				if(isvalid)
				{
					HelperLib.PlayAnimation(Player, "ACT_TERROR_USE_GAS_CAN", false, true, true, false, false, false, false, false, false, -1, 0.0);
					return true;
				}
				
				if(Player.IsValid())
					NetProps.SetPropInt(Player, "m_iCurrentUseAction", 0);
				return false;
			}
			
			TimerLib.AddTimer(0.01, ValidCheck, null, TIMER_REPEAT);
		}
		Scope.OnUseCanceled <- function()
		{
			self.Kill();
			if(FakeButton.IsValid())
				FakeButton.Kill();
			
			if("ACR_IsRefueling" in ChainsawScope)
				delete ChainsawScope.ACR_IsRefueling;
			
			if(!Player.IsValid())
				return;
			
			StopSoundOn("Player.UsingGasCan", Player);
			HelperLib.PlayAnimation(Player, "CLEAR");
		}
		Scope.OnUseFinished <- function()
		{
			self.Kill();
			if(FakeButton.IsValid())
				FakeButton.Kill();
			
			if("ACR_IsRefueling" in ChainsawScope)
				delete ChainsawScope.ACR_IsRefueling;
			
			StopSoundOn("Player.UsingGasCan", Player);
			
			if(!Chainsaw.IsValid() || !Item.IsValid())
				return;
			if(Chainsaw.GetOwnerEntity() || Player.GetActiveWeapon() != Item)
				return;
			
			local ammotype = NetProps.HasProp(Item, "m_iPrimaryAmmoType") ? NetProps.GetPropInt(Item, "m_iPrimaryAmmoType") : -1;
			local ammo = (ammotype == 18 || (ammotype >= 12 && ammotype <= 15)) ? NetProps.GetPropIntArray(Player, "m_iAmmo", ammotype) : 1;
			if(ammo <= 0)
				return;
			
			Chainsaw.SetClip1(new);
			if("CDP_ZeroClip" in ChainsawScope)
				delete ChainsawScope.CDP_ZeroClip;
			
			HelperLib.PlayAnimation(Player, "CLEAR");
			
			ammo--;
			if(ammo <= 0)
				Item.Kill();
			else
				NetProps.SetPropIntArray(Player, "m_iAmmo", NetProps.GetPropInt(Item, "m_iPrimaryAmmoType"), ammo);
		}
		
		UseTarget.ConnectOutput("OnUseStarted", "OnUseStarted");
		UseTarget.ConnectOutput("OnUseCanceled", "OnUseCanceled");
		UseTarget.ConnectOutput("OnUseFinished", "OnUseFinished");
		
		UseTarget.CanShowBuildPanel(false);
		UseTarget.SetProgressBarFinishTime(RefuelVars.duration);
		
		local UserLan = Convars.GetClientConvarValue("cl_language", activator.GetEntityIndex());
		local Text = "";
		if(UserLan in AllowChainsawRefuel.Pharses.Pouring)
			Text = AllowChainsawRefuel.Pharses.Pouring[UserLan];
		else
			Text = AllowChainsawRefuel.Pharses.Pouring.english;
		
		UseTarget.SetProgressBarText(Text);
		UseTarget.SetProgressBarSubText(format("%d/%d → %d/%d", old, max, new, max));
		
		DoEntFire("!self", "Use", "", 0.0, activator, UseTarget);
		return false;
	}
	
	GetRefuelVars = function(Weapon)
	{
		if(!Weapon)
			return {amount = -1, duration = 0.0};
		
		local classname = Weapon.GetClassname();
		if(classname in AllowChainsawRefuel.Settings.Items)
			return AllowChainsawRefuel.Settings.Items[classname];
		
		return {amount = -1, duration = 0.0};
	}
}


::AllowChainsawRefuelEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		AllowChainsawRefuel.LoadSettings();
		
		if(AllowChainsawRefuel.Settings.Method == 1)
		{
			IncludeScript("EventLib/OnPlayerRunCmd");
			
			EventLib.OnPlayerRunCmd.Scanner.AllowChainsawRefuel <- function(Player, PlayerID, Button)
			{
				if(Button & IN_USE)
				{
					if(AllowChainsawRefuel.Settings.HoldButton && !(Player.GetButtonMask() & AllowChainsawRefuel.Settings.HoldButton))
						return;
					
					if(fabs(Player.EyeAngles().x - 90.0) <= 10.0)
					{
						local Inv = {};
						GetInvTable(Player, Inv);
						
						local Chainsaw = null;
						foreach(s, w in Inv)
						{
							if(w.GetClassname() == "weapon_chainsaw")
							{
								Chainsaw = w;
								break;
							}
						}
						
						if(!Chainsaw)
							return;
						if(!Chainsaw.ValidateScriptScope())
							return;
						
						local ChainsawScope = Chainsaw.GetScriptScope();
						
						if("ACR_IsRefueling" in ChainsawScope)
							return;
						
						if(Chainsaw.Clip1() >= Chainsaw.GetMaxClip1() || !Player.IsSurvivor() || Player.IsImmobilized() || Player.IsStaggering())
							return;
						
						local Item = Player.GetActiveWeapon();
						if(Item == Chainsaw)
							return;
						local RefuelVars = AllowChainsawRefuel.GetRefuelVars(Item);
						if(RefuelVars.amount <= 0)
							return;
						
						local name = UniqueString();
						local FakeButton = SpawnEntityFromTable("prop_dynamic", {targetname = name, origin = Chainsaw.GetOrigin(), model = Player.GetModelName(), solid = 0, rendermode = 10});
						if(!FakeButton)
							return;
						if(!FakeButton.ValidateScriptScope())
							return;
						//NetProps.SetPropInt(FakeButton, "m_Collision.m_nSolidType", 0);
						//NetProps.SetPropInt(FakeButton, "m_fEffects", NetProps.GetPropInt(FakeButton, "m_fEffects") | 32);
						
						local UseTarget = SpawnEntityFromTable("point_script_use_target", {model = name});
						if(!UseTarget)
						{
							FakeButton.Kill();
							return;
						}
						if(!UseTarget.ValidateScriptScope())
						{
							FakeButton.Kill();
							return;
						}
						
						local old = "CDP_ZeroClip" in ChainsawScope ? 0 : Chainsaw.Clip1();
						local max = Chainsaw.GetMaxClip1();
						local new = old + max*RefuelVars.amount/100;
						if(new > max)
							new = max;
						
						local Scope = UseTarget.GetScriptScope();
						Scope.OnUseStarted <- function()
						{
							if(!Player.IsValid())
								return;
							
							ChainsawScope.ACR_IsRefueling <- true;
							
							EmitSoundOn("Player.UsingGasCan", Player);
							
							DoEntFire("!self", "SpeakResponseConcept", "AllowChainsawRefuel", 0.0, null, Player);
							
							HelperLib.PlayAnimation(Player, "ACT_TERROR_USE_GAS_CAN", true, true, true, false, false, false, false, false, false, -1, 0.0);
							
							local ValidCheck = function()
							{
								if(!UseTarget.IsValid())
									return false;
								
								local isvalid = true;
								if(!Chainsaw.IsValid() || !Item.IsValid() || !Player.IsValid())
									isvalid = false;
								if(isvalid)
								{
									if(Chainsaw.GetOwnerEntity() != Player || Player.GetActiveWeapon() != Item)
										isvalid = false;
								}
								
								if(isvalid)
								{
									HelperLib.PlayAnimation(Player, "ACT_TERROR_USE_GAS_CAN", false, true, true, false, false, false, false, false, false, -1, 0.0);
									return true;
								}
								
								if(Player.IsValid())
									NetProps.SetPropInt(Player, "m_iCurrentUseAction", 0);
								return false;
							}
							
							TimerLib.AddTimer(0.01, ValidCheck, null, TIMER_REPEAT);
						}
						Scope.OnUseCanceled <- function()
						{
							self.Kill();
							if(FakeButton.IsValid())
								FakeButton.Kill();
							
							if("ACR_IsRefueling" in ChainsawScope)
								delete ChainsawScope.ACR_IsRefueling;
							
							if(!Player.IsValid())
								return;
							
							StopSoundOn("Player.UsingGasCan", Player);
							HelperLib.PlayAnimation(Player, "CLEAR");
						}
						Scope.OnUseFinished <- function()
						{
							self.Kill();
							if(FakeButton.IsValid())
								FakeButton.Kill();
							
							if("ACR_IsRefueling" in ChainsawScope)
								delete ChainsawScope.ACR_IsRefueling;
							
							StopSoundOn("Player.UsingGasCan", Player);
							
							if(!Chainsaw.IsValid() || !Item.IsValid())
								return;
							if(Chainsaw.GetOwnerEntity() != Player || Player.GetActiveWeapon() != Item)
								return;
							
							local ammotype = NetProps.HasProp(Item, "m_iPrimaryAmmoType") ? NetProps.GetPropInt(Item, "m_iPrimaryAmmoType") : -1;
							local ammo = (ammotype == 18 || (ammotype >= 12 && ammotype <= 15)) ? NetProps.GetPropIntArray(Player, "m_iAmmo", ammotype) : 1;
							if(ammo <= 0)
								return;
							
							Chainsaw.SetClip1(new);
							if("CDP_ZeroClip" in ChainsawScope)
							{
								delete ChainsawScope.CDP_ZeroClip;
								NetProps.SetPropEntity(Chainsaw, "m_hOwner", Player);
							}
							
							HelperLib.PlayAnimation(Player, "CLEAR");
							
							ammo--;
							if(ammo <= 0)
								Item.Kill();
							else
								NetProps.SetPropIntArray(Player, "m_iAmmo", NetProps.GetPropInt(Item, "m_iPrimaryAmmoType"), ammo);
						}
						
						UseTarget.ConnectOutput("OnUseStarted", "OnUseStarted");
						UseTarget.ConnectOutput("OnUseCanceled", "OnUseCanceled");
						UseTarget.ConnectOutput("OnUseFinished", "OnUseFinished");
						
						UseTarget.CanShowBuildPanel(false);
						UseTarget.SetProgressBarFinishTime(RefuelVars.duration);
						
						local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
						local Text = "";
						if(UserLan in AllowChainsawRefuel.Pharses.Pouring)
							Text = AllowChainsawRefuel.Pharses.Pouring[UserLan];
						else
							Text = AllowChainsawRefuel.Pharses.Pouring.english;
						
						UseTarget.SetProgressBarText(Text);
						UseTarget.SetProgressBarSubText(format("%d/%d → %d/%d", old, max, new, max));
						
						DoEntFire("!self", "Use", "", 0.0, Player, UseTarget);
						return;
					}
				}
			}
			
			delete AllowChainsawRefuel.OnChainsawUse;
			AllowChainsawRefuelEvents.OnGameEvent_weapon_drop = function (params){};
		}
		else
		{
			try
			{
				delete EventLib.OnPlayerRunCmd.Scanner.AllowChainsawRefuel;
			}
			catch(a)
			{
			}
		}
		
		AllowChainsawRefuelEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_weapon_drop = function (params)
	{
		local name = "item" in params ? params.item : "";
		if(name == "chainsaw")
		{
			local Weapon = EntIndexToHScript(params.propid);
			if(!Weapon)
				return;
			if(!Weapon.ValidateScriptScope())
				return;
			
			local Scope = Weapon.GetScriptScope();
			if("ACR_IsRefueling" in Scope)
				delete Scope.ACR_IsRefueling;
			
			HelperLib.RemoveInputHook("ACR_Use", Weapon, "Use");
			HelperLib.AddInputHookByName("ACR_Use", Weapon, "Use", AllowChainsawRefuel.OnChainsawUse);
		}
	}
}

__CollectEventCallbacks(::AllowChainsawRefuelEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);