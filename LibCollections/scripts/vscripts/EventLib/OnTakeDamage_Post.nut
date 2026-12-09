/*
	Additional Events - OnTakeDamage_Post by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnTakeDamage_Post" in ::EventLib)
	return;

::EventLib.OnTakeDamage_Post <- 
{
	Smoker = {}
	Boomer = {}
	Hunter = {}
	Spitter = {}
	Jockey = {}
	Charger = {}
	Witch = {}
	Tank = {}
	Common = {}
	Survivor = {}
	L4D1Survivor = {}
	
	Specials_Tank = {} //Smoker, Boomer, Hunter, Spitter, Jockey, Charger, and Tank
	Specials = {} //Smoker, Boomer, Hunter, Spitter, Jockey, and Charger
	
	GameEvents = {}
}//OnTakeDamage_Post End