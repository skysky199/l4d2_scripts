/*
	Event Lib - Debug by skysky199 (STEAM_1:0:56199937)
*/

/*
	On Think Events
	*Note:
		Fire every 0.033 ~ 0.01 seconds, depends on ticks
	
	*Params:
		none
		
	*Example:
		::EventLib.OnThink.Scanner.FUNC_NAME <- function()
		{
			//do something...
		}
*/

if("OnThink" in EventLib)
{
	::EventLib.OnThink.Scanner.Debug <- function()
	{
		//printl("OnThink.Scanner Time: " + Time());
		//ClientPrint(null, HUD_PRINTTALK, "OnThink.Scanner: ");
	}
}

/*
	On Player Run Cmd Events
	*Note:
		Fire when a human press any button
	
	*Params:
		1. human entity instance
		2. human userid
		3. button bitflags
		
	*Example:
		::EventLib.OnPlayerRunCmd.Scanner.FUNC_NAME <- function(player, player_id, button)
		{
			//do something...
		}
		
	*Buttons:
	(Copy from VSLib)
		// More button values to be used with IsPressingButton()
		BUTTON_ATTACK 		= 1
		BUTTON_JUMP			= 2
		BUTTON_DUCK			= 4
		BUTTON_FORWARD		= 8
		BUTTON_BACK			= 16
		BUTTON_USE			= 32
		BUTTON_CANCEL		= 64
		BUTTON_LEFT			= 128
		BUTTON_RIGHT		= 256
		BUTTON_MOVELEFT		= 512			// move left key (e.g. A)
		BUTTON_MOVERIGHT	= 1024			// move right key (e.g. D)
		BUTTON_SHOVE		= 2048
		BUTTON_RUN			= 4096
		BUTTON_RELOAD		= 8192
		BUTTON_ALT1			= 16384
		BUTTON_ALT2			= 32768
		BUTTON_SCORE		= 65536			// Used by client.dll for when scoreboard is held down
		BUTTON_WALK			= 131072		// Player is holding the walk key
		BUTTON_ZOOM			= 524288		// Zoom key
		BUTTON_WEAPON1		= 1048576		// weapon defines these bits
		BUTTON_WEAPON2		= 2097152		// weapon defines these bits
		BUTTON_BULLRUSH		= 4194304
		BUTTON_GRENADE1		= 8388608		// grenade 1
		BUTTON_GRENADE2		= 16777216		// grenade 2
		BUTTON_LOOKSPIN		= 0x2000000		// lookspin if bound #shotgunefx
*/

