/*
 * SourceMod Admin Commands Plugin
 * Provides Kill/Kill Entity functionality
*/

void PerformKill(int client, int target)
{
	if(!target)
		return;
	
	LogAction(client, target, "\"%L\" killed \"%L\"", client, target);
	
	ForcePlayerSuicide(target);
}

void PerformKillCommon(int client)
{
	LogAction(client, -1, "\"%L\" killed \"common infecteds\"", client);
	
	for(int ent = -1; (ent = FindEntityByClassname(ent, "infected")) != INVALID_ENT_REFERENCE; )
	{
		SDKHooks_TakeDamage(ent, 0, 0, float(GetEntProp(ent, Prop_Data, "m_iHealth")));
	}
}

void PerformKillWitch(int client)
{
	LogAction(client, -1, "\"%L\" killed \"witches\"", client);
	
	for(int ent = -1; (ent = FindEntityByClassname(ent, "witch")) != INVALID_ENT_REFERENCE; )
	{
		SDKHooks_TakeDamage(ent, 0, 0, float(GetEntProp(ent, Prop_Data, "m_iHealth")));
	}
}

void PerformKillEntity(int client, char[] name)
{
	LogAction(client, -1, "\"%L\" cleared \"%s\"", client, name);
	
	for(int ent = -1; (ent = FindEntityByClassname(ent, name)) != INVALID_ENT_REFERENCE; )
	{
		if(!ent)
			continue;
		if(0 < ent <= MaxClients && !IsFakeClient(ent))
			continue;
		
		RemoveEntity(ent);
	}
}

void PerformKillWeapon(int client, char[] name)
{
	LogAction(client, -1, "\"%L\" cleared \"%s\"", client, name);
	
	for(int ent = -1; (ent = FindEntityByClassname(ent, name)) != INVALID_ENT_REFERENCE;)
	{
		if(GetEntPropEnt(ent, Prop_Send, "m_hOwnerEntity") == -1)
			RemoveEntity(ent);
	}
}

bool PerformKillLookingEntity(int client, char[] classname)
{
	int ent = GetClientAimTarget(client, false);
	if(ent <= 0)
		return false;
	if(ent <= MaxClients && !IsFakeClient(ent))
		return false;
	
	GetEntityClassname(ent, classname, 64);
	
	LogAction(client, -1, "\"%L\" cleared \"%s\"", client, classname);
	
	RemoveEntity(ent);
	
	return true;
}

void DisplayKillMenu(int client)
{
	Menu menu = new Menu(MenuHandler_Kill, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Slay player", client);
	menu.SetTitle(title);
	menu.ExitBackButton = CheckCommandAccess(client, "sm_admin", ADMFLAG_GENERIC, false);
	AddTargetsToMenu(menu, client, true, true);
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_Kill(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Slay player", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplayKillMenu(param);
	}
}

public int MenuHandler_Kill(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		delete menu;
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack && hTopMenu != null)
		{
			hTopMenu.Display(param1, TopMenuPosition_LastCategory);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		int userid, target;
		
		menu.GetItem(param2, info, sizeof(info));
		
		userid = StringToInt(info);
			
		if ((target = GetClientOfUserId(userid)) == 0)
			PrintToChat(param1, "[SM] %t", "Player no longer available");
		else if (!CanUserTarget(param1, target))
			PrintToChat(param1, "[SM] %t", "Unable to target");
		else
			Kill(param1, "", target);
			
		DisplayKillMenu(param1);
	}

	return 0;
}

