/*
	Dark Carnival: Remix Force Easter Egg Ending by skysky199 (STEAM_1:0:56199937)
*/

if(Director.GetMapName() != "dkr_m5_stadium")
	return;

EntFire("EE_script_m5", "RunScriptCode", @"
this.DoEasterEgg <- function()
{
	EntFire(""easter_egg_ending"", ""Trigger"")
    printl(""Commencing secret ending!"")
}
");