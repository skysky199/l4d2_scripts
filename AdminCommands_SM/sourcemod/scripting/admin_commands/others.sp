/*
 * SourceMod Admin Commands Plugin
 * Provides Others functionality
*/

bool IsInfiniteAmmo[MAXPLAYERS+1] = {false};
int IsInfiniteUpgrade[MAXPLAYERS+1] = {-1};
bool IsUnlimitedAmmo[MAXPLAYERS+1] = {false};

void PerformDropFire(int client)
{
	if(!client)
		return;
	
	LogAction(client, -1, "\"%L\" dropped a molotov", client);
	
	float pos[3];
	GetLookingPosition(client, pos);
	pos[2] += 16.0;
	
	L4D_MolotovPrj(0, pos, NULL_VECTOR);
}

void PerformDropSpit(int client)
{
	if(!client)
		return;
		
	LogAction(client, -1, "\"%L\" dropped a spitter goo", client);
	
	float pos[3];
	GetLookingPosition(client, pos);
	pos[2] += 16.0;
	
	L4D2_SpitterPrj(0, pos, NULL_VECTOR);
}

void PerformDropVomitJar(int client)
{
	if(!client)
		return;
		
	LogAction(client, -1, "\"%L\" dropped a vomit jar", client);
	
	float pos[3];
	GetLookingPosition(client, pos);
	pos[2] += 16.0;
	
	L4D2_VomitJarPrj(0, pos, NULL_VECTOR);
}

bool PerformVomitPlayer(int client, int target)
{
	if(!target)
		return false;
		
	LogAction(client, target, "\"%L\" hit \"%L\" with vomit", client, target);
	
	float Time = GetGameTime();
	if(GetEntPropFloat(target, Prop_Send, "m_itTimer", 1) > Time)
		return false;
	
	L4D2_CTerrorPlayer_OnHitByVomitJar(target, target);
	
	SetEntPropFloat(target, Prop_Send, "m_itTimer", Time + 15.0, 1);
	return true;
}
void PerformVomitCommon(int client)
{
	LogAction(client, -1, "\"%L\" hit common infecteds with vomit", client);
	
	for(int ent = -1; (ent = FindEntityByClassname(ent, "infected")) != INVALID_ENT_REFERENCE; )
	{
		L4D2_Infected_OnHitByVomitJar(ent, client);
	}
}
void PerformVomitWitch(int client)
{
	LogAction(client, -1, "\"%L\" hit witches with vomit", client);
	
	for(int ent = -1; (ent = FindEntityByClassname(ent, "witch")) != INVALID_ENT_REFERENCE; )
	{
		L4D2_Infected_OnHitByVomitJar(ent, client);
	}
}

bool PerformIgnitePlayer(int client, int target)
{
	if(!target)
		return false;
		
	LogAction(client, target, "\"%L\" ignited \"%L\"", client, target);
	
	if(!L4D_IsPlayerOnFire(target))
	{
		IgniteEntity(target, 99999.0);
		return true;
	}
	
	return false;
}
void PerformIgniteCommon(int client)
{
	LogAction(client, -1, "\"%L\" ignited common infecteds", client);
	
	for(int ent = -1; (ent = FindEntityByClassname(ent, "infected")) != INVALID_ENT_REFERENCE; )
	{
		if(!GetEntProp(ent, Prop_Send, "m_bIsBurning"))
		{
			IgniteEntity(ent, 99999.0);
			SetEntProp(ent, Prop_Send, "m_bIsBurning", 1);
		}
	}
}
void PerformIgniteWitch(int client)
{
	LogAction(client, -1, "\"%L\" ignited witches", client);
	
	for(int ent = -1; (ent = FindEntityByClassname(ent, "witch")) != INVALID_ENT_REFERENCE; )
	{
		if(!GetEntProp(ent, Prop_Send, "m_bIsBurning"))
		{
			IgniteEntity(ent, 99999.0);
			SetEntProp(ent, Prop_Send, "m_bIsBurning", 1);
		}
	}
}

