/*
	Event Lib - OnLook by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnLook" in ::EventLib)
	return;

IncludeScript("EventLib/OnResponse");

getconsttable().LOOKTYPE_NONE	<- 0
getconsttable().LOOKTYPE_MANUAL	<- 1
getconsttable().LOOKTYPE_AUTO	<- 2

::EventLib.OnLook <- 
{	
	Entity = {}
}//OnLook End

::EventLib.OnResponse.Entity.OnLook <- function (Player, PlayerID, Concept, query)
{
	if(!Player)
		return;
	if(Concept == "")
		return;
	if(Concept == "TLK_IDLE")
		return;
	
	if("smartlooktype" in query)
	{
		local LookType = 0;//LOOKTYPE_NONE
		switch(query.smartlooktype.tolower())
		{
			case "manual":
			{
				LookType = 1;//LOOKTYPE_MANUAL
				break;
			}
			case "auto":
			{
				LookType = 2;//LOOKTYPE_AUTO
				break;
			}
		}
		
		foreach(func in this.Entity)
			func(Player, PlayerID, Concept, LookType, query);
	}
}.bindenv(::EventLib.OnLook)