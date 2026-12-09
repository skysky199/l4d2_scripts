/*
	Admin Commands - Filter Patch by skysky199 (STEAM_1:0:56199937)
*/

if("FilterLib" in getroottable())
{
	local Filter_AllSurvivors = function()
	{
		local ret = [];
			
		for(local ent = null; ent = Entities.FindByClassname(ent, "player"); )
		{
			if (ent.IsValid())
			{
				if((NetProps.GetPropInt(ent, "m_iTeamNum") == 2))
					ret.append(ent);
			}
		}
		
		return ret;
	}
	
	local Filter_AllSurvivorBots = function()
	{
		local ret = [];
			
		for(local ent = null; ent = Entities.FindByClassname(ent, "player"); )
		{
			if (ent.IsValid())
			{
				if((NetProps.GetPropInt(ent, "m_iTeamNum") == 2) && IsPlayerABot(ent))
					ret.append(ent);
			}
		}
		
		return ret;
	}
	
	local Filter_l4d1 = function()
	{
		local ret = [];
			
		for(local ent = null; ent = Entities.FindByClassname(ent, "player"); )
		{
			if (ent.IsValid())
			{
				if(NetProps.GetPropInt(ent, "m_iTeamNum") == L4D_TEAM_FOUR)
					ret.append(ent);
			}
		}
		
		return ret;
	}
	
	local Filter_Nick = function()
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
	}
		
	local Filter_Rochelle = function()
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
	}
		
	local Filter_Coach = function()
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
	}
	
	local Filter_Ellis = function()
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
	}
		
	local Filter_Bill = function()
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
	}
		
	local Filter_Zoey = function()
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
	}
	
	local Filter_Francis = function()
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
	}
		
	local Filter_Louis = function()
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
	}
	
	local Filter_Smokers = function()
	{
		local ret = [];
		
		for(local ent = null; ent = Entities.FindByClassname(ent, "player"); )
		{
			if (ent.IsValid())
			{
				if(ent.GetZombieType() == 1)
					ret.append(ent);
			}
		}
		
		return ret;
	}
	
	local Filter_Boomers = function()
	{
		local ret = [];
		
		for(local ent = null; ent = Entities.FindByClassname(ent, "player"); )
		{
			if (ent.IsValid())
			{
				if(ent.GetZombieType() == 2)
					ret.append(ent);
			}
		}
		
		return ret;
	}
	
	local Filter_Hunters = function()
	{
		local ret = [];
		
		for(local ent = null; ent = Entities.FindByClassname(ent, "player"); )
		{
			if (ent.IsValid())
			{
				if(ent.GetZombieType() == 3)
					ret.append(ent);
			}
		}
		
		return ret;
	}
	
	local Filter_Spitters = function()
	{
		local ret = [];
		
		for(local ent = null; ent = Entities.FindByClassname(ent, "player"); )
		{
			if (ent.IsValid())
			{
				if(ent.GetZombieType() == 4)
					ret.append(ent);
			}
		}
		
		return ret;
	}
	
	local Filter_Jockeys = function()
	{
		local ret = [];
		
		for(local ent = null; ent = Entities.FindByClassname(ent, "player"); )
		{
			if (ent.IsValid())
			{
				if(ent.GetZombieType() == 5)
					ret.append(ent);
			}
		}
		
		return ret;
	}
	
	local Filter_Chargers = function()
	{
		local ret = [];
		
		for(local ent = null; ent = Entities.FindByClassname(ent, "player"); )
		{
			if (ent.IsValid())
			{
				if(ent.GetZombieType() == 6)
					ret.append(ent);
			}
		}
		
		return ret;
	}
	
	local Filter_Tanks = function()
	{
		local ret = [];
		
		for(local ent = null; ent = Entities.FindByClassname(ent, "player"); )
		{
			if (ent.IsValid())
			{
				if(ent.GetZombieType() == 8)
					ret.append(ent);
			}
		}
		
		return ret;
	}
	
	FilterLib.AddFilter("all", Filter_AllSurvivors);
	FilterLib.AddFilter("bots", Filter_AllSurvivorBots);
	FilterLib.AddFilter("l4d1", Filter_l4d1);
	
	FilterLib.AddFilter("nick", Filter_Nick);
	FilterLib.AddFilter("rochelle", Filter_Rochelle);
	FilterLib.AddFilter("coach", Filter_Coach);
	FilterLib.AddFilter("ellis", Filter_Ellis);
	FilterLib.AddFilter("bill", Filter_Bill);
	FilterLib.AddFilter("zoey", Filter_Zoey);
	FilterLib.AddFilter("francis", Filter_Francis);
	FilterLib.AddFilter("louis", Filter_Louis);
	
	FilterLib.AddFilter("smoker", Filter_Smokers);
	FilterLib.AddFilter("boomer", Filter_Boomers);
	FilterLib.AddFilter("hunter", Filter_Hunters);
	FilterLib.AddFilter("spitter", Filter_Spitters);
	FilterLib.AddFilter("jockey", Filter_Jockeys);
	FilterLib.AddFilter("charger", Filter_Chargers);
	FilterLib.AddFilter("tank", Filter_Tanks);
}