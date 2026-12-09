/*
	Allow Chainsaw Refuel - Response Rules by skysky199 (STEAM_1:0:56199937)
*/
	
local IsTalkNick = function(query)
{
	foreach(crit, val in query)
	{
		crit = crit.tolower();
		
		switch(crit[0])
		{
			case 't':
			{
				switch(crit)
				{
					case "talkgambler":
					{
						if (val == "1")
							return false;
						break;
					}
				}
				break;
			}
			case 's':
			{
				switch(crit)
				{
					case "speaking":
					{
						if(val.tointeger() >= 1)
							return false;
						break;
					}
				}
				break;
			}
		}
	}
	
	local crits = {}
	ResponseCriteria.GetTable(Entities.First(), crits);
	
	foreach(crit, val in crits)
	{
		crit = crit.tolower();
		
		switch(crit[0])
		{
			case 'w':
			{
				switch(crit)
				{
					case "worldtalk": case "worldtalkgambler":
					{
						if(val == "1")
							return false;
						break;
					}
				}
				break;
			}
		}
	}

	return true;
}

local IsTalkRochelle = function(query) 
{
	foreach(crit, val in query)
	{
		crit = crit.tolower();
		
		switch(crit[0])
		{
			case 't':
			{
				switch(crit)
				{
					case "talkproducer":
					{
						if (val == "1")
							return false;
						break;
					}
				}
				break;
			}
			case 's':
			{
				switch(crit)
				{
					case "speaking":
					{
						if(val.tointeger() >= 1)
							return false;
						break;
					}
				}
				break;
			}
		}
	}
	
	local crits = {}
	ResponseCriteria.GetTable(Entities.First(), crits);
	
	foreach(crit, val in crits)
	{
		crit = crit.tolower();
		
		switch(crit[0])
		{
			case 'w':
			{
				switch(crit)
				{
					case "worldtalk": case "worldtalkproducer":
					{
						if(val == "1")
							return false;
						break;
					}
				}
				break;
			}
		}
	}

	return true;
}

local IsTalkCoach = function(query) 
{
	foreach(crit, val in query)
	{
		crit = crit.tolower();
		
		switch(crit[0])
		{
			case 't':
			{
				switch(crit)
				{
					case "talkcoach":
					{
						if (val == "1")
							return false;
						break;
					}
				}
				break;
			}
			case 's':
			{
				switch(crit)
				{
					case "speaking":
					{
						if(val.tointeger() >= 1)
							return false;
						break;
					}
				}
				break;
			}
		}
	}
	
	local crits = {}
	ResponseCriteria.GetTable(Entities.First(), crits);
	
	foreach(crit, val in crits)
	{
		crit = crit.tolower();
		
		switch(crit[0])
		{
			case 'w':
			{
				switch(crit)
				{
					case "worldtalk": case "worldtalkcoach":
					{
						if(val == "1")
							return false;
						break;
					}
				}
				break;
			}
		}
	}

	return true;
}

local IsTalkEllis = function(query) 
{
	foreach(crit, val in query)
	{
		crit = crit.tolower();
		
		switch(crit[0])
		{
			case 't':
			{
				switch(crit)
				{
					case "talkmechanic":
					{
						if (val == "1")
							return false;
						break;
					}
				}
				break;
			}
			case 's':
			{
				switch(crit)
				{
					case "speaking":
					{
						if(val.tointeger() >= 1)
							return false;
						break;
					}
				}
				break;
			}
		}
	}
	
	local crits = {}
	ResponseCriteria.GetTable(Entities.First(), crits);
	
	foreach(crit, val in crits)
	{
		crit = crit.tolower();
		
		switch(crit[0])
		{
			case 'w':
			{
				switch(crit)
				{
					case "worldtalk": case "worldtalkmechanic":
					{
						if(val == "1")
							return false;
						break;
					}
				}
				break;
			}
		}
	}

	return true;
}

local IsTalkBill = function(query) 
{
	foreach(crit, val in query)
	{
		crit = crit.tolower();
		
		switch(crit[0])
		{
			case 't':
			{
				switch(crit)
				{
					case "talknamvet":
					{
						if (val == "1")
							return false;
						break;
					}
				}
				break;
			}
			case 's':
			{
				switch(crit)
				{
					case "speaking":
					{
						if(val.tointeger() >= 1)
							return false;
						break;
					}
				}
				break;
			}
		}
	}
	
	local crits = {}
	ResponseCriteria.GetTable(Entities.First(), crits);
	
	foreach(crit, val in crits)
	{
		crit = crit.tolower();
		
		switch(crit[0])
		{
			case 'w':
			{
				switch(crit)
				{
					case "worldtalk": case "worldtalknamvet":
					{
						if(val == "1")
							return false;
						break;
					}
				}
				break;
			}
		}
	}

	return true;
}

