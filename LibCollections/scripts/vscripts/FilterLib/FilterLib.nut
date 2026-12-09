/*
	Filter Lib by skysky199 (STEAM_1:0:56199937)
	All filters are from SourceMod and Left 4 DHooks Direct
*/

if ("FilterLib" in getroottable())
	return;

IncludeScript("HelperLib/HelperLib");

::FilterLib <-
{
	Filters = 
	{
		//All players (survivors, spectators, and infecteds).
		["@all"] = function()
		{
			local ret = [];
			local ent = null;
		
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
					ret.append(ent);
			}
			
			return ret;
		},
		
		//All bots (survivors, spectators, and infecteds).
		["@bots"] = function()
		{
			local ret = [];
			local ent = null;
		
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(IsPlayerABot(ent))
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//Alive players (survivors, spectators, and infecteds).
		["@alive"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(!ent.IsDead() && ! ent.IsDying())
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//Dead players (survivors, spectators, and infecteds).
		["@dead"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.IsDead() || ent.IsDying())
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//Humans players (survivors, spectators, and infecteds).
		["@humans"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(!IsPlayerABot(ent))
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//Aimming player (survivors, spectators, and infecteds).
		["@aim"] = function(client)
		{
			local ret = [];
			if(client)
			{
				local ent = HelperLib.GetLookingEntity(client);
				if(ent)
				{
					if(ent.IsPlayer())
						ret.append(ent);
				}
			}
			return ret;
		},
		
		//Player itself (survivors, spectators, and infecteds).
		["@me"] = function(client)
		{
			if(client)
				return [client];
			return [];
		},
		
		//All players but player itself (survivors, spectators, and infecteds).
		["@!me"] = function(client)
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent != client)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All survivors.
		["@s"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(NetProps.GetPropInt(ent, "m_iTeamNum") == 2)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		["@surv"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(NetProps.GetPropInt(ent, "m_iTeamNum") == 2)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		["@survivors"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(NetProps.GetPropInt(ent, "m_iTeamNum") == 2)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All incapped survivors.
		["@is"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(NetProps.GetPropInt(ent, "m_iTeamNum") == 2 && ent.IsIncapacitated())
						ret.append(ent);
				}
			}
			
			return ret;
		},
		["@incappedsurvivors"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(NetProps.GetPropInt(ent, "m_iTeamNum") == 2 && ent.IsIncapacitated())
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All infecteds.
		["@i"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() <= 8)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		["@infe"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() <= 8)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		["@infected"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() <= 8)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//Random survivor.
		["@rs"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(NetProps.GetPropInt(ent, "m_iTeamNum") == 2)
						ret.append(ent);
				}
			}
			
			if(ret.len())
				return [ret[RandomInt(0, ret.len()-1)]];
			else
				return ret;
		},
		["@randomsurvivor"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(NetProps.GetPropInt(ent, "m_iTeamNum") == 2)
						ret.append(ent);
				}
			}
			
			if(ret.len())
				return [ret[RandomInt(0, ret.len()-1)]];
			else
				return ret;
		},
		
		//Random incapped survivor.
		["@ris"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(NetProps.GetPropInt(ent, "m_iTeamNum") == 2 && ent.IsIncapacitated())
						ret.append(ent);
				}
			}
			
			if(ret.len())
				return [ret[RandomInt(0, ret.len()-1)]];
			else
				return ret;
		},
		["@randomincappedsurvivor"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(NetProps.GetPropInt(ent, "m_iTeamNum") == 2 && ent.IsIncapacitated())
						ret.append(ent);
				}
			}
			
			if(ret.len())
				return [ret[RandomInt(0, ret.len()-1)]];
			else
				return ret;
		},
		
		//Random infected.
		["@ri"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() <= 8)
						ret.append(ent);
				}
			}
			
			if(ret.len())
				return [ret[RandomInt(0, ret.len()-1)]];
			else
				return ret;
		},
		["@randominfected"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() <= 8)
						ret.append(ent);
				}
			}
			
			if(ret.len())
				return [ret[RandomInt(0, ret.len()-1)]];
			else
				return ret;
		},
		
		//Random tank.
		["@rt"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() == 8)
						ret.append(ent);
				}
			}
			
			if(ret.len())
				return [ret[RandomInt(0, ret.len()-1)]];
			else
				return ret;
		},
		["@randomtank"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() == 8)
						ret.append(ent);
				}
			}
			
			if(ret.len())
				return [ret[RandomInt(0, ret.len()-1)]];
			else
				return ret;
		},
		
		//Random incapped survivor bot.
		["@risb"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(IsPlayerABot(ent) && ent.IsIncapacitated() && (NetProps.GetPropInt(ent, "m_iTeamNum") == 2))
						ret.append(ent);
				}
			}
			
			if(ret.len())
				return [ret[RandomInt(0, ret.len()-1)]];
			else
				return ret;
		},
		["@rincappedsurvivorbot"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(IsPlayerABot(ent) && ent.IsIncapacitated() && (NetProps.GetPropInt(ent, "m_iTeamNum") == 2))
						ret.append(ent);
				}
			}
			
			if(ret.len())
				return [ret[RandomInt(0, ret.len()-1)]];
			else
				return ret;
		},
		
		//Random survivor bot.
		["@rsb"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(IsPlayerABot(ent) && (NetProps.GetPropInt(ent, "m_iTeamNum") == 2))
						ret.append(ent);
				}
			}
			
			if(ret.len())
				return [ret[RandomInt(0, ret.len()-1)]];
			else
				return ret;
		},
		["@rsurvivorbot"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(IsPlayerABot(ent) && (NetProps.GetPropInt(ent, "m_iTeamNum") == 2))
						ret.append(ent);
				}
			}
			
			if(ret.len())
				return [ret[RandomInt(0, ret.len()-1)]];
			else
				return ret;
		},
		
		//Random infected bot.
		["@rib"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(IsPlayerABot(ent) && ent.GetZombieType() <= 8)
						ret.append(ent);
				}
			}
			
			if(ret.len())
				return [ret[RandomInt(0, ret.len()-1)]];
			else
				return ret;
		},
		["@rinfectedbot"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(IsPlayerABot(ent) && ent.GetZombieType() <= 8)
						ret.append(ent);
				}
			}
			
			if(ret.len())
				return [ret[RandomInt(0, ret.len()-1)]];
			else
				return ret;
		},
		
		//Random tank bot.
		["@rtb"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(IsPlayerABot(ent) && ent.GetZombieType() == 8)
						ret.append(ent);
				}
			}
			
			if(ret.len())
				return [ret[RandomInt(0, ret.len()-1)]];
			else
				return ret;
		},
		["@rtankbot"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(IsPlayerABot(ent) && ent.GetZombieType() == 8)
						ret.append(ent);
				}
			}
			
			if(ret.len())
				return [ret[RandomInt(0, ret.len()-1)]];
			else
				return ret;
		},
		
		//Black and white survivors (on third strike).
		["@bw"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(!ent.IsDead() && !ent.IsDying() && (NetProps.GetPropInt(ent, "m_iTeamNum") == 2) && HelperLib.IsLastStrike(ent))
						ret.append(ent);
				}
			}
			
			return ret;
		},
		["@blackwhite"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(!ent.IsDead() && !ent.IsDying() && (NetProps.GetPropInt(ent, "m_iTeamNum") == 2) && HelperLib.IsLastStrike(ent))
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All dead survivors.
		["@deads"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if((ent.IsDead() || ent.IsDying()) && (NetProps.GetPropInt(ent, "m_iTeamNum") == 2))
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All dead survivor bots.
		["@deadsb"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(IsPlayerABot(ent) && (ent.IsDead() || ent.IsDying()) && (NetProps.GetPropInt(ent, "m_iTeamNum") == 2))
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All dead survivor players (humans).
		["@deadsp"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(!IsPlayerABot(ent) && (ent.IsDead() || ent.IsDying()) && (NetProps.GetPropInt(ent, "m_iTeamNum") == 2))
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All dead (special) infecteds.
		["@deadsi"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() <= 8 && (ent.IsDead() || ent.IsDying()))
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All dead (special) infected bots.
		["@deadsib"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() <= 8 && IsPlayerABot(ent) && (ent.IsDead() || ent.IsDying()))
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All suvivor players (humans).
		["@sp"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(!IsPlayerABot(ent) && (NetProps.GetPropInt(ent, "m_iTeamNum") == 2))
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All (special) infected players (humans).
		["@sip"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() <= 8 && !IsPlayerABot(ent))
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All incapped survivor bots.
		["@isb"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(IsPlayerABot(ent) && ent.IsIncapacitated() && (NetProps.GetPropInt(ent, "m_iTeamNum") == 2))
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All incapped survivor players (humans).
		["@isp"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(!IsPlayerABot(ent) && ent.IsIncapacitated() && (NetProps.GetPropInt(ent, "m_iTeamNum") == 2))
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All survivor bots.
		["@sb"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(IsPlayerABot(ent) && (NetProps.GetPropInt(ent, "m_iTeamNum") == 2))
						ret.append(ent);
				}
			}
			
			return ret;
		},
		["@survivorbots"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(IsPlayerABot(ent) && (NetProps.GetPropInt(ent, "m_iTeamNum") == 2))
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All infected bots.
		["@ib"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() <= 8 && IsPlayerABot(ent))
						ret.append(ent);
				}
			}
			
			return ret;
		},
		["@infectedbots"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() <= 8 && IsPlayerABot(ent))
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//Nick
		["@nick"] = function()
		{
			local ent = GetPlayerFromCharacter(0);
			if(!ent)
				return [];
			
			local name = GetCharacterDisplayName(ent);
			
			if(name == null)
				return [];
				
			if(name.tolower() == "nick")
				return [ent];
			
			return [];
		},
		
		//Rochelle
		["@rochelle"] = function()
		{
			local ent = GetPlayerFromCharacter(1);
			if(!ent)
				return [];
			
			local name = GetCharacterDisplayName(ent);
			
			if(name == null)
				return [];
				
			if(name.tolower() == "rochelle")
				return [ent];
			
			return [];
		},
		
		//Coach
		["@coach"] = function()
		{
			local ent = GetPlayerFromCharacter(2);
			if(!ent)
				return [];
			
			local name = GetCharacterDisplayName(ent);
			
			if(name == null)
				return [];
				
			if(name.tolower() == "coach")
				return [ent];
			
			return [];
		},
		
		//Ellis
		["@ellis"] = function()
		{
			local ent = GetPlayerFromCharacter(3);
			if(!ent)
				return [];
			
			local name = GetCharacterDisplayName(ent);
			
			if(name == null)
				return [];
				
			if(name.tolower() == "ellis")
				return [ent];
			
			return [];
		},
		
		//Bill
		["@bill"] = function()
		{
			local ent = GetPlayerFromCharacter(0);
			if(!ent)
				return [];
			
			local name = GetCharacterDisplayName(ent);
			
			if(name == null) //Team 4 survivor
				return [ent];
				
			if(name.tolower() == "bill")
				return [ent];
			
			return [];
		},
		
		//Zoey
		["@zoey"] = function()
		{
			local ent = GetPlayerFromCharacter(1);
			if(!ent)
				return [];
			
			local name = GetCharacterDisplayName(ent);
			
			if(name == null) //Team 4 survivor
				return [ent];
				
			if(name.tolower() == "zoey")
				return [ent];
			
			return [];
		},
		
		//Louis
		["@louis"] = function()
		{
			local ent = GetPlayerFromCharacter(2);
			if(!ent)
				return [];
			
			local name = GetCharacterDisplayName(ent);
			
			if(name == null) //Team 4 survivor
				return [ent];
				
			if(name.tolower() == "louis")
				return [ent];
			
			return [];
		},
		
		//Francis
		["@francis"] = function()
		{
			local ent = GetPlayerFromCharacter(3);
			if(!ent)
				return [];
			
			local name = GetCharacterDisplayName(ent);
			
			if(name == null) //Team 4 survivor
				return [ent];
				
			if(name.tolower() == "francis")
				return [ent];
			
			return [];
		},
		
		//All smokers
		["@smokers"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() == 1)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		["@smoker"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() == 1)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All boomers
		["@boomers"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() == 2)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		["@boomer"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() == 2)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All hunters
		["@hunters"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() == 3)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		["@hunter"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() == 3)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All spitters
		["@spitters"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() == 4)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		["@spitter"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() == 4)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All jockeys
		["@jockeys"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() == 5)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		["@jockey"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() == 5)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All chargers
		["@chargers"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() == 6)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		["@charger"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() == 6)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All tanks
		["@tanks"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() == 8)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		["@tank"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() == 8)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		["@t"] = function()
		{
			local ret = [];
			local ent = null;
			
			for(local i = 1; i <= 32; i++)
			{
				ent = PlayerInstanceFromIndex(i);
				if(ent)
				{
					if(ent.GetZombieType() == 8)
						ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All common infecteds
		["common"] = function()
		{
			local ret = [];
			
			for(local ent = null; ent = Entities.FindByClassname(ent, "infected"); )
			{
				if (ent.IsValid())
				{
					ret.append(ent);
				}
			}
			
			return ret;
		},
		["infected"] = function()
		{
			local ret = [];
			
			for(local ent = null; ent = Entities.FindByClassname(ent, "infected"); )
			{
				if (ent.IsValid())
				{
					ret.append(ent);
				}
			}
			
			return ret;
		},
		
		//All witches
		["witch"] = function()
		{
			local ret = [];
			
			for(local ent = null; ent = Entities.FindByClassname(ent, "witch"); )
			{
				if (ent.IsValid())
				{
					ret.append(ent);
				}
			}
			
			return ret;
		},
	}
	
	AddFilter = function(pattern, filterfunc, replace_exist = false)
	{
		if(pattern == null)
			return;
		
		pattern = pattern.tostring();
		
		if(replace_exist || !(pattern in this.Filters))
			this.Filters[pattern] <- filterfunc;
	}
	
	IsFilterName = function(pattern, case_sensitive = false)
	{
		if(pattern == null)
			return false;
		
		if(case_sensitive)
		{
			return pattern.tostring() in this.Filters;
		}
		else
		{
			pattern = pattern.tostring().tolower();
			
			foreach(p, f in this.Filters)
			{
				if(p.tolower() == pattern)
					return true;
			}
			return false;
		}
	}
	
	GetTargetArray = function(client, pattern, arr, case_sensitive = false)
	{
		if(pattern == null)
			return false;
		
		arr.clear();
		
		if(case_sensitive)
		{
			if(pattern in this.Filters)
			{
				try
				{
					local t = this.Filters[pattern]();
					foreach(i, c in t)
					{
						if (arr.find(c) == null)
							arr.append(c);
					}
				}
				catch(a)
				{
					local t = this.Filters[pattern](client);
					foreach(i, c in t)
					{
						if (arr.find(c) == null)
							arr.append(c);
					}
				}
				return true;
			}
		}
		else
		{
			pattern = pattern.tolower();
			
			foreach(p, f in this.Filters)
			{
				if(p.tolower() == pattern)
				{
					try
					{
						local t = this.Filters[p]();
						foreach(i, c in t)
						{
							if (arr.find(c) == null)
								arr.append(c);
						}
					}
					catch(a)
					{
						local t = this.Filters[p](client);
						foreach(i, c in t)
						{
							if (arr.find(c) == null)
								arr.append(c);
						}
					}
					
					return true;
				}
			}
		}
		
		local player = HelperLib.GetPlayerFromName(pattern);
		
		if(player)
			arr.append(player);
		
		return false;
	}
	
}//Table End

printl(format("Loaded FilterLib version %d", 20260108));