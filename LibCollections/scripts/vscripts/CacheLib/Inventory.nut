/*
	Cache Lib - Inventory by skysky199 (STEAM_1:0:56199937)
	
	Stores survivors' inventory data for tracking after incap/death.
*/

IncludeScript("CacheLib/CacheLib");

if("Inventory" in ::CacheLib)
	return;

::CacheLib.Inventory <- {};

::CacheLib.InventoryEvents <- 
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		this.Inventory = {};
		
		for(local Player = null; Player = Entities.FindByClassname(Player, "player"); )
		{
			if (Player.IsValid())
			{
				if (Player.IsSurvivor() && !Player.IsDead() && !Player.IsDying())
				{
					local Inv = {};
					GetInvTable(Player, Inv);
				
					this.Inventory[Player.GetPlayerUserId()] <- Inv;
				}
			}
		}
	}
	//Doesn't always fire for pistols
	OnGameEvent_item_pickup = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if (!Player.IsSurvivor() || Player.IsIncapacitated() || Player.IsHangingFromLedge())
			return;
			
		local Inv = {};
		GetInvTable(Player, Inv);
	
		this.Inventory[params.userid] <- Inv;
	}
	//Only fire if press +USE on items
	OnGameEvent_player_use = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if (!Player.IsSurvivor() || Player.IsIncapacitated() || Player.IsHangingFromLedge())
			return;
		
		local Inv = {};
		GetInvTable(Player, Inv);
		
		this.Inventory[params.userid] <- Inv;
	}
	
	OnGameEvent_player_bot_replace = function (params)
	{
		local player = params.player;
		local bot = params.bot;
		
		if (player in this.Inventory)
		{
			this.Inventory[bot] <- this.Inventory[player];
			delete this.Inventory[player];
		}
	}
	OnGameEvent_bot_player_replace = function (params)
	{
		local player = params.player;
		local bot = params.bot;
		
		if (bot in CacheLib.Inventory)
		{
			this.Inventory[player] <- this.Inventory[bot];
			delete this.Inventory[bot];
		}
	}
}

::CacheLib.InventoryEvents.OnGameEvent_round_start_post_nav = ::CacheLib.InventoryEvents.OnGameEvent_round_start_post_nav.bindenv(::CacheLib);
::CacheLib.InventoryEvents.OnGameEvent_item_pickup = ::CacheLib.InventoryEvents.OnGameEvent_item_pickup.bindenv(::CacheLib);
::CacheLib.InventoryEvents.OnGameEvent_player_use = ::CacheLib.InventoryEvents.OnGameEvent_player_use.bindenv(::CacheLib);
::CacheLib.InventoryEvents.OnGameEvent_player_bot_replace = ::CacheLib.InventoryEvents.OnGameEvent_player_bot_replace.bindenv(::CacheLib);
::CacheLib.InventoryEvents.OnGameEvent_bot_player_replace = ::CacheLib.InventoryEvents.OnGameEvent_bot_player_replace.bindenv(::CacheLib);

__CollectEventCallbacks(::CacheLib.InventoryEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);