local IsTalkZoey = function(query) 
{
	foreach(crit, val in query)
	{
		crit = crit.tolower();
		
		switch(crit[0])
		{
			case 't':
			{
				switch(crit)
				{
					case "talkteengirl":
					{
						if (val == "1")
							return false;
						break;
					}
				}
				break;
			}
			case 's':
			{
				switch(crit)
				{
					case "speaking":
					{
						if(val.tointeger() >= 1)
							return false;
						break;
					}
				}
				break;
			}
		}
	}
	
	local crits = {}
	ResponseCriteria.GetTable(Entities.First(), crits);
	
	foreach(crit, val in crits)
	{
		crit = crit.tolower();
		
		switch(crit[0])
		{
			case 'w':
			{
				switch(crit)
				{
					case "worldtalk": case "worldtalkteengirl":
					{
						if(val == "1")
							return false;
						break;
					}
				}
				break;
			}
		}
	}

	return true;
}

local IsTalkLouis = function(query) 
{
	foreach(crit, val in query)
	{
		crit = crit.tolower();
		
		switch(crit[0])
		{
			case 't':
			{
				switch(crit)
				{
					case "talkmanager":
					{
						if (val == "1")
							return false;
						break;
					}
				}
				break;
			}
			case 's':
			{
				switch(crit)
				{
					case "speaking":
					{
						if(val.tointeger() >= 1)
							return false;
						break;
					}
				}
				break;
			}
		}
	}
	
	local crits = {}
	ResponseCriteria.GetTable(Entities.First(), crits);
	
	foreach(crit, val in crits)
	{
		crit = crit.tolower();
		
		switch(crit[0])
		{
			case 'w':
			{
				switch(crit)
				{
					case "worldtalk": case "worldtalkmanager":
					{
						if(val == "1")
							return false;
						break;
					}
				}
				break;
			}
		}
	}

	return true;
}

local IsTalkFrancis = function(query) 
{
	foreach(crit, val in query)
	{
		crit = crit.tolower();
		
		switch(crit[0])
		{
			case 't':
			{
				switch(crit)
				{
					case "talkbiker":
					{
						if (val == "1")
							return false;
						break;
					}
				}
				break;
			}
			case 's':
			{
				switch(crit)
				{
					case "speaking":
					{
						if(val.tointeger() >= 1)
							return false;
						break;
					}
				}
				break;
			}
		}
	}
	
	local crits = {}
	ResponseCriteria.GetTable(Entities.First(), crits);
	
	foreach(crit, val in crits)
	{
		crit = crit.tolower();
		
		switch(crit[0])
		{
			case 'w':
			{
				switch(crit)
				{
					case "worldtalk": case "worldtalkbiker":
					{
						if(val == "1")
							return false;
						break;
					}
				}
				break;
			}
		}
	}

	return true;
}

