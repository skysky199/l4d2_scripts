/*
	Hold Shove and Switch Fix by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D1 & L4D2] Hold Shove and Switch Fix
*	Author	:	Mart
*	Descrp	:	Fixes a bug that prevents a client from continuing to shove when the weapon is switched while still holding down the shove button (M2).
*	Link	:	https://forums.alliedmods.net/showthread.php?p=2719808
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=Marttt
*/

//IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnWeaponSwitch");

::EventLib.OnWeaponSwitch.Scanner.HoldShoveAndSwitchFix <- function(Player, PlayerID, Weapon, PreWeapon)
{
	if(IsPlayerABot(Player))
		return false;
	
	if(Weapon)
	{
		//Thanks Interneted (STEAM_0:1:189679342) for providing this.
		NetProps.SetPropInt(Weapon, "m_releasedAltFireButton", 1);
		//HelperLib.DisableButtons(Player, IN_ATTACK2, 0.01);
	}
		
	return false;
}