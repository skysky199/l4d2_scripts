/*
	Remove The Sacrifice Alive Survivor Limit by skysky199 (STEAM_1:0:56199937)
*/

if(Director.GetMapName() != "c7m3_port")
	return;

local trigger_finale = Entities.FindByClassname(null, "trigger_finale");
if(trigger_finale)
{
	NetProps.SetPropInt(trigger_finale, "m_bIsSacrificeFinale", 0);
	
	if(trigger_finale.ValidateScriptScope())
	{
		//finale_vehicle_leaving won't fire if nobody is on the bridge, so use this instead.
		trigger_finale.GetScriptScope().InputSacrificeEscapeSucceeded <- function()
		{
			local player = null;
			local candidate = null;
			while(player = Entities.FindByClassname(player, "player"))
			{
				if(player.IsSurvivor() && !(player.IsDead() || player.IsDead()) && !player.IsIncapacitated())
				{
					if(player == activator)
					{
						candidate = player;
					}
					else
					{
						NetProps.SetPropInt(player, "m_takedamage", 0);
						candidate = null;
						break;
					}
				}
			}
			
			if(candidate)
			{
				NetProps.SetPropInt(candidate, "m_takedamage", 0);
			}
			
			DoEntFire("terror_gamerules", "RunScriptCode", @"
			if(NetProps.GetPropInt(self, ""m_iSacrificeEscapees"") == 0)
			{
				FireGameEvent(""finale_vehicle_leaving"", {survivorcount = 0});
			}", 0.0, null, null);
			
			return true;
		}
	}
}