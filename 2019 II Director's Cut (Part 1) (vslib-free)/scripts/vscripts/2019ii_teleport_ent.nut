//-----------------------------------------------------
Msg("Teleporting entities\n");

function TeleportDeanEnt()
{
	local ent = Entities.FindByName( null, "dean_altendshot9" );
	ent.SetOrigin( Vector( 0, 0, 0 ) );
}

function ReturnDeanEnt()
{
	local ent = Entities.FindByName( null, "dean_altendshot9" );
	ent.SetOrigin( Vector( 0, 0, 0 ) );
}

function TeleportCoach1()
{
	local ent = null;
	while(ent = Entities.FindByName( ent, "!coach" ))
	{
		ent.SetOrigin( Vector( -124.373230, 2393.091797, 65.031250 ) );
		//ent.SetAngles( QAngle(0.241891, 88.562187, -0.000109) );
	}
}

function TeleportPlayersAlt()
{
	local ent = null;
	while(ent = Entities.FindByName( ent, "!coach" ))
	{
		ent.SetOrigin( Vector( -115.997421, 4170.175293, 65.031250 ) );
	}
	ent = null;
	while(ent = Entities.FindByName( ent, "!rochelle" ))
	{
		ent.SetOrigin( Vector( -115.997421, 4170.175293, 65.031250 ) );
	}
	ent = null;
	while(ent = Entities.FindByName( ent, "!nick" ))
	{
		ent.SetOrigin( Vector( -115.997421, 4170.175293, 65.031250 ) );
	}
	ent = null;ent
	while(ent = Entities.FindByName( ent, "!ellis" ))
	{
		ent.SetOrigin( Vector( -115.997421, 4170.175293, 65.031250 ) );
	}
}

function TeleportPlayersAlt2()
{
	local ent = null;
	while(ent = Entities.FindByName( ent, "!coach" ))
	{
		ent.SetOrigin( Vector( -115.997421, 4170.175293, 65.031250 ) );
	}
	ent = null;
	while(ent = Entities.FindByName( ent, "!rochelle" ))
	{
		ent.SetOrigin( Vector( -115.997421, 4170.175293, 65.031250 ) );
	}
	ent = null;
	while(ent = Entities.FindByName( ent, "!nick" ))
	{
		ent.SetOrigin( Vector( -115.997421, 4170.175293, 65.031250 ) );
	}
	ent = null;
	while(ent = Entities.FindByName( ent, "!ellis" ))
	{
		ent.SetOrigin( Vector( -115.997421, 4170.175293, 65.031250 ) );
	}
}

function TeleportPlayersAltBunk()
{
	local ent = null;
	while(ent = Entities.FindByName( ent, "!coach" ))
	{
		ent.SetOrigin( Vector( 653.193420, 5873.770996, 65.031250 ) );
	}
	ent = null;
	while(ent = Entities.FindByName( ent, "!rochelle" ))
	{
		ent.SetOrigin( Vector( 653.193420, 5873.770996, 65.031250 ) );
	}
	ent = null;
	while(ent = Entities.FindByName( ent, "!nick" ))
	{
		ent.SetOrigin( Vector( 653.193420, 5873.770996, 65.031250 ) );
	}
	ent = null;
	while(ent = Entities.FindByName( ent, "!ellis" ))
	{
		ent.SetOrigin( Vector( 653.193420, 5873.770996, 65.031250 ) );
	}
}

function TeleportPlayersReg()
{
	local ent = null;
	while(ent = Entities.FindByName( ent, "!coach" ))
	{
		ent.SetOrigin( Vector( -115.997421, 4170.175293, 65.031250 ) );
	}
	ent = null;
	while(ent = Entities.FindByName( ent, "!rochelle" ))
	{
		ent.SetOrigin( Vector( -115.997421, 4170.175293, 65.031250 ) );
	}
	ent = null;
	while(ent = Entities.FindByName( ent, "!nick" ))
	{
		ent.SetOrigin( Vector( -115.997421, 4170.175293, 65.031250 ) );
	}
	ent = null;
	while(ent = Entities.FindByName( ent, "!ellis" ))
	{
		ent.SetOrigin( Vector( -115.997421, 4170.175293, 65.031250 ) );
	}
}