if("OnPlayerRunCmd" in EventLib)
{
	::EventLib.OnPlayerRunCmd.Scanner.Debug <- function(Player, PlayerID, Button)
	{
		printl("OnPlayerRunCmd.Scanner Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnPlayerRunCmd.Scanner: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Button.tostring());
		
		if (Button & BUTTON_ATTACK)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_ATTACK");
		if (Button & BUTTON_JUMP)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_JUMP");
		if (Button & BUTTON_DUCK)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_DUCK");
		if (Button & BUTTON_FORWARD)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_FORWARD");
		if (Button & BUTTON_BACK)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_BACK");
		if (Button & BUTTON_USE)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_USE");
		if (Button & BUTTON_CANCEL)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_CANCEL");
		if (Button & BUTTON_LEFT)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_LEFT");
		if (Button & BUTTON_RIGHT)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_RIGHT");
		if (Button & BUTTON_MOVELEFT)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_MOVELEFT");
		if (Button & BUTTON_MOVERIGHT)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_MOVERIGHT");
		if (Button & BUTTON_SHOVE)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_SHOVE");
		if (Button & BUTTON_RUN)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_RUN");
		if (Button & BUTTON_RELOAD)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_RELOAD");
		if (Button & BUTTON_ALT1)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_ALT1");
		if (Button & BUTTON_ALT2)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_ALT2");
		if (Button & BUTTON_SCORE)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_SCORE");
		if (Button & BUTTON_WALK)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_WALK");
		if (Button & BUTTON_ZOOM)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_ZOOM");
		if (Button & BUTTON_WEAPON1)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_WEAPON1");
		if (Button & BUTTON_WEAPON2)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_WEAPON2");
		if (Button & BUTTON_BULLRUSH)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_BULLRUSH");
		if (Button & BUTTON_GRENADE1)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_GRENADE1");
		if (Button & BUTTON_GRENADE2)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_GRENADE2");
		if (Button & BUTTON_LOOKSPIN)
			ClientPrint(null, HUD_PRINTTALK, "BUTTON_LOOKSPIN");
	}
}

/*
	On Tank Rock Events
	*Note:
		Fire when a tank grabs/releases a rock, and a rock hits.
	
	*Params:
		Grab: Release:
		1. tank entity instance
		2. tank userid
		3. rock entity instance
		4. rock entity index
		5. rock position on grab
		
		Hit:
		1. tank entity instance
		2. tank userid
		3. victim entity instance (null if no one or not a player)
		4. victim userid
		5. rock position on grab
		
	*Example:
		::EventLib.OnTankRock.Grab.FUNC_NAME <- function(tank, tank_index, rock, rock_index, position)
		{
			//do something...
		}
*/

if("OnTankRock" in EventLib)
{
	::EventLib.OnTankRock.Grab.Debug <- function(Tank, TankID, Rock, RockIndex, Position)
	{
		printl("OnTankRock.Grab Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnTankRock.Grab: " + Tank.tostring() + ", " + TankID.tostring());
		ClientPrint(null, HUD_PRINTTALK, Rock.tostring() + ", " + RockIndex.tostring() + ", " + Position.tostring());
	}
	::EventLib.OnTankRock.Release.Debug <- function(Tank, TankID, Rock, RockIndex, Position)
	{
		printl("OnTankRock.Release Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnTankRock.Release: " + Tank.tostring() + ", " + TankID.tostring());
		ClientPrint(null, HUD_PRINTTALK, Rock.tostring() + ", " + RockIndex.tostring() + ", " + Position.tostring());
	}
	::EventLib.OnTankRock.Hit.Debug <- function(Tank, TankID, Victim, VictimID, Position)
	{
		printl("OnTankRock.Hit Time: " + Time());
		if(!Tank)
			Tank = "(null)";
		if(!Victim)
			Victim = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTankRock.Hit: " + Tank.tostring() + ", " + TankID.tostring());
		ClientPrint(null, HUD_PRINTTALK, Victim.tostring() + ", " + VictimID.tostring() + ", " + Position.tostring());
	}
}

/*
	On Scene Played Events
	*Note:
		Fire when a survivor's scene is played.
	
	*Params:
		1. owner entity instance
		2. owner userid
		3. scene entity instance
		4. scene entity index
		
	*Example:
		::EventLib.OnScenePlayed.Scanner.FUNC_NMAE <- function(player, player_id, scene, scene_index)
		{
			//do something...
		}
*/

if("OnScenePlayed" in EventLib)
{
	::EventLib.OnScenePlayed.Scanner.Debug <- function(Player, PlayerID, Scene, SceneIndex)
	{
		printl("OnScenePlayed.Scanner Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnScenePlayed.Scanner: " + Player.tostring() + ", " + PlayerID.tostring());
		ClientPrint(null, HUD_PRINTTALK, Scene.tostring() + ", " + SceneIndex.tostring());
	}
}

/*
	On Finale Start Events
	*Note:
		Fire when finale starts.
	
	*Params:
		No params.
		
	*Example:
		::EventLib.OnFinaleStart.Scanner.FUNC_NMAE <- function()
		{
			//do something...
		}
*/

if("OnFinaleStart" in EventLib)
{
	::EventLib.OnFinaleStart.Scanner.Debug <- function()
	{
		printl("OnFinaleStart.Scanner Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnFinaleStart.Scanner");
	}
}

/*
	On Begin Custom Finale Stage Events
	*Note:
		Fire every scripted panic event or (custom) finale stage change.
	
	*Params:
		1. finale stage number
		2. finale stage type (PANIC, TANK, etc.) 
		
	*Example:
		::EventLib.OnBeginCustomFinaleStage.Scanner.FUNC_NMAE <- function(stage_num, stage_type)
		{
			//do something...
		}
*/

if("OnBeginCustomFinaleStage" in EventLib)
{
	::EventLib.OnBeginCustomFinaleStage.Scanner.Debug <- function(stage_num, stage_type)
	{
		printl("OnBeginCustomFinaleStage.Scanner Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnBeginCustomFinaleStage.Scanner: " + stage_num.tostring() + ", " + stage_type.tostring());
	}
}

/*
	On Weapon Switch Events
	*Note:
		Fire when survivors switch their weapons, and also when they die, drop, or pick up items.
		Return true to force survivor to switch to the previous weapon.
		
	*Params:
		1. player entity instance
		2. player userid
		3. weapon entity instance
		4. previous weapon entity instance
		
	*Example:
		::EventLib.OnWeaponSwitch.Scanner.FUNC_NMAE <- function(player, player_id, weapon, pre_weapon)
		{
			//do something...
		}
*/

if("OnWeaponSwitch" in EventLib)
{
	::EventLib.OnWeaponSwitch.Scanner.Debug <- function(Player, PlayerID, Weapon, PreWeapon)
	{
		if(!Weapon)
			Weapon = "(null)";
		if(!PreWeapon)
			PreWeapon = "(null)";
		printl("OnWeaponSwitch.Scanner Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnWeaponSwitch.Scanner: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Weapon.tostring() + ", " + PreWeapon.tostring());
		
		return false;
	}
}

/*
	On Entity Spawned Events
	*Note:
		Fires when an entity is spawned.
		Recalculates every round.
		As a result, it fires for worldspawn every round, even if it is not respawned.
	
	*Params:
		1. entity instance
		2. entity index
		3. entity classname
		
	*Example:
		::EventLib.OnEntitySpawned.Scanner.FUNC_NMAE <- function(entity, entity_index, classname)
		{
			//do something...
		}
*/

if("OnEntitySpawned" in EventLib)
{
	::EventLib.OnEntitySpawned.Scanner.Debug <- function(Entity, EntityIndex, Classname)
	{
		printl("OnEntitySpawned.Scanner Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnEntitySpawned.Scanner: " + Entity.tostring() + ", " + EntityIndex.tostring() + ", " + Classname.tostring());
	}
}

/*
	On Infected Spawned Events
	*Note:
		Fire when a common infected spawned.
	
	*Params:
		1. entity instance
		2. entity index
		3. entity m_Gender
		
	*Example:
		::EventLib.OnInfectedSpawned.Scanner.FUNC_NMAE <- function(entity, entity_index, gender)
		{
			//do something...
		}
*/

if("OnInfectedSpawned" in EventLib)
{
	::EventLib.OnInfectedSpawned.Scanner.Debug <- function(Entity, EntityIndex, Gender)
	{
		printl("OnInfectedSpawned.Scanner Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnInfectedSpawned.Scanner: " + Entity.tostring() + ", " + EntityIndex.tostring() + ", " + Gender.tostring());
	}
}

/*
	On Reload Finished Events
	*Note:
		Fire when 
		(for shotguns) a shell is inserted.
		(for others) reloading is finished.
	
	*Params:
		1. (owner) player instance
		2. (owner) player userid
		3. weapon instance
		4. is weapon a shotgun?
		
	*Example:
		::EventLib.OnReloadFinished.Scanner.FUNC_NMAE <- function(player, player_id, weapon, isshotgun)
		{
			//do something...
		}
*/

if("OnReloadFinished" in EventLib)
{
	::EventLib.OnReloadFinished.Scanner.Debug <- function(Player, PlayerID, Weapon, IsShotgun)
	{
		printl("OnReloadFinished.Scanner Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnReloadFinished.Scanner: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Weapon.tostring() + ", " + IsShotgun.tostring());
	}
}

/*
	On Flashlight Events
	*Note:
		Fire when a human survivor turns on/off flashlight.
	
	*Params:
		1. player instance
		2. player userid
		3. false = On -> Off, true = Off -> On
		
	*Example:
		::EventLib.OnFlashlight.Scanner.FUNC_NMAE <- function(player, player_id, state)
		{
			//do something...
		}
*/

if("OnFlashlight" in EventLib)
{
	::EventLib.OnFlashlight.Scanner.Debug <- function(Player, PlayerID, State)
	{
		printl("OnFlashlight.Scanner Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnFlashlight.Scanner: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + State.tostring());
	}
}

/*
	On Player Button Events
	*Note:
		Fire when a player (including bots) press/hold/release any button.
		Order: press -> hold -> release
	
	*Params:
		Press: Hold: Release:
		1. player entity instance
		2. player userid
		3. button bitflags
		
	*Example:
		::EventLib.OnPlayerButton.Press.FUNC_NAME <- function(player, player_id, button)
		{
			//do something...
		}
		
		::EventLib.OnPlayerButton.Hold.FUNC_NAME <- function(player, player_id, button)
		{
			//do something...
		}
		
		::EventLib.OnPlayerButton.Release.FUNC_NAME <- function(player, player_id, button)
		{
			//do something...
		}
*/

if ("OnPlayerButton" in ::EventLib)
{
	::EventLib.OnPlayerButton.Press.Debug <- function(Player, PlayerID, Button)
	{
		printl("OnPlayerButton.Press Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnPlayerButton.Press: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Button.tostring());
	}
	
	::EventLib.OnPlayerButton.Hold.Debug <- function(Player, PlayerID, Button)
	{
		printl("OnPlayerButton.Hold Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnPlayerButton.Hold: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Button.tostring());
	}
	
	::EventLib.OnPlayerButton.Release.Debug <- function(Player, PlayerID, Button)
	{
		printl("OnPlayerButton.Release Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnPlayerButton.Release: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Button.tostring());
	}
}

/*
	On Grenade Thrown Events
	*Note:
		Fire when a survivor has throws a grenade or fires a grenade launcher.
		The projectile may be null.
	
	*Params:
		1. player instance
		2. player userid
		3. projectile entity instance
		4. projectile entity index
		
	*Example:
		::EventLib.OnGrenadeThrown.Molotov.FUNC_NMAE <- function(player, player_id, prj, prj_index)
		{
			//do something...
		}
*/

if("OnGrenadeThrown" in EventLib)
{
	::EventLib.OnGrenadeThrown.Molotov.Debug <- function(Player, PlayerID, Projectile, ProjectileIndex)
	{
		if(Projectile == null)
			Projectile = "(null)";
		
		printl("OnGrenadeThrown.Molotov Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnGrenadeThrown.Molotov: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Projectile.tostring() + ", " + ProjectileIndex.tostring());
	}
	
	::EventLib.OnGrenadeThrown.VomitJar.Debug <- function(Player, PlayerID, Projectile, ProjectileIndex)
	{
		if(Projectile == null)
			Projectile = "(null)";
		
		printl("OnGrenadeThrown.VomitJar Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnGrenadeThrown.VomitJar: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Projectile.tostring() + ", " + ProjectileIndex.tostring());
	}
	
	::EventLib.OnGrenadeThrown.PipeBomb.Debug <- function(Player, PlayerID, Projectile, ProjectileIndex)
	{
		if(Projectile == null)
			Projectile = "(null)";
		
		printl("OnGrenadeThrown.PipeBomb Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnGrenadeThrown.PipeBomb: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Projectile.tostring() + ", " + ProjectileIndex.tostring());
	}
	
	::EventLib.OnGrenadeThrown.Launcher.Debug <- function(Player, PlayerID, Projectile, ProjectileIndex)
	{
		if(Projectile == null)
			Projectile = "(null)";
		
		printl("OnGrenadeThrown.Launcher Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnGrenadeThrown.Launcher: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Projectile.tostring() + ", " + ProjectileIndex.tostring());
	}
}