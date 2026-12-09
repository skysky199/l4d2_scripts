/*
	Breakable Melees - Response Rules by skysky199 (STEAM_1:0:56199937)
	
	Taken and modified from https://steamcommunity.com/sharedfiles/filedetails/?id=3071288765.
*/

IncludeScript("response_testbed", getroottable());
	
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
		name = "MeleeBreakGambler",
		criteria =
		[
			[ "concept", "MeleeBreak" ],
			[ "who", "Gambler" ],
			[ "InCombatMusic", 0 ],
			[ IsTalkNick ],
		],
		responses =
		[
			{   scenename = "scenes/Gambler/ReactionNegative02.vcd",   }  //Damn...
			{   scenename = "scenes/Gambler/ReactionNegative03.vcd",   }  //Shit!
			{   scenename = "scenes/Gambler/ReactionNegative04.vcd",   }  //God damn it.
			{   scenename = "scenes/Gambler/ReactionNegative05.vcd",   }  //Bullshit!
			{   scenename = "scenes/Gambler/ReactionNegative08.vcd",   }  //Ah, tits!
			{   scenename = "scenes/Gambler/ReactionNegative09.vcd",   }  //Son of a bitch.
			{   scenename = "scenes/Gambler/ReactionNegative10.vcd",   }  //Son of a bitch.
			{   scenename = "scenes/Gambler/ReactionNegative11.vcd",   }  //Oh bullshit!
			{   scenename = "scenes/Gambler/ReactionNegative15.vcd",   }  //Shit!
			{   scenename = "scenes/Gambler/ReactionNegative16.vcd",   }  //God damn it.
			{   scenename = "scenes/Gambler/ReactionNegative17.vcd",   }  //Bullshit!
			{   scenename = "scenes/Gambler/ReactionNegative19.vcd",   }  //Shit!
			{   scenename = "scenes/Gambler/ReactionNegative21.vcd",   }  //Son of a bitch.
			{   scenename = "scenes/Gambler/ReactionNegative22.vcd",   }  //Oh bullshit!
			{   scenename = "scenes/Gambler/ReactionNegative23.vcd",   }  //My ass.
			{   scenename = "scenes/Gambler/ReactionNegative24.vcd",   }  //Is this some kind of sick joke?
			{   scenename = "scenes/Gambler/ReactionNegative34.vcd",   }  //Screw this.
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "MeleeBreakRespGambler",
		criteria =
		[
			[ "concept", "MeleeBreakResp" ],
			[ "who", "Gambler" ],
			[ "InCombatMusic", 0 ],
			[ "healthfrac" 0.5, 1 ],
			[ IsTalkNick ],
		],
		responses =
		[
			//{   scenename = "scenes/Gambler/DLC1_C6M3_SafeRoomConvo10.vcd", speakonce = true, odds = 25  }  //What are you nervous about? You had your chance, you didn't do shit. Now you can watch Nick take care of business.
			/*
				Avoid printing this to the console.
					TODO: rule MeleeBreakRespGambler wants to disable itself.
					Script failed to return response after matching rule.
			*/
			{   scenename = "scenes/Gambler/DLC1_C6M3_SafeRoomConvo10.vcd", speakonce = true}  //What areare you nervous about? You had your chance, you didn't do shit. Now you can watch Nick take care of business.
			{   scenename = "", }
			{   scenename = "", }
			{   scenename = "", }
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "MeleeBreakProducer",
		criteria =
		[
			[ "concept", "MeleeBreak" ],
			[ "who", "Producer" ],
			[ "InCombatMusic", 0 ],
			[ IsTalkRochelle ],
		],
		responses =
		[
			{   scenename = "scenes/Producer/ReactionNegative02.vcd",   }  //Damnn...
			{   scenename = "scenes/Producer/ReactionNegative04.vcd",   }  //Oh shit!
			{   scenename = "scenes/Producer/ReactionNegative05.vcd",   }  //Sweet Jesus!
			{   scenename = "scenes/Producer/ReactionNegative06.vcd",   }  //Sweet Lincoln's mullet!
			{   scenename = "scenes/Producer/ReactionNegative08.vcd",   }  //Mother of Mercy.
			{   scenename = "scenes/Producer/ReactionNegative09.vcd",   }  //Well this just sucks.
			{   scenename = "scenes/Producer/ReactionNegative10.vcd",   }  //Blarg!
			{   scenename = "scenes/Producer/ReactionNegative16.vcd",   }  //We do not have time for this shit.
			{   scenename = "scenes/Producer/ReactionNegative17.vcd",   }  //We don't have time for this shit.
			{   scenename = "scenes/Producer/ReactionNegative18.vcd",   }  //Goddamnit!
			{   scenename = "scenes/Producer/ReactionNegative19.vcd",   }  //Can just one more goddamn thing go wrong?
			{   scenename = "scenes/Producer/ReactionNegative20.vcd",   }  //Argghh! (disgusted)
			{   scenename = "scenes/Producer/GettingRevived21.vcd",     }  //Broke.
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "MeleeBreakCoach",
		criteria =
		[
			[ "concept", "MeleeBreak" ],
			[ "who", "Coach" ],
			[ "InCombatMusic", 0 ],
			[ IsTalkCoach ],
		],
		responses =
		[
			{   scenename = "scenes/Coach/ReactionNegative01.vcd",   }  //Shit.
			{   scenename = "scenes/Coach/ReactionNegative02.vcd",   }  //What the f-
			{   scenename = "scenes/Coach/ReactionNegative03.vcd",   }  //Damn!
			{   scenename = "scenes/Coach/ReactionNegative06.vcd",   }  //Hell no.
			{   scenename = "scenes/Coach/ReactionNegative07.vcd",   }  //hhhhhhh [frustrated]
			{   scenename = "scenes/Coach/ReactionNegative08.vcd",   }  //Goddamnit!
			{   scenename = "scenes/Coach/ReactionNegative09.vcd",   }  //Shiiit.
			{   scenename = "scenes/Coach/ReactionNegative10.vcd",   }  //Shiiit.
			{   scenename = "scenes/Coach/ReactionNegative11.vcd",   }  //What the? hhhhhhh [frustrated]
			{   scenename = "scenes/Coach/ReactionNegative12.vcd",   }  //Bullshit.
			{   scenename = "scenes/Coach/ReactionNegative14.vcd",   }  //Bullshit.
			{   scenename = "scenes/Coach/ReactionNegative15.vcd",   }  //Goddamn!
			{   scenename = "scenes/Coach/ReactionNegative16.vcd",   }  //Son of a bitch.
			{   scenename = "scenes/Coach/ReactionNegative17.vcd",   }  //Son of a bitch.
			{   scenename = "scenes/Coach/ReactionNegative18.vcd",   }  //Goddamn!
			{   scenename = "scenes/Coach/ReactionNegative20.vcd",   }  //Bullshit.
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "MeleeBreakMechanic",
		criteria =
		[
			[ "concept", "MeleeBreak" ],
			[ "who", "Mechanic" ],
			[ "InCombatMusic", 0 ],
			[ IsTalkEllis ],
		],
		responses =
		[
			{   scenename = "scenes/Mechanic/ReactionNegative01.vcd", followup = RThen( "Gambler",  "MeleeBreakResp", {additionalcontext="null"}, 0.1 )  }  //No!
			{   scenename = "scenes/Mechanic/ReactionNegative02.vcd", followup = RThen( "Gambler",  "MeleeBreakResp", {additionalcontext="null"}, 0.1 )  }  //Ahh SHIT!
			{   scenename = "scenes/Mechanic/ReactionNegative03.vcd", followup = RThen( "Gambler",  "MeleeBreakResp", {additionalcontext="null"}, 0.1 )  }  //God DAMN!
			{   scenename = "scenes/Mechanic/ReactionNegative04.vcd", followup = RThen( "Gambler",  "MeleeBreakResp", {additionalcontext="null"}, 0.1 )  }  //Ah Lord!
			{   scenename = "scenes/Mechanic/ReactionNegative07.vcd", followup = RThen( "Gambler",  "MeleeBreakResp", {additionalcontext="null"}, 0.1 )  }  //Oh SHIT!
			{   scenename = "scenes/Mechanic/ReactionNegative08.vcd", followup = RThen( "Gambler",  "MeleeBreakResp", {additionalcontext="null"}, 0.1 )  }  //God DAMN!
			{   scenename = "scenes/Mechanic/ReactionNegative12.vcd", followup = RThen( "Gambler",  "MeleeBreakResp", {additionalcontext="null"}, 0.1 )  }  //BULLSHIT!
			{   scenename = "scenes/Mechanic/ReactionNegative13.vcd", followup = RThen( "Gambler",  "MeleeBreakResp", {additionalcontext="null"}, 0.1 )  }  //Oh, hogwash, man!
			{   scenename = "scenes/Mechanic/ReactionNegative14.vcd", followup = RThen( "Gambler",  "MeleeBreakResp", {additionalcontext="null"}, 0.1 )  }  //Well piss!
			{   scenename = "scenes/Mechanic/ReactionNegative15.vcd", followup = RThen( "Gambler",  "MeleeBreakResp", {additionalcontext="null"}, 0.1 )  }  //Hogwash!
			{   scenename = "scenes/Mechanic/ReactionNegative16.vcd", followup = RThen( "Gambler",  "MeleeBreakResp", {additionalcontext="null"}, 0.1 )  }  //Ain't that a load of shit.
			{   scenename = "scenes/Mechanic/ReactionNegative17.vcd", followup = RThen( "Gambler",  "MeleeBreakResp", {additionalcontext="null"}, 0.1 )  }  //That's bullshit!
			{   scenename = "scenes/Mechanic/ReactionNegative18.vcd", followup = RThen( "Gambler",  "MeleeBreakResp", {additionalcontext="null"}, 0.1 )  }  //Hogwash!
			{   scenename = "scenes/Mechanic/ReactionNegative20.vcd", followup = RThen( "Gambler",  "MeleeBreakResp", {additionalcontext="null"}, 0.1 )  }  //Ain't that a load of shit.
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "MeleeBreakNamVet",
		criteria =
		[
			[ "concept", "MeleeBreak" ],
			[ "who", "NamVet" ],
			[ "InCombatMusic", 0 ],
			[ IsTalkBill ],
		],
		responses =
		[
			{   scenename = "scenes/NamVet/Swears03.vcd",   }  //Son of a bitch.
			{   scenename = "scenes/NamVet/Swears04.vcd",   }  //Bull-frickin-horseshit.
			{   scenename = "scenes/NamVet/Swears05.vcd",   }  //Mother. Humper.
			{   scenename = "scenes/NamVet/Swears07.vcd",   }  //Ah hell.
			{   scenename = "scenes/NamVet/Swears08.vcd",   }  //Dammit.
			{   scenename = "scenes/NamVet/Swears09.vcd",   }  //God DAMMIT.
			{   scenename = "scenes/NamVet/Swears10.vcd",   }  //Mother of mercy.
			{   scenename = "scenes/NamVet/Swears12.vcd",   }  //Ah shit.
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "MeleeBreakTeenGirl",
		criteria =
		[
			[ "concept", "MeleeBreak" ],
			[ "who", "TeenGirl" ],
			[ "InCombatMusic", 0 ],
			[ IsTalkZoey ],
		],
		responses =
		[
			{   scenename = "scenes/TeenGirl/ReactionNegative01.vcd",   }  //Uh oh
			{   scenename = "scenes/TeenGirl/ReactionNegative03.vcd",   }  //This sucks
			{   scenename = "scenes/TeenGirl/ReactionNegative04.vcd",   }  //This sucks big time
			{   scenename = "scenes/TeenGirl/ReactionNegative06.vcd",   }  //This isn't working
			{   scenename = "scenes/TeenGirl/ReactionNegative11.vcd",   }  //Are you kidding me?
			{   scenename = "scenes/TeenGirl/ReactionNegative12.vcd",   }  //Not again
			{   scenename = "scenes/TeenGirl/ReactionNegative15.vcd",   }  //This is not going well
			{   scenename = "scenes/TeenGirl/ReactionNegative18.vcd",   }  //This sucks
			{   scenename = "scenes/TeenGirl/ReactionNegative19.vcd",   }  //This sucks big time
			{   scenename = "scenes/TeenGirl/ReactionNegative25.vcd",   }  //Crap
			{   scenename = "scenes/TeenGirl/ReactionNegative26.vcd",   }  //No No No No NO
			{   scenename = "scenes/TeenGirl/ReactionNegative33.vcd",   }  //Ah crap!
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "MeleeBreakManager",
		criteria =
		[
			[ "concept", "MeleeBreak" ],
			[ "who", "Manager" ],
			[ "InCombatMusic", 0 ],
			[ IsTalkLouis ],
		],
		responses =
		[
			{   scenename = "scenes/Manager/Swears02.vcd",   }  //Dammit.
			{   scenename = "scenes/Manager/Swears03.vcd",   }  //Aw hell.
			{   scenename = "scenes/Manager/Swears05.vcd",   }  //Shit.
			{   scenename = "scenes/Manager/Swears06.vcd",   }  //Ah shit.
			{   scenename = "scenes/Manager/Swears10.vcd",   }  //Dammit.
			{   scenename = "scenes/Manager/Swears11.vcd",   }  //Aw hell.
			{   scenename = "scenes/Manager/Swears12.vcd",   }  //Shit.
			{   scenename = "scenes/Manager/Swears13.vcd",   }  //Ah shit.
			{   scenename = "scenes/Manager/Swears16.vcd",   }  //That's some country-ass bullshit.
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "MeleeBreakBiker",
		criteria =
		[
			[ "concept", "MeleeBreak" ],
			[ "who", "Biker" ],
			[ "InCombatMusic", 0 ],
			[ IsTalkFrancis ],
		],
		responses =
		[
			{   scenename = "scenes/Biker/ReactionNegative04.vcd",   }  //Holy Jesus.
			{   scenename = "scenes/Biker/ReactionNegative05.vcd",   }  //Shit.
			{   scenename = "scenes/Biker/ReactionNegative06.vcd",   }  //Ah shit.
			{   scenename = "scenes/Biker/ReactionNegative09.vcd",   }  //Ahhhhh.
			{   scenename = "scenes/Biker/ReactionNegative07.vcd",   }  //Damnit.
			{   scenename = "scenes/Biker/ReactionNegative08.vcd",   }  //Damnit.
			{   scenename = "scenes/Biker/ReactionNegative10.vcd",   }  //Effin hell.
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "MeleeBreakCombatGambler",
		criteria =
		[
			[ "concept", "MeleeBreak" ],
			[ "who", "Gambler" ],
			[ "InCombatMusic", 1 ],
			[ IsTalkNick ],
		],
		responses =
		[
		 {   scenename = "scenes/Gambler/DoubleDeathResponse03.vcd",   }  //Ahhh SHIT!
		 {   scenename = "scenes/Gambler/GrabbedBySmoker01b.vcd",   }  //NO!!!!!!!!
		 {   scenename = "scenes/Gambler/ReactionNegative25.vcd",   } //Is this some kind of sick joke?
		 {   scenename = "scenes/Gambler/WorldC5M4B06.vcd",   }  //SHIT!
		 {   scenename = "scenes/Gambler/WorldC5M4B07.vcd",   } //SHIT!
		 {   scenename = "scenes/Gambler/World219.vcd",   }  //WHAT THE -  (reaction to bombing)
		 {   scenename = "scenes/Gambler/BoomerReaction01.vcd",   }  //Ohh god damn it!
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "MeleeBreakCombatProducer",
		criteria =
		[
			[ "concept", "MeleeBreak" ],
			[ "who", "Producer" ],
			[ "InCombatMusic", 1 ],
			[ IsTalkRochelle ],
		],
		responses =
		[
		 {   scenename = "scenes/Producer/DLC1_C6M1_WeddingWitchAttacking01.vcd",   }  //NOT AGAIN!
		 {   scenename = "scenes/Producer/DLC1_C6M1_WeddingWitchAttacking02.vcd",   }  //UGH, NOT AGAIN!
		 {   scenename = "scenes/Producer/GrabbedBySmoker04.vcd",   }  //no, No,  No, NO!!!!!!!!
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "MeleeBreakCombatCoach",
		criteria =
		[
			[ "concept", "MeleeBreak" ],
			[ "who", "Coach" ],
			[ "InCombatMusic", 1 ],
			[ IsTalkCoach ],
		],
		responses =
		[
		 {   scenename = "scenes/Coach/Exclamation01.vcd",   }  //Oh Shit!
		 {   scenename = "scenes/Coach/HeardTanklC102.vcd",   }  //Ahhh nooooo.
		 {   scenename = "scenes/Coach/GrabbedBySmoker01d.vcd",   }  //NOOOOOOO!!!!!!!!!
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "MeleeBreakCombatMechanic",
		criteria =
		[
			[ "concept", "MeleeBreak" ],
			[ "who", "Mechanic" ],
			[ "InCombatMusic", 1 ],
			[ IsTalkEllis ],
		],
		responses =
		[
		 {   scenename = "scenes/Mechanic/DLC1_L4D1Tank02.vcd",   }  //Shiiiiiiittttt!
		 {   scenename = "scenes/Mechanic/DLC1_L4D1Tank04.vcd",   }  //Oh shiiiiiiittttt!
		 {   scenename = "scenes/Mechanic/GrabbedBySmoker02b.vcd",   }  //NOOOOOOO!!!!
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "MeleeBreakCombatNamVet",
		criteria =
		[
			[ "concept", "MeleeBreak" ],
			[ "who", "NamVet" ],
			[ "InCombatMusic", 1 ],
			[ IsTalkBill ],
		],
		responses =
		[
			{   scenename = "scenes/NamVet/GrabbedBySmoker01a.vcd",   	}  //no, No, NO, NOOOOOOO!!!!!!!!!
			{   scenename = "scenes/NamVet/GrabbedBySmoker02a.vcd",   	}  //no, No, NO, NOOOOOOO!!!!!!!!!
			{   scenename = "scenes/NamVet/Swears04.vcd",   		  	}  //Bull-frickin-horseshit.
			{   scenename = "scenes/NamVet/ReactionBoomerVomit01.vcd",  }  //
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "MeleeBreakCombatTeenGirl",
		criteria =
		[
			[ "concept", "MeleeBreak" ],
			[ "who", "TeenGirl" ],
			[ "InCombatMusic", 1 ],
			[ IsTalkZoey ],
		],
		responses =
		[
			{   scenename = "scenes/TeenGirl/Fallshort02.vcd",   		}  //Ohhh nooooo!
			{   scenename = "scenes/TeenGirl/DoubleDeathResponse03.vcd",   } //Oh, shit man, no. No. NO! 
			{   scenename = "scenes/TeenGirl/GrabbedBySmoker01c.vcd",   }  //no, No, No, NO, NOOOOOOO!!!!!!!!!
			{   scenename = "scenes/TeenGirl/GrabbedBySmoker02c.vcd",   }  //no, No, No, NO, NO, NOOOOOOO!!!!!!!!!
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "MeleeBreakCombatManager",
		criteria =
		[
			[ "concept", "MeleeBreak" ],
			[ "who", "Manager" ],
			[ "InCombatMusic", 1 ],
			[ IsTalkLouis ],
		],
		responses =
		[
			{   scenename = "scenes/Manager/GrabbedBySmoker01a.vcd",   }  //no, No, NO, NO!!!!!
			{   scenename = "scenes/Manager/Swears07.vcd",   		   }  //Shit shit shit.
			{   scenename = "scenes/Manager/GrabbedBySmoker02a.vcd",   }  //no, No, NO, NOOOOOOO!!!!!!!!!
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}

	{
		name = "MeleeBreakCombatBiker",
		criteria =
		[
			[ "concept", "MeleeBreak" ],
			[ "who", "Biker" ],
			[ "InCombatMusic", 1 ],
			[ IsTalkFrancis ],
		],
		responses =
		[
			{   scenename = "scenes/Biker/FallShort01.vcd",   }  //Oh no.
			{   scenename = "scenes/Biker/GrabbedBySmoker03.vcd",   }  //no, No, NO, NO!!!
			{   scenename = "scenes/Biker/C6DLC3JUMPINGOFFBRIDGE10.vcd",   }  //Don't move! I have a plan!
			{   scenename = "scenes/Biker/DLC2M2FinaleButtonPressGen303.vcd", speakonce = true   }  //Soon as we get the truck moving, I am going to RUN YOU OVER. You goddamn piece of shit.
		],
		group_params = g_rr.RGroupParams({ permitrepeats = true, sequential = false, norepeat = false, /*matchonce = false*/ })
	}
]
g_rr.rr_ProcessRules( newrules );