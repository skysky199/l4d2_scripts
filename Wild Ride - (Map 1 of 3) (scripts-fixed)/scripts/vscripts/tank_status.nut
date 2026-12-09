function Think()
{
	if ( Director.IsTankInPlay() )
	{
		// tank is alive
		Msg("Tank is alive.\n")
	}
	else
	{
		// do this on tank death
		Msg("Tank is dead.\n")
		EntFire("OnTankDeath_relay","Trigger", "")
	    EntFire(self.GetName(), "Kill", "", 0 )
	}	
}