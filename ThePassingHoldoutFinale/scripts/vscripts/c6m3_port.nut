//No need to check survival mode since it isn't shared.

Msg(" atrium map script "+"\n")

// number of cans needed to escape.
/*
if ( Director.IsSinglePlayerGame() )
{
	NumCansNeeded <- 10
}
else
{
	NumCansNeeded <- 16
}

*/
DirectorOptions <-
{
	
//CommonLimit = 30

}

NavMesh.UnblockRescueVehicleNav()

//EntFire( "progress_display", "SetTotalItems", NumCansNeeded )

function GasCanPoured(){}

function GasCanTouched(){}

EntFire("trigger_finale", "RunScriptCode", @"
NetProps.SetPropInt(self, ""m_type"", 2);

this.InputForceFinaleStart <- function()
{
	if(caller)
		return (caller.GetName() != ""relay_force_finale_start"");
	else
		return true;
}");

EntFire("game_scavenge_progress_display", "TurnOff");
EntFire("game_scavenge_progress_display", "Kill");

EntFire("gas_nozzle", "Kill");
EntFire("gas_target", "Kill");

EntFire("weapon_scavenge_item_spawn", "RunScriptCode", @"
this.InputSpawnItem <- function()
{
	return false;
}
this.InputTurnGlowsOn <- function()
{
	DoEntFire(""!self"", ""TurnGlowsOff"", """", 0.0, null, self);
	return false;
}
");