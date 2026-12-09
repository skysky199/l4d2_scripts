/*
	Death from Above (map) Puzzle Hacker by skysky199 (STEAM_1:0:56199937)
*/

::DeathfromAbovePuzzleHacker <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		Entities.FindByName(null, "puzzle_script").GetScriptScope().ControlButtonPress <- function()
		{
			EntFire("controlbutton_hint", "endhint", 0);
			printl("Control Button Pressed");
			CheckSolution();
			
			if (!("Printed" in this))
			{
				this.Printed <- true;
				ClientPrint(null, 3, "\x04Puzzle Haker\x01: " + Solution[1].tostring() + Solution[2].tostring() + Solution[3].tostring() + Solution[4].tostring() + Solution[5].tostring());
			}
		}
		
		delete ::DeathfromAbovePuzzleHacker;
	}
}


__CollectEventCallbacks(::DeathfromAbovePuzzleHacker, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);