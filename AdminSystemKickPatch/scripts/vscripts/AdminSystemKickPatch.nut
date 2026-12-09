/*
	Admin System Kick Patch by skysky199 (STEAM_1:0:56199937)
*/

::AdminSystemKickPatchEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		if ("AdminSystem" in getroottable())
		{
			AdminSystem.KickCmd <- function ( player, args )
			{
				if (!AdminSystem.IsAdmin( player ))
					return;
				
				local Survivor = GetArgument(1);
				local Target = Utils.GetPlayerFromName(Survivor);
				local Reason = GetArgument(2);
				
				if (Survivor)
					Survivor = Survivor.tolower();
					
				if (Survivor == "bots")
				{
					foreach(survivor in Players.SurvivorBots())
					{
						if (survivor.IsHumanSpectating())
							continue;
						
						if ( survivor.GetSurvivorCharacter() > 3 && survivor.GetTeam() == SURVIVORS )
							survivor.SetTeam( L4D1_SURVIVORS );
						SendToServerConsole( "kick " + survivor.GetName() );
						
						if ( AdminSystem.Settings.DisplayMsgs )
							AdminSystem.PrintClientMessage(null, "\x03" + survivor.GetName() + "\x01 " + "has been kicked by \x03" + player.GetName() );
					}
					return;
				}
				else if (Survivor == "l4d1")
				{
					foreach(survivor in Players.L4D1Survivors())
					{
						SendToServerConsole( "kick " + survivor.GetName() );
						
						if ( AdminSystem.Settings.DisplayMsgs )
							AdminSystem.PrintClientMessage(null, "\x03" + survivor.GetName() + "\x01 " + "has been kicked by \x03" + player.GetName() );
					}
				}
				
				if (!Target)
					return;
				
				if ( Target.IsBot() && Target.IsHumanSpectating() )
					Target = Target.GetHumanSpectator();
				
				local steamid = Target.GetSteamID();
				
				if ( (steamid in ::AdminSystem.Admins) && !(player.GetSteamID() in ::AdminSystem.HostPlayer) )
				{
					if ( AdminSystem.Settings.DisplayMsgs )
						AdminSystem.PrintClientMessage(player, "You can't kick an Admin.");
					return;
				}
				if ( (steamid in ::AdminSystem.HostPlayer) && (player.GetSteamID() in ::AdminSystem.HostPlayer) )
				{
					return;
				}

				if ( Reason && steamid != "BOT" )
				{
					if ( AdminSystem.Settings.DisplayMsgs )
						AdminSystem.PrintClientMessage(null, "\x03" + Target.GetName() + "\x01 " + "has been kicked by \x03" + player.GetName() + "\x01 " + "due to " + Reason );
					SendToServerConsole( "kickid " + steamid + " " + Reason );
				}
				else
				{
					if ( AdminSystem.Settings.DisplayMsgs )
						AdminSystem.PrintClientMessage(null, "\x03" + Target.GetName() + "\x01 " + "has been kicked by \x03" + player.GetName() );
					if ( steamid == "BOT" )
					{
						if ( Target.GetSurvivorCharacter() > 3 && Target.GetTeam() == SURVIVORS )
							Target.SetTeam( L4D1_SURVIVORS );
						SendToServerConsole( "kick " + Target.GetName() );
					}
					else
						SendToServerConsole( "kickid " + steamid );
				}
			}
		}
	}
}

__CollectEventCallbacks(::AdminSystemKickPatchEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);