bool PerformExtinguishPlayer(int client, int target)
{
	if(!target)
		return false;
		
	LogAction(client, target, "\"%L\" extinguished \"%L\"", client, target);
	if(L4D_IsPlayerOnFire(target))
	{
		ExtinguishEntity(target);
		return true;
	}
	return false;
}
void PerformExtinguishCommon(int client)
{
	LogAction(client, -1, "\"%L\" extinguished common infecteds", client);
	for(int ent = -1; (ent = FindEntityByClassname(ent, "infected")) != INVALID_ENT_REFERENCE; )
	{
		if(GetEntProp(ent, Prop_Send, "m_bIsBurning"))
		{
			SetVariantFloat(0.0);
			AcceptEntityInput(ent, "IgniteLifeTime", -1, client);
			SetEntProp(ent, Prop_Send, "m_bIsBurning", 0);
		}
	}
}
void PerformExtinguishWitch(int client)
{
	LogAction(client, -1, "\"%L\" extinguished common infecteds", client);
	for(int ent = -1; (ent = FindEntityByClassname(ent, "witch")) != INVALID_ENT_REFERENCE; )
	{
		if(GetEntProp(ent, Prop_Send, "m_bIsBurning"))
		{
			SetVariantFloat(0.0);
			AcceptEntityInput(ent, "IgniteLifeTime", -1, client);
			SetEntProp(ent, Prop_Send, "m_bIsBurning", 0);
		}
	}
}
void PerformMapName(int client)
{
	LogAction(client, -1, "\"%L\" looked up current map's name", client);
	char map[64];
	GetCurrentMap(map, sizeof(map));
	
	if(client > 0)
	{
		PrintToChat(client, "[SM] %t", "Get map name", map);
	}
	else
	{
		PrintToServer("[SM] %t", "Get map name", map);
	}
}

void PerformUnInfiniteAmmo(int client)
{
	LogAction(client, -1, "\"%L\" reset all infinite ammo modes", client);
	
	for(int i = 1; i <= MaxClients; i++)
	{
		IsInfiniteAmmo[i] = false;
		IsInfiniteUpgrade[i] = -1;
		IsUnlimitedAmmo[i] = false;
	}
}

void PerformInfiniteAmmo(int client, int target)
{
	LogAction(client, target, "\"%L\" toggled infinite ammo mode on \"%L\"", client, target);
	
	IsInfiniteAmmo[target] = !IsInfiniteAmmo[target];
	
	if(!IsInfiniteAmmo[0])
	{
		IsInfiniteAmmo[0] = true;
		RequestFrame(OnInfiniteAmmo);
	}
}

void OnInfiniteAmmo()
{
	bool anyone = false;
	int weapon;
	
	for(int i = 1; i <= MaxClients; i++)
	{
		if(IsInfiniteAmmo[i])
		{
			anyone = true;
			
			if(IsClientInGame(i))
			{
				weapon = GetEntPropEnt(i, Prop_Send, "m_hActiveWeapon");
				
				if (weapon != -1)
				{
					if (HasEntProp(weapon, Prop_Data, "m_iClip1"))
					{
						SetEntProp(weapon, Prop_Data, "m_iClip1", GetMaxClip1(weapon));
					}
				}
			}
		}
	}
	
	if(anyone)
		RequestFrame(OnInfiniteAmmo);
	else
		IsInfiniteAmmo[0] = false;
}

void PerformInfiniteUpgrade(int client, int target, int upgrade)
{
	LogAction(client, target, "\"%L\" toggled infinite upgrade ammo mode on \"%L\"", client, target);
	
	if(upgrade == -1)
		IsInfiniteUpgrade[target] = -1;
	else if(IsInfiniteUpgrade[target] == upgrade)
		IsInfiniteUpgrade[target] = -1;
	else
		IsInfiniteUpgrade[target] = upgrade;
	
	if(IsInfiniteUpgrade[0] != 1)
	{
		IsInfiniteUpgrade[0] = 1;
		RequestFrame(OnInfiniteUpgrade);
	}
}

