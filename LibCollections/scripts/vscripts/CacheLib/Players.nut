/*
	Cache Lib - Players by skysky199 (STEAM_1:0:56199937)
	
	Stores players' userid.
*/

IncludeScript("CacheLib/CacheLib");

if("Players" in CacheLib)
	return;

::CacheLib.Players <- [];
::CacheLib._PlayerCount <- 0;

::CacheLib.PlayersEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		for(local i = this.Players.len()-1; i >= 0; i--)
		{
			if(!GetPlayerFromUserID(this.Players[i]))
				this.Players.remove(i);
		}
		
		this._PlayerCount = this.Players.len();
	}
	
	OnGameEvent_player_spawn = function (params)
	{
		local userid = params.userid;
		if(this.Players.find(userid) == null)
		{
			this.Players.append(userid);
			this._PlayerCount++;
		}
		
		local len = this._PlayerCount;
		if(len > 32)
		{
			for(local i = len-1; i >= 0; i--)
			{
				if(!GetPlayerFromUserID(this.Players[i]))
				{
					this.Players[i] = this.Players[this._PlayerCount - 1];
					this._PlayerCount--;
					this.Players.pop();
				}
			}
		}
	}
}

::CacheLib.PlayersEvents.OnGameEvent_round_start_post_nav = ::CacheLib.PlayersEvents.OnGameEvent_round_start_post_nav.bindenv(::CacheLib);
::CacheLib.PlayersEvents.OnGameEvent_player_spawn = ::CacheLib.PlayersEvents.OnGameEvent_player_spawn.bindenv(::CacheLib);

__CollectEventCallbacks(::CacheLib.PlayersEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);