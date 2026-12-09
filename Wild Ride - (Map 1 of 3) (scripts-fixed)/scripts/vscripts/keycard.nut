activator_surv <- null

function ButtonPressed()
{
	// Do stuff when the button is pressed!
	
	// Store who pressed the button
	activator_surv <- activator;
	
	// Get the in game name of player
	name <- GetCharacterDisplayName(activator_surv);
	
	// Send a message to the console. (useful for debugging!)
	printl("ButtonPressed() has been executed by"+name)
}

function DoorPressed()
{	
	// Get the in game name of player
	name <- GetCharacterDisplayName(activator);
	
	// Get the in game name of player who pressed the first button
	name2 <- GetCharacterDisplayName(activator_surv);
	
	if(activator_surv == activator)
	{
		printl("DoorPressed() activator match by"+name)
	}
	else
	{
		printl("DoorPressed() activator different"+name2)
	}
}