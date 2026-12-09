/*
	Additional Events - OnTakeDamage_Post_Infected by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnTakeDamage_Post");

if ("OnGameEvent_infected_hurt" in ::EventLib.OnTakeDamage_Post.GameEvents)
	return;

::EventLib.OnTakeDamage_Post.GameEvents.OnGameEvent_infected_hurt <- function (params)
{
	local entityid = params.entityid;
	local Infected = EntIndexToHScript(entityid);
	if (!Infected)
		return;
	
	local type = "type" in params ? params.type : 0;
	local hitgroup = "hitgroup" in params ? params.hitgroup : -1;
	local amount = "amount" in params ? params.amount : 0;
	
	switch (Infected.GetClassname())
	{
		case "witch":
		{
			local AttackerPlayer = null;
			local AttackerID = 0;
			
			if ("attacker" in params)
			{
				AttackerPlayer = GetPlayerFromUserID(params.attacker);
				AttackerID = params.attacker;
			}
			//attackerentid does not exists.
			
			this.Cache._LastDamageAmount[entityid] <- amount;
			
			foreach(func in this.OnTakeDamage_Post.Witch)
				func(Infected, entityid, AttackerPlayer, null, AttackerID, amount, type, hitgroup);
			break;
		}
		case "infected":
		{
			local AttackerPlayer = null;
			local AttackerID = 0;
			
			if ("attacker" in params)
			{
				AttackerPlayer = GetPlayerFromUserID(params.attacker);
				AttackerID = params.attacker;
			}
			//attackerentid does not exists.
			
			this.Cache._LastDamageAmount[params.entityid] <- amount;
			
			foreach(func in this.OnTakeDamage_Post.Common)
				func(Infected, entityid, AttackerPlayer, null, AttackerID, amount, type, hitgroup);
			
			break;
		}
		default:
			break;
	}
}.bindenv(::EventLib)
	
::EventLib.OnTakeDamage_Post.GameEvents.OnGameEvent_player_bot_replace <- function (params)
{
	local player = params.player;
	local bot = params.bot;
	
	if (player in this.Cache._LastDamageAmount)
	{
		this.Cache._LastDamageAmount[bot] <- this.Cache._LastDamageAmount[player];
		delete this.Cache._LastDamageAmount[player];
	}
}.bindenv(::EventLib)

::EventLib.OnTakeDamage_Post.GameEvents.OnGameEvent_bot_player_replace <- function (params)
{
	local player = params.player;
	local bot = params.bot;
	
	if (bot in this.Cache._LastDamageAmount)
	{
		this.Cache._LastDamageAmount[player] <- this.Cache._LastDamageAmount[bot];
		delete this.Cache._LastDamageAmount[bot];
	}
}.bindenv(::EventLib)

__CollectEventCallbacks(::EventLib.OnTakeDamage_Post.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);