void OnInfiniteUpgrade()
{
	bool anyone = false;
	int weapon;
	
	for(int i = 1; i <= MaxClients; i++)
	{
		if(0 <= IsInfiniteUpgrade[i] <= 1)
		{
			anyone = true;
			
			if(IsClientInGame(i))
			{
				weapon = GetEntPropEnt(i, Prop_Send, "m_hActiveWeapon");
				
				if (weapon != -1)
				{
					if (HasEntProp(weapon, Prop_Data, "m_iClip1"))
					{
						SetEntProp(weapon, Prop_Data, "m_iClip1", GetMaxClip1(weapon));
					}
				}
				
				weapon = GetPlayerWeaponSlot(i, 0);
				
				if (weapon != -1)
				{
					if (HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
					{
						SetEntProp(weapon, Prop_Send, "m_nUpgradedPrimaryAmmoLoaded", GetMaxClip1(weapon));
						SetEntProp(weapon, Prop_Send, "m_upgradeBitVec", (1 << IsInfiniteUpgrade[i]));
					}
				}
			}
		}
	}
	
	if(anyone)
		RequestFrame(OnInfiniteUpgrade);
	else
		IsInfiniteUpgrade[0] = 0;
}

void PerformUnlimitedAmmo(int client, int target)
{
	LogAction(client, target, "\"%L\" toggled infinite reserve ammo mode on \"%L\"", client, target);
	
	IsUnlimitedAmmo[target] = !IsUnlimitedAmmo[target];
	
	if(!IsUnlimitedAmmo[0])
	{
		IsUnlimitedAmmo[0] = true;
		RequestFrame(OnUnlimitedAmmo);
	}
}

void OnUnlimitedAmmo()
{
	bool anyone = false;
	int weapon;
	
	for(int i = 1; i <= MaxClients; i++)
	{
		if(IsUnlimitedAmmo[i])
		{
			anyone = true;
			
			if(IsClientInGame(i))
			{
				weapon = GetPlayerWeaponSlot(i, 0);
				
				if (weapon != -1)
				{
					if (HasEntProp(weapon, Prop_Data, "m_iPrimaryAmmoType"))
					{
						L4D_SetReserveAmmo(i, weapon, GetMaxAmmo(weapon));
					}
				}
			}
		}
	}
	
	if(anyone)
		RequestFrame(OnUnlimitedAmmo);
	else
		IsUnlimitedAmmo[0] = false;
}

void PerformEntFire(int client, char[] target, char[] action, char[] value = "", char[] duration = "0.0")
{
	LogAction(client, -1, "\"%L\" executed ent_fire: \"%s %s %s %s\"", client, target, action, value, duration);
	
	char code[512];
	if(strcmp(target, "self", false) == 0 || strcmp(target, "!self", false) == 0)
	{
		FormatEx(code, sizeof(code), "DoEntFire(\"!self\", \"%s\", \"%s\", %s, null, EntIndexToHScript(%d))", action, value, duration, client);
	}
	else
	{
		FormatEx(code, sizeof(code), "DoEntFire(\"%s\", \"%s\", \"%s\", %s, null, null)", target, action, value, duration);
	}
	
	SetVariantString(code);
	AcceptEntityInput(client, "RunScriptCode");
}

void DisplayOthersMenu(int client)
{
	Menu menu = new Menu(MenuHandler_Others, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Others", client);
	menu.SetTitle(title);
	menu.ExitBackButton = CheckCommandAccess(client, "sm_admin", ADMFLAG_GENERIC, false);
	
	menu.AddItem(CHOICE1, "Choice drop fire");
	menu.AddItem(CHOICE2, "Choice drop spit");
	menu.AddItem(CHOICE3, "Choice drop vomit jar");
	menu.AddItem(CHOICE4, "Choice vomit");
	menu.AddItem(CHOICE5, "Choice ignite");
	menu.AddItem(CHOICE6, "Choice extinguish");
	menu.AddItem(CHOICE7, "Choice map name");
	menu.AddItem(CHOICE8, "Choice infinite ammo");
	menu.AddItem(CHOICE9, "Choice infinite upgrade");
	menu.AddItem(CHOICE10, "Choice unlimited ammo");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayVomitMenu(int client)
{
	Menu menu = new Menu(MenuHandler_Vomit, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Vomit", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Choice all common infected");
	menu.AddItem(CHOICE2, "Choice all witch");
	AddTargetsToMenu(menu, client, true, true);
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayIgniteMenu(int client)
{
	Menu menu = new Menu(MenuHandler_Ignite, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Ignite", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Choice all common infected");
	menu.AddItem(CHOICE2, "Choice all witch");
	AddTargetsToMenu(menu, client, true, true);
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayExtinguishMenu(int client)
{
	Menu menu = new Menu(MenuHandler_Extinguish, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Extinguish", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Choice all common infected");
	menu.AddItem(CHOICE2, "Choice all witch");
	AddTargetsToMenu(menu, client, true, true);
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayInfiniteAmmoMenu(int client)
{
	Menu menu = new Menu(MenuHandler_InfiniteAmmo, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Infinite ammo", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Choice reset all infinite ammo modes");
	
	int id;
	char name[64], userid[12];
	
	for (int i = 1; i <= MaxClients; i++)
	{
		if (IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_SURVIVOR)
		{
			id = GetClientUserId(i);
			FormatEx(name, sizeof(name), "%N (%d)", i, id);
			FormatEx(userid, sizeof(userid), "%d", id);
			
			menu.AddItem(userid, name);
		}
	}
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayInfiniteUpgradeMenu0(int client)
{
	Menu menu = new Menu(MenuHandler_InfiniteUpgrade0, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Infinite upgrade", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Choice explosive ammo");
	menu.AddItem(CHOICE2, "Choice incendiary ammo");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayInfiniteUpgradeMenu1(int client)
{
	Menu menu = new Menu(MenuHandler_InfiniteUpgrade1, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Infinite upgrade", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Choice reset all infinite ammo modes");
	
	int id;
	char name[64], userid[12];
	
	for (int i = 1; i <= MaxClients; i++)
	{
		if (IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_SURVIVOR)
		{
			id = GetClientUserId(i);
			FormatEx(name, sizeof(name), "%N (%d)", i, id);
			FormatEx(userid, sizeof(userid), "%d", id);
			
			menu.AddItem(userid, name);
		}
	}
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayInfiniteUpgradeMenu2(int client)
{
	Menu menu = new Menu(MenuHandler_InfiniteUpgrade2, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Infinite upgrade", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Choice reset all infinite ammo modes");
	
	int id;
	char name[64], userid[12];
	
	for (int i = 1; i <= MaxClients; i++)
	{
		if (IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_SURVIVOR)
		{
			id = GetClientUserId(i);
			FormatEx(name, sizeof(name), "%N (%d)", i, id);
			FormatEx(userid, sizeof(userid), "%d", id);
			
			menu.AddItem(userid, name);
		}
	}
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayUnlimitedAmmoMenu(int client)
{
	Menu menu = new Menu(MenuHandler_UnlimitedAmmo, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Unlimited ammo", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Choice reset all infinite ammo modes");
	
	int id;
	char name[64], userid[12];
	
	for (int i = 1; i <= MaxClients; i++)
	{
		if (IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_SURVIVOR)
		{
			id = GetClientUserId(i);
			FormatEx(name, sizeof(name), "%N (%d)", i, id);
			FormatEx(userid, sizeof(userid), "%d", id);
			
			menu.AddItem(userid, name);
		}
	}
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_Others(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Others", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplayOthersMenu(param);
	}
}

public int MenuHandler_Others(Menu menu, MenuAction action, int param1, int param2)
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
			DropFire(param1);
		else if (StrEqual(info, CHOICE2))
			DropSpit(param1);
		else if (StrEqual(info, CHOICE3))
			DropVomitJar(param1);
		else if (StrEqual(info, CHOICE4))
		{
			DisplayVomitMenu(param1);
			delete menu;
			return 0;
		}
		else if (StrEqual(info, CHOICE5))
		{
			DisplayIgniteMenu(param1);
			delete menu;
			return 0;
		}
		else if (StrEqual(info, CHOICE6))
		{
			DisplayExtinguishMenu(param1);
			delete menu;
			return 0;
		}
		else if (StrEqual(info, CHOICE7))
		{
			PerformMapName(param1);
		}
		else if (StrEqual(info, CHOICE8))
		{
			DisplayInfiniteAmmoMenu(param1);
			delete menu;
			return 0;
		}
		else if (StrEqual(info, CHOICE9))
		{
			DisplayInfiniteUpgradeMenu0(param1);
			delete menu;
			return 0;
		}
		else if (StrEqual(info, CHOICE10))
		{
			DisplayUnlimitedAmmoMenu(param1);
			delete menu;
			return 0;
		}
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));

		char display[64];

		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice drop fire", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice drop spit", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "Choice drop vomit jar", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "Choice vomit", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "Choice ignite", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "Choice extinguish", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE7))
		{
			Format(display, sizeof(display), "%T", "Choice map name", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE8))
		{
			Format(display, sizeof(display), "%T", "Choice infinite ammo", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE9))
		{
			Format(display, sizeof(display), "%T", "Choice infinite upgrade", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE10))
		{
			Format(display, sizeof(display), "%T", "Choice unlimited ammo", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Vomit(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		delete menu;
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack && hTopMenu != null)
		{
			DisplayOthersMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			Vomit(param1, "infected");
		else if (StrEqual(info, CHOICE2))
			Vomit(param1, "witch");
		else 
		{
			int userid, target;
			
			userid = StringToInt(info);
				
			if ((target = GetClientOfUserId(userid)) == 0)
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
			}
			else if (!CanUserTarget(param1, target))
			{
				PrintToChat(param1, "[SM] %t", "Unable to target");
			}
			else if (!IsPlayerAlive(target))
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
			}
			else
			{
				Vomit(param1, "", target);
			}
		}
		
		DisplayVomitMenu(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));

		char display[64];

		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice all common infected", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice all witch", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Ignite(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		delete menu;
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack && hTopMenu != null)
		{
			DisplayOthersMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			Ignite(param1, "infected");
		else if (StrEqual(info, CHOICE2))
			Ignite(param1, "witch");
		else 
		{
			int userid, target;
			
			userid = StringToInt(info);
				
			if ((target = GetClientOfUserId(userid)) == 0)
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
			}
			else if (!CanUserTarget(param1, target))
			{
				PrintToChat(param1, "[SM] %t", "Unable to target");
			}
			else if (!IsPlayerAlive(target))
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
			}
			else
			{
				Ignite(param1, "", target);
			}
		}
		
		DisplayIgniteMenu(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));

		char display[64];

		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice all common infected", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice all witch", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Extinguish(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		delete menu;
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack && hTopMenu != null)
		{
			DisplayOthersMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			Extinguish(param1, "infected");
		else if (StrEqual(info, CHOICE2))
			Extinguish(param1, "witch");
		else 
		{
			int userid, target;
			
			userid = StringToInt(info);
				
			if ((target = GetClientOfUserId(userid)) == 0)
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
			}
			else if (!CanUserTarget(param1, target))
			{
				PrintToChat(param1, "[SM] %t", "Unable to target");
			}
			else if (!IsPlayerAlive(target))
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
			}
			else
			{
				Extinguish(param1, "", target);
			}
		}
		
		DisplayExtinguishMenu(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));

		char display[64];

		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice all common infected", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice all witch", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_InfiniteAmmo(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		delete menu;
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack && hTopMenu != null)
		{
			DisplayOthersMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
		{
			PerformUnInfiniteAmmo(param1);
			ShowActivity2(param1, "[SM] ", "%t", "Reset all infinite ammo modes");
		}
		else 
		{
			int userid, target;
			
			userid = StringToInt(info);
			
			if ((target = GetClientOfUserId(userid)) == 0)
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
			}
			else if (!CanUserTarget(param1, target))
			{
				PrintToChat(param1, "[SM] %t", "Unable to target");
			}
			else
			{
				InfiniteAmmo(param1, "", target);
			}
		}
		
		DisplayInfiniteAmmoMenu(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));

		char display[64];

		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice reset all infinite ammo modes", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_InfiniteUpgrade0(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		delete menu;
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack && hTopMenu != null)
		{
			DisplayOthersMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			DisplayInfiniteUpgradeMenu1(param1);
		else if (StrEqual(info, CHOICE2))
			DisplayInfiniteUpgradeMenu2(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));

		char display[64];

		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice incendiary ammo", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice explosive ammo", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_InfiniteUpgrade1(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		delete menu;
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayInfiniteUpgradeMenu0(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
		{
			PerformUnInfiniteAmmo(param1);
			ShowActivity2(param1, "[SM] ", "%t", "Reset all infinite ammo modes");
		}
		else 
		{
			int userid, target;
			
			userid = StringToInt(info);
			
			if ((target = GetClientOfUserId(userid)) == 0)
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
			}
			else if (!CanUserTarget(param1, target))
			{
				PrintToChat(param1, "[SM] %t", "Unable to target");
			}
			else
			{
				InfiniteUpgrade(param1, "", target, "incendiary_ammo");
			}
		}
		
		DisplayInfiniteUpgradeMenu1(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));

		char display[64];

		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice reset all infinite ammo modes", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_InfiniteUpgrade2(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		delete menu;
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayInfiniteUpgradeMenu0(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
		{
			PerformUnInfiniteAmmo(param1);
			ShowActivity2(param1, "[SM] ", "%t", "Reset all infinite ammo modes");
		}
		else 
		{
			int userid, target;
			
			userid = StringToInt(info);
			
			if ((target = GetClientOfUserId(userid)) == 0)
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
			}
			else if (!CanUserTarget(param1, target))
			{
				PrintToChat(param1, "[SM] %t", "Unable to target");
			}
			else
			{
				InfiniteUpgrade(param1, "", target, "explosive_ammo");
			}
		}
		
		DisplayInfiniteUpgradeMenu2(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));

		char display[64];

		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice reset all infinite ammo modes", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_UnlimitedAmmo(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		delete menu;
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack && hTopMenu != null)
		{
			DisplayOthersMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
		{
			PerformUnInfiniteAmmo(param1);
			ShowActivity2(param1, "[SM] ", "%t", "Reset all infinite ammo modes");
		}
		else 
		{
			int userid, target;
			
			userid = StringToInt(info);
			
			if ((target = GetClientOfUserId(userid)) == 0)
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
			}
			else if (!CanUserTarget(param1, target))
			{
				PrintToChat(param1, "[SM] %t", "Unable to target");
			}
			else
			{
				UnlimitedAmmo(param1, "", target);
			}
		}
		
		DisplayUnlimitedAmmoMenu(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));

		char display[64];

		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice reset all infinite ammo modes", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public Action Command_Others(int client, int args)
{
	if (client != 0)
	{
		DisplayOthersMenu(client);
	}
	
	return Plugin_Handled;
}

