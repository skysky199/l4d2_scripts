if (Director.GetMapName() == "c7m1_docks")
{
	if(Director.GetGameModeBase() == "versus")
		IncludeScript("TrainTankTransformation_vs")
	else
		IncludeScript("TrainTankTransformation")
}

