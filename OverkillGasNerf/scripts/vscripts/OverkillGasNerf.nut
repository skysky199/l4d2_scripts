/*
	Overkill Gas Nerf by skysky199 (STEAM_1:0:56199937)
*/

local map = Director.GetMapName();

if(map == "gasrunpart2")
{
	EntFire("Hurt_Tunnel", "RunScriptCode", "self.ValidateScriptScope()");
	EntFire("Hurt_Tunnel", "RunScriptCode", @"
	InputEnable <- function()
	{
		DoEntFire(""!self"", ""Disable"", """", 0.01, null, self);
		DoEntFire(""!self"", ""Enable"", """", 2.0, null, self); //Modify here to change damage interval. (def. = 0.5)
		return true;
	}
	");
	
	EntFire("AMbulance_Button", "AddOutput", "OnPressed Hurt_Tunnel:Enable::0:-1");
}
else if(map == "gasrun")
{
	EntFire("logic_timer", "RunScriptCode", @"
	if(self.GetName() != ""Into_Subway_Timer"")
		NetProps.SetPropFloat(self, ""m_flRefireTime"", 21.0); //Modify here to change spread interval. (def. = 7.0)
	");
}