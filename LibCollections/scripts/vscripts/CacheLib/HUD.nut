/*
	Cache Lib - HUD by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("CacheLib/CacheLib");

if("_HUDTable" in ::CacheLib)
	return;

/*
Format of Table:
PreCallback/PostCallback - a function to call before or after the fields are executed, rarely needed or used
Fields: This contains whichever of these you want - though you _need_ a slot and at least one data element!
	slot - which HUD_ slot on screen you want this to use - NECESSARY, w/o a slot nothing makes sense
	dataval - if you have a static value (or something you are going to update yourself)
	datafunc - usually a lambda: if here, it will get called each HUD update and return value used as dataval
	staticstring - for putting a prefix/postfix string to go with a value, i.e. this is composed with dataval
		NOTE: you cant use this and a string dataval or func... in that case do it all in one dataval or datafunc
	special - a field for putting a custom system value (TIMER2, COOLDOWN, MAPNAME, etc)
	flags - custom flags for background, time, alignment, which team, pre or postfix, etc
	name - cosmetic name for debugging, not used by code at the moment
	Note that there are several subtle interactions between the fields
		dataval is used for data, unless there's a datafunc, in which case we use the return value of the call
		staticstring is used _with_ data, and is prefixed or postfixed with that data (from val or func, as above)
		so, for instance:
			if you just want "MOOSE", you'd set dataval = "MOOSE"
			if you want "Cows: <dynamic value>" you'd do staticstring = "Cows: " and datafunc = @() GetCowCount()
*/

::CacheLib._HUDTable <- {Fields = {}};
::CacheLib._HUDSlots <- array(15, true);

::CacheLib._MergeModeHUD <- function()
{
	local n;
	local hudtable = null;
	foreach(name, value in g_ModeScript)
	{
		if(typeof(value) == "table")
		{
			n = name.tostring().tolower();
			if(n.find("hud") != null)
			{
				if("Fields" in value)
				{
					hudtable = value;
					break;
				}
			}
		}
	}
	
	if(hudtable != null)
	{
		foreach(name, tbl in hudtable.Fields)
		{
			if(typeof(tbl) == "table" && "slot" in tbl)
			{
				::CacheLib._HUDSlots[tbl.slot] = false;
				
				foreach(n, t in this._HUDTable.Fields)
				{
					if(typeof(t) == "table" && "slot" in t)
					{
						if(t.slot == tbl.slot)
						{
							delete this._HUDTable.Fields[n];
							break;
						}
					}
				}
			}
		}
		
		foreach(name, tbl in this._HUDTable.Fields)
		{
			if(typeof(tbl) == "table" && "slot" in tbl)
			{
				hudtable.Fields[name] <- tbl;
			}
		}
		
		this._HUDTable = hudtable;
	}
}

::CacheLib.GetHUDTable <- function(name = UniqueString())
{
	if(name in this._HUDTable.Fields)
	{
		local field = this._HUDTable.Fields[name];
		if("slot" in field)
			return field;
	}
	
	local slot = -1;
	for(local i = 14; i >= 0; i--)
	{
		if(this._HUDSlots[i])
		{
			this._HUDSlots[i] = false;
			slot = i;
			break;
		}
	}
	
	if(slot == -1)
		return null;
	
	this._HUDTable.Fields[name] <- 
	{
		name = name
		slot = slot
	}
	
	return this._HUDTable.Fields[name];
}

::CacheLib.RemoveHUDTable <- function(name)
{
	if(name in this._HUDTable.Fields)
	{
		if("slot" in this._HUDTable.Fields[name])
			this._HUDSlots[this._HUDTable.Fields[name].slot] = true;
		
		delete this._HUDTable.Fields[name];
	}
}

//Disable specific slots used by this script:
//::CacheLib._HUDSlots[0] = false;
//::CacheLib._HUDSlots[1] = false;
//::CacheLib._HUDSlots[2] = false;
//::CacheLib._HUDSlots[3] = false;
//::CacheLib._HUDSlots[4] = false;
//::CacheLib._HUDSlots[5] = false;
//::CacheLib._HUDSlots[6] = false;
//::CacheLib._HUDSlots[7] = false;
//::CacheLib._HUDSlots[8] = false;
//::CacheLib._HUDSlots[9] = false;
//::CacheLib._HUDSlots[10] = false;
//::CacheLib._HUDSlots[11] = false;
//::CacheLib._HUDSlots[12] = false;
//::CacheLib._HUDSlots[13] = false;
//::CacheLib._HUDSlots[14] = false;