public Action Command_Script(int client, int args)
{
	char arg[512];
	GetCmdArgString(arg, sizeof(arg));
	
	if(!strlen(arg))
	{
		ReplyToCommand(client, "[SM] Usage: sm_script <vscript code>");
		return Plugin_Handled;
	}
	
	LogAction(client, -1, "\"%L\" ran a script:\n%s", client, arg);
	
	Format(arg, sizeof(arg), "local self = PlayerInstanceFromIndex(%d);\n%s", client, arg);
	
	L4D2_ExecVScriptCode(arg);
	
	ShowActivity2(client, "[SM] ", "%t", "Ran script");
	return Plugin_Handled;
}

public Action Command_Console(int client, int args)
{
	LogAction(client, -1, "\"%L\" ran a console command", client);
	
	char arg[512];
	GetCmdArgString(arg, sizeof(arg));
	
	if(!strlen(arg))
		return Plugin_Handled;
		
	ServerCommand(arg);
	
	ShowActivity2(client, "[SM] ", "%t", "Ran console command");
	return Plugin_Handled;
}

public Action Command_DropFire(int client, int args)
{
	if (client != 0)
		DropFire(client);
	
	return Plugin_Handled;
}

public Action Command_DropSpit(int client, int args)
{
	if (client != 0)
		DropSpit(client);
	
	return Plugin_Handled;
}

