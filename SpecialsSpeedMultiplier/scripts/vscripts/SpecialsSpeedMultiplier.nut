/*
	Specials Speed Multiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnSpawn");

::SpecialsSpeedMultiplier <-
{
	Multiplier = 
	{
		Smoker = 1.0
		Boomer = 1.0
		Hunter = 1.0
		Spitter = 1.0
		Jockey = 1.0
		Charger = 1.0
		Tank = 1.0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("SpecialsSpeedMultiplier/Multiplier");
		
		if (Table == null)
		{
			local Array = 
			[
				"Smoker = 1.0"
				"Boomer = 1.0"
				"Hunter = 1.0"
				"Spitter = 1.0"
				"Jockey = 1.0"
				"Charger = 1.0"
				"Tank = 1.0"
			]
			
			HelperLib.SaveTable("SpecialsSpeedMultiplier/Multiplier", {}, Array);
		}
		else
		{
			foreach(Type, mul in Table)
			{
				if (Type in SpecialsSpeedMultiplier.Multiplier)
				{
					mul = mul.tofloat();
					SpecialsSpeedMultiplier.Multiplier[Type] <- mul;
				}
			}
		}
		
		Table = clone(SpecialsSpeedMultiplier.Multiplier)
		foreach(Type, mul in Table)
		{
			if (mul == 1.0 || mul < 0.0)
				delete SpecialsSpeedMultiplier.Multiplier[Type];
		}
		
		if (!("Smoker" in SpecialsSpeedMultiplier.Multiplier))
			delete EventLib.OnSpawn.Smoker.SpecialsSpeedMultiplier;
		if (!("Boomer" in SpecialsSpeedMultiplier.Multiplier))
			delete EventLib.OnSpawn.Boomer.SpecialsSpeedMultiplier;
		if (!("Hunter" in SpecialsSpeedMultiplier.Multiplier))
			delete EventLib.OnSpawn.Hunter.SpecialsSpeedMultiplier;
		if (!("Spitter" in SpecialsSpeedMultiplier.Multiplier))
			delete EventLib.OnSpawn.Spitter.SpecialsSpeedMultiplier;
		if (!("Jockey" in SpecialsSpeedMultiplier.Multiplier))
			delete EventLib.OnSpawn.Jockey.SpecialsSpeedMultiplier;
		if (!("Charger" in SpecialsSpeedMultiplier.Multiplier))
			delete EventLib.OnSpawn.Charger.SpecialsSpeedMultiplier;
		if (!("Tank" in SpecialsSpeedMultiplier.Multiplier))
			delete EventLib.OnSpawn.Tank.SpecialsSpeedMultiplier;
		
		delete LoadSettings;
	}
}

::SpecialsSpeedMultiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		SpecialsSpeedMultiplier.LoadSettings();
		
		SpecialsSpeedMultiplierEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::SpecialsSpeedMultiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnSpawn::Smoker::SpecialsSpeedMultiplier (Player, PlayerID)
{
	NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", NetProps.GetPropFloat(Player, "m_flLaggedMovementValue")*SpecialsSpeedMultiplier.Multiplier.Smoker);
}
function EventLib::OnSpawn::Boomer::SpecialsSpeedMultiplier (Player, PlayerID)
{
	NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", NetProps.GetPropFloat(Player, "m_flLaggedMovementValue")*SpecialsSpeedMultiplier.Multiplier.Boomer);
}
function EventLib::OnSpawn::Hunter::SpecialsSpeedMultiplier (Player, PlayerID)
{
	NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", NetProps.GetPropFloat(Player, "m_flLaggedMovementValue")*SpecialsSpeedMultiplier.Multiplier.Hunter);
}
function EventLib::OnSpawn::Spitter::SpecialsSpeedMultiplier (Player, PlayerID)
{
	NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", NetProps.GetPropFloat(Player, "m_flLaggedMovementValue")*SpecialsSpeedMultiplier.Multiplier.Spitter);
}
function EventLib::OnSpawn::Jockey::SpecialsSpeedMultiplier (Player, PlayerID)
{
	NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", NetProps.GetPropFloat(Player, "m_flLaggedMovementValue")*SpecialsSpeedMultiplier.Multiplier.Jockey);
}
function EventLib::OnSpawn::Charger::SpecialsSpeedMultiplier (Player, PlayerID)
{
	NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", NetProps.GetPropFloat(Player, "m_flLaggedMovementValue")*SpecialsSpeedMultiplier.Multiplier.Charger);
}
function EventLib::OnSpawn::Tank::SpecialsSpeedMultiplier (Player, PlayerID)
{
	NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", NetProps.GetPropFloat(Player, "m_flLaggedMovementValue")*SpecialsSpeedMultiplier.Multiplier.Tank);
}