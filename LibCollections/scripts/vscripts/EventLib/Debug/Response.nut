/*
	Event Lib - Debug by skysky199 (STEAM_1:0:56199937)
*/

/*
	On Response Events
	*Note:
		Fire when an entity responses.
		
	*Params:
		1. player entity instance (survivors only!)
		2. player userid
		3. concept name
		4. query table of the response
		
	*Example:
		::EventLib.OnResponse.Entity.FUNC_NAME <- function(player, player_id, concept, query)
		{
			//do something...
		}
*/

if("OnResponse" in EventLib)
{
	::EventLib.OnResponse.Entity.Debug <- function(Player, PlayerID, Concept, query)
	{
		if(!Player)
			Player = "(null)";
		
		ClientPrint(null, HUD_PRINTTALK, "OnResponse.Entity: " + Player.tostring() + ", " + PlayerID.tostring());
		ClientPrint(null, HUD_PRINTTALK, Concept.tostring());
	}
}
/*
	On Look Events
	*Note:
		Fire when an entity vocalize "look".
		Look type name:
			LOOKTYPE_NONE	== 0
			LOOKTYPE_MANUAL	== 1
			LOOKTYPE_AUTO	== 2
		
	*Params:
		1. player entity instance
		2. player userid
		3. concept name
		4. look type: 0 = none, 1 = manual, 2 = auto
		5. query table of the response
		
	*Example:
		::EventLib.OnResponse.Entity.FUNC_NAME <- function(player, player_id, concept, looktype, query)
		{
			//do something...
		}
*/

if("OnLook" in EventLib)
{
	::EventLib.OnLook.Entity.Debug <- function(Player, PlayerID, Concept, LookType, query)
	{
		if(!Player)
			Player = "(null)";
			
		ClientPrint(null, HUD_PRINTTALK, "OnLook.Entity: " + Player.tostring() + ", " + PlayerID.tostring());
		ClientPrint(null, HUD_PRINTTALK, Concept.tostring() + ", " + LookType.tostring());
	}
}