void DisplayKillEntityMenu(int client)
{
	Menu menu = new Menu(MenuHandler_KillEntity, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Kill entity", client);
	menu.SetTitle(title);
	menu.ExitBackButton = CheckCommandAccess(client, "sm_admin", ADMFLAG_GENERIC, false);
	
	menu.AddItem(CHOICE1, "Choice kill commons");
	menu.AddItem(CHOICE2, "Choice kill witches");
	menu.AddItem(CHOICE3, "Choice clear looking entity");
	menu.AddItem(CHOICE4, "Choice clear commons");
	menu.AddItem(CHOICE5, "Choice clear witches");
	menu.AddItem(CHOICE6, "Choice clear weapons");
	menu.AddItem(CHOICE7, "Choice clear primary");
	menu.AddItem(CHOICE8, "Choice clear secondary");
	menu.AddItem(CHOICE9, "Choice clear grenade");
	menu.AddItem(CHOICE10, "Choice clear backpack item");
	menu.AddItem(CHOICE11, "Choice clear temp health item");
	menu.AddItem(CHOICE12, "Choice clear carried item");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_KillEntity(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Kill entity", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplayKillEntityMenu(param);
	}
}

public int MenuHandler_KillEntity(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack && hTopMenu != null)
		{
			hTopMenu.Display(param1, TopMenuPosition_LastCategory);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			Kill(param1, "infected");
		else if (StrEqual(info, CHOICE2))
			Kill(param1, "witch");
		else if (StrEqual(info, CHOICE3))
			KillEntity(param1, "look");
		else if (StrEqual(info, CHOICE4))
			KillEntity(param1, "infected");
		else if (StrEqual(info, CHOICE5))
			KillEntity(param1, "witch");
		else if (StrEqual(info, CHOICE6))
			KillEntity(param1, "allslot");
		else if (StrEqual(info, CHOICE7))
			KillEntity(param1, "slot0");
		else if (StrEqual(info, CHOICE8))
			KillEntity(param1, "slot1");
		else if (StrEqual(info, CHOICE9))
			KillEntity(param1, "slot2");
		else if (StrEqual(info, CHOICE10))
			KillEntity(param1, "slot3");
		else if (StrEqual(info, CHOICE11))
			KillEntity(param1, "slot4");
		else if (StrEqual(info, CHOICE12))
			KillEntity(param1, "slot5");
			
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice kill commons", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice kill witches", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "Choice clear looking entity", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "Choice clear commons", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "Choice clear witches", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "Choice clear weapons", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE7))
		{
			Format(display, sizeof(display), "%T", "Choice clear primary", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE8))
		{
			Format(display, sizeof(display), "%T", "Choice clear secondary", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE9))
		{
			Format(display, sizeof(display), "%T", "Choice clear grenade", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE10))
		{
			Format(display, sizeof(display), "%T", "Choice clear backpack item", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE11))
		{
			Format(display, sizeof(display), "%T", "Choice clear temp health item", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE12))
		{
			Format(display, sizeof(display), "%T", "Choice clear carried item", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public Action Command_Kill(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplayKillMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_kill <#userid|name|common|witch>");
		}
		return Plugin_Handled;
	}

	char arg[MAX_TARGET_LENGTH];
	GetCmdArg(1, arg, sizeof(arg));
	
	Kill(client, arg);
	
	return Plugin_Handled;
}

public Action Command_KillEntity(int client, int args)
{
	if (args < 1)
	{
		ReplyToCommand(client, "[SM] Usage: sm_killent <classname>");
		return Plugin_Handled;
	}
	
	char arg[MAX_TARGET_LENGTH];
	GetCmdArg(1, arg, sizeof(arg));
	
	KillEntity(client, arg);
	
	return Plugin_Handled;
}

void Kill(int client, char[] arg, int target = 0)
{
	if(strcmp(arg, "common", false) == 0 || strcmp(arg, "infected", false) == 0)
	{
		PerformKillCommon(client);
		ShowActivity2(client, "[SM] ", "%t", "Killed commons");
	}
	else if (strcmp(arg, "witch", false) == 0)
	{
		PerformKillWitch(client);
		ShowActivity2(client, "[SM] ", "%t", "Killed witches");
	}
	else
	{
		char target_name[MAX_TARGET_LENGTH];
		int target_list[MAXPLAYERS], target_count;
		bool tn_is_ml;
		
		if(target)
		{
			GetClientName(target, target_name, sizeof(target_name));
			target_list[0] = target;
			target_count = 1;
			tn_is_ml = false;
		}
		else
		{
			if ((target_count = ProcessTargetString(
					arg,
					client,
					target_list,
					MAXPLAYERS,
					COMMAND_FILTER_ALIVE,
					target_name,
					sizeof(target_name),
					tn_is_ml)) <= 0)
			{
				ReplyToTargetError(client, target_count);
				return;
			}
		}
		
		for (int i = 0; i < target_count; i++)
		{
			PerformKill(client, target_list[i]);
		}
		
		if (tn_is_ml)
		{
			ShowActivity2(client, "[SM] ", "%t", "Slayed target", target_name);
		}
		else
		{
			ShowActivity2(client, "[SM] ", "%t", "Slayed target", "_s", target_name);
		}
	}
}

