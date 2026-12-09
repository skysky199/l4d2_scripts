//-----------------------------------------------------

if(Director.GetGameModeBase() != "realism")
{
	IncludeScript("2019_m2b_coop");
	return;
}

print("Initializing 2019_m2b realism vscript\n");

// April 2020: adjusting script difficulty for realism.
// bumped MaxSpecials from 2 to 3,
// decreased spawn delay by 10 seconds,
// allowed bosses in all maps.

if(this == g_MapScript)
{
	DirectorOptions <-
	{
		cm_MaxSpecials = 3
		MaxSpecials = 3
		ProhibitBosses = false // allowed for realism
	}
}
else
{
	function PlaySafeExitMusic() // Dynamic music stringing after exiting saferoom
	{
		// REMOVED, music post-fix string takes precedence
		//printf("2019: playing music\n");
		//EntFire("intromusic_exit01", "PlaySound");
		//EntFire("intromusic_exit02", "PlaySound");
	}
}