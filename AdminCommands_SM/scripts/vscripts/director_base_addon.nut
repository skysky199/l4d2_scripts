/*
	Admin Commands - VScript for SourceMod by skysky199 (STEAM_1:0:56199937)
*/

if (!("AdminCommands_SM" in getroottable()))
{
	::AdminCommands_SM <-
	{
		SavedDO = {}
		DirectorOptions = {}
		GameEvents = {}
	}
	
	RestoreTable("admin_commands_sm", ::AdminCommands_SM.DirectorOptions);
	if(::AdminCommands_SM.DirectorOptions == null)
		::AdminCommands_SM.DirectorOptions <- {};
	
	::AdminCommands_SM.LoadDirectorOptions <- function()
	{
		local DOTable = DirectorScript.GetDirectorOptions();
		
		foreach(option, value in this.DirectorOptions)
			DOTable[option] <- value;
	}.bindenv(::AdminCommands_SM)
	
	::AdminCommands_SM.GameEvents.OnGameEvent_map_transition <- function(params)
	{
		SaveTable("admin_commands_sm", this.DirectorOptions);
	}.bindenv(::AdminCommands_SM)
}

::AdminCommands_SM.LoadDirectorOptions();

__CollectEventCallbacks(::AdminCommands_SM.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);