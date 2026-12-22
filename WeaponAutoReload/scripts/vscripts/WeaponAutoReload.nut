/*
	Weapon Auto Reload by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnThink");

::WeaponAutoReload <-
{
	Humans = []
	UpdateUpmans = function()
	{
		this.Humans.clear();
		
		local player;
		for(local i = 1; i <= MaxClients; i++)
		{
			player = PlayerInstanceFromIndex(i);
			if(player && !IsPlayerABot(player))
			{
				this.Humans.append(player);
			}
		}
	}
}

::WeaponAutoReloadEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		DoEntFire("!self", "RunScriptCode", "::WeaponAutoReload.UpdateUpmans()", 1.0, null, Entities.First());
		
		//WeaponAutoReloadEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_team = function (params)
    {
		if(params.isbot)
			return;
		
		DoEntFire("!self", "RunScriptCode", "::WeaponAutoReload.UpdateUpmans()", 0.01, null, Entities.First());
    }
}

__CollectEventCallbacks(::WeaponAutoReloadEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnThink.Scanner.WeaponAutoReload <- function()
{
	local weapon;
	local t = Time();
	foreach(player in this.Humans)
	{
		if(!player.IsValid())
			continue;
		if(!player.IsSurvivor())
			continue;
		if(player.GetButtonMask() & 1)
			continue;
		
		weapon = player.GetActiveWeapon();
		if(!weapon)
			continue;
		if(weapon.Clip1() >= weapon.GetMaxClip1())
			continue;
		if(NetProps.HasProp(weapon, "m_upgradeBitVec") == false)
			continue;
		if(NetProps.GetPropInt(weapon, "m_bInReload") > 0)
			continue;
		if(NetProps.GetPropFloat(weapon, "m_flNextPrimaryAttack") > t)
			continue;
		
		weapon.Reload();
	}
}.bindenv(::WeaponAutoReload)