local newrules =
[
	{
		name = "AllowChainsawRefuelGambler",
		criteria =
		[
			[ "concept", "AllowChainsawRefuel" ],
			[ "who", "Gambler" ],
			[ IsTalkNick ],
		],
		responses =
		[
			{   scenename = "scenes/Gambler/WorldC1M4B09.vcd",     }  //Come onnnn, come onnnnnn...
			{   scenename = "scenes/Gambler/WorldC1M4B10.vcd" ,    }  //Come onnnn, come onnnnnn...
			{   scenename = "scenes/Gambler/WorldC1M4B11.vcd",     }  //Come on...
			{   scenename = "scenes/Gambler/WorldC1M4B12.vcd",     }  //Get in the tank, you stupid goddamn gas, get in the tank.
			//{   scenename = "scenes/Gambler/WorldC1M4B13.vcd",     }  //Piece of shit gas, GET IN THE CAR!
			//{   scenename = "scenes/Gambler/WorldC1M4B14.vcd",     }  //Got another can in the tank!
			//{   scenename = "scenes/Gambler/WorldC1M4B15.vcd",     }  //One more for the gas tank!
			{   scenename = "scenes/Gambler/WorldC1M4B16.vcd",     }  //How big is the tank in this thing?
			{   scenename = "scenes/Gambler/WorldC1M4B17.vcd",     }  //Hurry up, hurrrry upppp...
			{   scenename = "scenes/Gambler/WorldC1M4B18.vcd",     }  //Come comeoncomeoncomeoncomeon. Come on!
			{   scenename = "scenes/Gambler/WorldC1M4B19.vcd",     }  //Get! In! The! Tank!
			//{   scenename = "scenes/Gambler/DLC1_C6M3_Cans02.vcd", }  //I'm filling the generator.
			{   scenename = "scenes/Gambler/DLC1_C6M3_Cans03.vcd", }  //Pouring it in!
			//{   scenename = "scenes/Gambler/DLC1_C6M3_Cans04.vcd", }  //Another one in!
			//{   scenename = "scenes/Gambler/DLC1_C6M3_Cans05.vcd", }  //Almost outta here!
			{   scenename = "scenes/Gambler/DLC1_C6M3_Cans06.vcd", }  //Why doesn't anything have enough gas in it?
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ }) 
	}

	{
		name = "AllowChainsawRefuelProducer",
		criteria =
		[
			[ "concept", "AllowChainsawRefuel" ],
			[ "who", "Producer" ],
			[ IsTalkRochelle ],
		],
		responses =
		[
			{ scenename = "scenes/Producer/Defibrillator09.vcd", }  //Come ON!
			{ scenename = "scenes/Producer/WorldC1M4B15.vcd", }     //Comeoncomeoncomeon come on 
			{ scenename = "scenes/Producer/WorldC1M4B16.vcd", }     //Please get in the tank, please please please 
			{ scenename = "scenes/Producer/WorldC1M4B17.vcd", }     //Hurry up, hurrrry upppp 
			{ scenename = "scenes/Producer/WorldC1M4B19.vcd", }     //Come onnnn, come onnnnnn 
			{ scenename = "scenes/Producer/WorldC1M4B20.vcd", }     //Filling it up here!
			{ scenename = "scenes/Producer/WorldC1M4B21.vcd", }     //Filling it up here!
			//{ scenename = "scenes/Producer/DLC1_C6M3_Cans02.vcd", }  //I got this one.
			{ scenename = "scenes/Producer/DLC1_C6M3_Cans03.vcd", }  //Pouring!
			{ scenename = "scenes/Producer/DLC1_C6M3_Cans04.vcd", }  //Pouring this one in.
			//{ scenename = "scenes/Producer/DLC1_C6M3_Cans05.vcd", }  //Cover me, filling the generator.
			{ scenename = "scenes/Producer/DLC1_C6M3_Cans06.vcd", }  //Cover me, pouring!
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "AllowChainsawRefuelCoach",
		criteria =
		[
			[ "concept", "AllowChainsawRefuel" ],
			[ "who", "Coach" ],
			[ IsTalkCoach ],
		],
		responses =
		[
			{ scenename = "scenes/Coach/WorldC1M4B12.vcd", }  //Oh, come on, baby, come on...
			{ scenename = "scenes/Coach/WorldC1M4B13.vcd", }  //Oh, come on, baby, come on...
			{ scenename = "scenes/Coach/WorldC1M4B14.vcd", }  //Please, baby, baby, please, please...
			{ scenename = "scenes/Coach/WorldC1M4B15.vcd", }  //Oh, come on, baby, come on...
			{ scenename = "scenes/Coach/WorldC1M4B16.vcd", }  //Hurry up, hurrrry upppp...
			{ scenename = "scenes/Coach/WorldC1M4B17.vcd", }  //Come onnnn, come onnnnnn...
			{ scenename = "scenes/Coach/WorldC1M4B18.vcd", }  //Fillin' it up here!
			//{ scenename = "scenes/Coach/DLC1_C6M3_Cans01.vcd", }  //Filling the generator.
			{ scenename = "scenes/Coach/DLC1_C6M3_Cans02.vcd", }  //Pouring a can.
			{ scenename = "scenes/Coach/DLC1_C6M3_Cans03.vcd", }  //Got a can.
			{ scenename = "scenes/Coach/DLC1_C6M3_Cans04.vcd", }  //I got this can.
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "AllowChainsawRefuelMechanic",
		criteria =
		[
			[ "concept", "AllowChainsawRefuel" ],
			[ "who", "Mechanic" ],
			[ IsTalkEllis ],
		],
		responses =
		[
			{ scenename = "scenes/Mechanic/WorldC1M4B30.vcd", }  //Come comeoncomeoncomeon...
			//{ scenename = "scenes/Mechanic/WorldC1M4B31.vcd", }  //Please get in the tank, please please please...
			{ scenename = "scenes/Mechanic/WorldC1M4B32.vcd", }  //C'mon, hurrrry up up up up up...
			{ scenename = "scenes/Mechanic/WorldC1M4B33.vcd", }  //Man I feel like I'm gassin' up royalty.
			{ scenename = "scenes/Mechanic/WorldC1M4B34.vcd", }  //This is... such an honor.
			//{ scenename = "scenes/Mechanic/WorldC1M4B35.vcd", }  //Man, never in my wildest dreams did I think I'd be gassin' up Jimmy Gibb's car.
			{ scenename = "scenes/Mechanic/WorldC1M4B37.vcd", }  //I'll be drivin' you REALLLL soon, girl.
			//{ scenename = "scenes/Mechanic/WorldC1M4B38.vcd", }  //I can't wait to get behind your wheel, darlin'.
			{ scenename = "scenes/Mechanic/WorldC1M4B39.vcd", }  //Come onnnn, come onnnnnn...Fill it up here!
			//{ scenename = "scenes/Mechanic/DLC1_C6M3_Cans03.vcd", }  //Filling the generator.
			//{ scenename = "scenes/Mechanic/DLC1_C6M3_Cans04.vcd", }  //Hey I'm filling the generator.
			{ scenename = "scenes/Mechanic/DLC1_C6M3_Cans05.vcd", }  //Pouring one in.
			//{ scenename = "scenes/Mechanic/DLC1_C6M3_Cans06.vcd", }  //One more in the gennie.
			//{ scenename = "scenes/Mechanic/DLC1_C6M3_Cans07.vcd", }  //One more in the gennie.
			//{ scenename = "scenes/Mechanic/DLC1_C6M3_Cans08.vcd", }  //Can't fit much more.
			//{ scenename = "scenes/Mechanic/DLC1_C6M3_Cans09.vcd", }  //This thing can't fit much more.
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "AllowChainsawRefuelNamVet",
		criteria =
		[
			[ "concept", "AllowChainsawRefuel" ],
			[ "who", "NamVet" ],
			[ IsTalkBill ],
		],
		responses =
		[
			{ scenename = "scenes/NamVet/CoverMe01.vcd", }  //Cover me!
			{ scenename = "scenes/NamVet/CoverMe02.vcd", }  //Cover me.
			{ scenename = "scenes/NamVet/CoverMe03.vcd", }  //Watch my back
			{ scenename = "scenes/NamVet/CoverMe04.vcd", }  //Watch my back.
			{ scenename = "scenes/NamVet/CoverMe05.vcd", }  //Cover me.
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "AllowChainsawRefuelTeenGirl",
		criteria =
		[
			[ "concept", "AllowChainsawRefuel" ],
			[ "who", "TeenGirl" ],
			[ IsTalkZoey ],
		],
		responses =
		[
			{ scenename = "scenes/TeenGirl/CoverMe05.vcd", }  //Cover me!
			{ scenename = "scenes/TeenGirl/CoverMe06.vcd", }  //Watch my back!
			{ scenename = "scenes/TeenGirl/CoverMe10.vcd", }  //Would you please cover me!
			{ scenename = "scenes/TeenGirl/CoverMe18.vcd", }  //Cover me!
			{ scenename = "scenes/TeenGirl/CoverMe19.vcd", }  //Watch my back, please!
			{ scenename = "scenes/TeenGirl/CoverMe20.vcd", }  //Cover me!
			{ scenename = "scenes/TeenGirl/CoverMe25.vcd", }  //Watch my back!
			{ scenename = "scenes/TeenGirl/CoverMe27.vcd", }  //Come on, man, over me!
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "AllowChainsawRefuelManager",
		criteria =
		[
			[ "concept", "AllowChainsawRefuel" ],
			[ "who", "Manager" ],
			[ IsTalkLouis ],
		],
		responses =
		[
			{ scenename = "scenes/Manager/CoverMe01.vcd", }  //Cover me!
			{ scenename = "scenes/Manager/CoverMe02.vcd", }  //Cover me!
			{ scenename = "scenes/Manager/CoverMe03.vcd", }  //Cover me!
			{ scenename = "scenes/Manager/CoverMe04.vcd", }  //Watch my back!
			{ scenename = "scenes/Manager/CoverMe05.vcd", }  //Watch my back!
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "AllowChainsawRefuelBiker",
		criteria =
		[
			[ "concept", "AllowChainsawRefuel" ],
			[ "who", "Biker" ],
			[ IsTalkFrancis ],
		],
		responses =
		[
			{ scenename = "scenes/Biker/CoverMe01.vcd", }  //Cover me!
			{ scenename = "scenes/Biker/CoverMe02.vcd", }  //Get my back.
			{ scenename = "scenes/Biker/CoverMe03.vcd", }  //Watch my back
			{ scenename = "scenes/Biker/CoverMe04.vcd", }  //Cover me!
			{ scenename = "scenes/Biker/CoverMe05.vcd", }  //Get my back.
			{ scenename = "scenes/Biker/CoverMe06.vcd", }  //Watch my back
			{ scenename = "scenes/Biker/CoverMe08.vcd", }  //Watch my back! But don't stare at my ass.
			{ scenename = "scenes/Biker/CoverMe09.vcd", }  //Watch my back! But don't stare at my ass.
			{ scenename = "scenes/Biker/CoverMe10.vcd", }  //Cover my ass.
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}
]
g_rr.rr_ProcessRules( newrules );