/*
	Dismember Infected on Bullet Kill by skysky199 (STEAM_1:0:56199937)
*/
/*
::DismemberInfectedOnBulletKill <-
{
	
}
*/
::DismemberInfectedOnBulletKillEvents <-
{
	OnGameEvent_player_death = function (params)
    {
		local type = "type" in params ? params.type : 0;
		if(type & 2)//DMG_BULLET
		{
			local Infected = "userid" in params ? null : EntIndexToHScript(params.entityid);
			if(!Infected)
				return;
			if(Infected.GetClassname() != "infected")
				return;
			
			local force = Vector(0.0,0.0,0.0);
			local pos = Infected.GetOrigin();
			local Attacker = "attacker" in params ? GetPlayerFromUserID(params.attacker) : null;
			if(Attacker)
			{
				force = Attacker.GetAngles().Forward().Scale(1600.0);
			}
			else
			{
				Attacker = "attackerentid" in params ? EntIndexToHScript(params.attackerentid) : null;
				if(Attacker)
				{
					force = (pos - Attacker.GetOrigin());
					local length = force.Length();
					if(length > 0.0)
						force = force.Scale(1600.0/length);
				}
			}
			
			Infected.SetHealth(0);
			Infected.TakeDamageEx(Attacker, Attacker, null, force, pos, 0.01, 16777280)//DMG_PLASMA|DMG_BLAST
		}
    }
}

__CollectEventCallbacks(::DismemberInfectedOnBulletKillEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);