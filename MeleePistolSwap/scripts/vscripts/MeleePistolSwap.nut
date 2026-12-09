/*
	Melee Pistol Swap by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("WeaponLib/WeaponLib");
IncludeScript("EventLib/OnPlayerRunCmd");

::MeleePistolSwap <-
{
	Settings =
	{
		HoldButton = 0
		Button = 524288
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("MeleePistolSwap/Settings");
		
		if (Table == null)
		{
			local Array =
			[
				"HoldButton = 0"
				"Button = 524288"
			]
			
			HelperLib.SaveTable("MeleePistolSwap/Settings", {}, Array);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in MeleePistolSwap.Settings)
				{
					MeleePistolSwap.Settings[name] = value;
				}
			}
		}
		
		if(MeleePistolSwap.Settings.HoldButton)
		{
			EventLib.OnPlayerRunCmd.Scanner.MeleePistolSwap <- function(Player, PlayerID, Button)
			{
				if(Player.GetButtonMask() & MeleePistolSwap.Settings.HoldButton)
				{
					if(Button & MeleePistolSwap.Settings.Button)
					{
						MeleePistolSwap.SwapWeapon(Player);
					}
				}
			}
		}
		
		delete LoadSettings;
	}
	
	SwapWeapon = function(Player)
	{
		if(Player.IsDead() || Player.IsDying() || Player.IsHangingFromLedge() || Player.IsIncapacitated())
			return;
		
		local weapon = Player.GetActiveWeapon();
		if(weapon && weapon == HelperLib.GetPlayerWeaponSlot(Player, 1))
		{
			local PlayerID = Player.GetPlayerUserId();
			local name = weapon.GetClassname();
			
			if(PlayerID in MeleePistolSwap.Melee)
			{
				MeleePistolSwap.LastPistolClip[PlayerID] <- weapon.Clip1();
				
				HelperLib.DropItemNoFireEvents(Player, name);
				weapon.Kill();
				
				local table = MeleePistolSwap.Melee[PlayerID];
				delete MeleePistolSwap.Melee[PlayerID];
				Player.GiveItemWithSkin(table.name, table.skin);
				weapon = Player.GetActiveWeapon();
				weapon.SetClip1(table.clip);
				
				weapon.ValidateScriptScope();
				
				local scope_old = clone(table.scope);
				local scope = weapon.GetScriptScope();
				
				delete scope_old.self;
				delete scope_old.__vname;
				delete scope_old.__vrefs;
				
				foreach(a, b in scope_old)
				{
					scope[a] <- b;
				}
			}
			else if (name == "weapon_melee")
			{
				local meleename = WeaponLib.GetMeleeName(weapon);
				if(!meleename)
					return;
				
				weapon.ValidateScriptScope();
				
				local skin = HelperLib.GetSkin(weapon);
				local clip = weapon.Clip1();
				local scope = weapon.GetScriptScope();
				
				HelperLib.DropItemNoFireEvents(Player, name);
				weapon.Kill();
				
				Player.GiveItemWithSkin("weapon_pistol", 0);
				weapon = Player.GetActiveWeapon();
				
				if(PlayerID in MeleePistolSwap.LastPistolClip)
					weapon.SetClip1(MeleePistolSwap.LastPistolClip[PlayerID]);
				else
					MeleePistolSwap.LastPistolClip[PlayerID] <- weapon.GetDefaultClip1();
				
				MeleePistolSwap.Melee[PlayerID] <-
				{
					name = meleename,
					skin = skin
					clip = clip
					pistol = weapon
					scope = scope
				}
			}
			else if (name == "weapon_chainsaw")
			{
				weapon.ValidateScriptScope();
				
				local skin = HelperLib.GetSkin(weapon);
				local clip = weapon.Clip1();
				local scope = weapon.GetScriptScope();
				
				HelperLib.DropItemNoFireEvents(Player, name);
				weapon.Kill();
				
				Player.GiveItemWithSkin("weapon_pistol", 0);
				weapon = Player.GetActiveWeapon();
				
				if(PlayerID in MeleePistolSwap.LastPistolClip)
					weapon.SetClip1(MeleePistolSwap.LastPistolClip[PlayerID]);
				else
					MeleePistolSwap.LastPistolClip[PlayerID] <- weapon.GetDefaultClip1();
				
				MeleePistolSwap.Melee[PlayerID] <-
				{
					name = name,
					skin = skin
					clip = clip
					pistol = weapon
					scope = scope
				}
			}
		}
	}
	
	Melee = {}
	LastPistolClip = {}
	SecWeaponCache = {}
}

::MeleePistolSwapEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		MeleePistolSwap.LoadSettings();
		
		MeleePistolSwapEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	//Doesn't always fire for pistols
	OnGameEvent_item_pickup = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(Player.IsIncapacitated() || Player.IsHangingFromLedge())
			return;
			
		if(params.userid in MeleePistolSwap.Melee)
		{
			local weapon = HelperLib.GetPlayerWeaponSlot(Player, 1);
			local weaponname = "";
			if(weapon)
				weaponname = weapon.GetClassname();
			
			if(weaponname != "weapon_pistol")
			{
				local table = MeleePistolSwap.Melee[params.userid];
				delete MeleePistolSwap.Melee[params.userid];
				
				if(weapon)
				{
					DoEntFire("!self", "Use", "", 0.0, Player, weapon);
				}
				
				Player.GiveItemWithSkin(table.name, table.skin);
				weapon = Player.GetActiveWeapon();
				weapon.SetClip1(table.clip);
				
				weapon.ValidateScriptScope();
				
				local scope_old = clone(table.scope);
				local scope = weapon.GetScriptScope();
				
				delete scope_old.self;
				delete scope_old.__vname;
				delete scope_old.__vrefs;
				
				foreach(a, b in scope_old)
				{
					scope[a] <- b;
				}
				
				if(table.pistol.IsValid())
				{
					MeleePistolSwap.LastPistolClip[params.userid] <- table.pistol.Clip1();
					table.pistol.Kill();
				}
			}
			else if (NetProps.GetPropInt(weapon, "m_isDualWielding") > 0)
			{
				local table = MeleePistolSwap.Melee[params.userid];
				delete MeleePistolSwap.Melee[params.userid];
				delete MeleePistolSwap.LastPistolClip[params.userid];
				
				local skin = HelperLib.GetSkin(weapon);
				
				NetProps.SetPropInt(weapon, "m_isDualWielding", 0);
				HelperLib.DropItemNoFireEvents(Player, "weapon_pistol");
				weapon.Kill();
				
				Player.GiveItemWithSkin(table.name, table.skin);
				weapon = Player.GetActiveWeapon();
				weapon.SetClip1(table.clip);
				
				weapon.ValidateScriptScope();
				
				local scope_old = clone(table.scope);
				local scope = weapon.GetScriptScope();
				
				delete scope_old.self;
				delete scope_old.__vname;
				delete scope_old.__vrefs;
				
				foreach(a, b in scope_old)
				{
					scope[a] <- b;
				}
				
				Player.GiveItemWithSkin("weapon_pistol", skin);
			}
		}
		else if (params.userid in MeleePistolSwap.SecWeaponCache)
		{
			local pistol = MeleePistolSwap.SecWeaponCache[params.userid];
			if ((params.item == "melee" || params.item == "chainsaw") && WeaponLib.GetWeaponID(pistol) == WeaponID_Pistol)
			{
				if(!HelperLib.GetOwner(pistol))
					pistol.Kill();
			}
		}
		
		local sec = HelperLib.GetPlayerWeaponSlot(Player, 1);
		if(sec)
			MeleePistolSwap.SecWeaponCache[params.userid] <- sec;
		else
		{
			MeleePistolSwap.SecWeaponCache[params.userid] <- sec;
			delete MeleePistolSwap.SecWeaponCache[params.userid];
		}
	}
	//Only fire if press +USE on items
	OnGameEvent_player_use = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(Player.IsIncapacitated() || Player.IsHangingFromLedge())
			return;
			
		if(params.userid in MeleePistolSwap.Melee)
		{
			local weapon = HelperLib.GetPlayerWeaponSlot(Player, 1);
			local weaponname = "";
			if(weapon)
				weaponname = weapon.GetClassname();
			
			if(weaponname != "weapon_pistol")
			{
				local table = MeleePistolSwap.Melee[params.userid];
				delete MeleePistolSwap.Melee[params.userid];
				
				if(weapon)
				{
					DoEntFire("!self", "Use", "", 0.0, Player, weapon);
				}
				
				Player.GiveItemWithSkin(table.name, table.skin);
				weapon = Player.GetActiveWeapon();
				weapon.SetClip1(table.clip);
				
				weapon.ValidateScriptScope();
				
				local scope_old = clone(table.scope);
				local scope = weapon.GetScriptScope();
				
				delete scope_old.self;
				delete scope_old.__vname;
				delete scope_old.__vrefs;
				
				foreach(a, b in scope_old)
				{
					scope[a] <- b;
				}
				
				if(table.pistol.IsValid())
				{
					MeleePistolSwap.LastPistolClip[params.userid] <- table.pistol.Clip1();
					table.pistol.Kill();
				}
			}
			else if (NetProps.GetPropInt(weapon, "m_isDualWielding") > 0)
			{
				local table = MeleePistolSwap.Melee[params.userid];
				delete MeleePistolSwap.Melee[params.userid];
				if(params.userid in MeleePistolSwap.LastPistolClip)
					delete MeleePistolSwap.LastPistolClip[params.userid];
				
				local skin = HelperLib.GetSkin(weapon);
				
				NetProps.SetPropInt(weapon, "m_isDualWielding", 0);
				HelperLib.DropItemNoFireEvents(Player, "weapon_pistol");
				weapon.Kill();
				
				Player.GiveItemWithSkin(table.name, table.skin);
				weapon = Player.GetActiveWeapon();
				weapon.SetClip1(table.clip);
				
				weapon.ValidateScriptScope();
				
				local scope_old = clone(table.scope);
				local scope = weapon.GetScriptScope();
				
				delete scope_old.self;
				delete scope_old.__vname;
				delete scope_old.__vrefs;
				
				foreach(a, b in scope_old)
				{
					scope[a] <- b;
				}
				
				Player.GiveItemWithSkin("weapon_pistol", skin);
			}
		}
		else if ("targetid" in params && params.userid in MeleePistolSwap.SecWeaponCache)
		{
			local Target = EntIndexToHScript(params.targetid);
			local pistol = MeleePistolSwap.SecWeaponCache[params.userid];
			local TargetWeapenID = WeaponLib.GetWeaponID(Target);
			if ((TargetWeapenID == WeaponID_Melee || TargetWeapenID == WeaponID_Chainsaw) && WeaponLib.GetWeaponID(pistol) == WeaponID_Pistol)
			{
				if(!HelperLib.GetOwner(pistol))
					pistol.Kill();
			}
		}
		
		local sec = HelperLib.GetPlayerWeaponSlot(Player, 1);
		if(sec)
			MeleePistolSwap.SecWeaponCache[params.userid] <- sec;
		else
		{
			MeleePistolSwap.SecWeaponCache[params.userid] <- sec;
			delete MeleePistolSwap.SecWeaponCache[params.userid];
		}
	}
	
	OnGameEvent_player_bot_replace = function (params)
	{
		if (params.player in MeleePistolSwap.Melee)
		{
			MeleePistolSwap.Melee[params.bot] <- MeleePistolSwap.Melee[params.player];
			delete MeleePistolSwap.Melee[params.player];
		}
	}
	OnGameEvent_bot_player_replace = function (params)
	{
		if (params.bot in MeleePistolSwap.Melee)
		{
			MeleePistolSwap.Melee[params.player] <- MeleePistolSwap.Melee[params.bot];
			delete MeleePistolSwap.Melee[params.bot];
		}
	}
	
	OnGameEvent_map_transition = function (params)
	{
		local temp = MeleePistolSwap.Melee;
		MeleePistolSwap.Melee = {};
		foreach(id, table in temp)
		{
			local Player = GetPlayerFromUserID(id);
			if(!Player)
				continue;
			if(Player.IsDead() || Player.IsDying() || !Player.IsSurvivor())
				continue;
			
			Player.GiveItemWithSkin(table.name, table.skin);
			local weapon = Player.GetActiveWeapon();
			weapon.SetClip1(table.clip);
			
			weapon.ValidateScriptScope();
				
			local scope_old = clone(table.scope);
			local scope = weapon.GetScriptScope();
			
			delete scope_old.self;
			delete scope_old.__vname;
			delete scope_old.__vrefs;
			
			foreach(a, b in scope_old)
			{
				scope[a] <- b;
			}
		}
	}
	OnGameEvent_player_death = function (params)
	{
		if(!("userid" in params))
			return;
		
		if(params.userid in MeleePistolSwap.Melee)
		{
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			if(!Player.IsSurvivor())
				return;
			
			local table = MeleePistolSwap.Melee[params.userid];
			delete MeleePistolSwap.Melee[params.userid];
			if(params.userid in MeleePistolSwap.LastPistolClip)
				delete MeleePistolSwap.LastPistolClip[params.userid];
			
			if (table.pistol.IsValid())
				table.pistol.Kill();
			
			local weapon = null;
			
			if(table.name == "weapon_chainsaw")
			{
				Weapon = SpawnEntityFromTable(WeaponName, 
				{
					origin = Player.EyePosition(),
					count = 1,
				});
			}
			else
			{
				weapon = SpawnEntityFromTable("weapon_melee", 
				{
					origin = Player.EyePosition(),
					count = 1,
					melee_script_name = table.name,
				});
			}
			if(weapon)
			{
				HelperLib.SetSkin(weapon, table.skin);
				local Vel = Player.EyeAngles().Forward()*90.0;
				weapon.ApplyAbsVelocityImpulse(Vel);
				
				weapon.SetClip1(table.clip);
				
				weapon.ValidateScriptScope();
				
				local scope_old = clone(table.scope);
				local scope = weapon.GetScriptScope();
				
				delete scope_old.self;
				delete scope_old.__vname;
				delete scope_old.__vrefs;
				
				foreach(a, b in scope_old)
				{
					scope[a] <- b;
				}
				
				FireGameEvent("weapon_drop", {userid = params.userid, item = table.name, propid = weapon.GetEntityIndex(), splitscreenplayer = 0});
			}
		}
	}
}

__CollectEventCallbacks(::MeleePistolSwapEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnPlayerRunCmd::Scanner::MeleePistolSwap (Player, PlayerID, Button)
{
	if(Button & MeleePistolSwap.Settings.Button)
	{
		MeleePistolSwap.SwapWeapon(Player);
	}
}