char weaponList[][] = 
{
	"weapon_smg", "weapon_smg_silenced", "weapon_smg_mp5",
	"weapon_shotgun_chrome", "weapon_pumpshotgun", "weapon_shotgun_spas", "weapon_autoshotgun",
	"weapon_rifle", "weapon_rifle_ak47", "weapon_rifle_desert", "weapon_rifle_sg552",
	"weapon_hunting_rifle", "weapon_sniper_military", "weapon_sniper_scout", "weapon_sniper_awp",
	"weapon_grenade_launcher", "weapon_rifle_m60",//16
	"weapon_pistol", "weapon_pistol_magnum", "weapon_chainsaw", "weapon_melee",//20
	"weapon_pipe_bomb", "weapon_molotov", "weapon_vomitjar",//23
	"weapon_first_aid_kit", "weapon_defibrillator", "weapon_upgradepack_explosive", "weapon_upgradepack_incendiary",//27
	"weapon_pain_pills", "weapon_adrenaline",//29
	"weapon_gascan", "weapon_fireworkcrate", "weapon_propanetank", "weapon_oxygentank",
	"weapon_gnome", "weapon_cola_bottles"//35
};

void KillEntity(int client, char[] arg)
{
	if(strcmp(arg, "allslot", false) == 0)
	{
		for (int i = 0; i < sizeof(weaponList); i++)
			PerformKillWeapon(client, weaponList[i]);
		ShowActivity2(client, "[SM] ", "%t", "Killed dropped weapons");
	}
	else if (strcmp(arg, "slot0", false) == 0)
	{
		for (int i = 0; i < 17; i++)
			PerformKillWeapon(client, weaponList[i]);
		ShowActivity2(client, "[SM] ", "%t", "Killed dropped primary weapons");
	}
	else if (strcmp(arg, "slot1", false) == 0)
	{
		for (int i = 18; i < 21; i++)
			PerformKillWeapon(client, weaponList[i]);
		ShowActivity2(client, "[SM] ", "%t", "Killed dropped secondary weapons");
	}
	else if (strcmp(arg, "slot2", false) == 0)
	{
		for (int i = 21; i < 24; i++)
			PerformKillWeapon(client, weaponList[i]);
		ShowActivity2(client, "[SM] ", "%t", "Killed dropped grenades");
	}
	else if (strcmp(arg, "slot3", false) == 0)
	{
		for (int i = 24; i < 27; i++)
			PerformKillWeapon(client, weaponList[i]);
		ShowActivity2(client, "[SM] ", "%t", "Killed dropped backpack items");
	}
	else if (strcmp(arg, "slot4", false) == 0)
	{
		for (int i = 27; i < 30; i++)
			PerformKillWeapon(client, weaponList[i]);
		ShowActivity2(client, "[SM] ", "%t", "Killed dropped temp health items");
	}
	else if (strcmp(arg, "slot5", false) == 0)
	{
		for (int i = 30; i < 36; i++)
			PerformKillWeapon(client, weaponList[i]);
		ShowActivity2(client, "[SM] ", "%t", "Killed dropped carried items");
	}
	else if (strcmp(arg, "look", false) == 0)
	{
		char classname[64];
		
		if(PerformKillLookingEntity(client, classname))
		{
			if(TranslationPhraseExists(classname))
				ShowActivity2(client, "[SM] ", "%t", "Killed entity", classname);
			else
				ShowActivity2(client, "[SM] ", "%t", "Killed entity", "_s", classname);
		}
	}
	else
	{
		PerformKillEntity(client, arg);
		if(TranslationPhraseExists(arg))
			ShowActivity2(client, "[SM] ", "%t", "Killed entity", arg);
		else
			ShowActivity2(client, "[SM] ", "%t", "Killed entity", "_s", arg);
	}
}