public Action Command_DropVomitJar(int client, int args)
{
	if (client != 0)
		DropVomitJar(client);
	
	return Plugin_Handled;
}

public Action Command_Vomit(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplayVomitMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_vomit <#userid|name>");
		}
		return Plugin_Handled;
	}
	else
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		Vomit(client, arg);
	}
	
	return Plugin_Handled;
}

public Action Command_Ignite(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplayIgniteMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_ignite <#userid|name>");
		}
		return Plugin_Handled;
	}
	else
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		Ignite(client, arg);
	}
	
	return Plugin_Handled;
}

public Action Command_Extinguish(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplayExtinguishMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_extinguish <#userid|name>");
		}
		return Plugin_Handled;
	}
	else
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		Extinguish(client, arg);
	}
	
	return Plugin_Handled;
}

public Action Command_MapName(int client, int args)
{
	PerformMapName(client);
	
	return Plugin_Handled;
}

public Action Command_UnInfiniteAmmo(int client, int args)
{
	PerformUnInfiniteAmmo(client);
	ShowActivity2(client, "[SM] ", "%t", "Reset all infinite ammo modes");
	
	return Plugin_Handled;
}

public Action Command_InfiniteAmmo(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplayInfiniteAmmoMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_infinite_ammo <#userid|name>");
		}
		return Plugin_Handled;
	}
	else
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		InfiniteAmmo(client, arg);
	}
	
	return Plugin_Handled;
}

