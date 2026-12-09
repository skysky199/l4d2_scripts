/*
	Event Lib - OnEntitySpawned by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnEntitySpawned" in ::EventLib)
	return;
	
IncludeScript("EventLib/OnThink");

::EventLib.OnEntitySpawned <- 
{	
	Scanner = {}
	
	_HasAnyFunction = true
	
	_Entities = [] //Store entities
	_LastEntity = null //Store the last found entity
	_LastDummy = null //Store the last dummy entity
	_Counter = 0 //Spawn counter
	
	_IsLoaded = false
	_Initialize = function()
	{
		if(this._IsLoaded)
			return;
		
		this._IsLoaded = true;
		
		if(this._LastDummy && this._LastDummy.IsValid())
		{
			this._LastDummy.Kill();
		}
		
		local ent = null;
		local index, classname;
		while(ent = Entities.Next(ent))
		{
			if(ent.IsValid())
			{
				index = ent.GetEntityIndex();
				classname = ent.GetClassname();
				
				foreach(func in this.Scanner)
					func(ent, index, classname);
			}
		}
		
		this._LastDummy = SpawnEntityFromTable("info_target", {targetname = "EventLib_OnEntitySpawned"});
		this._LastEntity = this._LastDummy;
		this._Entities.clear();
		this._Entities.append(this._LastDummy);
		this._Counter = 1;
	}
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function (params)
		{
			DoEntFire("!self", "RunScriptCode", "::EventLib.OnEntitySpawned._IsLoaded = false;", 1.0, null, Entities.First());
			
			DoEntFire("!self", "RunScriptCode", @"
			local scope = ::EventLib.OnEntitySpawned;
			local len = scope.Scanner.len();
			
			scope._HasAnyFunction <- false;
			if(len > 0)
			{
				if(len == 1)
				{
					if(""OnInfectedSpawned"" in scope.Scanner)
					{
						if(::EventLib.OnInfectedSpawned.Scanner.len() > 0)
						{
							scope._HasAnyFunction = true;
						}
					}
					else
					{
						scope._HasAnyFunction = true;
					}
				}
				else
				{
					scope._HasAnyFunction = true;
				}
			}
			", 2.0, null, Entities.First());
		}
		
		OnGameEvent_round_end = function (params)
		{
			::EventLib.OnEntitySpawned._IsLoaded = false;
		}
	}
	
}//OnEntitySpawned End

::EventLib.OnThink.Scanner.OnEntitySpawned <- function ()
{
	if(!this._HasAnyFunction)
		return;
	
	local ent = this._LastEntity;
	local last = null;
	local counter = this._Counter;
	if(!ent || !ent.IsValid())
	{
		local arr = this._Entities;
		local len = counter;
		local e;
		for (local i = len - 1; i >= 0; i--)
		{
			e = arr[i];
			if (e && e.IsValid())
			{
				ent = e;
				break;
			}
		}
	}
	
	local weakref_ent;
	local index, classname;
	while(ent = Entities.Next(ent))
	{
		if(ent.IsValid())
		{
			weakref_ent = ent.weakref();
			this._Entities.append(weakref_ent);
			last = weakref_ent;
			counter++;
			
			index = ent.GetEntityIndex();
			classname = ent.GetClassname();
			
			foreach(func in this.Scanner)
				func(ent, index, classname);
		}
	}
	
	if(counter > 123)
	{
		this._Counter = 1;
		
		local dummyentity = this._LastDummy;
		if(dummyentity && dummyentity.IsValid())
		{
			dummyentity.Kill();
		}
		
		dummyentity = SpawnEntityFromTable("info_target", {targetname = "EventLib_OnEntitySpawned"});
		this._LastDummy = dummyentity;
		
		if(dummyentity)
			last = dummyentity;
		else
			dummyentity = last;
		
		this._Entities.clear();
		this._Entities.append(dummyentity);
	}
	else
	{
		this._Counter = counter;
	}
	
	if(last)
	{
		this._LastEntity = last;
	}
}.bindenv(::EventLib.OnEntitySpawned)

::EventLib.OnEntitySpawned._Initialize();

__CollectEventCallbacks(::EventLib.OnEntitySpawned.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);