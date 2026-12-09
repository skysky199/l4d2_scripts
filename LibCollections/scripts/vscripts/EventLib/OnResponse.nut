/*
	Event Lib - OnResponse by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnResponse" in ::EventLib)
	return;

::EventLib.OnResponse <- 
{
	Entity = {}
	
	_AltName = 
	{
		coach = "Coach",
		mechanic = "Mechanic",
		producer = "Producer",
		gambler = "Gambler",
		Teengirl = "TeenGirl",
		teengirl = "TeenGirl",
		manager = "Manager",
		biker = "Biker",
		Namvet = "NamVet",
		namvet = "NamVet",
	}
	
	main = function (query)
	{
		local who = "";
		local from = ""
		local concept = "";
		foreach (crit, value in query)
		{
			switch(crit)
			{
				case "who": case "Who": case "WHO":
				{
					if(value != null)
						who = value;
					break;
				}
				case "from": case "From": case "FROM":
				{
					if(value != null)
						from = value;
					break;
				}
				case "concept": case "Concept": case "CONCEPT":
				{
					if(value != null)
						concept = value;
					break;
				}
			}
		}
		
		query.who <- who;
		query.from <- from;
		query.concept <- concept;
		
		if(who.len() <= 0)
			who = from;
		
		local RR_Table = rr_GetResponseTargets();
		local Player = null;
		
		if(who.len() > 0)
		{
			if(who in RR_Table)
				Player = RR_Table[who];
			else if (who in this._AltName)//Used for custom rules defined in some scripts, where the capitalization of names does not match Valve's.
			{
				if(this._AltName[who] in RR_Table) //In case Valve changes names, at least no error will occur.
					Player = RR_Table[this._AltName[who]];
			}
		}
		
		foreach(func in EventLib.OnResponse.Entity)
			func(Player, Player ? Player.GetPlayerUserId() : 0, concept, query);
	}
}//OnResponse End

if (!(rr_AddDecisionRule(g_rr.RRule("EventLib_OnResponse", [g_rr.CriterionFunc(null, EventLib.OnResponse.main.bindenv(EventLib.OnResponse))], [null], null))))
{
	error("Failed to add RRule for EventLib...");
	delete ::EventLib.OnResponse;
	if("OnLook" in ::EventLib)
		delete ::EventLib.OnLook;
}

/*
//Load once per map to prevent multiple additions of the same RRule.
if (!("EventLib_rr" in getroottable()))
{
	if (rr_AddDecisionRule(g_rr.RRule("EventLib_OnResponse", [g_rr.CriterionFunc(null, EventLib.OnResponse.main.bindenv(EventLib.OnResponse))], [null], null)))
		getroottable().EventLib_rr <- true;
	else
		error("Failed to add RRule for EventLib...");
}
*/