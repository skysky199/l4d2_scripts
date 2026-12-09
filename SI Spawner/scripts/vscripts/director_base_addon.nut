local mode = Director.GetGameModeBase();
if (mode != "coop" && mode != "realism")
	return;

/*
If you don't need the split-script version, simply use:
	IncludeScript("SI Spawner");
and remove all the code below.

If you're using SIPool without the menu plugin installed, also add:
	SISpawner.SIPool <- 1;
*/

IncludeScript("HelperLib/HelperLib");

local Table = HelperLib.LoadTable("SI Spawner/Option");
	
if (Table == null)
{
	if (FileToString("SI Spawner/Settings.tbl") == null)
	{
		HelperLib.SaveTable("SI Spawner/Option", {Selection = 0, SIPool = 0});
		Table = {};
		Table.Selection <- 0;
		Table.SIPool <- 0;
	}
	else
	{
		HelperLib.SaveTable("SI Spawner/Option", {Selection = -1, SIPool = 0});
		Table = {};
		Table.Selection <- -1;
		Table.SIPool <- 0;
	}
}

if(!("SIPool" in Table))
{
	Table.SIPool <- 0;
	HelperLib.SaveTable("SI Spawner/Option", Table);
}

if(Table.Selection == -1)
{
	IncludeScript("SI Spawner/Old");
	
	printl("\n********");
	printl("SI Spawner WARNING: You are using the old script!");
	printl("********");
}
else if(Table.Selection == 1)
	IncludeScript("SI Spawner/Director");
else if(Table.Selection == 2)
	IncludeScript("SI Spawner/Timer");
else if(Table.Selection == 3)
	IncludeScript("SI Spawner/Distance");
else
	IncludeScript("SI Spawner");

SISpawner.Selection <- Table.Selection;
SISpawner.SIPool <- Table.SIPool;