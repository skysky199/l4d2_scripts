/*
	Prioritize Temp Health by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");

::PrioritizeTempHealth <-
{
	Settings = 
	{
		Multiplier = 1.0
		Negate = 0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("PrioritizeTempHealth/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Multiplier = 1.0"
				"Negate = 0"
			]
			HelperLib.SaveTable("PrioritizeTempHealth/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in PrioritizeTempHealth.Settings)
				{
					PrioritizeTempHealth.Settings[name] = val;
				}
			}
		}
		
		PrioritizeTempHealth.Settings.Multiplier = PrioritizeTempHealth.Settings.Multiplier.tofloat();
		if(PrioritizeTempHealth.Settings.Multiplier < 0.0)
			PrioritizeTempHealth.Settings.Multiplier = 0.0;
		
		PrioritizeTempHealth.Settings.Negate = !!PrioritizeTempHealth.Settings.Negate;
		
		delete LoadSettings;
	}
	
	LastHealth = {}
}

::PrioritizeTempHealthEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		PrioritizeTempHealth.LoadSettings();
		
		PrioritizeTempHealthEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_hurt_concise = function (params)
	{
		local PlayerID = params.userid;
		if(PlayerID in PrioritizeTempHealth.LastHealth)
		{
			local last = PrioritizeTempHealth.LastHealth[PlayerID];
			delete PrioritizeTempHealth.LastHealth[PlayerID];
			if(last.temp < 1.0)
				return;
			
			local Player = GetPlayerFromUserID(PlayerID);
			if(!Player)
				return;
			if(Player.IsIncapacitated())
				return;
			
			local current = Player.GetHealth();
			local current_temp = Player.GetHealthBuffer();
			
			local damage = last.raw - current + (last.temp - current_temp).tointeger();
			local mul_damage = (floor(damage.tofloat() * PrioritizeTempHealth.Settings.Multiplier)).tofloat();
			
			local new = last.raw;
			local new_temp = last.temp - mul_damage;
			if(new_temp < 0.0)
			{
				if(!PrioritizeTempHealth.Settings.Negate)
					new = new + (new_temp / PrioritizeTempHealth.Settings.Multiplier).tointeger();
				
				new_temp = 0.0;
			}
			
			Player.SetHealth(new);
			Player.SetHealthBuffer(new_temp);
		}
	}
}

__CollectEventCallbacks(::PrioritizeTempHealthEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnTakeDamage::Survivor::PrioritizeTempHealth (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	PrioritizeTempHealth.LastHealth[VictimID] <- {raw = Victim.GetHealth(), temp = Victim.GetHealthBuffer()};
}