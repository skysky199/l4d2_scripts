/*
	Road To Nowhere Infected Limiter by skysky199 (STEAM_1:0:56199937)
*/

EntFire("zombie", "RunScriptCode", "self.ValidateScriptScope()");//Not sure if this is needed, but just in case.
EntFire("zombie", "RunScriptCode", @"
this.InputSpawnZombie <- function()
{
	if(Director.GetCommonInfectedCount() >= 90)
	{
		DoEntFire(""!self"", ""SpawnZombie"", """", 10.0, null, self);
		return false;
	}
	else
	{
		return true;
	}
}");