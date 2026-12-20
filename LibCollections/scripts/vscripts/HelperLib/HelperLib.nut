/*
	Helper Lib by skysky199 (STEAM_1:0:56199937)
*/

if("HelperLib" in getroottable())
	return;

IncludeScript("ConstantLib/ConstantLib");

local _World = Entities.First()
local FindByClassname = Entities.FindByClassname.bindenv(Entities)
local FindByClassnameWithin = Entities.FindByClassnameWithin.bindenv(Entities)

local HasProp = NetProps.HasProp.bindenv(NetProps)
local GetPropInt = NetProps.GetPropInt.bindenv(NetProps)
local SetPropInt = NetProps.SetPropInt.bindenv(NetProps)
local GetPropIntArray = NetProps.GetPropIntArray.bindenv(NetProps)
local SetPropIntArray = NetProps.SetPropIntArray.bindenv(NetProps)
local GetPropFloat = NetProps.GetPropFloat.bindenv(NetProps)
local SetPropFloat = NetProps.SetPropFloat.bindenv(NetProps)
local GetPropFloatArray = NetProps.GetPropFloatArray.bindenv(NetProps)
local SetPropFloatArray = NetProps.SetPropFloatArray.bindenv(NetProps)
local GetPropEntity = NetProps.GetPropEntity.bindenv(NetProps)
local SetPropEntity = NetProps.SetPropEntity.bindenv(NetProps)
local GetPropString = NetProps.GetPropString.bindenv(NetProps)
local SetPropString = NetProps.SetPropString.bindenv(NetProps)
local GetPropVector = NetProps.GetPropVector.bindenv(NetProps)
local SetPropVector = NetProps.SetPropVector.bindenv(NetProps)

local GetFloat = Convars.GetFloat.bindenv(Convars)
local SetValue = Convars.SetValue.bindenv(Convars)

local GetAllAreas = NavMesh.GetAllAreas.bindenv(NavMesh)
local GetNearestNavArea = NavMesh.GetNearestNavArea.bindenv(NavMesh)
local GetNavAreasInRadius = NavMesh.GetNavAreasInRadius.bindenv(NavMesh)