public Action Command_InfiniteUpgrade(int client, int args)
{
	
	
	return Plugin_Handled;
}

public Action Command_UnlimitedAmmo(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplayUnlimitedAmmoMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_unlimited_ammo <#userid|name>");
		}
		return Plugin_Handled;
	}
	else
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		UnlimitedAmmo(client, arg);
	}
	
	return Plugin_Handled;
}

public Action Command_EntFire(int client, int args)
{
	if (args < 2)
	{
		ReplyToCommand(client, "[SM] Usage: sm_ent_fire <targetname> <action> [value] [delay]");
		return Plugin_Handled;
	}
	else if(args == 2)
	{
		char arg1[64];
		GetCmdArg(1, arg1, sizeof(arg1));
		char arg2[64];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		EntFire(client, arg1, arg2);
	}
	else if(args == 3)
	{
		char arg1[64];
		GetCmdArg(1, arg1, sizeof(arg1));
		char arg2[64];
		GetCmdArg(2, arg2, sizeof(arg2));
		char arg3[512];
		GetCmdArg(3, arg3, sizeof(arg3));
		
		EntFire(client, arg1, arg2, arg3);
	}
	else if(args == 4)
	{
		char arg1[64];
		GetCmdArg(1, arg1, sizeof(arg1));
		char arg2[64];
		GetCmdArg(2, arg2, sizeof(arg2));
		char arg3[512];
		GetCmdArg(3, arg3, sizeof(arg3));
		char arg4[64];
		GetCmdArg(4, arg4, sizeof(arg4));
		
		EntFire(client, arg1, arg2, arg3, arg4);
	}
	
	return Plugin_Handled;
}

