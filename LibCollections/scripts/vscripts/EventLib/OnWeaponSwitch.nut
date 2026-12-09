/*
	Event Lib - OnWeaponSwitch by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnWeaponSwitch" in ::EventLib)
	return;

IncludeScript("EventLib/OnThink");

::EventLib.OnWeaponSwitch <- 
{	
	Scanner = {}
	
	_Cache = {}//Store survivor userid and the last active weapon instance
	
	_UpdateTable = function()
	{
		this._Cache.clear();
		
		local player = null
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsValid())
			{
				if(player.IsSurvivor())
					this._Cache[player.GetPlayerUserId()] <- player.GetActiveWeapon();
			}
		}
	}
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function (params)
		{
			DoEntFire("!self", "RunScriptCode", "::EventLib.OnWeaponSwitch._UpdateTable()", 0.1, null, Entities.First());
		}
		
		OnGameEvent_player_team = function (params)
		{
			if(params.team == 2)
				DoEntFire("!self", "RunScriptCode", "::EventLib.OnWeaponSwitch._UpdateTable()", 0.01, null, Entities.First());
		}
	}
}//OnWeaponSwitch End

::EventLib.OnThink.Scanner.OnWeaponSwitch <- function()
{
	local Player, Weapon, ret;
	foreach(UserID, OldWeapon in this._Cache)
	{
		Player = GetPlayerFromUserID(UserID);
		
		if(Player)
		{
			Weapon = Player.GetActiveWeapon();
			if(Weapon != OldWeapon)
			{
				if(OldWeapon)
				{
					if(!OldWeapon.IsValid())
						OldWeapon = null;
					else if(OldWeapon.GetOwnerEntity() != Player)
						OldWeapon = null;
				}
				
				ret = false;
				
				foreach(func in this.Scanner)
				{
					if(func(Player, UserID, Weapon, OldWeapon))
						ret = true;
				}
				
				if(ret && OldWeapon)
				{
					Player.SwitchToItem(OldWeapon.GetClassname())
					Weapon = OldWeapon;
				}
				
				this._Cache[UserID] = Weapon;
			}
		}
	}
}.bindenv(::EventLib.OnWeaponSwitch)

__CollectEventCallbacks(::EventLib.OnWeaponSwitch.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);