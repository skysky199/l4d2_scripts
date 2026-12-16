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
		local who = null;
		local from = null;
		local concept = null;
		
		if("who" in query)
		{
			if(query.who == null)
				who = "";
			else
				who = query.who;
		}
		else if("Who" in query)
		{
			if(query.Who == null)
				who = "";
			else
				who = query.Who;
		}
		else if("WHO" in query)
		{
			if(query.WHO == null)
				who = "";
			else
				who = query.WHO;
		}
		
		if("from" in query)
		{
			if(query.from == null)
				from = "";
			else
				from = query.from;
		}
		else if("From" in query)
		{
			if(query.From == null)
				from = "";
			else
				from = query.From;
		}
		else if("FROM" in query)
		{
			if(query.FROM == null)
				from = "";
			else
				from = query.FROM;
		}
		
		if("concept" in query)
		{
			if(query.concept == null)
				concept = "";
			else
				concept = query.concept;
		}
		else if("Concept" in query)
		{
			if(query.Concept == null)
				concept = "";
			else
				concept = query.Concept;
		}
		else if("CONCEPT" in query)
		{
			if(query.CONCEPT == null)
				concept = "";
			else
				concept = query.CONCEPT;
		}
		
		if(who != null)
			query.who <- who;
		if(from != null)
			query.from <- from;
		if(concept != null)
			query.concept <- concept;
		
		if(who == null)
			who = from;
		
		local RR_Table = rr_GetResponseTargets();
		local Player = null;
		
		if(who != null)
		{
			if(who in RR_Table)
			{
				Player = RR_Table[who];
			}
			else if (who in this._AltName)//Used for custom rules defined in some scripts, where the capitalization of names does not match Valve's.
			{
				local alt = this._AltName[who];
				if(alt in RR_Table) //In case Valve changes names, at least no error will occur.
					Player = RR_Table[alt];
			}
		}
		
		local id = Player ? Player.GetPlayerUserId() : 0;
		
		foreach(func in this.Entity)
			func(Player, id, concept, query);
	}
}//OnResponse End

if (!(rr_AddDecisionRule(g_rr.RRule("EventLib_OnResponse", [g_rr.CriterionFunc(null, ::EventLib.OnResponse.main.bindenv(::EventLib.OnResponse))], [null], null))))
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