void DropFire(int client)
{
	PerformDropFire(client);
	
	ShowActivity2(client, "[SM] ", "%t", "Dropped fire");
}

void DropSpit(int client)
{
	PerformDropSpit(client);
	
	ShowActivity2(client, "[SM] ", "%t", "Dropped spit");
}

void DropVomitJar(int client)
{
	PerformDropVomitJar(client);
	
	ShowActivity2(client, "[SM] ", "%t", "Dropped vomit jar");
}

void Vomit(int client, char[] arg, int target = 0)
{
	if(strcmp(arg, "common", false) == 0 || strcmp(arg, "infected", false) == 0)
	{
		PerformVomitCommon(client);
		ShowActivity2(client, "[SM] ", "%t", "Vomited commons");
	}
	else if (strcmp(arg, "witch", false) == 0)
	{
		PerformVomitWitch(client);
		ShowActivity2(client, "[SM] ", "%t", "Vomited witches");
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
		
		bool anyone = false;
		
		for (int i = 0; i < target_count; i++)
		{
			if (PerformVomitPlayer(client, target_list[i]))
				anyone = true;
		}
		
		if (tn_is_ml)
		{
			ShowActivity2(client, "[SM] ", "%t", "Vomited", target_name);
		}
		else if(anyone)
		{
			ShowActivity2(client, "[SM] ", "%t", "Vomited", "_s", target_name);
		}
	}
}