::HelperLib <-
{
	/*
		Entity alive
		Note: 
		Use IsPlayerAlive() for players, which is 3~4x faster.
	*/ 
	IsPlayerAlive = function(player)
	{
		return (!(player.IsDead() || player.IsDying()));
	}
	IsAlive = function(entity)
	{
		return (GetPropInt(entity, "m_lifeState") == 0);
	}
	
	/*
		Entity's move type
	*/
	GetMoveType = function (Entity)
	{
		return GetPropInt(Entity, "movetype");
	}
	
	SetMoveType = function (Entity, value)
	{
		SetPropInt(Entity, "movetype", value);
	}
	
	/*
		Entity's flags
	*/
	GetFlags = function (Entity)
	{
		return GetPropInt(Entity, "m_fFlags");
	}
	SetFlags = function (Entity, value)
	{
		SetPropInt(Entity, "m_fFlags", value);
	}
	
	/*
		Entity's effects
	*/
	GetEffects = function (Entity)
	{
		return GetPropInt(Entity, "m_fEffects");
	}
	SetEffects = function (Entity, value)
	{
		SetPropInt(Entity, "m_fEffects", value);
	}
	
	/*
		Entity's render mode
	*/
	GetRenderMode = function(Entity)
	{
		return GetPropInt(Entity, "m_nRenderMode");
	}
	SetRenderMode = function(Entity, value)
	{
		SetPropInt(Entity, "m_nRenderMode", value);
	}
	
	GetRenderFX = function(Entity)
	{
		return GetPropInt(Entity, "m_nRenderFX");
	}
	SetRenderFX = function(Entity, value)
	{
		SetPropInt(Entity, "m_nRenderFX", value);
	}
	
	/*
		Entity's team number
	*/
	GetTeamNum = function (Entity)
	{
		return GetPropInt(Entity, "m_iTeamNum");
	}
	SetTeamNum = function (Entity, value)
	{
		SetPropInt(Entity, "m_iTeamNum", value);
	}
	
	/*
		Entity's ground entity
	*/
	GetGroundEntity = function (Entity)
	{
		return GetPropEntity(Entity, "m_hGroundEntity");
	}
	SetGroundEntity = function (Entity, value)
	{
		SetPropEntity(Entity, "m_hGroundEntity", value);
	}
	
	/*
		Entity's collision
	*/
	GetCollisionMaxs = function (Entity)
	{
		return GetPropVector(Entity, "m_Collision.m_vecMaxs");
	}
	GetCollisionMins = function (Entity)
	{
		return GetPropVector(Entity, "m_Collision.m_vecMins");
	}
	
	GetCollisionGroup  = function (Entity)
	{
		return GetPropInt(Entity, "m_CollisionGroup");
	}
	SetCollisionGroup  = function (Entity, value)
	{
		return SetPropInt(Entity, "m_CollisionGroup", value);
	}
	
	/*
		Entity Input Hook
		self, activator, and caller can be accessed.
	*/
	AddInputHook = function(Entity, InputName, func, params = null, lowercase = true)
	{
		if(Entity.ValidateScriptScope())
		{
			local Scope = Entity.GetScriptScope();
			local name = "Input" + InputName;
			local table_name = "_" + name;
			
			if(!Scope.rawin(table_name))
			{
				Scope[table_name] <- 
				{
					_isprocessing = false
					_hooknames = []
					_funcs = []
					_params = []
					_loop = function()
					{
						if(this[table_name]._isprocessing)
						{
							error("\n********\n");
							error("[HelperLib] Got an ERROR in the input hook \"" + InputName.tostring() + "\"(" + this[table_name]._hooknames[i] + "): Infinite loop.");
							error("\n********\n");
							return true;
						}
							
						this[table_name]._isprocessing = true;
						
						local ret = true;
						foreach(i, f in this[table_name]._funcs)
						{
							if(this[table_name]._params[i] == null)
							{
								try
								{
									if(f() == false)
										ret = false;
								}
								catch(exception)
								{
									error("\n********\n");
									error("[HelperLib] Got an ERROR in the input hook \"" + InputName.tostring() + "\"(" + this[table_name]._hooknames[i] + "): " + exception);
									error("\nAt " + f.getinfos().src);
									error("\n********\n");
								}
							}
							else
							{
								try
								{
									if(f(this[table_name]._params[i]) == false)
										ret = false;
								}
								catch(exception)
								{
									error("\n********\n");
									error("[HelperLib] Got an ERROR in the input hook \"" + InputName.tostring() + "\"(" + this[table_name]._hooknames[i] + "): " + exception);
									error("\nAt " + f.getinfos().src);
									error("\n********\n");
								}
							}
						}
						
						this[table_name]._isprocessing = false;
						return ret;
					}
				}
			}	
			
			if(Scope.rawin(name))
			{
				if(Scope[name] != Scope[table_name]._loop)
				{
					Scope[table_name]._hooknames.append(UniqueString());
					Scope[table_name]._funcs.append(Scope[name]);
					Scope[table_name]._params.append(null);
					
					Scope[name] <- Scope[table_name]._loop;
				}
			}
			else
			{
				Scope[name] <- Scope[table_name]._loop;
			}
			
			local hookname = UniqueString();
			
			Scope[table_name]._hooknames.append(hookname);
			Scope[table_name]._funcs.append(func);
			Scope[table_name]._params.append(params);
			
			if(lowercase)
				this.AddInputHookByName(hookname, Entity, InputName.tolower(), func, params, false);
		}
	}
	AddInputHookByName = function(HookName, Entity, InputName, func, params = null, lowercase = true)
	{
		if(Entity.ValidateScriptScope())
		{
			local Scope = Entity.GetScriptScope();
			local name = "Input" + InputName;
			local table_name = "_" + name;
			
			if(!Scope.rawin(table_name))
			{
				Scope[table_name] <- 
				{
					_isprocessing = false
					_hooknames = []
					_funcs = []
					_params = []
					_loop = function()
					{
						if(this[table_name]._isprocessing)
						{
							error("\n********\n");
							error("[HelperLib] Got an ERROR in the input hook \"" + InputName.tostring() + "\"(" + this[table_name]._hooknames[i] + "): Infinite loop.");
							error("\n********\n");
							return true;
						}
							
						this[table_name]._isprocessing = true;
						
						local ret = true;
						foreach(i, f in this[table_name]._funcs)
						{
							if(this[table_name]._params[i] == null)
							{
								try
								{
									if(f() == false)
										ret = false;
								}
								catch(exception)
								{
									error("\n********\n");
									error("[HelperLib] Got an ERROR in the input hook \"" + InputName.tostring() + "\"(" + this[table_name]._hooknames[i] + "): " + exception);
									error("\nAt " + f.getinfos().src);
									error("\n********\n");
								}
							}
							else
							{
								try
								{
									if(f(this[table_name]._params[i]) == false)
										ret = false;
								}
								catch(exception)
								{
									error("\n********\n");
									error("[HelperLib] Got an ERROR in the input hook \"" + InputName.tostring() + "\"(" + this[table_name]._hooknames[i] + "): " + exception);
									error("\nAt " + f.getinfos().src);
									error("\n********\n");
								}
							}
						}
						
						this[table_name]._isprocessing = false;
						return ret;
					}
				}
			}	
			
			if(Scope.rawin(name))
			{
				if(Scope[name] != Scope[table_name]._loop)
				{
					Scope[table_name]._hooknames.append(UniqueString());
					Scope[table_name]._funcs.append(Scope[name]);
					Scope[table_name]._params.append(null);
					
					Scope[name] <- Scope[table_name]._loop;
				}
			}
			else
			{
				Scope[name] <- Scope[table_name]._loop;
			}
			
			Scope[table_name]._hooknames.append(HookName);
			Scope[table_name]._funcs.append(func);
			Scope[table_name]._params.append(params);
			
			if(lowercase)
				this.AddInputHookByName(HookName, Entity, InputName.tolower(), func, params, false);
		}
	}
	RemoveInputHook = function(HookName, Entity, InputName, lowercase = true)
	{
		if(Entity.ValidateScriptScope())
		{
			local Scope = Entity.GetScriptScope();
			local name = "Input" + InputName;
			
			if(Scope.rawin(name))
			{
				local table_name = "_" + name;
				
				if(Scope[name] == Scope[table_name]._loop)
				{
					local idx;
					while ((idx = Scope[table_name]._hooknames.find(HookName)) != null)
					{
						Scope[table_name]._hooknames.remove(idx);
						Scope[table_name]._funcs.remove(idx);
						Scope[table_name]._params.remove(idx);
					}
					
					if(Scope[table_name]._funcs.len() <= 0)
					{
						delete Scope[name];
						delete Scope[table_name];
					}
					
					if(lowercase)
						this.RemoveInputHook(HookName, Entity, InputName.tolower(), false);
				}
			}
		}
	}
	
	/*
		Entity table
		Note: 
		If the game is updated (which should be impossible) and the maximum number of clients changes, _MaxClients may need to be changed.
	*/
	
	_MaxClients = 18
	GetPlayers = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				i++;
				ret[i] <- ent;
			}
		}
		
		return ret;
	}
	GetSurvivors = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(GetPropInt(ent, "m_iTeamNum") == 2)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetSurvivorBots = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(IsPlayerABot(ent) && GetPropInt(ent, "m_iTeamNum") == 2)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetAliveSurvivorBots = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(IsPlayerABot(ent) && !ent.IsDead() && !ent.IsDying() && GetPropInt(ent, "m_iTeamNum") == 2)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetAliveSurvivors = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(!ent.IsDead() && !ent.IsDying() && GetPropInt(ent, "m_iTeamNum") == 2)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetAliveSurvivorHumans = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(!IsPlayerABot(ent) && !ent.IsDead() && !ent.IsDying() && GetPropInt(ent, "m_iTeamNum") == 2)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetL4D1Survivors = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(GetPropInt(ent, "m_iTeamNum") == 4)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetAliveInfectedPlayers = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(!ent.IsDead() && !ent.IsDying() && GetPropInt(ent, "m_iTeamNum") == 3)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetInfectedPlayers = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(GetPropInt(ent, "m_iTeamNum") == 3)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetInfectedBots = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(IsPlayerABot(ent) && GetPropInt(ent, "m_iTeamNum") == 3)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetHumans = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(!IsPlayerABot(ent))
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetHumanSurvivors = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(!IsPlayerABot(ent) && GetPropInt(ent, "m_iTeamNum") == 2)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetHumanInfecteds = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(!IsPlayerABot(ent) && GetPropInt(ent, "m_iTeamNum") == 3)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetSmokers = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(ent.GetZombieType() == 1)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetBoomers = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(ent.GetZombieType() == 2)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetHunters = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(ent.GetZombieType() == 3)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetSpitters = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(ent.GetZombieType() == 4)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetJockeys = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(ent.GetZombieType() == 5)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetChargers = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(ent.GetZombieType() == 6)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetTanks = function()
	{
		local ret = {};
		local i = -1;
		local ent = null;
		
		for(local j = 1; j <= this._MaxClients; j++)
		{
			ent = PlayerInstanceFromIndex(j);
			if(ent)
			{
				if(ent.GetZombieType() == 8)
				{
					i++;
					ret[i] <- ent;
				}
			}
		}
		
		return ret;
	}
	GetEntities = function(classname = "*")
	{
		local ret = {};
		local i = -1;
		
		for(local ent = null; ent = FindByClassname(ent, classname); )
		{
			if (ent.IsValid())
			{
				i++;
				ret[i] <- ent;
			}
		}
		
		return ret;
	}
	
	/*
		Get player from name
	*/
	GetPlayerFromName = function (name)
	{
		local PlayerTable = this.GetPlayers();
		
		local NameFullMatches = function(player, name)
		{
			return (player.GetPlayerName() == name);
		}
		
		foreach (player in PlayerTable)
		{
			if (NameFullMatches(player, name))
				return player;
		}
		
		local NameMatches = function (player, name)
		{
			return ((player.GetPlayerName().tolower() == name.tolower()) || 
			(player.GetPlayerName().tolower().find(name.tolower()) != null));
		}
		foreach (player in PlayerTable)
		{
			if (NameMatches(player, name))
				return player;
		}
		
		local CharacterMatches = function (player, name)
		{
			return (player.IsSurvivor() && GetCharacterDisplayName(player).tolower() == name.tolower());
		}
		foreach (player in PlayerTable)
		{
			if (CharacterMatches(player, name))
				return player;
		}
		
		local IDMatches = function (player, id)
		{
			return (player.GetPlayerUserId().tostring() == id);
		}
		foreach (player in PlayerTable)
		{
			if (IDMatches(player, name))
				return player;
		}
		
		return null;
	}
	
	/*
		Player's actions
	*/
	GetReviveOwner = function (player)
	{
		return GetPropEntity(player, "m_reviveOwner");
	}
	GetReviveTarget = function (player)
	{
		return GetPropEntity(player, "m_reviveTarget");
	}
	GetCurrentUseAction = function (player)
	{
		return GetPropInt(player, "m_iCurrentUseAction");
	}
	GetCurrentUseActionOwner = function (player)
	{
		return GetPropEntity(player, "m_useActionOwner");
	}
	GetCurrentUseActionTarget = function (player)
	{
		return GetPropEntity(player, "m_useActionTarget");
	}
	
	StopAction = function (player)
	{
		local RevOwner = GetPropEntity(player, "m_reviveOwner");
		local RevTarget = GetPropEntity(player, "m_reviveTarget");
		local ActOwner = GetPropEntity(player, "m_useActionOwner");
		local ActTarget = GetPropEntity(player, "m_useActionTarget");
		
		SetPropEntity(player, "m_reviveOwner", null);
		SetPropEntity(player, "m_reviveTarget", null);
		SetPropEntity(player, "m_useActionOwner", null);
		SetPropEntity(player, "m_useActionTarget", null);
		SetPropInt(player, "m_iCurrentUseAction", 0);
		SetPropFloat(player, "m_flProgressBarDuration", 0.0);
		
		if(ActOwner && ActOwner != player)
		{
			SetPropEntity(ActOwner, "m_useActionOwner", null);
			SetPropEntity(ActOwner, "m_useActionTarget", null);
			SetPropInt(ActOwner, "m_iCurrentUseAction", 0);
			SetPropFloat(ActOwner, "m_flProgressBarDuration", 0.0);
		}
		else if (ActTarget && ActTarget != player)
		{
			SetPropEntity(ActTarget, "m_useActionOwner", null);
			SetPropEntity(ActTarget, "m_useActionTarget", null);
			SetPropInt(ActTarget, "m_iCurrentUseAction", 0);
			SetPropFloat(ActTarget, "m_flProgressBarDuration", 0.0);
		}
		if(RevOwner)
		{
			SetPropEntity(RevOwner, "m_reviveOwner", null);
			SetPropEntity(RevOwner, "m_reviveTarget", null);
			SetPropFloat(RevOwner, "m_flProgressBarDuration", 0.0);
		}
		else if (RevTarget)
		{
			SetPropEntity(RevTarget, "m_reviveOwner", null);
			SetPropEntity(RevTarget, "m_reviveTarget", null);
			SetPropFloat(RevTarget, "m_flProgressBarDuration", 0.0);
		}
	}
	StopUsing = function (player)
	{
		local ActOwner = GetPropEntity(player, "m_useActionOwner");
		local ActTarget = GetPropEntity(player, "m_useActionTarget");
		
		SetPropEntity(player, "m_useActionOwner", null);
		SetPropEntity(player, "m_useActionTarget", null);
		SetPropInt(player, "m_iCurrentUseAction", 0);
		
		if (!(GetPropEntity(player, "m_reviveOwner") || GetPropEntity(player, "m_reviveTarget")))
			SetPropFloat(player, "m_flProgressBarDuration", 0.0);
		
		if(ActOwner && ActOwner != player)
		{
			SetPropEntity(ActOwner, "m_useActionOwner", null);
			SetPropEntity(ActOwner, "m_useActionTarget", null);
			SetPropInt(ActOwner, "m_iCurrentUseAction", 0);
			SetPropFloat(ActOwner, "m_flProgressBarDuration", 0.0);
		}
		else if (ActTarget && ActTarget != player)
		{
			SetPropEntity(ActTarget, "m_useActionOwner", null);
			SetPropEntity(ActTarget, "m_useActionTarget", null);
			SetPropInt(ActTarget, "m_iCurrentUseAction", 0);
			SetPropFloat(ActTarget, "m_flProgressBarDuration", 0.0);
		}
	}
	StopReviving = function (player)
	{
		local RevOwner = GetPropEntity(player, "m_reviveOwner");
		local RevTarget = GetPropEntity(player, "m_reviveTarget");
		
		SetPropEntity(player, "m_reviveOwner", null);
		SetPropEntity(player, "m_reviveTarget", null);
		
		if(this.GetCurrentUseAction(player) == 0) //UseAction_None
			SetPropFloat(player, "m_flProgressBarDuration", 0.0);
		
		if(RevOwner)
		{
			SetPropEntity(RevOwner, "m_reviveOwner", null);
			SetPropEntity(RevOwner, "m_reviveTarget", null);
			SetPropInt(RevOwner, "m_iCurrentUseAction", 0);
			SetPropFloat(RevOwner, "m_flProgressBarDuration", 0.0);
		}
		else if (RevTarget)
		{
			SetPropEntity(RevTarget, "m_reviveOwner", null);
			SetPropEntity(RevTarget, "m_reviveTarget", null);
			SetPropInt(RevTarget, "m_iCurrentUseAction", 0);
			SetPropFloat(RevTarget, "m_flProgressBarDuration", 0.0);
		}
	}
	
	/*
		Kill/Incap entity
	*/
	GetReviveCount = function (player)
	{
		return GetPropInt(player, "m_currentReviveCount");
	}
	GetMaxIncapCount = function ()
	{
		local DOTable = DirectorScript.GetDirectorOptions();
		if (DOTable.rawin("SurvivorMaxIncapacitatedCount"))
		{
			if(DOTable.SurvivorMaxIncapacitatedCount != null)
				return DOTable.SurvivorMaxIncapacitatedCount;
		}
		
		return GetFloat("survivor_max_incapacitated_count");
	}
	
	/*
		This bypasses invulnerability (god frames), but it can only be used to survivors.
		No work if god = 1 or AllowTakeDamage/OnTakeDamage block is active.
	*/
	KillSurvivor = function (player, dmgtype = 0, attacker = null)
	{
		if(player.IsDead() || player.IsDying() || !player.IsSurvivor())
			return;
			
		local eye = player.EyeAngles();
		local ang = player.GetAngles();
		
		local modelname = player.GetModelName();
		if(modelname != null)
		{
			if(!IsModelPrecached(modelname))
				PrecacheModel(modelname);
		}
		
		local deathModel = SpawnEntityFromTable("survivor_death_model", {origin = player.GetOrigin(), angles = Vector(0,0,0)});
		if(!deathModel)
			return;
		
		player.SnapEyeAngles(QAngle(90,0,0));
		
		player.ReviveFromIncap();
		local inv = {}
		GetInvTable(player, inv);
		
		local ammo, ammotype, name;
		foreach(s, w in inv)
		{
			ammotype = GetPropInt(w, "m_iPrimaryAmmoType");
			ammo = GetPropIntArray(player, "m_iAmmo", ammotype);
			name = w.GetClassname();
			
			player.DropItem(name);
			
			SetPropIntArray(player, "m_iAmmo", 0, ammotype);
			SetPropInt(w, "m_iExtraPrimaryAmmo", ammo);
			
			if(name == "weapon_defibrillator")
				SetPropInt(w, "m_iWorldModelIndex", GetPropInt(w, "m_nModelIndex"));
		}
		
		local playercharacter = GetPropInt(player, "m_survivorCharacter");
		local survivorcharacter = [];
		foreach(p in this.GetSurvivors())
		{
			if(p == player)
				continue;
			
			survivorcharacter.append({sur = p, char = GetPropInt(p, "m_survivorCharacter")})
			SetPropInt(p, "m_survivorCharacter", -1);
		}
		
		SetPropInt(deathModel, "m_nCharacterType", playercharacter);
		
		local ret_time = GetFloat("defibrillator_return_to_life_time");
		SetValue("defibrillator_return_to_life_time", 0.0);
		player.ReviveByDefib();
		SetValue("defibrillator_return_to_life_time", ret_time);
		
		foreach(idx, tbl in survivorcharacter)
		{
			SetPropInt(tbl.sur, "m_survivorCharacter", tbl.char);
		}
		
		inv = {};
		GetInvTable(player, inv);
		foreach(s, w in inv)
		{
			this.SetOwner(w, null);
			w.Kill();
		}
		
		player.SnapEyeAngles(eye);
		player.SetAngles(ang);
		
		local Health = player.GetHealth() + player.GetHealthBuffer() + 1;
		
		player.SetReviveCount(this.GetMaxIncapCount());
		
		if(!attacker)
			attacker = _World;
		if(!attacker)
			attacker = player;
			
		SetPropInt(player, "m_takedamage", 2); //DAMAGE_YES
		SetPropInt(player, "movetype", 2); //MOVETYPE_WALK
		player.TakeDamage(Health, dmgtype, attacker);
		
		DoEntFire("!self", "CancelCurrentScene", "", 0.01, null, player);
		
		DoEntFire("!self", "Kill", "", 0.01, null, deathModel);
	}
	
	KillPlayer = function (player, dmgtype = 0, attacker = null)
	{
		if(player.IsDead() || player.IsDying())
			return;
		
		if(player.GetZombieType() == 6)
		{
			local ability = GetPropEntity(player, "m_customAbility");
			if(ability)
				SetPropInt(ability, "m_isCharging", 0);
		}
		
		local Health = player.GetHealth()+1;
		
		if(player.IsSurvivor())
		{
			player.SetReviveCount(this.GetMaxIncapCount());
			Health += player.GetHealthBuffer();
		}
			
		if(!attacker)
			attacker = _World;
		if(!attacker)
			attacker = player;
		
		SetPropInt(player, "m_takedamage", 2); //DAMAGE_YES
		SetPropInt(player, "movetype", 2); //MOVETYPE_WALK
		player.TakeDamage(Health, dmgtype, attacker);
	}
	KillInfected = function (infected, dmgtype = 0, attacker = null)
	{
		if(!this.IsAlive(infected))
			return;
			
		local Health = infected.GetHealth()+1;
		infected.TakeDamage(Health, dmgtype, attacker);
		
		if (this.IsAlive(infected))
		{
			attacker = _World;
			if(!attacker)
				return;
			
			infected.TakeDamage(Health, dmgtype, attacker);
		}
	}
	
	IncapPlayer = function (player, gameevent = true)
	{
		if(player.IsIncapacitated() || player.IsHangingFromLedge() || player.IsDead() || player.IsDying() || !player.IsSurvivor())
			return;
		
		local Health = GetFloat("survivor_incap_health").tointeger();
		
		if(gameevent)
		{
			FireGameEvent("player_incapacitated_start", {userid = player.GetPlayerUserId(), attacker = 0, attackerentid = 0, weapon = " ", type = 0});
			SetPropInt(player, "m_isIncapacitated", 1);
			player.SetHealth(Health);
			player.SetHealthBuffer(0.0);
			FireGameEvent("player_incapacitated", {userid = player.GetPlayerUserId(), attacker = 0, attackerentid = 0, weapon = " ", type = 0});
		}
		else
		{
			SetPropInt(player, "m_isIncapacitated", 1);
			player.SetHealth(Health);
			player.SetHealthBuffer(0.0);
		}
	}
	
	IncapPlayerDamage = function (player, dmgtype = 0, attacker = null)
	{
		if(player.IsIncapacitated() || player.IsHangingFromLedge() || player.IsDead() || player.IsDying() || !player.IsSurvivor())
			return;
		
		local IsLast = player.IsOnThirdStrike();
		local RevCount;
		if(IsLast)
		{
			RevCount = GetPropInt(player, "m_currentReviveCount");
			player.SetReviveCount(-99);
		}
		
		local Health = player.GetHealth()+1 + player.GetHealthBuffer();
		
		SetPropInt(player, "m_takedamage", 2); //DAMAGE_YES
			
		if(!attacker)
			attacker = _World;
		if(!attacker)
			attacker = player;
		
		SetPropInt(player, "movetype", 2); //MOVETYPE_WALK
		player.TakeDamage(Health, dmgtype, attacker);
		
		if(IsLast)
		{
			player.SetReviveCount(RevCount);
		}
	}
	
	/*
		Creates a single use next frame hook. (30 ticks -> 0.0333 secs)
	*/
	RequestFrame = function (func, params = null, caller_ent = _World, activator_ent = null)
	{
		local name = UniqueString();
		if(caller_ent.ValidateScriptScope())
		{
			local scope = caller_ent.GetScriptScope();
			scope[name] <-
			{
				self = caller_ent
				caller = caller_ent
				activator = activator_ent
				_scope = scope
				_name = name
				_params = params
				_func = func
				_main = function()
				{
					if(this.activator)
					{
						if(!this.activator.IsValid())
							this.activator = null;
					}
					
					if(this._params == null)
					{
						try
						{
							this._func();
						}
						catch(exception)
						{
							error("\n********\n");
							error("[HelperLib] Got an ERROR in a frame hook: " + exception);
							error("\nAt " + this._func.getinfos().src);
							error("\n********\n");
						}
					}
						
					else
					{
						try
						{
							this._func(this._params);
						}
						catch(exception)
						{
							error("\n********\n");
							error("[HelperLib] Got an ERROR in a frame hook: " + exception);
							error("\nAt " + this._func.getinfos().src);
							error("\n********\n");
						}
					}
					
					delete this._scope[this._name];
				}
			}
			
			DoEntFire("!self", "RunScriptCode", name + "._main()", 0.001, activator_ent, caller_ent);
		}
	}
	
	/*
		File input and output
		Almost the same as FIileIO of VSLib.
	*/
	IsValidUTF8 = function(str)
	{
		local len = str.len();
		local i = 0;
		local byte0, byte1, byte2, byte3;
		while (i < len)
		{
			byte0 = str[i] & 0xFF;
			
			// ASCII: 0x00 ~ 0x7F
			// 0xxxxxxx
			if(byte0 <= 0x7F)
			{
				i++;
				continue;
			}
			
			// 2-byte sequence
			// 110xxxxx 10xxxxxx
			if(byte0 >= 0xC2 && byte0 <= 0xDF)
			{
				if(i + 1 >= len)
					return false;
				
				byte1 = str[i + 1] & 0xFF;
				
				if((byte1 & 0xC0) != 0x80)
					return false;
				
				i += 2;
				continue;
			}
			
			// 3-byte sequence
			// 1110xxxx 10xxxxxx 10xxxxxx
			if(byte0 >= 0xE0 && byte0 <= 0xEF)
			{
				if (i + 2 >= len)
					return false;
				
				byte1 = str[i + 1] & 0xFF;
				byte2 = str[i + 2] & 0xFF;
				
				if ((byte1 & 0xC0) != 0x80 || (byte2 & 0xC0) != 0x80)
					return false;
				
				// Prevent overlong encoding
				if (byte0 == 0xE0 && byte1 < 0xA0)
					return false;
				
				// Prevent UTF-16 surrogate range
				if (byte0 == 0xED && byte1 >= 0xA0)
					return false;
				
				i += 3;
				continue;
			}
			
			// 4-byte sequence
			// 11110xxx 10xxxxxx 10xxxxxx 10xxxxxx
			if (byte0 >= 0xF0 && byte0 <= 0xF4)
			{
				if (i + 3 >= len)
					return false;
					
				byte1 = str[i + 1] & 0xFF;
				byte2 = str[i + 2] & 0xFF;
				byte3 = str[i + 3] & 0xFF;
				
				if ((byte1 & 0xC0) != 0x80 || (byte2 & 0xC0) != 0x80 || (byte3 & 0xC0) != 0x80)
					return false;
					
				// Prevent overlong encoding
				if (byte0 == 0xF0 && byte1 < 0x90)
					return false;
				
				// Prevent codepoints above U+10FFFF
				if (byte0 == 0xF4 && byte1 > 0x8F)
					return false;
				
				i += 4;
				continue;
			}
			
			//Invalid leading byte
			return false;
		}
		
		return true;
	}
	
	StringReplace = function (string, original, replacement)
	{
		local expression = regexp(original);
		local result = "";
		local position = 0;
		
		local captures = expression.capture(string);
		
		while (captures != null)
		{
			foreach (i, capture in captures)
			{
				result += string.slice(position, capture.begin);
				result += replacement;
				position = capture.end;
			}
			
			captures = expression.capture(string, position);
		}
		
		result += string.slice(position);
		
		return result;
	}
	//Used for special characters, such as "\x01".
	StringReplace2 = function (string, original, replacement)
	{
		local result = "";
		local position = 0;
		
		while (1) 
		{
			local idx = string.find(original, position);
			if (idx == null) 
			{
				result += string.slice(position);
				break;
			}
			result += string.slice(position, idx) + replacement;
			position = idx + original.len();
		}
		
		return result;
	}
	SerializeTable = function (object, predicateStart = "{\n", predicateEnd = "}\n", indice = true, depth = 0)
	{
		local indent0 = "";
		local indent = "";
		for (local i = 0; i < depth; i++)
		{
			indent += "\t";
			if(i >= 1)
				indent0 += "\t";
		}
		
		local baseString = indent0 + predicateStart;
		local preCompileString;
		local idxType;
		local idxStr;
		local validKey = regexp("^[a-zA-Z0-9_]+$");
		local numericKey = regexp("^[0-9]+$");
		
		foreach(idx, val in object)
		{
			idxType = typeof(idx);
			
			if(idxType == "float" || idxType == "instance" || idxType == "class" || idxType == "function")
				continue;
			
			idxStr = idx.tostring();
			
			if(validKey.match(idxStr))
			{
				if(numericKey.match(idxStr))
					idxStr = "INT_" + idxStr;
				
				preCompileString = ((indice) ? (indent + idxStr + " = ") : indent);
			}
			else
			{
				error("\n********\n");
				error("[HelperLib] Error while saving table: Unsupported key name \"" + idxStr + "\"! Skipping entry.");
				error("\n********\n");
				continue;
			}
			
			switch(typeof(val))
			{
				case "table":
				{
					baseString += preCompileString + "\n" + this.SerializeTable(val, "{\n", "}\n", true, depth+1);
					
					break;
				}
				case "string":
				{
					val = this.StringReplace(val, @"\\", "{VSSLASH}");
					val = this.StringReplace(val, "\"", "{VSQUOTE}");
					val = this.StringReplace2(val, "\r", "{VSCR}");
					val = this.StringReplace2(val, "\n", "{VSNL}");
					val = this.StringReplace2(val, "\t", "{VSTAB}");
					
					baseString += preCompileString + "\"" + val + "\"" + "\n";
					
					break;
				}
				case "integer": case "float":
				{
					baseString += preCompileString + val + "\n";
					
					break;
				}
				case "array":
				{
					baseString += preCompileString + "\n" + this.SerializeTable(val, "[\n", "]\n", false, depth+1);
					
					break;
				}
				case "bool":
				{
					baseString += preCompileString + (val ? "true" : "false") + "\n";
					
					break;
				}
			}
		}
		
		baseString += indent0 + predicateEnd;
		
		return baseString;
	}
	DeserializeReviseTable = function (table)
	{
		local t = clone(table);
		local pos = 0;
		local valtype;
		
		foreach(idx, val in t)
		{
			valtype = typeof(val);
			if(valtype == "table")
			{
				table[idx] = this.DeserializeReviseTable(val);
			}
			else if (valtype == "string")
			{
				val = this.StringReplace(val, "{VSTAB}", "\t");
				val = this.StringReplace(val, "{VSNL}", "\n");
				val = this.StringReplace(val, "{VSCR}", "\r");
				val = this.StringReplace(val, "{VSQUOTE}", "\"");
				val = this.StringReplace(val, "{VSSLASH}", @"\");
				table[idx] = val;
			}
			
			if(typeof(idx) == "string")
			{
				pos = idx.find("INT_");
				
				if(pos != null)
				{
					delete table[idx];
					idx = idx.slice(pos+4, idx.len());
					table[idx.tointeger()] <- val;
				}
			}
		}
		
		return table;
	}
	
	/*
		Saves data in table format:
			{
			key1 = value1
			key2 = 
			[
				array_value1
				array_value2
				...
			]
			key3 = 
			{
				table_key1 = table_value1
				table_key2 = table_value2
				...
			}
			...
			}
	*/
	SaveTable = function (path, data, lines = null)
	{
		if(path.find(".") == null)
		{
			path += ".tbl";
		}
			
		if(lines == null)
		{
			switch(typeof(data))
			{
				case "table": //format: {key1 = value1, key2 = value2,...}
				{
					StringToFile(path, this.SerializeTable(data));
					
					break;
				}
				case "array": //format: [{key = key1, value = value1},{key = key2, value = value2},...]
				{
					local str = "{\n";
					local key, val;
					
					local validKey = regexp("^[a-zA-Z0-9_]+$");
					local numericKey = regexp("^[0-9]+$");
					
					local parse_array;
					parse_array = function(arr, depth = 0)
					{
						local indent = "";
						for (local i = 0; i < depth; i++)
						{
							indent += "\t";
						}
						
						foreach(idx, tbl in arr)
						{
							key = tbl.key.tostring();
							
							if(validKey.match(key))
							{
								if(numericKey.match(key))
									key = "INT_" + key;
							}
							else
							{
								error("\n********\n");
								error("[HelperLib] Error while saving table: Unsupported key name \"" + key + "\"! Skipping entry.");
								error("\n********\n");
								continue;
							}
							
							str += indent + key + " = ";
							val = tbl.value;
							
							switch(typeof(val))
							{
								case "table":
								{
									str += "\n" + this.SerializeTable(val, "{\n", "}\n", true, depth+1);
									
									break;
								}
								case "string":
								{
									val = this.StringReplace(val, @"\\", "{VSSLASH}");
									val = this.StringReplace(val, "\"", "{VSQUOTE}");
									val = this.StringReplace2(val, "\r", "{VSCR}");
									val = this.StringReplace2(val, "\n", "{VSNL}");
									val = this.StringReplace2(val, "\t", "{VSTAB}");
									
									str += "\"" + val + "\"" + "\n";
									
									break;
								}
								case "integer": case "float":
								{
									str += val + "\n";
									
									break;
								}
								case "array":
								{
									if(0 in val)
									{
										if("key" in val[0] && "value" in val[0])
										{
											str += "\n" + indent + "{\n";
											parse_array(val, depth+1);
											str += indent + "}\n";
											break;
										}
									}
									
									str += "\n" + this.SerializeTable(val, "[\n", "]\n", false, 1);
									
									break;
								}
								case "bool":
								{
									str += (val ? "true" : "false") + "\n";
									
									break;
								}
							}
						}
					}
					
					parse_array(data);
					
					str += "}";
					StringToFile(path, str);
					
					break;
				}
				default:// Concatenate strings directly without parsing.
				{
					// For @"" string format.
					local arr = split(data.tostring(), "\r\n\n");
					local result;
					local min_indent = -1;
					local count;
					local len;
					
					foreach(idx, line in arr)
					{
						if(strip(line) == "")
						{
							continue;
						}
						
						count = 0;
						len = line.len();
						
						while(count < len)
						{
							result = line.slice(count, count + 1);
							if(result == "\t")
								count++;
							else
								break;
						}
						
						if(min_indent == -1 || count < min_indent)
							min_indent = count;
					}
					
					result = "";
					
					foreach(idx, line in arr)
					{
						len = line.len();
						result += line.slice(min_indent < len ? min_indent : len) + "\n";
					}
					
					len = result.len();
					
					if(len > 1 && result.slice(len-1, len) == "\n" && result.slice(len-2, len-1) == "\n")
						result = result.slice(0, len-1);
					
					StringToFile(path, "{\n" + result + "}\n");
					
					break;
				}
			}
		}
		else 
		{
			// Concatenate strings directly without parsing.
			if(typeof(lines) == "array")
			{
				local str = "{";
				
				foreach(a, b in lines)
				{
					str += "\n" + b;
				}
				
				str += "\n}\n";
				
				StringToFile(path, str);
			}
		}
	}
	LoadTable = function (path, amount = 0)
	{
		local contents;
		
		if(path.find(".") == null)
		{
			contents = FileToString(path + ".tbl");
			
			if(!contents)
			{
				contents = FileToString(path + ".txt");
				if(contents)
				{
					contents = "{\n" + contents + "\n}\n";
				}
				else
				{
					return null;
				}
			}
		}
		else
		{
			contents = FileToString(path);
		}
		
		if(!contents)
			return null;
		
		try
		{
			local t = compilestring("return " + contents)();
			
			if(amount > 0)
			{
				if(t.len() != amount)
				{
					printl("\n********");
					printl("[HelperLib] WARNING: the number of settings differs!");
					printl("At \"ems/" + path.tolower() + "\"");
					printl("********");
				}
			}
			
			return this.DeserializeReviseTable(t);
		}
		catch(exception)
		{
			if(this.IsValidUTF8(contents))
			{
				error("\n********\n");
				error("[HelperLib] Got an ERROR while loading a table: " + exception);
				error("\nAt \"ems/" + path.tolower() + "\"");
				error("\n********\n");
			}
			else
			{
				error("\n********\n");
				error("[HelperLib] Got an ERROR while loading a table: Invalid encoding! Expected UTF-8.");
				error("\nAt \"ems/" + path.tolower() + "\"");
				error("\n********\n");
			}
			
			return {};
		}
	}
	
	/*
		Saves data in list format:
			text1
			text2
			...
	*/
	SaveList = function (path, data)
	{
		if(path.find(".") == null)
			path += ".txt";
		
		local str = "";
		
		switch(typeof(data))
		{
			case "array": // format: [text1, text2,...]
			{
				foreach(a, b in data)
				{
					str += b + "\n";
				}
				
				break;
			}
			case "table": // format: {text1 = null, text2 = null,...}
			{
				foreach(a, b in data)
				{
					str += a + "\n";
				}
				
				break;
			}
			case "string": // format: "text1\ntext2\n..."
			{
				local arr = split(data, "\n");
				
				foreach(a, b in arr)
				{
					if(b != "")
					{
						str += b + "\n";
					}
				}
				
				break;
			}
			default:
			{
				str = data.tostring();
				
				break;
			}
		}
		
		str += "\n";
		
		StringToFile(path, str);
	}
	LoadList = function (path, IsSteamID = true)
	{
		if(path.find(".") == null)
			path += ".txt";
		
		local contents = FileToString(path);
		
		if (!contents)
			return null;
		
		local Array = split(contents, "\r\n");
		local t = {};
		
		if(IsSteamID)
		{
			foreach (content in Array)
			{
				if (content.find("//") != null)
				{
					content = this.StringReplace(content, "//" + ".*", "");
					content = rstrip(content);
				}
			
				content = this.StringReplace(content, "STEAM_0", "STEAM_1");
				
				if (content != "")
					t[content] <- true;
			}
		}
		else
		{
			foreach (content in Array)
			{
				if (content.find("//") != null)
				{
					content = this.StringReplace(content, "//" + ".*", "");
					content = rstrip(content);
				}
				if (content != "")
					t[content] <- true;
			}
		}
		
		if(t.len() <= 1)
		{
			if(!this.IsValidUTF8(contents))
			{
				error("\n********\n");
				error("[HelperLib] Got an ERROR while loading a list: Invalid encoding! Expected UTF-8.");
				error("\nAt \"ems/" + path.tolower() + "\"");
				error("\n********\n");
				
				return {};
			}
		}
		
		return t;
	}
	
	/*
		Saves data in key-value format:
			key1 "value1"
			key2 "value2"
			...
	*/
	SaveKeyValueFile = function(path, data, lines = null)
	{
		if(path.find(".") == null)
		{
			path += ".txt";
		}
		
		if(lines == null)
		{
			switch(typeof(data))
			{
				case "table": //format:{key1 = value1, key2 = value2,...}
				{
					local kvs = {};
					local output = "";
					local len;
					local max = 0;
					
					foreach (key, value in data)
					{
						key = key.tostring();
						len = key.len();
						if (len > max)
							max = len;
						
						kvs[key] <- value.tostring();
					}
					
					foreach (key, value in kvs)
					{
						output += key;
						
						for (len = key.len(); len < max; len++)
							output += " ";
							
						output += " \"" + value + "\"\n";
					}
					
					StringToFile(path, output);
					
					break;
				}
				case "array": //format:[{key = key1, value = value1}, {key = key2, value = value2}, ...]
				{
					local kvs = [];
					local output = "";
					local len;
					local max = 0;
					
					local findkey = function(key)
					{
						foreach(tbl in kvs)
						{
							if (tbl.key == key)
							{
								return true;
							}
						}
						
						return false;
					}
					
					foreach(idx, tbl in data)
					{
						tbl.key = tbl.key.tostring();
						tbl.value = tbl.value.tostring();
						
						if(findkey(tbl.key) == false)
						{
							len = tbl.key.len();
							if (len > max)
								max = len;
							
							kvs.append({key = tbl.key, value = tbl.value});
						}
					}
					
					foreach(idx, tbl in kvs)
					{
						output += tbl.key;
						
						for (len = tbl.key.len(); len < max; len++)
							output += " ";
							
						output += " \"" + tbl.value + "\"\n";
					}
					
					StringToFile(path, output);
					
					break;
				}
				default:// Concatenate strings directly without parsing.
				{
					// For @"" string format.
					local arr = split(data.tostring(), "\r\n\n");
					local result;
					local min_indent = -1;
					local count;
					local len;
					
					foreach(idx, line in arr)
					{
						if(strip(line) == "")
						{
							continue;
						}
						
						count = 0;
						len = line.len();
						
						while(count < len)
						{
							result = line.slice(count, count + 1);
							if(result == "\t")
								count++;
							else
								break;
						}
						
						if(min_indent == -1 || count < min_indent)
							min_indent = count;
					}
					
					result = "";
					
					foreach(idx, line in arr)
					{
						len = line.len();
						result += line.slice(min_indent < len ? min_indent : len) + "\n";
					}
					
					len = result.len();
					
					if(len > 1 && result.slice(len-1, len) == "\n" && result.slice(len-2, len-1) == "\n")
						result = result.slice(0, len-1);
					
					StringToFile(path, result);
					
					break;
				}
			}
		}
		else
		{
			// Concatenate strings directly without parsing.
			if(typeof(lines) == "array")
			{
				local str = "";
				
				foreach(a, b in lines)
				{
					str += b + "\n";
				}
				
				StringToFile(path, str);
			}
		}
	}
	
	/*
		@return:
			A table containing key-value pairs, where each value is a string.
			null if the file does not exist.
	*/
	LoadKeyValueFile = function(path)
	{
		if(path.find(".") == null)
		{
			path += ".txt";
		}
		
		local str = FileToString(path);
		if(str == null)
		{
			return null;
		}
		
		local kvs = {};
		local lines = split(str, "\n");
		local blockcommentstart = null
		local blockcommentend;
		local comment;
		local len;
		local start, end;
		local quotestart, quoteend;
		local key, value;
		
		foreach(idx, line in lines)
		{
			if(blockcommentstart == null)
				blockcommentstart = line.find("/*");
			
			if(blockcommentstart != null)
			{
				blockcommentend = line.find("*/");
				if(blockcommentend != null)
				{
					line = line.slice(blockcommentend+2, line.len());
					blockcommentstart = null;
				}
				else
				{
					continue;
				}
			}
			else
			{
				blockcommentend = line.find("*/");
				if(blockcommentend != null)
					line = line.slice(blockcommentend+2, line.len())
			}
			
			comment = line.find("//");
			if(comment == null)
				line = strip(line);
			else	
				line = strip(line.slice(0, comment));
			
			if (line == "")
				continue;
			
			len = line.len();
			start = -1;
			end = -1;
			
			for(local i = 0; i < len; i++)
			{
				if(line[i] == ' ' || line[i] == '\t')
				{
					start = i;
					break;
				}
			}
			
			if (start == -1)
			{
				if(line != "*/")
				{
					key = line;
					value = "";
				}
				else
				{
					continue;
				}
			}
			else
			{
				end = start;
				
				while(end < len && (line[end] == ' ' || line[end] == '\t'))
				{
					end++;
				}
				
				key = line.slice(0, start);
				value = line.slice(end, len);
			}
			
			quotestart = value.find("\"");
			if(quotestart != null)
			{
				quoteend = value.find("\"", quotestart + 1);
				if(quoteend != null)
				{
					value = value.slice(quotestart + 1, quoteend);
				}
			}
			
			if(quotestart != null && quoteend != null)
			{
				len = value.len();
				if(len > 0)
				{
					if(value[len - 1] == '\"')
					{
						value = value.slice(0, len - 1);
						len--;
					}
					
					if(len > 0)
					{
						if(value[0] == '\"')
						{
							value = value.slice(1, len);
						}
					}
				}
			}
			
			if(key in kvs)
			{
				print("\n********\n");
				print("[HelperLib] LoadKeyValueFile Warning: Duplicate key \"" + key + "\" found in \"\\ems\\" + path + "\"!");
				print("\n********\n");
			}
			
			kvs[key] <- value;
		}
		
		if(kvs.len() <= 1)
		{
			if(!this.IsValidUTF8(str))
			{
				error("\n********\n");
				error("[HelperLib] Got an ERROR while loading a key-value file: Invalid encoding! Expected UTF-8.");
				error("\nAt \"ems/" + path.tolower() + "\"");
				error("\n********\n");
				
				return {};
			}
		}
		
		return kvs;
	}
	
	/*
		Finale check
	*/
	IsFinalMap = function()
	{
		return (IsMissionFinalMap() || FindByClassname(null, "env_outtro_stats") || FindByClassname(null, "trigger_finale"))
	}
	IsScavengeFinale = function()
	{
		if (FindByClassname(null, "game_scavenge_progress_display") || FindByClassname(null, "weapon_scavenge_item_spawn"))
			return true;
		return false;
	}
	GetFinaleType = function()
	{
		local ent = FindByClassname(null, "trigger_finale");
		if (!ent)
			return -1;
	
		return GetPropInt(ent, "m_type");
	}
	
	/*
		Get name of next map, null if doesn't exist (current is the final map for example).
		Some custom maps have multiple ones. Return the first one found.
	*/
	GetNextMap = function()
	{
		local changelevel = null;
		local name = null;
		while(changelevel = FindByClassname(changelevel, "info_changelevel"))
		{
			name = GetPropString(changelevel, "m_mapName");
			if(name && name != "")
				return name;
		}
		
		changelevel = null;
		while(changelevel = FindByClassname(changelevel, "trigger_changelevel"))
		{
			name = GetPropString(changelevel, "m_mapName");
			if(name && name != "")
				return name;
		}
		
		return name;
	}
	
	/*
		Entity's position
	*/
	IsSurvivorInStartArea = function(player)
	{
		if (ResponseCriteria.HasCriterion(player, "instartarea"))
			return !!(ResponseCriteria.GetValue(player, "instartarea").tointeger());
		else
			return false;
	}
	IsSurvivorInEndArea = function(player)
	{
		if (this.IsFinalMap())
			return false;
		
		if (ResponseCriteria.HasCriterion(player, "incheckpoint"))
			return !!(ResponseCriteria.GetValue(player, "incheckpoint").tointeger());
		else
			return false;
	}
	IsEntityInStartArea = function(entity)
	{
		//https://developer.valvesoftware.com/wiki/L4D2_Vscript_Helpers
		local origin = entity.GetOrigin();
		local navArea = GetNearestNavArea(origin, 2048, true, true);
		if(navArea != null)
		{
			// Some stupid maps like Blood Harvest finale and The Passing finale have CHECKPOINT inside a FINALE marked area.
			if(navArea.HasSpawnAttributes(64))//NAV_SPAWN_FINALE
			{
				return false;
			}
			// https://developer.valvesoftware.com/wiki/List_of_L4D_Series_Nav_Mesh_Attributes
			else if(navArea.HasSpawnAttributes(2048) && GetFlowPercentForPosition(origin, false) <= 50.0)//NAV_SPAWN_CHECKPOINT
			{
				return true;
			}
		}
		
		return false;
	}
	IsEntityInEndArea = function(entity)
	{
		//https://developer.valvesoftware.com/wiki/L4D2_Vscript_Helpers
		local origin = entity.GetOrigin();
		local navArea = GetNearestNavArea(origin, 2048, true, true);

		if(navArea != null)
		{
			// Some stupid maps like Blood Harvest finale and The Passing finale have CHECKPOINT inside a FINALE marked area.
			if(navArea.HasSpawnAttributes(64))//NAV_SPAWN_FINALE
			{
				return false;
			}
			// https://developer.valvesoftware.com/wiki/List_of_L4D_Series_Nav_Mesh_Attributes
			else if(navArea.HasSpawnAttributes(2048) && GetFlowPercentForPosition(origin, false) >= 50.0)//NAV_SPAWN_CHECKPOINT
			{
				return true;
			}
		}
		
		return false;
	}
	IsEntityInCheckpointArea = function(entity)
	{
		//https://developer.valvesoftware.com/wiki/L4D2_Vscript_Helpers
		local origin = entity.GetOrigin();
		local navArea = GetNearestNavArea(origin, 2048, true, true);

		if(navArea != null)
		{
			// Some stupid maps like Blood Harvest finale and The Passing finale have CHECKPOINT inside a FINALE marked area.
			if(navArea.HasSpawnAttributes(64))//NAV_SPAWN_FINALE
			{
				return false;
			}
			// https://developer.valvesoftware.com/wiki/List_of_L4D_Series_Nav_Mesh_Attributes
			else if(navArea.HasSpawnAttributes(2048))//NAV_SPAWN_CHECKPOINT
			{
				return true;
			}
		}
		
		return false;
	}
	IsEntityInFinale = function(entity)
	{
		local origin = entity.GetOrigin();
		local navArea = GetNearestNavArea(origin, 2048, true, true);

		if(navArea != null)
		{
			if(navArea.HasSpawnAttributes(64))//NAV_SPAWN_FINALE
				return true;
		}
		return false;
	}
	
	/*
		Get CHECKPOINT/FINALE/BATTLEFIELD/RESCUE_VEHICLE nav position.
		Not always found.
		Returns null when invalid.
	*/
	GetPositionOfStartCheckpoint = function()
	{
		local Areas = {};
		local pos = Vector(0.0,0.0,0.0);
		local center;
		local nums = 0;
		
		GetAllAreas(Areas);
		
		foreach(area in Areas)
		{
			if(area.HasSpawnAttributes(2048))//TERROR_NAV_CHECKPOINT
			{
				center = area.GetCenter();
				if(GetFlowPercentForPosition(center, false) <= 10.0)
				{
					pos += center;
					nums++;
				}
			}
		}
		
		if(nums == 0)
			return null;
		
		pos = pos.Scale(1.0/nums);
		pos.z += 50.0;
		
		local navArea = GetNearestNavArea(pos, 1000, true, true);
		if(navArea != null)
			pos = navArea.FindRandomSpot();
		
		return pos;
	}
	GetPositionOfEndCheckpoint = function()
	{
		local Areas = {};
		local pos = Vector(0.0,0.0,0.0);
		local center;
		local nums = 0;
		
		GetAllAreas(Areas);
		
		foreach(area in Areas)
		{
			if(area.HasSpawnAttributes(2048))//TERROR_NAV_CHECKPOINT
			{
				center = area.GetCenter();
				if(GetFlowPercentForPosition(center, false) >= 90.0)
				{
					pos += center;
					nums++;
				}
			}
		}
		
		if(nums == 0)
			return null;
		
		pos = pos.Scale(1.0/nums);
		pos.z += 50.0;
		
		local navArea = GetNearestNavArea(pos, 1000, true, true);
		if(navArea != null)
			pos = navArea.FindRandomSpot();
		
		return pos;
	}
	GetPositionOfFinale = function()
	{
		local entity = null;
		local entity_pos = Vector(0,0,0);
		local navtbl = {};
		local pos = Vector(0,0,0);
		local nums = 0;
		
		while((entity = FindByClassname(entity, "trigger_finale")))
		{
			navtbl.clear();
			entity_pos = entity.GetOrigin();
			entity_pos.z += 50.0;
			GetNavAreasInRadius(entity_pos, 250.0, navtbl);
			
			foreach(navArea in navtbl)
			{
				if(navArea.HasSpawnAttributes(64))//TERROR_NAV_FINALE
				{
					pos += navArea.GetCenter();
					nums++;
				}
			}		
			
			if(nums)
				break;
		}
		
		if(!nums)
		{
			while(entity = FindByClassname(entity, "func_button"))
			{
				navtbl.clear();
				entity_pos = entity.GetOrigin();
				entity_pos.z += 50.0;
				GetNavAreasInRadius(entity_pos, 250.0, navtbl);
				foreach(navArea in navtbl)
				{
					if(navArea.HasSpawnAttributes(64))//TERROR_NAV_FINALE
					{
						pos += navArea.GetCenter();
						nums++;
					}
				}
				
				if(nums)
					break;
			}
		}
		if(!nums)
		{
			navtbl.clear();
			GetAllAreas(navtbl);
			
			foreach(area in navtbl)
			{
				if(area.HasSpawnAttributes(64))//TERROR_NAV_FINALE
				{
					pos += area.GetCenter();
					nums++;
				}
			}
		}
		
		if(nums == 0)
			return null;
		
		pos = pos.Scale(1.0/nums);
		
		pos.z += 50.0;
		local navArea = GetNearestNavArea(pos, 1000.0, true, true);
		if(navArea != null)
			pos = navArea.FindRandomSpot();
		
		return pos;
	}
	GetPositionOfBattlefield = function()
	{
		local Areas = {};
		local pos = Vector(0.0,0.0,0.0);
		local nums = 0;
		
		GetAllAreas(Areas);
		
		foreach(area in Areas)
		{
			if(area.HasSpawnAttributes(256))//TERROR_NAV_BATTLEFIELD
			{
				pos += area.GetCenter();
				nums++;
			}
		}
		
		if(nums == 0)
			return null;
		
		pos = pos.Scale(1.0/nums);
		pos.z += 50.0;
		
		local navArea = GetNearestNavArea(pos, 1000, true, true);
		if(navArea != null)
			pos = navArea.FindRandomSpot();
		
		return pos;
	}
	GetPositionOfRescueVehicle = function()
	{
		if(!this.IsFinalMap())
			return null;
		
		local entity = null;
		local entity_pos = Vector(0,0,0);
		local pos = Vector(0,0,0);
		local nums = 0;
		local Areas = {};
		
		GetAllAreas(Areas);
		
		foreach(area in Areas)
		{
			if(area.HasSpawnAttributes(32768))//TERROR_NAV_RESCUE_VEHICLE
			{
				pos += area.GetCenter();
				nums++;
			}
		}
		
		if (!nums)
		{
			while ((entity = FindByClassname(entity, "trigger_escape")))
			{
				Areas.clear();
				entity_pos = entity.GetOrigin();
				entity_pos.z += 50.0;
				GetNavAreasInRadius(entity_pos, 250.0, Areas);
				
				foreach(navArea in Areas)
				{
					pos += navArea.GetCenter();
					nums++;
				}
				
				if(nums)
					break;
			}
		}
		
		if (!nums)
		{
			while (entity = FindByClassname(entity, "trigger_multiple"))
			{
				if(GetPropInt(entity, "m_iEntireTeam") != 2)
					continue;
				
				Areas.clear();
				entity_pos = entity.GetOrigin();
				entity_pos.z += 50.0;
				GetNavAreasInRadius(entity_pos, 250.0, Areas);
				foreach(navArea in Areas)
				{
					pos += navArea.GetCenter();
					nums++;
				}
				
				if(nums)
					break;
			}
		}
		
		if(nums == 0)
			return null;
		
		pos = pos.Scale(1.0/nums);
		
		pos.z += 50.0;
		local navArea = GetNearestNavArea(pos, 1000.0, true, true);
		if(navArea != null)
			pos = navArea.FindRandomSpot();
		
		return pos;
	}
	
	/*
		Time of Day
	*/
	GetTimeOfDay = function()
	{
		if(_World)
			return GetPropInt(_World, "m_iTimeOfDay");
		else
			return 0;
	}
	SetTimeOfDay = function (time)
	{
		if(_World)
			SetPropInt(_World, "m_iTimeOfDay", time.tointeger());
	}
	
	/*
		Weapon's property
	*/
	GetAmmoType = function(Weapon)
	{
		if(HasProp(Weapon, "m_iPrimaryAmmoType"))
			return GetPropInt(Weapon, "m_iPrimaryAmmoType");
		return -1;
	}
	GetReserveAmmo = function(Weapon, Player = null, AmmoType = -1)
	{
		if(Player == null)
			Player = Weapon.GetOwnerEntity();
		
		if(Player == null)
		{
			if(HasProp(Weapon, "m_iExtraPrimaryAmmo"))
				return GetPropInt(Weapon, "m_iExtraPrimaryAmmo");
		}
		else if(HasProp(Weapon, "m_iPrimaryAmmoType"))
		{
			if(AmmoType < 0)
				AmmoType = GetPropInt(Weapon, "m_iPrimaryAmmoType");
			
			if(AmmoType >= 0)
				return GetPropIntArray(Player, "m_iAmmo", AmmoType);
		}
		
		return 0;
	}
	GetUpgrade = function (Weapon)
	{
		if(HasProp(Weapon, "m_upgradeBitVec"))
			return GetPropInt(Weapon, "m_upgradeBitVec");
		return 0;
	}
	GetUpgradeAmmoLoaded = function (Weapon)
	{
		if(HasProp(Weapon, "m_nUpgradedPrimaryAmmoLoaded"))
			return GetPropInt(Weapon, "m_nUpgradedPrimaryAmmoLoaded");
		return 0;
	}
	GetSkin = function (Weapon)
	{
		if(HasProp(Weapon, "m_nSkin"))
			return GetPropInt(Weapon, "m_nSkin");
		return 0;
	}
	
	/*
		Taken from Left 4 Lib.
		https://github.com/smilz0/Left4Lib/blob/main/root/scripts/vscripts/left4lib_utils.nut#L1216
	*/
	GetMaxAmmo = function(Weapon, AmmoType = -1)
	{
		if(Weapon && AmmoType < 0)
			AmmoType = GetPropInt(Weapon, "m_iPrimaryAmmoType");
		
		switch (AmmoType)
		{
			case 1: // weapon_pistol
			case 2: // weapon_pistol_magnum
				return GetFloat("ammo_pistol_max").tointeger();
			case 3: // weapon_rifle_ak47, weapon_rifle, weapon_rifle_desert, weapon_rifle_sg552
				return GetFloat("ammo_assaultrifle_max").tointeger();
			case 4: // ???
				return GetFloat("ammo_minigun_max").tointeger();
			case 5: // weapon_smg_silenced, weapon_smg, weapon_smg_mp5
				return GetFloat("ammo_smg_max").tointeger();
			case 6: // weapon_rifle_m60
				return GetFloat("ammo_m60_max").tointeger();
			case 7: // weapon_pumpshotgun, weapon_shotgun_chrome
				return GetFloat("ammo_shotgun_max").tointeger();
			case 8: // weapon_shotgun_spas, weapon_autoshotgun
				return GetFloat("ammo_autoshotgun_max").tointeger();
			case 9: // weapon_hunting_rifle
				return GetFloat("ammo_huntingrifle_max").tointeger();
			case 10: // weapon_sniper_military, weapon_sniper_awp, weapon_sniper_scout
				return GetFloat("ammo_sniperrifle_max").tointeger();
			case 11: // ???
				return GetFloat("ammo_ammo_pack_max").tointeger();
			case 12: // weapon_pipe_bomb
				return GetFloat("ammo_pipebomb_max").tointeger();
			case 13: // weapon_molotov
				return GetFloat("ammo_molotov_max").tointeger();
			case 14: // weapon_vomitjar
				return GetFloat("ammo_vomitjar_max").tointeger();
			case 15: // weapon_pain_pills
				return GetFloat("ammo_painpills_max").tointeger();
			case 16: // weapon_first_aid_kit, weapon_defibrillator, weapon_upgradepack_incendiary, weapon_upgradepack_explosive
				return GetFloat("ammo_firstaid_max").tointeger();
			case 17: // weapon_grenade_launcher
				return GetFloat("ammo_grenadelauncher_max").tointeger();
			case 18: // weapon_adrenaline
				return GetFloat("ammo_adrenaline_max").tointeger();
			case 19: // weapon_chainsaw
				return GetFloat("ammo_chainsaw_max").tointeger();
			case 20: // weapon_fireworkcrate, weapon_oxygentank, weapon_propanetank, weapon_gascan
				return 0;// TODO?
			default:
				return 0;
		}
	}
	
	SetReserveAmmo = function(Weapon, value, Player = null, AmmoType = -1)
	{
		if(Player == null)
			Player = Weapon.GetOwnerEntity();
		
		if(Player == null)
		{
			if(HasProp(Weapon, "m_iExtraPrimaryAmmo"))
				SetPropInt(Weapon, "m_iExtraPrimaryAmmo", value);
		}
		else if(HasProp(Weapon, "m_iPrimaryAmmoType"))
		{
			if(AmmoType < 0)
				AmmoType = GetPropInt(Weapon, "m_iPrimaryAmmoType");
			
			if(AmmoType >= 0)
				SetPropIntArray(Player, "m_iAmmo", value, AmmoType);
		}
	}
	
	SetUpgrade = function (Weapon, value)
	{
		if(HasProp(Weapon, "m_upgradeBitVec"))
			SetPropInt(Weapon, "m_upgradeBitVec", value);
	}
	SetUpgradeAmmoLoaded = function (Weapon, value)
	{
		if(HasProp(Weapon, "m_nUpgradedPrimaryAmmoLoaded"))
			SetPropInt(Weapon, "m_nUpgradedPrimaryAmmoLoaded", value);
	}
	SetSkin = function (Weapon, value)
	{
		if(HasProp(Weapon, "m_nSkin"))
			SetPropInt(Weapon, "m_nSkin", value);
	}
	
	/*
		Owner entity
	*/
	GetOwner = function (Entity)
	{
		local Owner = Entity.GetOwnerEntity();//CBaseAbility, CBaseEntity, CParticleSystem, Infected
		if(Owner)
			return Owner;
		
		if (HasProp(Entity, "m_hOwner")) //CBaseCombatWeapon, CBaseViewModel, CTEClientProjectile
			Owner = GetPropEntity(Entity, "m_hOwner");
		if(Owner)
			return Owner;
		
		if (HasProp(Entity, "m_owner")) //CBaseAbility, CBaseMountedWeapon
			Owner = GetPropEntity(Entity, "m_owner");
		
		return Owner;
	}
	SetOwner = function (Entity, NewOwner)
	{
		if(HasProp(Entity, "m_hOwnerEntity"))
			SetPropEntity(Entity, "m_hOwnerEntity", NewOwner);
		
		if (HasProp(Entity, "m_hOwner"))
			SetPropEntity(Entity, "m_hOwner", NewOwner);
		
		if (HasProp(Entity, "m_owner"))
			SetPropEntity(Entity, "m_owner", NewOwner);
	}
	
	/*
		Drop weapon by classname and don't fire the weapon_drop events.
		Used for killing weapons.
		Prevents some scripts from killing dropped items and immediately spawning a new one.
	*/
	DropItemNoFireEvents = function (Player, Classname)
	{
		if(::GameEventCallbacks.rawin("weapon_drop"))
		{
			local events = clone(::GameEventCallbacks.weapon_drop);
			::GameEventCallbacks.weapon_drop.clear();
			
			Player.DropItem(Classname);
			
			::GameEventCallbacks.weapon_drop = events;
		}
		else
		{
			Player.DropItem(Classname);
		}
	}
	
	/*
		Drop weapon by slot number
	*/
	DropWeapon = function (Player, slot)
	{
		local Inv = {};
		GetInvTable(Player, Inv);
		
		switch(slot.tointeger())
		{
			case 0:
			{
				if(Inv.rawin("slot0"))
					Player.DropItem(Inv.slot0.GetClassname());
				break;
			}
			case 1:
			{
				if(Inv.rawin("slot1"))
					Player.DropItem(Inv.slot1.GetClassname());
				break;
			}
			case 2:
			{
				if(Inv.rawin("slot2"))
					Player.DropItem(Inv.slot2.GetClassname());
				break;
			}
			case 3:
			{
				if(Inv.rawin("slot3"))
					Player.DropItem(Inv.slot3.GetClassname());
				break;
			}
			case 4:
			{
				if(Inv.rawin("slot4"))
					Player.DropItem(Inv.slot4.GetClassname());
				break;
			}
			case 5:
			{
				if(Inv.rawin("slot5"))
					Player.DropItem(Inv.slot5.GetClassname());
				if(Inv.rawin("Held"))
					Player.DropItem(Inv.Held.GetClassname());
				break;
			}
		}
	}
	
	/*
		Get weapon handle by slot number
		null if doesn't exist
	*/
	
	GetPlayerWeaponSlot = function (player, slot)
	{
		local InvTable = {}
		GetInvTable(player, InvTable);
		
		local slotname = "slot" + slot.tostring();
		if(InvTable.rawin(slotname))
			return InvTable[slotname];
		return null;
	}
	
	/*
		Entity (Infected and Witch) on fire
	*/
	IsEntityOnFire = function(Entity)
	{
		return GetPropInt(Entity, "m_bIsBurning");
	}
	
	ExtinguishEntity = function (Entity)
	{
		if(GetPropInt(Entity, "m_bIsBurning"))
		{
			DoEntFire("!self", "IgniteLifetime", "0", 0.0, null, Entity);
			SetPropInt(Entity, "m_bIsBurning", 0);
		}
	}
	
	/*
		Dying and black and white.
	*/
	//Deprecated.
	IsLastStrike = function (player)
	{
		return player.IsOnThirdStrike();
		//return (this.GetReviveCount(player) >= this.GetMaxIncapCount());
	}
	
	SetLastStrikeEffect = function (player, value = 0)
	{
		SetPropInt(player, "m_bIsOnThirdStrike", value);
	}
	
	IsGoingToDie = function (player)
	{
		return GetPropInt(player, "m_isGoingToDie");
	}
	
	SetIsGoingToDie = function (player, value = 0)
	{
		SetPropInt(player, "m_isGoingToDie", value);
	}
	
	/*
		Steam ID check
	*/
	IsIDInList = function (player, list)
	{
		if (IsPlayerABot(player))
			return false;
		
		local steamid = player.GetNetworkIDString();
		if (!steamid)
			return false;

		if (steamid in list)
			return true;
		return false;
	}
	
	/*
		Trace line
		Some of them the same as VSLib
	*/
	//                                            TRACE_MASK_SHOT
	GetLookingPosition = function (player, mask = 1174421507, dist_max = 999999.9)
	{
		local start = player.EyePosition();
		local forward = player.EyeAngles().Forward();
		
		local trace = 
		{
			start = start
			end = start + forward.Scale(dist_max)
			ignore = player
			mask = mask
		}
		
		if(TraceLine(trace))
		{
			if("pos" in trace)
				return trace.pos;
		}
		
		return start;
	}
	
	//                                          TRACE_MASK_VISIBLE_AND_NPCS
	GetLookingEntity = function (player, mask = 33579137, dist_max = 999999.9)
	{
		local start = player.EyePosition();
		local forward = player.EyeAngles().Forward();
		
		local trace = 
		{
			start = start
			end = start + forward.Scale(dist_max)
			ignore = player
			mask = mask
		}
		
		if(TraceLine(trace))
		{
			if(trace.hit && trace.enthit != _World)
				return trace.enthit;
		}
		
		return null;
	}
	
	GetLookingEntityEx = function(player, check_names = ["player", "infected", "witch", "weapon*", "upgrade*", "prop*"], dist_max = 96.0, dot_min = 0.87)
	{
		local pos_player = player.GetOrigin();
		local pos_eye = player.EyePosition();
		local forward = player.EyeAngles().Forward();
		
		local trace = 
		{
			start = pos_eye
			end = pos_eye + forward.Scale(dist_max)
			ignore = player
			mask = -1 //TRACE_MASK_ALL
		}
		
		if(TraceLine(trace))
		{
			if(trace.hit && trace.enthit != _World)
			{
				local classname = trace.enthit.GetClassname();
				local is_match;
				
				foreach(i, name in check_names)
				{
					is_match = true;
					
					for(local j = 0; j < name.len(); j++)
					{
						if(name[j] == '*')
							break;
						
						if(!(j in classname) || classname[j] != name[j])
						{
							is_match = false;
							break;
						}
					}
					
					if(is_match)
						return trace.enthit;
				}
			}
		}
		
		local ents = [];
		local ent;
		foreach(i, name in check_names)
		{
			ent = null;
			while(ent = FindByClassnameWithin(ent, name, pos_player, dist_max))
			{
				ents.append(ent);
			}
		}
		
		local best = null;
		local best_dot = -1.0;
		
		local pos_ent, dir, dist, dot;
		
		foreach(i, e in ents)
		{
			pos_ent = e.GetCenter();
			dir = pos_ent - pos_eye;
			dir.Norm();
			dist = dir.Length();
			
			if(dist <= 0.0001)
				continue;
			
			dot = forward.Dot(dir);
			
			if(dot >= dot_min && dot > best_dot)
			{
				best_dot = dot;
				best = e;
			}
		}
		
		if(!best)
			return null;
		
		trace = 
		{
			start = pos_eye
			end = best.GetCenter()
			ignore = player
			mask = -1 //TRACE_MASK_ALL
		}
		
		if(TraceLine(trace))
		{
			if(trace.hit && trace.enthit == best)
				return best;
			
			if("fraction" in trace && trace.fraction >= 0.99)
				return best;
		}
		
		return null;
	}
	
	//                                         TRACE_MASK_SHOT
	GetPositionBelow = function(entity, mask = 1174421507, dist_max = 999999.9)
	{
		local start = entity.GetOrigin();
		
		local trace = 
		{
			start = start
			end = start + Vector(0, 0, -dist_max)
			ignore = entity
			mask = mask
		}
		
		if(TraceLine(trace))
		{
			if("pos" in trace)
				return trace.pos;
		}
		
		return start;
	}
	
	//                                                             TRACE_MASK_SHOT
	GetPositionBelowPosition = function(Pos, ignore = null, mask = 1174421507, dist_max = 999999.9)
	{
		local trace = 
		{
			start = Pos
			end = Pos + Vector(0, 0, -dist_max)
			ignore = ignore
			mask = mask
		}
		
		if(TraceLine(trace))
		{
			if("pos" in trace)
				return trace.pos;
		}
		
		return Pos;
	}
	//                                                                 TRACE_MASK_SHOT
	CanTraceToOtherEntity = function(entity, other, height = 5, mask = 1174421507)
	{
		//add 5 to z-axis so it doesn't collide with level ground
		local offset = Vector(0, 0, height);
		local start = entity.GetOrigin() + offset;
		local end = other.GetOrigin() + offset;
		
		local trace = 
		{
			start = start
			end = end
			ignore = entity
			mask = mask
		}
		
		if(TraceLine(trace))
		{
			if(trace.hit && trace.enthit == other)
				return true;
		}
		
		if("fraction" in trace && trace.fraction >= 0.99)
			return true;
		
		return false;
	}
	
	//                                                MASK_NPCWORLDSTATIC
	CanTraceToPosition = function(entity, end, mask = 131083)
	{
		local start;
		if(entity.IsPlayer())
			start = entity.EyePosition();
		else
			start = entity.GetOrigin();
		
		local trace = 
		{
			start = start
			end = end
			ignore = entity
			mask = mask
		}
		
		if(TraceLine(trace))
		{
			if("fraction" in trace && trace.fraction >= 0.99)
				return true;
		}
		
		return false;
	}
	
	//                                                                  TRACE_MASK_SHOT
	CanSeeOtherEntity = function (player, other, allowed = 0.99, mask = 1174421507)
	{
		local start = player.EyePosition();
		local end = other.GetCenter();
		
		local trace = 
		{
			start = start
			end = end
			ignore = player
			mask = mask 
		}
		
		if(TraceLine(trace))
		{
			if(trace.hit && trace.enthit == other)
				return true;
			
			if("fraction" in trace && trace.fraction >= allowed)
				return true;
		}
		
		return false;
	}
	
	/*
		TraceLine Extension
		Inputs:
		Type			Name		Description
		Vector			start		Global vector where to start the trace.
		Vector			end			Global vector where to end the trace.
		int				mask		Optional collision type bitmask. Masks: TRACE_MASK_VISIBLE_AND_NPCS (default), TRACE_MASK_ALL, TRACE_MASK_VISION, TRACE_MASK_SHOT, TRACE_MASK_PLAYER_SOLID.
		CBaseEntity		ignore		Optional entity to ignore when the first tracing.
		function		filter		Filter function to selectively ignore entities. Should return true to include the entity in the trace, false to ignore it.
		
		Outputs:
		Type			Name		Description
		Vector			pos			World space vector where the trace hit.
		float			fraction	Fraction from the start to end where the trace hit.
		bool			hit			Whether the trace hit something. Always present.
		CBaseEntity		enthit		Handle of the entity the trace hit.
		bool			startsolid	Whether the trace started inside something. (Note: This parameter is not set if it is false)
	*/
	TraceLineEx = function(trace, _recursion = 0, _real_start = null)
	{
		if(_recursion > 100)
			return false;
			
		if (!TraceLine(trace))
			return false;
		
		if(trace.hit && !trace.filter(trace.enthit))
		{
			if(_real_start == null)
				_real_start = trace.start;
			
			local dir = trace.end - trace.start;
			local length = dir.Length();
			if(length > 0.0)
				trace.start = trace.pos + dir.Scale(1.0/length);
			else
				return false;
			
			trace.ignore <- trace.enthit;
			
			return this.TraceLineEx(trace, _recursion + 1, _real_start);
		}
		
		if(_recursion > 0)
		{
			local denominator = (_real_start - trace.end).Length();
			if(denominator <= 0.0)
				trace.fraction = 1.0;
			else
				trace.fraction = (_real_start - trace.pos).Length() / denominator;
		}
		
		return true;
	}
	
	SpawnBotTank = function(pos, ang = QAngle(0,0,0), bypass = true)
	{
		if(!pos)
			return false;
		if(!ang)
			ang = QAngle(0,0,0);
		
		local ent = SpawnEntityFromTable("info_zombie_spawn", {origin = pos, angles = ang.ToKVString(), population = "tank", offer_tank = 0});
		if(!ent)
			return;
		
		if(bypass)
		{
			if(!ent.ValidateScriptScope())
				return;
			
			DoEntFire("!self", "RunScriptCode", @"
			local DOTable = DirectorScript.GetDirectorOptions();
			this.cm_TankLimit <- DOTable.rawin(""cm_TankLimit"") ? DOTable.cm_TankLimit : null;
			DOTable.cm_TankLimit <- 111;
			this.TankLimit <- DOTable.rawin(""TankLimit"") ? DOTable.TankLimit : null;
			DOTable.TankLimit <- 111;", 0.0, null, ent);
			
			DoEntFire("!self", "SpawnZombie", "", 0.0, null, ent);
			
			DoEntFire("!self", "RunScriptCode", @"
			local DOTable = DirectorScript.GetDirectorOptions();
			if(DOTable.rawin(""cm_TankLimit"") && DOTable.cm_TankLimit == 111)
			{
				if (this.cm_TankLimit == null)
					delete DOTable.cm_TankLimit;
				else
					DOTable.cm_TankLimit = this.cm_TankLimit;
			}
			
			if(DOTable.rawin(""TankLimit"") && DOTable.TankLimit == 111)
			{
				if (this.TankLimit == null)
					delete DOTable.TankLimit;
				else
					DOTable.TankLimit = this.TankLimit;
			}", 0.0, null, ent);
			
			DoEntFire("!self", "Kill", "", 0.01, null, ent);
		}
		else
		{
			DoEntFire("!self", "SpawnZombie", "", 0.0, null, ent);
			DoEntFire("!self", "Kill", "", 0.01, null, ent);
		}
		
		return true;
	}
	
	/*
		Suggest using ZSpawn in combination with @ForceWitchAttack().
	*/
	SpawnStartledWitch = function(pos, victim = null, bride = false, ang = QAngle(0,0,0), bypass = true)
	{
		if(!pos)
			return false;
		if(!ang)
			ang = QAngle(0,0,0);
		
		local ent = null;
		if(bride)
		{
			if(!IsModelPrecached("models/infected/witch_bride.mdl"))
				PrecacheModel("models/infected/witch_bride.mdl");
			
			ent = SpawnEntityFromTable("info_zombie_spawn", {origin = pos, angles = ang.ToKVString(), population = "witch_bride", offer_tank = 0});
		}
		else
			ent = SpawnEntityFromTable("info_zombie_spawn", {origin = pos, angles = ang.ToKVString(), population = "witch", offer_tank = 0});
		
		if(!ent)
			return;
		
		
		if(bypass)
		{
			if(!ent.ValidateScriptScope())
				return;
			
			DoEntFire("!self", "RunScriptCode", @"
			local DOTable = DirectorScript.GetDirectorOptions();
			this.cm_WitchLimit <- DOTable.rawin(""cm_WitchLimit"") ? DOTable.cm_WitchLimit : null;
			DOTable.cm_WitchLimit <- 111;
			this.WitchLimit <- DOTable.rawin(""WitchLimit"") ? DOTable.WitchLimit : null;
			DOTable.WitchLimit <- 111;", 0.0, null, ent);
			
			DoEntFire("!self", "SpawnZombie", "", 0.0, null, ent);
			DoEntFire("!self", "StartleZombie", "!activator", 0.0, victim, ent);
			
			DoEntFire("!self", "RunScriptCode", @"
			local DOTable = DirectorScript.GetDirectorOptions();
			if(DOTable.rawin(""cm_WitchLimit"") && DOTable.cm_WitchLimit == 111)
			{
				if (this.cm_WitchLimit == null)
					delete DOTable.cm_WitchLimit;
				else
					DOTable.cm_WitchLimit = this.cm_WitchLimit;
			}
			
			if(DOTable.rawin(""WitchLimit"") && DOTable.WitchLimit == 111)
			{
				if (this.WitchLimit == null)
					delete DOTable.WitchLimit;
				else
					DOTable.WitchLimit = this.WitchLimit;
			}", 0.0, null, ent);
			
			DoEntFire("!self", "Kill", "", 0.01, null, ent);
		}
		else
		{
			DoEntFire("!self", "SpawnZombie", "", 0.0, null, ent);
			DoEntFire("!self", "StartleZombie", "!activator", 0.0, victim, ent);
			DoEntFire("!self", "Kill", "", 0.01, null, ent);
		}
		
		return true;
	}
	
	SpawnZombie = function(typ, pos = null, ang = null, offertank = true, bypass = true, harasser = null)
	{
		if(typ == 11 && !IsModelPrecached("models/infected/witch_bride.mdl"))
			PrecacheModel("models/infected/witch_bride.mdl");
		
		if(!offertank && typ == 8)
			return this.SpawnBotTank(pos, ang, bypass);
		
		if(harasser && (typ == 7 || typ == 11))
			return this.SpawnStartledWitch(pos, harasser, typ == 11, ang, bypass);
		
		local tbl = {type = typ};
			
		if(pos != null)
			tbl.pos <- pos;
		if(ang != null)
			tbl.ang <- ang;
		
		local ret;
			
		if(bypass)
		{
			local DOTable = DirectorScript.GetDirectorOptions();
			
			switch (typ)
			{
				case 1: case 2: case 3: case 4: case 5: case 6:
				{
					local cm_maxsi = DOTable.rawin("cm_MaxSpecials") ? DOTable.cm_MaxSpecials : null;
					DOTable.cm_MaxSpecials <- 111;
					local maxsi = DOTable.rawin("MaxSpecials") ? DOTable.MaxSpecials : null;
					DOTable.MaxSpecials <- 111;
					
					ret = ZSpawn(tbl);
					
					if(DOTable.rawin("cm_MaxSpecials") && DOTable.cm_MaxSpecials == 111)
					{
						if (cm_maxsi == null)
							delete DOTable.cm_MaxSpecials;
						else
							DOTable.cm_MaxSpecials = cm_maxsi;
					}
					
					if(DOTable.rawin("MaxSpecials") && DOTable.MaxSpecials == 111)
					{
						if (maxsi == null)
							delete DOTable.MaxSpecials;
						else
							DOTable.MaxSpecials = maxsi;
					}
					
					break;
				}
				case 7: case 11:
				{
					local cm_lim = DOTable.rawin("cm_WitchLimit") ? DOTable.cm_WitchLimit : null;
					DOTable.cm_WitchLimit <- 111;
					local lim = DOTable.rawin("WitchLimit") ? DOTable.WitchLimit : null;
					DOTable.WitchLimit <- 111;
					
					ret = ZSpawn(tbl);
					
					if(DOTable.rawin("cm_WitchLimit") && DOTable.cm_WitchLimit == 111)
					{
						if (cm_lim == null)
							delete DOTable.cm_WitchLimit;
						else
							DOTable.cm_WitchLimit = cm_lim;
					}
					
					if(DOTable.rawin("WitchLimit") && DOTable.WitchLimit == 111)
					{
						if (lim == null)
							delete DOTable.WitchLimit;
						else
							DOTable.WitchLimit = lim;
					}
					
					break;
				}
				case 8:
				{
					local cm_lim = DOTable.rawin("cm_TankLimit") ? DOTable.cm_TankLimit : null;
					DOTable.cm_TankLimit <- 111;
					local lim = DOTable.rawin("TankLimit") ? DOTable.cm_TankLimit : null;
					DOTable.TankLimit <- 111;
					
					ret = ZSpawn(tbl);
					
					if(DOTable.rawin("cm_TankLimit") && DOTable.cm_TankLimit == 111)
					{
						if (cm_lim == null)
							delete DOTable.cm_TankLimit;
						else
							DOTable.cm_TankLimit = cm_lim;
					}
					
					if(DOTable.rawin("TankLimit") && DOTable.TankLimit == 111)
					{
						if (lim == null)
							delete DOTable.TankLimit;
						else
							DOTable.TankLimit = lim;
					}
					
					break;
				}
			}
		}
		else
		{
			ret = ZSpawn(tbl);
		}
		
		return ret;
	}
	
	/*
		Spawn a special infected (excluding tank).
		Return the player instance on success, null otherwise.
	*/
	SpawnSpecial = function(type, pos = null, ang = null, bypass = true, init_condition = null)
	{
		if(type < 1)
			return null;
		else if(type > 6)
			return null;
		
		local tbl = {type = type};
			
		if(pos != null)
			tbl.pos <- pos;
		if(ang != null)
			tbl.ang <- ang;
		
		local infhumans = [];
		foreach(inf in this.GetHumanInfecteds())
		{
			if(inf.IsDead() || inf.IsDying() || inf.IsGhost())
			{
				infhumans.append(inf);
			}
		}
		
		local player = init_condition;
		local last_player = init_condition;
		while(player = FindByClassname(player, "player"))
			last_player = player;
		
		local ret;
		
		if(bypass)
		{
			local DOTable = DirectorScript.GetDirectorOptions();
			
			local cm_maxsi = DOTable.rawin("cm_MaxSpecials") ? DOTable.cm_MaxSpecials : null;
			DOTable.cm_MaxSpecials <- 111;
			local maxsi = DOTable.rawin("MaxSpecials") ? DOTable.MaxSpecials : null;
			DOTable.MaxSpecials <- 111;
			
			ret = ZSpawn(tbl);
			
			if(DOTable.rawin("cm_MaxSpecials") && DOTable.cm_MaxSpecials == 111)
			{
				if (cm_maxsi == null)
					delete DOTable.cm_MaxSpecials;
				else
					DOTable.cm_MaxSpecials = cm_maxsi;
			}
			
			if(DOTable.rawin("MaxSpecials") && DOTable.MaxSpecials == 111)
			{
				if (maxsi == null)
					delete DOTable.MaxSpecials;
				else
					DOTable.MaxSpecials = maxsi;
			}
		}
		else
		{
			ret = ZSpawn(tbl);
		}
		
		if(ret)
		{
			player = FindByClassname(last_player, "player");
			if(player)
			{
				return player;
			}
			else
			{
				local idx;
				foreach(inf in this.GetHumanInfecteds())
				{
					if(inf.IsDead() || inf.IsDying() || inf.IsGhost())
					{
						idx = infhumans.find(inf);
						if(idx != null)
							infhumans.remove(idx);
					}
				}
				
				if(0 in infhumans)
					return infhumans[0];
			}
		}
		
		return null;
	}
	
	/*
		Spawn a tank.
		Return the player instance on success, null otherwise.
	*/
	SpawnTank = function(pos = null, ang = null, bypass = true, init_condition = null)
	{
		local tbl = {type = 8};
			
		if(pos != null)
			tbl.pos <- pos;
		if(ang != null)
			tbl.ang <- ang;
		
		local infhumans = [];
		foreach(inf in this.GetHumanInfecteds())
		{
			if(inf.IsDead() || inf.IsDying() || inf.IsGhost())
			{
				infhumans.append(inf);
			}
		}
		
		local player = init_condition;
		local last_player = init_condition;
		while(player = FindByClassname(player, "player"))
			last_player = player;
		
		local ret;
		
		if(bypass)
		{
			local DOTable = DirectorScript.GetDirectorOptions();
			
			local cm_lim = DOTable.rawin("cm_TankLimit") ? DOTable.cm_TankLimit : null;
			DOTable.cm_TankLimit <- 111;
			local lim = DOTable.rawin("TankLimit") ? DOTable.cm_TankLimit : null;
			DOTable.TankLimit <- 111;
			
			ret = ZSpawn(tbl);
			
			if(DOTable.rawin("cm_TankLimit") && DOTable.cm_TankLimit == 111)
			{
				if (cm_lim == null)
					delete DOTable.cm_TankLimit;
				else
					DOTable.cm_TankLimit = cm_lim;
			}
			
			if(DOTable.rawin("TankLimit") && DOTable.TankLimit == 111)
			{
				if (lim == null)
					delete DOTable.TankLimit;
				else
					DOTable.TankLimit = lim;
			}
		}
		else
		{
			ret = ZSpawn(tbl);
		}
		
		if(ret)
		{
			player = FindByClassname(last_player, "player");
			if(player)
			{
				return player;
			}
			else
			{
				local idx;
				foreach(inf in this.GetHumanInfecteds())
				{
					if(inf.IsDead() || inf.IsDying() || inf.IsGhost())
					{
						idx = infhumans.find(inf);
						if(idx != null)
							infhumans.remove(idx);
					}
				}
				
				if(0 in infhumans)
					return infhumans[0];
			}
		}
		
		return null;
	}
	
	/*
		Spawn a witch.
		Return the witch instance on success, null otherwise.
	*/
	SpawnWitch = function(pos = null, ang = null, bypass = true, init_condition = null)
	{
		local tbl = {type = 7};
			
		if(pos != null)
			tbl.pos <- pos;
		if(ang != null)
			tbl.ang <- ang;
		
		local witch = init_condition;
		local last_witch = init_condition;
		while(witch = FindByClassname(witch, "witch"))
			last_witch = witch;
		
		local ret;
		
		if(bypass)
		{
			local DOTable = DirectorScript.GetDirectorOptions();
			
			local cm_lim = DOTable.rawin("cm_WitchLimit") ? DOTable.cm_WitchLimit : null;
			DOTable.cm_WitchLimit <- 111;
			local lim = DOTable.rawin("WitchLimit") ? DOTable.WitchLimit : null;
			DOTable.WitchLimit <- 111;
			
			ret = ZSpawn(tbl);
			
			if(DOTable.rawin("cm_WitchLimit") && DOTable.cm_WitchLimit == 111)
			{
				if (cm_lim == null)
					delete DOTable.cm_WitchLimit;
				else
					DOTable.cm_WitchLimit = cm_lim;
			}
			
			if(DOTable.rawin("WitchLimit") && DOTable.WitchLimit == 111)
			{
				if (lim == null)
					delete DOTable.WitchLimit;
				else
					DOTable.WitchLimit = lim;
			}
		}
		else
		{
			ret = ZSpawn(tbl);
		}
		
		if(ret)
			return FindByClassname(last_witch, "witch");
		return null;
	}
	
	/*
		Spawn a witch bride.
		Return the witch bride instance on success, null otherwise.
	*/
	SpawnWitchBride = function(pos = null, ang = null, bypass = true, init_condition = null)
	{
		if(!IsModelPrecached("models/infected/witch_bride.mdl"))
			PrecacheModel("models/infected/witch_bride.mdl");
		
		local tbl = {type = 11};
			
		if(pos != null)
			tbl.pos <- pos;
		if(ang != null)
			tbl.ang <- ang;
		
		local witch = init_condition;
		local last_witch = init_condition;
		while(witch = FindByClassname(witch, "witch"))
			last_witch = witch;
		
		local ret;
		
		if(bypass)
		{
			local DOTable = DirectorScript.GetDirectorOptions();
			
			local cm_lim = DOTable.rawin("cm_WitchLimit") ? DOTable.cm_WitchLimit : null;
			DOTable.cm_WitchLimit <- 111;
			local lim = DOTable.rawin("WitchLimit") ? DOTable.WitchLimit : null;
			DOTable.WitchLimit <- 111;
			
			ret = ZSpawn(tbl);
			
			if(DOTable.rawin("cm_WitchLimit") && DOTable.cm_WitchLimit == 111)
			{
				if (cm_lim == null)
					delete DOTable.cm_WitchLimit;
				else
					DOTable.cm_WitchLimit = cm_lim;
			}
			
			if(DOTable.rawin("WitchLimit") && DOTable.WitchLimit == 111)
			{
				if (lim == null)
					delete DOTable.WitchLimit;
				else
					DOTable.WitchLimit = lim;
			}
		}
		else
		{
			ret = ZSpawn(tbl);
		}
		
		if(ret)
			return FindByClassname(last_witch, "witch");
		return null;
	}
	
	/*
		Spawn a molotov projectile.
		Return the molotov projectile instance on success, null otherwise.
	*/
	SpawnMolotovPrj = function(pos, init_condition = null)
	{
		local prj = init_condition;
		local last_prj = init_condition;
		while(prj = FindByClassname(prj, "molotov_projectile"))
			last_prj = prj;
		
		DropFire(pos);
		
		return FindByClassname(last_prj, "molotov_projectile");
	}
	
	/*
		Spawn a spitter projectile.
		Return the spitter projectile instance on success, null otherwise.
	*/
	SpawnSpitterPrj = function(pos, init_condition = null)
	{
		local prj = init_condition;
		local last_prj = init_condition;
		while(prj = FindByClassname(prj, "spitter_projectile"))
			last_prj = prj;
		
		DropSpit(pos);
		
		return FindByClassname(last_prj, "spitter_projectile");
	}
	
	GetSurvivorDeathModel = function(player)
	{
		local character = GetPropInt(player, "m_survivorCharacter");
		local ent = null;
		while(ent = FindByClassname(ent, "survivor_death_model"))
		{
			if (GetPropInt(ent, "m_nCharacterType") == character)
				return ent;
		}
		
		return null;
	}
	
	VectorFromQAngle = function(angles, radius = 1.0)
	{
		/*
		local yaw = angles.Yaw()*0.01745329252;
		local pitch = -angles.Pitch()*0.01745329252;
		
		local x = radius * cos(yaw) * cos(pitch);
		local y = radius * sin(yaw) * cos(pitch);
		local z = radius * sin(pitch);
		
		return Vector(x, y, z);
		*/
		return angles.Forward() * radius;
	}
	
	QAngleFromVector = function(vector)
	{
		local x = vector.x;
		local y = vector.y;
		local z = vector.z;
		
		local pitch = -atan2(z, sqrt(x*x + y*y)) * 57.295779513;
		local yaw = atan2(y, x) * 57.295779513;
		
		return QAngle(pitch, yaw, 0.0);
	}
	
	KnockBackEntity = function (entity, ang = null, dir = null, force = 800.0, z_min = 270.0)
	{
		local vel;
		if(dir != null)
		{
			dir.Norm();
			vel = dir.Scale(force);
		}
		else if(ang != null)
		{
			ang.x = 340.0;
			vel = ang.Forward() * force;
		}
		else
		{
			vel = entity.GetForwardVector().Scale(force);
		}
		
		if(vel.z < z_min)
			vel.z = z_min;
		
		entity.ApplyAbsVelocityImpulse(vel);
	}
	
	Normalize = function (vec)
	{
		local v = Vector(vec.x, vec.y, vec.z);
		v.Norm();
		return v;
	}
	
	DotProduct = function (vec1, vec2)
	{
		return vec1.Dot(vec2);
	}
	
	DotProduct2D = function (vec1, vec2)
	{
		return vec1.x*vec2.x + vec1.y*vec2.y;
	}
	
	GetCosBetween = function (vec1, vec2)
	{
		local len = vec1.Length() * vec2.Length();
		if(len <= 0.0)
			return 1.0;
		
		return vec1.Dot(vec2)/len;
	}
	
	GetCosBetween2D = function (vec1, vec2)
	{
		local v1 = Vector(vec1.x, vec1.y, 0.0);
		local v2 = Vector(vec2.x, vec2.y, 0.0);
		
		local len = v1.Length() * v2.Length();
		if(len <= 0.0)
			return 1.0;
		
		return v1.Dot(v2)/len;
	}
	
	GetCosSqrBetween = function (vec1, vec2)
	{
		local len = vec1.LengthSqr() * vec2.LengthSqr();
		if(len <= 0.0)
			return 1.0;
		
		local dot = vec1.Dot(vec2);
		
		return dot*dot/len;
	}
	
	GetCosSqrBetween2D = function (vec1, vec2)
	{
		local v1 = Vector(vec1.x, vec1.y, 0.0);
		local v2 = Vector(vec2.x, vec2.y, 0.0);
		
		local len = v1.LengthSqr() * v2.LengthSqr();
		if(len <= 0.0)
			return 1.0;
		
		local dot = v1.Dot(v2);
		
		return dot*dot/len;
	}
	
	GetAngleBetween = function (vec1, vec2)
	{
		return acos(this.GetCosBetween(vec1, vec2));
	}
	
	GetAngleBetween2D = function (vec1, vec2)
	{
		return acos(this.GetCosBetween2D(vec1, vec2));
	}
	
	GetColor24 = function(colorR, colorG, colorB)
	{
		return colorR | (colorG << 8) | (colorB << 16);
	}
	
	GetColorRGB = function(color24)
	{
		local ret = 
		{
			r = color32 & 255
			g = (color32 >> 8) & 255
			b = (color32 >> 16) & 255
		}
		return ret;
	}
	
	GetColor32 = function(colorR, colorG, colorB, colorA = 255)
	{
		return colorR | (colorG << 8) | (colorB << 16) | (colorA << 24);
	}
	
	GetColorRGBA = function(color32)
	{
		local ret = 
		{
			r = color32 & 255
			g = (color32 >> 8) & 255
			b = (color32 >> 16) & 255
			a = (color32 >> 24) & 255
		}
		return ret;
	}
	
	SetEntityColorString = function (ent, color_str = "255 255 255", delay = 0.0)
	{
		DoEntFire("!self", "Color", color_str, delay, null, ent);
	}
	
	SetEntityColor = function (ent, colorR, colorG, colorB, colorA = -1)
	{
		if(colorA >= 0)
		{
			colorA = colorA.tofloat() / 255.0;
			
			colorR = (colorR * colorA).tointeger()
			colorG = (colorG * colorA).tointeger()
			colorB = (colorB * colorA).tointeger()
			
			if(colorR > 255)
				colorR = 255;
			if(colorG > 255)
				colorG = 255;
			if(colorB > 255)
				colorB = 255;
		}
		
		SetPropInt(ent, "m_clrRender", colorR | (colorG << 8) | (colorB << 16));
	}
	
	SetEntityColor24 = function (ent, color)
	{
		SetPropInt(ent, "m_clrRender", color);
	}
	
	/*
		@SetEntityGlow(ent) to disable glowing.
		
		m_Glow.m_iGlowType:
		0 = GlowType_None
		1 = GlowType_OnUse
		2 = GlowType_OnLookAt
		3 = GlowType_Constant
	*/
	SetEntityGlow = function (ent, glowtype = 0, range = 0, minRange = 0, color = 0, flashing = 0)
	{
		SetPropInt(ent, "m_Glow.m_iGlowType", glowtype);
		SetPropInt(ent, "m_Glow.m_nGlowRange", range);
		SetPropInt(ent, "m_Glow.m_nGlowRangeMin", minRange);
		SetPropInt(ent, "m_Glow.m_glowColorOverride", color);
		SetPropInt(ent, "m_Glow.m_bFlashing", flashing);
	}
	
	//Deprecated, use @ForceWitchAttack() instead.
	ForceWitchAttackSurvivor = function (Witch, Target)
	{
		this.ForceWitchAttack(Witch, Target, Target ? Target.IsPlayer() : false);
	}
	
	/*
		Force witch to attack player or infected.
		No work if witch has spawned in less than 0.2 seconds.
		To reset witch, use @ForceWitchAttack(witch, null)
		To force witch to retreat, use @ForceWitchAttack(witch, Entities.First())
			(No work if she's on fire)
	*/
	
	ForceWitchAttack = function (Witch, Target, IsPlayer = true)
	{
		if(GetPropInt(Witch, "m_lifeState") != 0)
		{
			return;
		}
		
		if(!Target)
		{
			SetPropFloat(Witch, "m_rage", 0.0);
			SetPropFloat(Witch, "m_wanderrage", 0.0);
			SetPropEntity(Witch, "m_clientLookatTarget", null);
			CommandABot({bot = Witch, cmd = 3}); //BOT_CMD_RESET
			return;
		}
		if(Target != _World)
		{
			if(IsPlayer && (Target.IsDead() || Target.IsDying()) || (!IsPlayer && GetPropInt(Target, "m_lifeState") != 0))
			{
				Target = _World;
			}
		}
		
		local time = GetPropInt(_World, "m_iTimeOfDay");
		
		SetPropInt(_World, "m_iTimeOfDay", 0);
		
		SetPropFloat(Witch, "m_rage", 0.0);
		SetPropFloat(Witch, "m_wanderrage", 0.0);
		CommandABot({bot = Witch, cmd = 3}); //BOT_CMD_RESET
		
		SetPropInt(_World, "m_iTimeOfDay", time);
		
		this.RequestFrame(function()
		{
			if(activator && GetPropInt(self, "m_lifeState") == 0)
			{
				SetPropFloat(self, "m_rage", 1.0);
				SetPropFloat(self, "m_wanderrage", 1.0);
				CommandABot({bot = self, cmd = 0, target = activator}); //BOT_CMD_ATTACK
			}
		}, null, Witch, Target);
	}
	
	/*
		Respawn survivor, works even without body.
		Spawning with 50 health.
		(not guaranteed 100%)
	*/
	RespawnSurvivor = function(Player, pos = Vector(0,0,0), noreturntime = false)
	{
		if(this.IsPlayerAlive(Player))
			return;
		
		DoEntFire("!self", "CancelCurrentScene", "", 0.01, null, Player);
		
		if(noreturntime)
		{
			local ret_time = GetFloat("defibrillator_return_to_life_time");
			SetValue("defibrillator_return_to_life_time", 0.0);
			Player.ReviveByDefib();
			SetValue("defibrillator_return_to_life_time", ret_time);
			
			if(this.IsPlayerAlive(Player))
				return;
			
			local modelname = Player.GetModelName();
			if(modelname != null)
			{
				if(!IsModelPrecached(modelname))
					PrecacheModel(modelname);
			}
			
			local deathModel = SpawnEntityFromTable("survivor_death_model", {origin = pos, angles = Vector(0,0,0)});
			if(!deathModel)
				return;
			
			SetPropInt(deathModel, "m_nCharacterType", GetPropInt(Player, "m_survivorCharacter"));
			
			SetValue("defibrillator_return_to_life_time", 0.0);
			Player.ReviveByDefib();
			SetValue("defibrillator_return_to_life_time", ret_time);
		}
		else
		{
			Player.ReviveByDefib();
		
			if(this.IsPlayerAlive(Player))
				return;
			
			local modelname = Player.GetModelName();
			if(modelname != null)
			{
				if(!IsModelPrecached(modelname))
					PrecacheModel(modelname);
			}
			
			local deathModel = SpawnEntityFromTable("survivor_death_model", {origin = pos, angles = Vector(0,0,0)});
			if(!deathModel)
				return;
			
			SetPropInt(deathModel, "m_nCharacterType", GetPropInt(Player, "m_survivorCharacter"));
			
			Player.ReviveByDefib();
		}
	}
	
	/*
		Respawn survivor by forcibly rescuing, works even without body.
		Spawning with 50 health.
		Require 1 tick time to respawn.
	*/
	RescueSurvivor = function(Player, pos = Vector(0,0,0), clear_inv = false, speak = true)
	{
		if(this.IsPlayerAlive(Player))
			return;
		
		local modelname = Player.GetModelName();
		if(modelname != null)
		{
			if(!IsModelPrecached(modelname))
				PrecacheModel(modelname);
		}
		
		local ent = SpawnEntityFromTable("info_survivor_rescue", {origin = pos});
		if(!ent)
			return;
		
		SetPropEntity(ent, "m_survivor", Player);
		
		DoEntFire("!self", "Rescue", "", 0.0, null, ent);
		DoEntFire("!self", "Kill", "", 0.0, null, ent);
		
		if(clear_inv)
			DoEntFire("!self", "RunScriptCode", "local inv = {}; GetInvTable(self, inv);foreach(s, w in inv){::HelperLib.DropItemNoFireEvents(self, w.GetClassname());w.Kill();}", 0.01, null, Player);
		
		if(!speak)
			DoEntFire("!self", "CancelCurrentScene", "", 0.01, null, Player);
	}
	
	/*
		Force players to play a specified animation.
		To reset (restart) animation (played by this), use @ForceSetSequence(player, "RESET").
		To clear animation (played by this), use @ForceSetSequence(player, "CLEAR").
		To override the animation (played by this), set Override = true.
		To block weapon switching, set HideHUD = 1.
		To block SI using its ability, set AllowShoving = false.
		To disable third person view, set ThirdPersonDuration = 0.0.
	*/
	_AnimationScope = {Index = 0}
	
	PlayAnimation = function(Player, ActivityName, Override = true, ResetVelocity = false, AllowMoving = false, AllowShoving = true, AllowUsingWeapon = false, ReDeploy = true, Invulnerable = false, HideViewModel = false, HideUsingWeapon = true, HideHUD = -1, ThirdPersonDuration = -1.0, Loop = false)
	{
		if(Player.IsDead() || Player.IsDying())
			return;
		
		local UserID = Player.GetPlayerUserId();
		local IsPlaying = this._AnimationScope.rawin(UserID) ? this._AnimationScope[UserID].IsValid : false;
		
		if(ActivityName == "CLEAR")
		{
			if(IsPlaying)
			{
				local IsSurvivor = Player.IsSurvivor();
				
				local scope = this._AnimationScope[UserID];
				
				scope.IsValid <- false;
				
				if(!scope.Vars.AllowMoving)
				{
					if(IsSurvivor)
						SetPropFloat(Player, "m_flStamina", 0.0);
					else
						SetPropInt(Player, "movetype", 2);//MOVETYPE_WALK
				}
					
				if(!scope.Vars.AllowShoving)
				{
					if(IsSurvivor)
						SetPropFloat(Player, "m_flNextShoveTime", 0.0);
					else
					{
						local ability = GetPropEntity(Player, "m_customAbility");
						if(ability)
							SetPropEntity(ability, "m_owner", Player);
					}
				}
				
				if(!scope.Vars.AllowUsingWeapon)
				{
					local weapon = Player.GetActiveWeapon();
					if(weapon)
					{
						SetPropFloat(weapon, "m_flNextPrimaryAttack", 0.0);
					}
				}
				
				if(scope.Vars.Invulnerable)
					SetPropInt(Player, "m_takedamage", 2);
				
				if(scope.Vars.HideViewModel)
				{
					local viewmodel = GetPropEntity(Player, "m_hViewModel");
					if(viewmodel)
						SetPropEntity(viewmodel, "m_hOwner", Player);
				}
				
				if(scope.Vars.HideUsingWeapon)
				{
					local weapon = Player.GetActiveWeapon();
					if(weapon)
						SetPropInt(weapon, "m_iWorldModelIndex", scope.LastWeaponModelIndex);
				}
				
				SetPropInt(Player, "m_Local.m_iHideHUD", scope.PlayerData.hideHUD);
				
				SetPropFloat(Player, "m_TimeForceExternalView", 0.0);
				
				SetPropIntArray(Player, "m_NetGestureSequence", 0, 6);
				SetPropIntArray(Player, "m_NetGestureActivity", 0, 6);
				SetPropFloatArray(Player, "m_NetGestureStartTime", 0.0, 6);
			}
			
			return;
		}
		else if(ActivityName == "RESET")
		{
			if(IsPlaying)
			{
				local scope = this._AnimationScope[UserID];
				
				Override = true;
				ActivityName = scope.Vars.ActivityName;
				ResetVelocity = scope.Vars.ResetVelocity;
				AllowMoving = scope.Vars.AllowMoving;
				AllowShoving = scope.Vars.AllowShoving;
				AllowUsingWeapon = scope.Vars.AllowUsingWeapon;
				ReDeploy = scope.Vars.ReDeploy;
				Invulnerable = scope.Vars.Invulnerable;
				HideViewModel = scope.Vars.HideViewModel;
				HideUsingWeapon = scope.Vars.HideUsingWeapon;
				HideHUD = scope.Vars.HideHUD;
				ThirdPersonDuration = scope.Vars.ThirdPersonDuration;
				Loop = scope.Vars.Loop;
			}
			else
				return;
		}
		
		if(IsPlaying && !Override)
			return;
		
		local SequenceID = Player.LookupSequence(ActivityName);
		if(SequenceID < 0)
			return;
		
		local IsSurvivor = Player.IsSurvivor();
		
		local Index = this._AnimationScope.Index;
		local Duration = Player.GetSequenceDuration(SequenceID);
		local GameTime = Time();
		local FreeTime = GameTime + Duration + 0.1;
		
		this._AnimationScope.Index++;
		
		if(IsPlaying)
		{
			local scope = this._AnimationScope[UserID];
			
			if(!scope.Vars.AllowMoving)
			{
				if(IsSurvivor)
					SetPropFloat(Player, "m_flStamina", 0.0);
				else
					SetPropInt(Player, "movetype", 2);//MOVETYPE_WALK
			}
			
			if(!scope.Vars.AllowShoving)
			{
				if(IsSurvivor)
					SetPropFloat(Player, "m_flNextShoveTime", 0.0);
				else
				{
					local ability = GetPropEntity(Player, "m_customAbility");
					if(ability)
						SetPropEntity(ability, "m_owner", Player);
				}
			}
			
			if(!scope.Vars.AllowUsingWeapon)
			{
				local weapon = Player.GetActiveWeapon();
				if(weapon)
				{
					SetPropFloat(weapon, "m_flNextPrimaryAttack", 0.0);
				}
			}
			
			if(scope.Vars.Invulnerable)
				SetPropInt(Player, "m_takedamage", 2);
			
			if(scope.Vars.HideViewModel)
			{
				local viewmodel = GetPropEntity(Player, "m_hViewModel");
				if(viewmodel)
					SetPropEntity(viewmodel, "m_hOwner", Player);
			}
			
			if(scope.Vars.HideUsingWeapon)
			{
				local weapon = Player.GetActiveWeapon();
				if(weapon)
					SetPropInt(weapon, "m_iWorldModelIndex", scope.LastWeaponModelIndex);
			}
			
			SetPropInt(Player, "m_Local.m_iHideHUD", scope.PlayerData.hideHUD);
		}
		
		SetPropIntArray(Player, "m_NetGestureSequence", SequenceID, 6);
		SetPropIntArray(Player, "m_NetGestureActivity", Player.LookupActivity(ActivityName), 6);
		SetPropFloatArray(Player, "m_NetGestureStartTime", GameTime, 6);
		
		this._AnimationScope[UserID] <- 
		{
			IsValid = true
			player = Player
			userid = UserID
			
			Funcs = 
			{
				Duration = []
				Repeat = []
			}
			
			PlayerData =
			{
				angles = Player.GetAngles()
				eyeangles = Player.EyeAngles()
				velocity = Player.GetVelocity()
				hideHUD = GetPropInt(Player, "m_Local.m_iHideHUD")
			}
			Vars =
			{
				ActivityName = ActivityName
				ResetVelocity = ResetVelocity
				AllowMoving = AllowMoving
				AllowShoving = AllowShoving
				Invulnerable = Invulnerable
				AllowUsingWeapon = AllowUsingWeapon
				ReDeploy = ReDeploy
				HideViewModel = HideViewModel
				HideUsingWeapon = HideUsingWeapon
				HideHUD = HideHUD
				ThirdPersonDuration = ThirdPersonDuration
				Loop = Loop
			}
			
			Duration = Duration
			FreeTime = FreeTime
			LastWeapon = null
			LastWeaponModelIndex = 0
		};
		
		local scope = this._AnimationScope[UserID];
		
		if(ResetVelocity)
		{
			Player.SetVelocity(Vector(0,0,0));
		}
		
		if(!AllowMoving)
		{
			if(IsSurvivor)
			{
				SetPropFloat(Player, "m_flStamina", 2000.0 + Duration*1000.0);
				
				scope.Funcs.Duration.append(function()
				{
					if(this.player.IsValid())
						SetPropFloat(this.player, "m_flStamina", 0.0);
				});
			}
			else
			{
				SetPropInt(Player, "movetype", 3);//MOVETYPE_STEP
				
				scope.Funcs.Duration.append(function()
				{
					if(this.player.IsValid())
						SetPropInt(this.player, "movetype", 2);//MOVETYPE_WALK
				});
			}
		}
		
		if(!AllowShoving)
		{
			if(IsSurvivor)
				SetPropFloat(Player, "m_flNextShoveTime", FreeTime);
			else
			{
				local ability = GetPropEntity(Player, "m_customAbility");
				if(ability)
				{
					SetPropEntity(ability, "m_owner", null);
					
					scope.Funcs.Duration.append(function()
					{
						if(this.player.IsValid())
						{
							local ability = GetPropEntity(this.player, "m_customAbility");
							if(ability)
								SetPropEntity(ability, "m_owner", this.player);
						}
					});
				}
			}
		}
		
		if(!AllowUsingWeapon)
		{
			local weapon = Player.GetActiveWeapon();
			if(weapon)
				SetPropFloat(weapon, "m_flNextPrimaryAttack", FreeTime);
			
			scope.Funcs.Repeat.append(function()
			{
				if(!this.player.IsValid())
					return;
				
				local freetime = this.FreeTime;
				
				local weapon = this.player.GetActiveWeapon();
				if(weapon)
				{
					SetPropFloat(weapon, "m_flNextPrimaryAttack", freetime);
				}
			});
		}
		
		if(ReDeploy)
		{
			scope.Funcs.Duration.append(function()
			{
				if(!this.player.IsValid())
					return;
					
				local weapon = this.player.GetActiveWeapon();
				if(weapon)
				{
					SetPropEntity(this.player, "m_hActiveWeapon", null);
					this.player.SwitchToItem(weapon.GetClassname());
				}
			});
		}
		
		if(Invulnerable)
		{
			SetPropInt(Player, "m_takedamage", 0);
			
			scope.Funcs.Duration.append(function()
			{
				if(this.player.IsValid())
					SetPropInt(this.player, "m_takedamage", 2);
			});
		}
		
		if(HideViewModel)
		{
			local viewmodel = GetPropEntity(Player, "m_hViewModel");
			if(viewmodel)
				SetPropEntity(viewmodel, "m_hOwner", null);
			
			scope.Funcs.Duration.append(function()
			{
				if(this.player.IsValid())
				{
					local viewmodel = GetPropEntity(this.player, "m_hViewModel");
					if(viewmodel)
						SetPropEntity(viewmodel, "m_hOwner", this.player);
				}
			});
		}
		
		if(HideUsingWeapon)
		{
			local weapon = Player.GetActiveWeapon();
			
			if(weapon)
			{
				scope.LastWeaponModelIndex <- GetPropInt(weapon, "m_iWorldModelIndex");
				scope.LastWeapon <- weapon;
				SetPropInt(weapon, "m_iWorldModelIndex", 0);
			}
			
			scope.Funcs.Repeat.append(function()
			{
				if(!this.player.IsValid())
					return;
				
				local freetime = this.FreeTime;
				
				local weapon = this.player.GetActiveWeapon();
				local last = this.LastWeapon;
				if(weapon != last)
				{
					if(last)
					{
						if(last.IsValid())
							SetPropInt(last, "m_iWorldModelIndex", scope.LastWeaponModelIndex);
					}
					
					this.LastWeapon = weapon;
					this.LastWeaponModelIndex = GetPropInt(weapon, "m_iWorldModelIndex");
					
					if(weapon)
						SetPropInt(weapon, "m_iWorldModelIndex", 0);
				}
			});
			
			scope.Funcs.Duration.append(function()
			{
				local weapon = this.LastWeapon;
				if(weapon)
				{
					if(weapon.IsValid())
						SetPropInt(weapon, "m_iWorldModelIndex", scope.LastWeaponModelIndex);
				}
			});
		}
		
		if(HideHUD >= 0)
		{
			SetPropInt(Player, "m_Local.m_iHideHUD", HideHUD);
			
			scope.Funcs.Duration.append(function()
			{
				if(this.player.IsValid())
					SetPropInt(this.player, "m_Local.m_iHideHUD", this.PlayerData.hideHUD);
			});
		}
		
		if(ThirdPersonDuration > 0.0)
			SetPropFloat(Player, "m_TimeForceExternalView", GameTime + ThirdPersonDuration);
		else if(ThirdPersonDuration == 0.0)
			SetPropFloat(Player, "m_TimeForceExternalView", 0.0);
		else
			SetPropFloat(Player, "m_TimeForceExternalView", FreeTime);
		
		scope.Funcs.Duration.append(function()
		{
			if(!this.player.IsValid())
			{
				delete ::HelperLib._AnimationScope[this.userid];
				return;
			}
			
			if(this.Vars.Loop)
			{
				::HelperLib.PlayAnimation(this.player, "RESET");
			}
			else
			{
				this.IsValid <- false;
			}
		});
		
		local code1 = format("::HelperLib._AnimationScope[%d]._func(%d, true)", UserID, Index);
		local code2 = format("::HelperLib._AnimationScope[%d]._func(%d, false)", UserID, Index);
		local world = _World;
		
		scope._verify <- Index;
		
		scope._func <- function(func_index, isrepeat = false)
		{
			if(!this.IsValid || this._verify != func_index)
				return;
			
			if(isrepeat)
			{
				local funcs = this.Funcs.Repeat;
				foreach(i, func in funcs)
					func();
					
				if(Time() < this.FreeTime)
					DoEntFire("!self", "RunScriptCode", code1, 0.1, null, world);
			}
			else
			{
				local funcs = this.Funcs.Duration;
				foreach(i, func in funcs)
					func();
			}
		}
		
		//scope._func(Index, true);
		DoEntFire("!self", "RunScriptCode", code1, 0.1, null, world);
		DoEntFire("!self", "RunScriptCode", code2, Duration, null, world);
	}
	
	/*
		Return sequence ID.
	*/
	GetSequencePlaying = function(Player)
	{
		local UserID = Player.GetPlayerUserId();
		local IsPlaying = this._AnimationScope.rawin(UserID) ? this._AnimationScope[UserID].IsValid : false;
		
		if(IsPlaying)
			return GetPropIntArray(Player, "m_NetGestureSequence", 6);
		else
			return 0;
	}
	
	/*
		Set animation only. No other functionality.
		Use @PlayAnimation2(player) to clear the animation.
		
		@return animation's duration.
	*/
	PlayAnimation2 = function(Player, ActivityName = null, SequenceID = -1)
	{
		if(ActivityName == null)
		{
			SetPropIntArray(Player, "m_NetGestureSequence", 0, 6);
			SetPropIntArray(Player, "m_NetGestureActivity", 0, 6);
			SetPropFloatArray(Player, "m_NetGestureStartTime", 0.0, 6);
		}
		else
		{
			if(SequenceID < 0)
			{
				SequenceID = Player.LookupSequence(ActivityName);
				if(SequenceID < 0)
					return -1.0;
			}
			else
			{
				ActivityName = Player.GetSequenceName(SequenceID);
				if(ActivityName == null || ActivityName == "")
					return -1.0;
			}
			
			SetPropIntArray(Player, "m_NetGestureSequence", SequenceID, 6);
			SetPropIntArray(Player, "m_NetGestureActivity", Player.LookupActivity(ActivityName), 6);
			SetPropFloatArray(Player, "m_NetGestureStartTime", Time(), 6);
			
			return Player.GetSequenceDuration(SequenceID);
		}
		
		return -1.0;
	}
	
	/*
		Force player to press buttons.
		buttons = 0 = un-forced all
		duration < 0.0 = infinity
	*/
	ForceButtons = function(Player, buttons = 0, duration = 0.0)
	{
		if(buttons)
		{
			SetPropInt(Player, "m_afButtonForced", GetPropInt(Player, "m_afButtonForced") | buttons);
			if(duration >= 0.0)
				DoEntFire("!self", "RunScriptCode", format("::HelperLib.UnForceButtons(self, %d);", buttons), duration, null, Player);
		}
		else
		{
			SetPropInt(Player, "m_afButtonForced", 0);
		}
	}
	/*
		Un-force player to press buttons.
	*/
	UnForceButtons = function(Player, buttons)
	{
		SetPropInt(Player, "m_afButtonForced", GetPropInt(Player, "m_afButtonForced") & (~buttons));
	}
	
	/*
		Disallow player from pressing buttons.
		buttons = 0 = un-disallowed all
		duration < 0.0 = infinity
	*/
	DisableButtons = function(Player, buttons = 0, duration = -1.0)
	{
		if(buttons)
		{
			SetPropInt(Player, "m_afButtonDisabled", GetPropInt(Player, "m_afButtonDisabled") | buttons);
			if(duration >= 0.0)
				DoEntFire("!self", "RunScriptCode", format("::HelperLib.UnDisableButtons(self, %d);", buttons), duration, null, Player);
		}
		else
		{
			SetPropInt(Player, "m_afButtonDisabled", 0);
		}
	}
	/*
		Un-disallow player from pressing buttons.
	*/
	UnDisableButtons = function(Player, buttons)
	{
		SetPropInt(Player, "m_afButtonDisabled", GetPropInt(Player, "m_afButtonDisabled") & (~buttons));
	}
	
	/*
		Simulate the bile effect for Common Infected and Witch.
	*/
	_FakeVomitHitScope = {infecteds = [], count = 0}
	FakeVomitHit = function(infected, glow = false)
	{
		if(this._FakeVomitHitScope.infecteds.find(infected) != null)
			return;
		
		this._FakeVomitHitScope.infecteds.append(infected);
		this._FakeVomitHitScope.count++;
		
		if(glow)
		{
			NetProps.SetPropInt(infected, "m_Glow.m_iGlowType", 3);
			NetProps.SetPropInt(infected, "m_Glow.m_nGlowRange", 0);
			NetProps.SetPropInt(infected, "m_Glow.m_nGlowRangeMin", 0);
			NetProps.SetPropInt(infected, "m_Glow.m_glowColorOverride", -4713783);
			NetProps.SetPropInt(infected, "m_Glow.m_bFlashing", 0);
		}
		
		if(_World.ValidateScriptScope())
		{
			local Scope = _World.GetScriptScope();
			if("HelperLib_FakeVomitHit" in Scope)
				return;
			
			Scope.HelperLib_FakeVomitHit <- 
			{
				data = this._FakeVomitHitScope
				main = function()
				{
					if(this.data.count <= 0)
					{
						delete Entities.First().GetScriptScope().HelperLib_FakeVomitHit;
						return;
					}
					
					local inf;
					for(local i = this.data.count-1; i >= 0; i--)
					{
						inf = this.data.infecteds[i];
						
						if(!inf.IsValid() || inf.GetHealth() <= 0)
						{
							this.data.infecteds[i] = this.data.infecteds[this.data.count - 1];
							this.data.count--;
							this.data.infecteds.pop();
						}
					}
					
					if(this.data.count <= 0)
					{
						delete Entities.First().GetScriptScope().HelperLib_FakeVomitHit;
						return;
					}
					
					local infs = [];
					foreach(idx, target in this.data.infecteds)
					{
						infs.append({infected = target, position = target.GetOrigin()});
					}
					
					local best_target;
					local best_dist;
					local pos;
					local dist;
					inf = null;
					while(inf = Entities.FindByClassname(inf, "infected"))
					{
						best_target = null;
						best_dist = 99999999.9;
						pos = inf.GetOrigin();
						foreach(idx, tbl in infs)
						{
							if(tbl.infected == inf)
								continue;
							
							dist = (pos - tbl.position).LengthSqr();
							if(dist < best_dist)
							{
								best_target = tbl.infected;
								best_dist = dist;
							}
						}
						
						if(best_target)
						{
							CommandABot({bot = inf, cmd = 0, target = best_target});//BOT_CMD_ATTACK
						}
					}
					
					DoEntFire("!self", "RunScriptCode", "this.HelperLib_FakeVomitHit.main()", 1.0, null, _World);
				}
			}
			
			DoEntFire("!self", "RunScriptCode", "this.HelperLib_FakeVomitHit.main()", 0.0, null, _World);
		}
	}
	
	/*
		Issues commands to the client console.
	*/
	_ent_point_clientcommand = null
	ClientCommand = function(player, cmd)
	{
		local ent = null;
		if(this._ent_point_clientcommand && this._ent_point_clientcommand.IsValid())
		{
			ent = this._ent_point_clientcommand;
		}
		
		if(!ent)
		{
			ent = Entities.FindByClassname(null, "point_clientcommand");
			
			if(!ent)
				ent = SpawnEntityFromTable("point_clientcommand", {});
			
			if(!ent)
				return;
			
			this._ent_point_clientcommand = ent;
		}
		
		DoEntFire("!self", "Command", cmd, 0.0, player, ent);
	}
}//Table End

printl(format("Loaded HelperLib version %d", 20261220));