#pragma semicolon 1
#pragma newdecls required
#include <sourcemod>
//#include <sdktools>
#include <sdkhooks>

public Plugin myinfo = 
{
	name = "Spitter Goo Fly Fix",
	author = "skysky199 (STEAM_1:0:56199937)",
	description = "Spitter Goo Fly Fix - Sourcemod version",
	version = "1.1",
	url = "https://steamcommunity.com/sharedfiles/filedetails/?id=3600244757"
}
/*
public void OnPluginStart()
{	
	
}
*/
Action Timer_Check(Handle timer, DataPack pack)
{
	ResetPack(pack);
	int entity = EntRefToEntIndex(ReadPackCell(pack));
	int client = EntRefToEntIndex(ReadPackCell(pack));
	float pos[3];
	pos[0] = ReadPackFloat(pack);
	pos[1] = ReadPackFloat(pack);
	pos[2] = ReadPackFloat(pack);
	CloseHandle(pack);
	
	if(entity != INVALID_ENT_REFERENCE)
	{
		if(client != INVALID_ENT_REFERENCE && IsClientInGame(client))
		{
			float ent_pos[3];
			GetEntPropVector(entity, Prop_Send, "m_vecOrigin", ent_pos);
			float client_pos[3];
			GetEntPropVector(client, Prop_Send, "m_vecOrigin", client_pos);
			
			if(FloatAbs(ent_pos[0] - client_pos[0]) <= 2.0 && FloatAbs(ent_pos[1] - client_pos[1]) <= 2.0 && FloatAbs(ent_pos[2] - client_pos[2]) <= 5.0 && (ent_pos[2] - pos[2]) > 0.0)
				RemoveEntity(entity);
			else
				SDKHook(entity, SDKHook_TouchPost, OnTouchPost);
		}
		else
			SDKHook(entity, SDKHook_TouchPost, OnTouchPost);
	}
	
	return Plugin_Stop;
}

public void OnTouchPost(int entity, int other)
{
	if(0 < other <= MaxClients && IsClientInGame(other))
	{
		int ent = EntIndexToEntRef(entity);
		int client = EntIndexToEntRef(other);
		
		if(ent == -1 || client == -1)
			return;
		
		float ent_pos[3];
		GetEntPropVector(entity, Prop_Send, "m_vecOrigin", ent_pos);
		
		DataPack pack = CreateDataPack();
		WritePackCell(pack, ent);
		WritePackCell(pack, client);
		WritePackFloat(pack, ent_pos[0]);
		WritePackFloat(pack, ent_pos[1]);
		WritePackFloat(pack, ent_pos[2]);
		
		CreateTimer(0.1, Timer_Check, pack);
		SDKUnhook(entity, SDKHook_TouchPost, OnTouchPost);
	}
}

public void OnEntityCreated(int entity, const char[] classname)
{
	if(entity > MaxClients && classname[0] == 's' && strcmp(classname, "spitter_projectile") == 0)
		SDKHook(entity, SDKHook_TouchPost, OnTouchPost);
}