/*
	Event Lib - OnConsoleCommand by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnConsoleCommand" in ::EventLib)
	return;

::EventLib.OnConsoleCommand <- 
{
	Player = {}
	
	RootFunc = function (playerScript, arg)
	{
		if(!playerScript || arg == null || arg == "")
			return;
		
		local args = split(arg, ",");
		local temp = args;
		
		foreach(idx, value in args)
		{
			if(value == "")
				temp.remove(idx);
		}
		args = temp;
		
		if(args.len() <= 1)
		{
			args = split(arg, " ");
			temp = args;
			foreach(idx, value in args)
			{
				if(value == "")
					temp.remove(idx);
			}
			args = temp;
		}
		
		local PlayerID = playerScript.GetPlayerUserId();
		local len = args.len();
		
		foreach(func in this.Player)
			func(playerScript, PlayerID, args, len, arg);
	}
}//OnConsoleCommand End

::EventLib.OnConsoleCommand.RootFunc = ::EventLib.OnConsoleCommand.RootFunc.bindenv(::EventLib.OnConsoleCommand);