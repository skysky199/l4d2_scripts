/*
	Full Auto SCAR by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnPlayerRunCmd");

::FullAutoSCAR <- 
{
	Settings = 
	{
		DefaultMode = 0
		HoldButton = 0
		Button = 524288
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("FullAutoSCAR/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"DefaultMode = 0"
				"HoldButton = 0"
				"Button = 524288"
			]
			HelperLib.SaveTable("FullAutoSCAR/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in FullAutoSCAR.Settings)
				{
					FullAutoSCAR.Settings[name] = val;
				}
			}
		}
		
		FullAutoSCAR.Settings.DefaultMode = !!FullAutoSCAR.Settings.DefaultMode;
		FullAutoSCAR.Settings.HoldButton = FullAutoSCAR.Settings.HoldButton.tointeger();
		FullAutoSCAR.Settings.Button = FullAutoSCAR.Settings.Button.tointeger();
		
		delete LoadSettings;
	}
	
	IsFullAuto = {}
}

::FullAutoSCAREvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		FullAutoSCAR.LoadSettings();
		
		FullAutoSCAREvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_weapon_fire = function (params)
	{
		if(params.weaponid != 9)
			return;
		
		local PlayerID = params.userid;
		
		if(!(PlayerID in this.IsFullAuto))
			this.IsFullAuto[PlayerID] <- this.Settings.DefaultMode;
		
		if(this.IsFullAuto[PlayerID])
		{
			local Player = GetPlayerFromUserID(PlayerID);
			if(!Player)
				return;
			
			local Weapon = Player.GetActiveWeapon();
			if(!Weapon)
				return;
			
			DoEntFire("!self", "RunScriptCode", "NetProps.SetPropEntity(self, \"m_hOwner\", null);", 0.0, null, Weapon);
			
			DoEntFire("!self", "RunScriptCode", "NetProps.SetPropEntity(self, \"m_hOwner\", self.GetOwnerEntity());", 0.033, null, Weapon);
		}
	}.bindenv(::FullAutoSCAR)
	
	OnGameEvent_map_transition = function (params)
	{
		local player = null;
		local weapon;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsSurvivor())
			{
				weapon = player.GetActiveWeapon();
				if(weapon)
				{
					if(NetProps.GetPropEntity(weapon, "m_hOwner") == null)
					{
						NetProps.SetPropEntity(weapon, "m_hOwner", player);
					}
				}
			}
		}
		
		this.OnGameEvent_weapon_fire = function (params){};
	}
}

__CollectEventCallbacks(::FullAutoSCAREvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnPlayerRunCmd.Scanner.FullAutoSCAR <- function(Player, PlayerID, Button)
{
	if(Button & this.Settings.Button)
	{
		if(this.Settings.HoldButton)
		{
			if(!(Player.GetButtonMask() & this.Settings.HoldButton))
				return;
		}
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		if(Weapon.GetClassname() != "weapon_rifle_desert")
			return;
		
		if(PlayerID in this.IsFullAuto)
			this.IsFullAuto[PlayerID] = !this.IsFullAuto[PlayerID];
		else
			this.IsFullAuto[PlayerID] <- !this.Settings.DefaultMode;
	}
}.bindenv(::FullAutoSCAR)