void Ignite(int client, char[] arg, int target = 0)
{
	if(strcmp(arg, "common", false) == 0 || strcmp(arg, "infected", false) == 0)
	{
		PerformIgniteCommon(client);
		ShowActivity2(client, "[SM] ", "%t", "Ignited commons");
	}
	else if (strcmp(arg, "witch", false) == 0)
	{
		PerformIgniteWitch(client);
		ShowActivity2(client, "[SM] ", "%t", "Ignited witches");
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
		
		bool anyone = false;
		
		for (int i = 0; i < target_count; i++)
		{
			if (PerformIgnitePlayer(client, target_list[i]))
				anyone = true;
		}
		
		if (tn_is_ml)
		{
			ShowActivity2(client, "[SM] ", "%t", "Ignited", target_name);
		}
		else if(anyone)
		{
			ShowActivity2(client, "[SM] ", "%t", "Ignited", "_s", target_name);
		}
	}
}


void Extinguish(int client, char[] arg, int target = 0)
{
	if(strcmp(arg, "common", false) == 0 || strcmp(arg, "infected", false) == 0)
	{
		PerformExtinguishCommon(client);
		ShowActivity2(client, "[SM] ", "%t", "Extinguished commons");
	}
	else if (strcmp(arg, "witch", false) == 0)
	{
		PerformExtinguishWitch(client);
		ShowActivity2(client, "[SM] ", "%t", "Extinguished witches");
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
		
		bool anyone = false;
		
		for (int i = 0; i < target_count; i++)
		{
			if (PerformExtinguishPlayer(client, target_list[i]))
				anyone = true;
		}
		
		if (tn_is_ml)
		{
			ShowActivity2(client, "[SM] ", "%t", "Extinguished", target_name);
		}
		else if (anyone)
		{
			ShowActivity2(client, "[SM] ", "%t", "Extinguished", "_s", target_name);
		}
	}
}

void InfiniteAmmo(int client, char[] arg, int target = 0)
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
		PerformInfiniteAmmo(client, target_list[i])
	}
	
	if (tn_is_ml)
	{
		ShowActivity2(client, "[SM] ", "%t", "Toggled infinite ammo on target", target_name);
	}
	else
	{
		ShowActivity2(client, "[SM] ", "%t", "Toggled infinite ammo on target", "_s", target_name);
	}
}

void InfiniteUpgrade(int client, char[] arg, int target = 0, char[] arg2 = "incendiary_ammo")
{
	int upgrade;
	if(strcmp(arg2, "incendiary_ammo") == 0 || strcmp(arg2, "0") == 0)
		upgrade = 0;
	else if(strcmp(arg2, "explosive_ammo") == 0 || strcmp(arg2, "1") == 0)
		upgrade = 1;
	else
	{
		ReplyToCommand(client, "[SM] Usage: sm_infinite_upgrade <#userid|name> <upgrade>");
		return;
	}
	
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
		PerformInfiniteUpgrade(client, target_list[i], upgrade)
	}
	
	if (tn_is_ml)
	{
		ShowActivity2(client, "[SM] ", "%t", "Toggled infinite upgrade on target", target_name);
	}
	else
	{
		ShowActivity2(client, "[SM] ", "%t", "Toggled infinite upgrade on target", "_s", target_name);
	}
}

void UnlimitedAmmo(int client, char[] arg, int target = 0)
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
		PerformUnlimitedAmmo(client, target_list[i])
	}
	
	if (tn_is_ml)
	{
		ShowActivity2(client, "[SM] ", "%t", "Toggled unlimited ammo on target", target_name);
	}
	else
	{
		ShowActivity2(client, "[SM] ", "%t", "Toggled unlimited ammo on target", "_s", target_name);
	}
}

void EntFire(int client, char[] targetname, char[] action, char[] value = "", char[] delay = "0.0")
{
	PerformEntFire(client, targetname, action, value, delay);
	ShowActivity2(client, "[SM] ", "%t", "Executed ent_fire");
}