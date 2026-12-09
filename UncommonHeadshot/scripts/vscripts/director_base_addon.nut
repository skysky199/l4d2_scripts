if(("SessionOptions" in getroottable() && "EventLib_LoadAllowTakeDamage" in getroottable()) || !("UncommonHeadshot" in getroottable()))
	IncludeScript("UncommonHeadshot")
else
	IncludeScript("UncommonHeadshot_alt")