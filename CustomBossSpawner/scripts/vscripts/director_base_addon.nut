if (Director.GetGameModeBase() == "coop")
	IncludeScript("CustomBossSpawner")
else if (Director.GetGameModeBase() == "realism")
{
	IncludeScript("CustomBossSpawner")
	CustomBossSpawner.DO_Cache <- "cm_AllowSurvivorRescue" in SessionOptions ? SessionOptions.cm_AllowSurvivorRescue : null
	SessionOptions.cm_AllowSurvivorRescue <- 1;
}