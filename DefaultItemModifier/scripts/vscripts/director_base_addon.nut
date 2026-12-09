if(!("DefaultItemModifier" in getroottable()) || "SessionOptions" in getroottable())
	IncludeScript("DefaultItemModifier")
else
	IncludeScript("DefaultItemModifier_alt")