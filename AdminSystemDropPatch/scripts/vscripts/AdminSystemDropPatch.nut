/*
	Admin System Drop Patch by skysky199 (STEAM_1:0:56199937)
*/

::AdminSystemDropPatchEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		if ("AdminSystem" in getroottable())
		{
			AdminSystem.DropCmd <- function ( player, args )
			{
				local Survivor = GetArgument(1);
				
				if (!Survivor) 
				{
					player.Drop();
					return;
				}
				
				local Weapon = GetArgument(2);
				local LookingSurvivor = player.GetLookingEntity();
				local Target = Utils.GetPlayerFromName(GetArgument(1));

				if (!AdminSystem.IsPrivileged( player ))
					return;
				
				if ( Survivor != null )
					Survivor = Survivor.tolower();
				
				if ( Weapon != null )
				{
					if ( Weapon >= "0" && Weapon <= "5" )
						Weapon = Weapon.tointeger();
				}
				
				if ( Survivor == "!picker" )
				{
					if ( LookingSurvivor != null && LookingSurvivor.GetClassname() == "player" && LookingSurvivor.GetPlayerType() == Z_SURVIVOR )
					{
						if ( Weapon != null )
							LookingSurvivor.Drop(Weapon);
						else
							LookingSurvivor.Drop();
					}
					else
						return;
				}
				else
				{
					if ( Survivor == "all" )
					{
						foreach(survivor in Players.AliveSurvivors())
						{
							if ( Weapon != null )
								survivor.Drop(Weapon);
							else
								survivor.Drop();
						}
					}
					else if ( Survivor == "l4d1" )
					{
						foreach(survivor in Players.L4D1Survivors())
						{
							if ( Weapon != null )
								survivor.Drop(Weapon);
							else
								survivor.Drop();
						}
					}
					else if ( Survivor == "bots" )
					{
						foreach(survivor in Players.AliveSurvivorBots())
						{
							if ( Weapon != null )
								survivor.Drop(Weapon);
							else
								survivor.Drop();
						}
					}
					else
					{
						if ( Weapon != null )
						{
							if ( !Target )
								return;
							
							Target.Drop(Weapon);
						}
						else
						{
							if ( Survivor != null )
							{
								if ( Target )
									Target.Drop();
								else
								{
									if ( Survivor >= "0" && Survivor <= "5" )
										player.Drop(Survivor.tointeger());
									else
										player.Drop(Survivor);
								}
							}
						}
					}
				}
			}
		}
	}
}

__CollectEventCallbacks(::AdminSystemDropPatchEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);