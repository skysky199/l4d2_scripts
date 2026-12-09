if("SessionOptions" in getroottable() && "EventLib" in getroottable() && "OnTakeDamage" in EventLib && "EventLib_LoadAllowTakeDamage" in getroottable())
	IncludeScript("SpecialsHeadshot")
else
	IncludeScript("SpecialsHeadshot_alt")