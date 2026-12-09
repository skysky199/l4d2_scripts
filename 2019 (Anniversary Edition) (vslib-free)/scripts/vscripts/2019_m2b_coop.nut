//-----------------------------------------------------

if(Director.GetGameModeBase() == "realism")
{
	IncludeScript("2019_m2b_realism");
	return;
}

print("Initializing 2019_m2b vscript\n");

if(this == g_MapScript)
{
	DirectorOptions <-
	{
		//cm_MaxSpecials = 2
		//TankLimit = 0 // No director Tanks since we manually spawn one in a crescendo // REMOVED tank spawn from crescendo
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