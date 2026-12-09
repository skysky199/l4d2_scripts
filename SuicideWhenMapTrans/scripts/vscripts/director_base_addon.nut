if (Director.GetGameModeBase() == "coop" || Director.GetGameModeBase() == "realism")
	IncludeScript("SuicideWhenMapTrans")
else
	IncludeScript("SuicideWhenMapTrans_cmd_only")