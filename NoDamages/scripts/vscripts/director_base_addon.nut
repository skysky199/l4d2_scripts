if (Director.GetGameModeBase() == "coop" || Director.GetGameModeBase() == "realism")
{
	try
	{
		SessionOptions
		::EventLib_LoadAllowTakeDamage
		::EventLib.OnTakeDamage
		IncludeScript("NoDamages_alt")
	}
	catch(aaa)
	{
		IncludeScript("NoDamages")
	}
}