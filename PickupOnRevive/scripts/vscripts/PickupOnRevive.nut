/*
	Auto Pickup Weapons on Revive by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::PickupOnRevive <-
{
	Death = {}//This is required, since defibrillator_used is fired after item_pickup
}

::PickupOnReviveEvents <-
{
	//Doesn't always fire for guns
	OnGameEvent_item_pickup = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if (!Player.IsSurvivor() || Player.IsIncapacitated() || Player.IsHangingFromLedge())
			return;
			
		local Inventory = {};
		GetInvTable(Player, Inventory);
		local PlayerIndex = Player.GetEntityIndex();
		
		PickupOnRevive[PlayerIndex] <- Inventory;
	}
	//Only fire if press +USE on items
	OnGameEvent_player_use = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if (!Player.IsSurvivor() || Player.IsIncapacitated() || Player.IsHangingFromLedge())
			return;
		
		local Target = EntIndexToHScript(params.targetid);
		if(!Target)
			return;
		Target = Target.GetClassname();
		
		if (Target[0] == 'w')
		{
			local Inventory = {};
			GetInvTable(Player, Inventory);
			local PlayerIndex = Player.GetEntityIndex();
			
			PickupOnRevive[PlayerIndex] <- Inventory;
		}
	}
	
	OnGameEvent_player_death = function (params)
	{
		if (!("userid" in params))
			return;
			
		local Player = GetPlayerFromUserID(params.userid);
		if (!Player.IsSurvivor())
			return;
			
		local PlayerIndex = Player.GetEntityIndex();
		
		if (PlayerIndex in PickupOnRevive)
		{
			PickupOnRevive.Death[PlayerIndex] <- PickupOnRevive[PlayerIndex];
			delete PickupOnRevive[PlayerIndex];
		}
	}
	OnGameEvent_defibrillator_used = function (params)
	{
		local Delay = function(userid) 
		{
			local Player = GetPlayerFromUserID(userid);
			if(!Player)
				return false;
				
			local PlayerIndex = Player.GetEntityIndex();
			
			if (PlayerIndex in PickupOnRevive.Death)
			{
				foreach(slot, weapon in PickupOnRevive.Death[PlayerIndex])
				{
					if (!weapon.IsValid())
						continue;
					
					if (!HelperLib.GetOwner(weapon))
					{
						weapon.SetOrigin(Player.GetCenter());
						DoEntFire("!self", "Use", "", 0.0, Player, weapon);
					}
				}
				
				delete PickupOnRevive.Death[PlayerIndex];
			}
		}
		
		//Wait the defibrillator (of the dead) be deleted
		HelperLib.RequestFrame(Delay, params.subject);
	}
	
	OnGameEvent_player_bot_replace = function (params)
	{
		local Player = GetPlayerFromUserID(params.player);
		if(!Player)
			return;
		local Bot = GetPlayerFromUserID(params.bot);
		if(!Bot)
			return;
		
		local PlayerIndex = Player.GetEntityIndex();
		local BotIndex = Bot.GetEntityIndex();
		
		if (PlayerIndex in PickupOnRevive)
		{
			PickupOnRevive[BotIndex] <- PickupOnRevive[PlayerIndex];
			delete PickupOnRevive[PlayerIndex];
		}
		
		if (PlayerIndex in PickupOnRevive.Death)
		{
			PickupOnRevive.Death[BotIndex] <- PickupOnRevive.Death[PlayerIndex];
			delete PickupOnRevive.Death[PlayerIndex];
		}
	}
	OnGameEvent_bot_player_replace = function (params)
	{
		local Player = GetPlayerFromUserID(params.player);
		if(!Player)
			return;
		local Bot = GetPlayerFromUserID(params.bot);
		if(!Bot)
			return;
		
		local PlayerIndex = Player.GetEntityIndex();
		local BotIndex = Bot.GetEntityIndex();
		
		if (BotIndex in PickupOnRevive)
		{
			PickupOnRevive[PlayerIndex] <- PickupOnRevive[BotIndex];
			delete PickupOnRevive[BotIndex];
		}
		
		if (BotIndex in PickupOnRevive.Death)
		{
			PickupOnRevive.Death[PlayerIndex] <- PickupOnRevive.Death[BotIndex];
			delete PickupOnRevive.Death[BotIndex];
		}
	}
}

__CollectEventCallbacks(::PickupOnReviveEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);