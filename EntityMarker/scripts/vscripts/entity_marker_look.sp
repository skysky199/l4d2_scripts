#pragma semicolon 1
#pragma newdecls required //強制1.7以後的新語法
#include <sourcemod>
#include <sdktools>

public Plugin myinfo = 
{
	name = "entity_marker_look",
	author = "skysky199 (STEAM_1:0:56199937)",
	description = "Listen for the smartlook vocalize cmd and call the Entity Marker VScript function.",
	version = "1.0",
}

public void OnPluginStart()
{
	AddCommandListener(OnVocalize, "vocalize");
	
	HookEvent("round_start_post_nav", Event_RoundStart);
}

Action OnVocalize(int client, const char[] command, int argc)
{
	//https://github.com/fbef0102/L4D1_2-Plugins/blob/master/l4d2_item_hint/scripting/l4d2_item_hint.sp#L856
	if(0 < client <= MaxClients && IsClientInGame(client))
	{
		static char sCmdString[32];
		if (GetCmdArgString(sCmdString, sizeof(sCmdString)) > 1)
		{
			if (strncmp(sCmdString, "smartlook #", 11, false) == 0)
			{
				SetVariantString("::EntityMarker.MarkFunc(self, self.GetPlayerUserId());");
				AcceptEntityInput(client, "RunScriptCode");
			}
		}
	}
	
	return Plugin_Continue;
}

void Event_RoundStart(Event event, const char[] name, bool dontBroadcast)
{
	if(IsValidEntity(0))
	{
		SetVariantString("::EventLib.OnLook.Entity.EntityMarker <- function(a,b,c,d,e){}; delete ::EventLib.OnLook.Entity.EntityMarker;");
		AcceptEntityInput(0, "RunScriptCode");
	}
}