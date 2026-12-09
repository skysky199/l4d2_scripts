/*
	Constant Lib by skysky199 (STEAM_1:0:56199937)
	Most copy from VSLib and Left 4 DHooks
*/

if ("ConstantLib" in getroottable())
	return;

getconsttable()["MaxClients"] <- 18; //dynamic, do not modify here.

/**
 * Constants in EasyLogic (VSLib)
 */
// Difficulty to be used with OnDifficulty()
getconsttable()["EASY"] <- "easy";
getconsttable()["NORMAL"] <- "normal";
getconsttable()["ADVANCED"] <- "hard";
getconsttable()["EXPERT"] <- "impossible";

// Materials to be used with OnBrokeBreakable()
getconsttable()["MAT_CEILINGTILE"] <- 0;
getconsttable()["MAT_GLASS"] <- 1;
getconsttable()["MAT_METAL"] <- 2;
getconsttable()["MAT_COMPUTER"] <- 2;
getconsttable()["MAT_FLESH"] <- 4;
getconsttable()["MAT_WOOD"] <- 8;
getconsttable()["MAT_CINDERBLOCK"] <- 64;
getconsttable()["MAT_ROCKS"] <- 64;

// Used with OnBotQuery()
getconsttable()["BOT_QUERY_NOTARGET"] <- 1;

// Miscellaneous Director constants
getconsttable()["FINALE_GAUNTLET_1"] <- 0;
getconsttable()["FINALE_HORDE_ATTACK_1"] <- 1;
getconsttable()["FINALE_HALFTIME_BOSS"] <- 2;
getconsttable()["FINALE_GAUNTLET_2"] <- 3;
getconsttable()["FINALE_HORDE_ATTACK_2"] <- 4;
getconsttable()["FINALE_FINAL_BOSS"] <- 5;
getconsttable()["FINALE_HORDE_ESCAPE"] <- 6;
getconsttable()["FINALE_CUSTOM_PANIC"] <- 7;
getconsttable()["FINALE_CUSTOM_TANK"] <- 8;
getconsttable()["FINALE_CUSTOM_SCRIPTED"] <- 9;
getconsttable()["FINALE_CUSTOM_DELAY"] <- 10;
getconsttable()["FINALE_CUSTOM_CLEAROUT"] <- 11;
getconsttable()["FINALE_GAUNTLET_START"] <- 12;
getconsttable()["FINALE_GAUNTLET_HORDE"] <- 13;
getconsttable()["FINALE_GAUNTLET_HORDE_BONUSTIME"] <- 14;
getconsttable()["FINALE_GAUNTLET_BOSS_INCOMING"] <- 15;
getconsttable()["FINALE_GAUNTLET_BOSS"] <- 16;
getconsttable()["FINALE_GAUNTLET_ESCAPE"] <- 17;

getconsttable()["SCRIPTED_SPAWN_FINALE"] <- 0;
getconsttable()["SCRIPTED_SPAWN_SURVIVORS"] <- 1;
getconsttable()["SCRIPTED_SPAWN_BATTLEFIELD"] <- 2;
getconsttable()["SCRIPTED_SPAWN_POSITIONAL"] <- 3;

getconsttable()["SPAWNDIR_N"] <- (1 << 0);
getconsttable()["SPAWNDIR_NE"] <- (1 << 1);
getconsttable()["SPAWNDIR_E"] <- (1 << 2);
getconsttable()["SPAWNDIR_SE"] <- (1 << 3);
getconsttable()["SPAWNDIR_S"] <- (1 << 4);
getconsttable()["SPAWNDIR_SW"] <- (1 << 5);
getconsttable()["SPAWNDIR_W"] <- (1 << 6);
getconsttable()["SPAWNDIR_NW"] <- (1 << 7);

getconsttable()["SPAWN_NO_PREFERENCE"] <- -1;
getconsttable()["SPAWN_ANYWHERE"] <- 0;
getconsttable()["SPAWN_FINALE"] <- 0;
getconsttable()["SPAWN_BEHIND_SURVIVORS"] <- 1;
getconsttable()["SPAWN_SURVIVORS"] <- 1;
getconsttable()["SPAWN_BATTLEFIELD"] <- 2;
getconsttable()["SPAWN_NEAR_IT_VICTIM"] <- 2;
getconsttable()["SPAWN_POSITIONAL"] <- 3;
getconsttable()["SPAWN_SPECIALS_IN_FRONT_OF_SURVIVORS"] <- 3;
getconsttable()["SPAWN_SPECIALS_ANYWHERE"] <- 4;
getconsttable()["SPAWN_FAR_AWAY_FROM_SURVIVORS"] <- 5;
getconsttable()["SPAWN_ABOVE_SURVIVORS"] <- 6;
getconsttable()["SPAWN_IN_FRONT_OF_SURVIVORS"] <- 7;
getconsttable()["SPAWN_VERSUS_FINALE_DISTANCE"] <- 8;
getconsttable()["SPAWN_LARGE_VOLUME"] <- 9;
getconsttable()["SPAWN_NEAR_POSITION"] <- 10;

// Reasons to be used with OnShutdown()
getconsttable()["SCRIPT_SHUTDOWN_MANUAL"] <- 0;
getconsttable()["SCRIPT_SHUTDOWN_ROUND_RESTART"] <- 1;
getconsttable()["SCRIPT_SHUTDOWN_TEAM_SWAP"] <- 2;
getconsttable()["SCRIPT_SHUTDOWN_LEVEL_TRANSITION"] <- 3;
getconsttable()["SCRIPT_SHUTDOWN_EXIT_GAME"] <- 4;

// Nav Attributes
getconsttable()["NAV_MESH_INVALID"] <- 0;
getconsttable()["NAV_MESH_CROUCH"] <- 1;				// must crouch to use this node/area
getconsttable()["NAV_MESH_JUMP"] <- 2;					// must jump to traverse this area (only used during generation)
getconsttable()["NAV_MESH_PRECISE"] <- 4;				// do not adjust for obstacles, just move along area
getconsttable()["NAV_MESH_NO_JUMP"] <- 8;				// inhibit discontinuity jumping
getconsttable()["NAV_MESH_STOP"] <- 16;					// must stop when entering this area
getconsttable()["NAV_MESH_RUN"] <- 32;					// must run to traverse this area
getconsttable()["NAV_MESH_WALK"] <- 64;					// must walk to traverse this area
getconsttable()["NAV_MESH_AVOID"] <- 128;				// avoid this area unless alternatives are too dangerous
getconsttable()["NAV_MESH_TRANSIENT"] <- 256;			// area may become blocked, and should be periodically checked
getconsttable()["NAV_MESH_DONT_HIDE"] <- 512;			// area should not be considered for hiding spot generation
getconsttable()["NAV_MESH_STAND"] <- 1024;				// bots hiding in this area should stand
getconsttable()["NAV_MESH_NO_HOSTAGES"] <- 2048;		// hostages shouldn't use this area
getconsttable()["NAV_MESH_STAIRS"] <- 4096;				// this area represents stairs, do not attempt to climb or jump them - just walk up
getconsttable()["NAV_MESH_NO_MERGE"] <- 8192;			// don't merge this area with adjacent areas
getconsttable()["NAV_MESH_OBSTACLE_TOP"] <- 16384;		// this nav area is the climb point on the tip of an obstacle
getconsttable()["NAV_MESH_CLIFF"] <- 32768;				// this nav area is adjacent to a drop of at least CliffHeight
getconsttable()["NAV_MESH_TANK_ONLY"] <- 65536;
getconsttable()["NAV_MESH_MOB_ONLY"] <- 131072;
getconsttable()["NAV_MESH_PLAYERCLIP"] <- 262144;
getconsttable()["NAV_MESH_BREAKABLEWALL"] <- 524288;
getconsttable()["NAV_MESH_MOSTLY_FLAT"] <- 536870912;
getconsttable()["NAV_MESH_HAS_ELEVATOR"] <- 1073741824;
getconsttable()["NAV_MESH_NAV_BLOCKER"] <- -2147483648;

// Nav Spawn Attributes
getconsttable()["TERROR_NAV_EMPTY"] <- 2;
getconsttable()["TERROR_NAV_STOP_SCAN"] <- 4;
getconsttable()["TERROR_NAV_BATTLESTATION"] <- 32;
getconsttable()["TERROR_NAV_FINALE"] <- 64;
getconsttable()["TERROR_NAV_PLAYER_START"] <- 128;
getconsttable()["TERROR_NAV_BATTLEFIELD"] <- 256;
getconsttable()["TERROR_NAV_IGNORE_VISIBILITY"] <- 512;
getconsttable()["TERROR_NAV_NOT_CLEARABLE"] <- 1024;
getconsttable()["TERROR_NAV_CHECKPOINT"] <- 2048;
getconsttable()["TERROR_NAV_OBSCURED"] <- 4096;
getconsttable()["TERROR_NAV_NO_MOBS"] <- 8192;
getconsttable()["TERROR_NAV_THREAT"] <- 16384;
getconsttable()["TERROR_NAV_RESCUE_VEHICLE"] <- 32768;
getconsttable()["TERROR_NAV_RESCUE_CLOSET"] <- 65536;
getconsttable()["TERROR_NAV_ESCAPE_ROUTE"] <- 131072;
getconsttable()["TERROR_NAV_DESTROYED_DOOR"] <- 262144;
getconsttable()["TERROR_NAV_NOTHREAT"] <- 524288;
getconsttable()["TERROR_NAV_LYINGDOWN"] <- 1048576;

/**
 * Constants in Entity (VSLib)
 */
getconsttable()["InvalidEntity"] <- null;

// Teams
getconsttable()["UNKNOWN"] <- 0; /**< Anything that is unknown. */
getconsttable()["SPECTATORS"] <- 1;
getconsttable()["SURVIVORS"] <- 2;
getconsttable()["INFECTED"] <- 3;
getconsttable()["L4D1_SURVIVORS"] <- 4;

// "Gender" types, to be used with GetGender()
getconsttable()["MALE"] <- 1;
getconsttable()["FEMALE"] <- 2;

// "Zombie" types, to be used with GetPlayerType()
getconsttable()["Z_INFECTED"] <- 0;
getconsttable()["Z_COMMON"] <- 0;
getconsttable()["Z_SMOKER"] <- 1;
getconsttable()["Z_BOOMER"] <- 2;
getconsttable()["Z_HUNTER"] <- 3;
getconsttable()["Z_SPITTER"] <- 4;
getconsttable()["Z_JOCKEY"] <- 5;
getconsttable()["Z_CHARGER"] <- 6;
getconsttable()["Z_WITCH"] <- 7;
getconsttable()["Z_TANK"] <- 8;
getconsttable()["Z_SURVIVOR"] <- 9;
getconsttable()["Z_MOB"] <- 10;
getconsttable()["Z_WITCH_BRIDE"] <- 11;

// "Uncommon" types, to be used with GetUncommonInfected()
getconsttable()["Z_CEDA"] <- 11;
getconsttable()["Z_MUD"] <- 12;
getconsttable()["Z_ROADCREW"] <- 13;
getconsttable()["Z_FALLEN"] <- 14;
getconsttable()["Z_RIOT"] <- 15;
getconsttable()["Z_CLOWN"] <- 16;
getconsttable()["Z_JIMMY"] <- 17;

// Survivor IDs to be used with GetSurvivorCharacter() and Utils.SpawnL4D1Survivor()
getconsttable()["NICK"] <- 0;
getconsttable()["ROCHELLE"] <- 1;
getconsttable()["COACH"] <- 2;
getconsttable()["ELLIS"] <- 3;
getconsttable()["BILL"] <- 4;
getconsttable()["ZOEY"] <- 5;
getconsttable()["FRANCIS"] <- 6;
getconsttable()["LOUIS"] <- 7;
getconsttable()["SURVIVOR"] <- 9;

// "Ammo" types, to be used with network properties
getconsttable()["AMMOTYPE_PISTOL"] <- 1;
getconsttable()["AMMOTYPE_MAGNUM"] <- 2;
getconsttable()["AMMOTYPE_ASSAULTRIFLE"] <- 3;
getconsttable()["AMMOTYPE_MINIGUN"] <- 4;
getconsttable()["AMMOTYPE_SMG"] <- 5;
getconsttable()["AMMOTYPE_M60"] <- 6;
getconsttable()["AMMOTYPE_SHOTGUN"] <- 7;
getconsttable()["AMMOTYPE_AUTOSHOTGUN"] <- 8;
getconsttable()["AMMOTYPE_HUNTINGRIFLE"] <- 9;
getconsttable()["AMMOTYPE_SNIPERRIFLE"] <- 10;
getconsttable()["AMMOTYPE_TURRET"] <- 11;
getconsttable()["AMMOTYPE_PIPEBOMB"] <- 12;
getconsttable()["AMMOTYPE_MOLOTOV"] <- 13;
getconsttable()["AMMOTYPE_VOMITJAR"] <- 14;
getconsttable()["AMMOTYPE_PAINPILLS"] <- 15;
getconsttable()["AMMOTYPE_FIRSTAID"] <- 16;
getconsttable()["AMMOTYPE_GRENADELAUNCHER"] <- 17;
getconsttable()["AMMOTYPE_ADRENALINE"] <- 18;
getconsttable()["AMMOTYPE_CHAINSAW"] <- 19;

// More button values to be used with IsPressingButton()
getconsttable()["BUTTON_ATTACK"] <- 1;
getconsttable()["BUTTON_JUMP"] <- 2;
getconsttable()["BUTTON_DUCK"] <- 4;
getconsttable()["BUTTON_FORWARD"] <- 8;
getconsttable()["BUTTON_BACK"] <- 16;
getconsttable()["BUTTON_USE"] <- 32;
getconsttable()["BUTTON_CANCEL"] <- 64;
getconsttable()["BUTTON_LEFT"] <- 128;
getconsttable()["BUTTON_RIGHT"] <- 256;
getconsttable()["BUTTON_MOVELEFT"] <- 512; // move left key (e.g. A)
getconsttable()["BUTTON_MOVERIGHT"] <- 1024; // move right key (e.g. D)
getconsttable()["BUTTON_SHOVE"] <- 2048;
getconsttable()["BUTTON_RUN"] <- 4096;
getconsttable()["BUTTON_RELOAD"] <- 8192;
getconsttable()["BUTTON_ALT1"] <- 16384;
getconsttable()["BUTTON_ALT2"] <- 32768;
getconsttable()["BUTTON_SCORE"] <- 65536;   // Used by client.dll for when scoreboard is held down
getconsttable()["BUTTON_WALK"] <- 131072; // Player is holding the walk key
getconsttable()["BUTTON_ZOOM"] <- 524288; // Zoom key
getconsttable()["BUTTON_WEAPON1"] <- 1048576; // weapon defines these bits
getconsttable()["BUTTON_WEAPON2"] <- 2097152; // weapon defines these bits
getconsttable()["BUTTON_BULLRUSH"] <- 4194304;
getconsttable()["BUTTON_GRENADE1"] <- 8388608; // grenade 1
getconsttable()["BUTTON_GRENADE2"] <- 16777216; // grenade 2
getconsttable()["BUTTON_LOOKSPIN"] <- 0x2000000; // lookspin if bound #shotgunefx

// Hitgroups to be used with m_LastHitGroup
getconsttable()["HITGROUP_GENERIC"] <- 0;
getconsttable()["HITGROUP_HEAD"] <- 1;
getconsttable()["HITGROUP_CHEST"] <- 2;
getconsttable()["HITGROUP_STOMACH"] <- 3;
getconsttable()["HITGROUP_LEFTARM"] <- 4;
getconsttable()["HITGROUP_RIGHTARM"] <- 5;
getconsttable()["HITGROUP_LEFTLEG"] <- 6;
getconsttable()["HITGROUP_RIGHTLEG"] <- 7;
getconsttable()["HITGROUP_GEAR"] <- 10; // alerts NPC, but doesn't do damage or bleed (1/100th damage)

// Damage types that can be used with TakeDamage(), etc
getconsttable()["DMG_GENERIC"] <- 0;                		// 0
getconsttable()["DMG_CRUSH"] <- (1 << 0);           		// 1
getconsttable()["DMG_BULLET"] <- (1 << 1);          		// 2
getconsttable()["DMG_SLASH"] <- (1 << 2);           		// 4
getconsttable()["DMG_BURN"] <- (1 << 3);            		// 8
getconsttable()["DMG_VEHICLE"] <- (1 << 4);         		// 16
getconsttable()["DMG_FALL"] <- (1 << 5);             		// 32
getconsttable()["DMG_BLAST"] <- (1 << 6);            		// 64
getconsttable()["DMG_CLUB"] <- (1 << 7);             		// 128
getconsttable()["DMG_SHOCK"] <- (1 << 8);             		// 256
getconsttable()["DMG_SONIC"] <- (1 << 9);             		// 512
getconsttable()["DMG_ENERGYBEAM"] <- (1 << 10);       		// 1024
getconsttable()["DMG_PREVENT_PHYSICS_FORCE"] <- (1 << 11);	// 2048
getconsttable()["DMG_BLAMELESS_FRIENDLY_FIRE"] <- (1 << 11);// 2048
getconsttable()["DMG_NEVERGIB"] <- (1 << 12);         		// 4096
getconsttable()["DMG_ALWAYSGIB"] <- (1 << 13);        		// 8192
getconsttable()["DMG_DROWN"] <- (1 << 14);           		// 16384
getconsttable()["DMG_PARALYZE"] <- (1 << 15);        		// 32768
getconsttable()["DMG_FORCE_INCAPACITATE"] <- (1 << 15);		// 32768
getconsttable()["DMG_NERVEGAS"] <- (1 << 16);        		// 65536
getconsttable()["DMG_POISON"] <- (1 << 17);         		// 131072
getconsttable()["DMG_RADIATION"] <- (1 << 18);       		// 262144
getconsttable()["DMG_DROWNRECOVER"] <- (1 << 19);    		// 524288
getconsttable()["DMG_CHOKE"] <- (1 << 20);           		// 1048576
getconsttable()["DMG_ACID"] <- (1 << 20);            		// 1048576
getconsttable()["DMG_CHOKE"] <- (1 << 20);           		// 1048576
getconsttable()["DMG_MELEE"] <- (1 << 21);            		// 2097152
getconsttable()["DMG_SLOWBURN"] <- (1 << 21);        		// 2097152
getconsttable()["DMG_REMOVENORAGDOLL"] <- (1 << 22);  		// 4194304
getconsttable()["DMG_PHYSGUN"] <- (1 << 23);          		// 8388608
getconsttable()["DMG_PLASMA"] <- (1 << 24);           		// 16777216
getconsttable()["DMG_STUMBLE"] <- (1 << 25);         		// 33554432
getconsttable()["DMG_AIRBOAT"] <- (1 << 25);         		// 33554432
getconsttable()["DMG_DISSOLVE"] <- (1 << 26);        		// 67108864
getconsttable()["DMG_BLAST_SURFACE"] <- (1 << 27);   		// 134217728
getconsttable()["DMG_DIRECT"] <- (1 << 28);          		// 268435456
getconsttable()["DMG_BUCKSHOT"] <- (1 << 29);        		// 536870912
getconsttable()["DMG_HEADSHOT"] <- (1 << 30);        		// 1073741824
getconsttable()["DMG_DISMEMBER"] <- (1 << 31);       		// 2147483648
getconsttable()["DMG_LASTGENERICFLAG"] <- (1 << 31);  		// 2147483648

// Settings for the m_takedamage network property
getconsttable()["DAMAGE_NO"] <- 0;
getconsttable()["DAMAGE_EVENTS_ONLY"] <- 1;
getconsttable()["DAMAGE_YES"] <- 2;
getconsttable()["DAMAGE_AIM"] <- 3;

// Move types to be used with network properties
getconsttable()["MOVETYPE_NONE"] <- 0;		/**< never moves */
getconsttable()["MOVETYPE_ISOMETRIC"] <- 1;		/**< For players */
getconsttable()["MOVETYPE_WALK"] <- 2;		/**< Player only - moving on the ground */
getconsttable()["MOVETYPE_STEP"] <- 3;		/**< gravity, special edge handling -- monsters use this */
getconsttable()["MOVETYPE_FLY"] <- 4;		/**< No gravity, but still collides with stuff */
getconsttable()["MOVETYPE_FLYGRAVITY"] <- 5;		/**< flies through the air + is affected by gravity */
getconsttable()["MOVETYPE_VPHYSICS"] <- 6;		/**< uses VPHYSICS for simulation */
getconsttable()["MOVETYPE_PUSH"] <- 7;		/**< no clip to world, push and crush */
getconsttable()["MOVETYPE_NOCLIP"] <- 8;		/**< No gravity, no collisions, still do velocity/avelocity */
getconsttable()["MOVETYPE_LADDER"] <- 9;		/**< Used by players only when going onto a ladder */
getconsttable()["MOVETYPE_OBSERVER"] <- 9;		/**< Observer movement, depends on player's observer mode */
getconsttable()["MOVETYPE_CUSTOM"] <- 10;		/**< Allows the entity to describe its own physics */

// Flags to be used with the m_fFlags network property values
getconsttable()["FL_ONGROUND"] <- (1 << 0);		/**< At rest / on the ground */
getconsttable()["FL_DUCKING"] <- (1 << 1);		/**< Player flag -- Player is fully crouched */
getconsttable()["FL_WATERJUMP"] <- (1 << 2);		/**< player jumping out of water */
getconsttable()["FL_ONTRAIN"] <- (1 << 3);		/**< Player is _controlling_ a train, so movement commands should be ignored on client during prediction. */
getconsttable()["FL_INRAIN"] <- (1 << 4);		/**< Indicates the entity is standing in rain */
getconsttable()["FL_FROZEN"] <- (1 << 5);		/**< Player is frozen for 3rd person camera */
getconsttable()["FL_ATCONTROLS"] <- (1 << 6);		/**< Player can't move, but keeps key inputs for controlling another entity */
getconsttable()["FL_CLIENT"] <- (1 << 7);		/**< Is a player */
getconsttable()["FL_FAKECLIENT"] <- (1 << 8);		/**< Fake client, simulated server side; don't send network messages to them */
getconsttable()["FL_INWATER"] <- (1 << 9);		/**< In water */
getconsttable()["FL_FLY"] <- (1 << 10);		/**< Changes the SV_Movestep() behavior to not need to be on ground */
getconsttable()["FL_SWIM"] <- (1 << 11);		/**< Changes the SV_Movestep() behavior to not need to be on ground (but stay in water) */
getconsttable()["FL_CONVEYOR"] <- (1 << 12);
getconsttable()["FL_NPC"] <- (1 << 13);
getconsttable()["FL_GODMODE"] <- (1 << 14);
getconsttable()["FL_NOTARGET"] <- (1 << 15);
getconsttable()["FL_AIMTARGET"] <- (1 << 16);		/**< set if the crosshair needs to aim onto the entity */
getconsttable()["FL_PARTIALGROUND"] <- (1 << 17);		/**< not all corners are valid */
getconsttable()["FL_STATICPROP"] <- (1 << 18);		/**< Eetsa static prop!		 */
getconsttable()["FL_GRAPHED"] <- (1 << 19);		/**< worldgraph has this ent listed as something that blocks a connection */
getconsttable()["FL_GRENADE"] <- (1 << 20);
getconsttable()["FL_STEPMOVEMENT"] <- (1 << 21);		/**< Changes the SV_Movestep() behavior to not do any processing */
getconsttable()["FL_DONTTOUCH"] <- (1 << 22);		/**< Doesn't generate touch functions, generates Untouch() for anything it was touching when this flag was set */
getconsttable()["FL_BASEVELOCITY"] <- (1 << 23);		/**< Base velocity has been applied this frame (used to convert base velocity into momentum) */
getconsttable()["FL_WORLDBRUSH"] <- (1 << 24);		/**< Not moveable/removeable brush entity (really part of the world, but represented as an entity for transparency or something) */
getconsttable()["FL_OBJECT"] <- (1 << 25);		/**< Terrible name. This is an object that NPCs should see. Missiles, for example. */
getconsttable()["FL_KILLME"] <- (1 << 26);		/**< This entity is marked for death -- will be freed by game DLL */
getconsttable()["FL_ONFIRE"] <- (1 << 27);		/**< You know... */
getconsttable()["FL_DISSOLVING"] <- (1 << 28);		/**< We're dissolving! */
getconsttable()["FL_TRANSRAGDOLL"] <- (1 << 29);		/**< In the process of turning into a client side ragdoll. */
getconsttable()["FL_UNBLOCKABLE_BY_PLAYER"] <- (1 << 30);		/**< pusher that can't be blocked by the player */
getconsttable()["FL_FREEZING"] <- (1 << 31);		/**< We're becoming frozen! */
getconsttable()["FL_EP2V_UNKNOWN1"] <- (1 << 31);		/**< Unknown */

// Entity Flags to be used with the m_iEFlags network property values
getconsttable()["EFL_KILLME"] <- (1<<0);		/**< This entity is marked for death -- This allows the game to actually delete ents at a safe time */
getconsttable()["EFL_DORMANT"] <- (1<<1);		/**< Entity is dormant, no updates to client */
getconsttable()["EFL_NOCLIP_ACTIVE"] <- (1<<2);		/**< Lets us know when the noclip command is active. */
getconsttable()["EFL_SETTING_UP_BONES"] <- (1<<3);		/**< Set while a model is setting up its bones. */
getconsttable()["EFL_KEEP_ON_RECREATE_ENTITIES"] <- (1<<4);		/**< This is a special entity that should not be deleted when we restart entities only */
getconsttable()["EFL_DIRTY_SHADOWUPDATE"] <- (1<<5);		/**< Client only- need shadow manager to update the shadow... */
getconsttable()["EFL_NOTIFY"] <- (1<<6);		/**< Another entity is watching events on this entity (used by teleport) */
getconsttable()["EFL_FORCE_CHECK_TRANSMIT"] <- (1<<7);
getconsttable()["EFL_BOT_FROZEN"] <- (1<<8);		/**< This is set on bots that are frozen. */
getconsttable()["EFL_SERVER_ONLY"] <- (1<<9);		/**< Non-networked entity. */
getconsttable()["EFL_NO_AUTO_EDICT_ATTACH"] <- (1<<10);		/**< Don't attach the edict; we're doing it explicitly */
getconsttable()["EFL_DIRTY_ABSTRANSFORM"] <- (1<<11);
getconsttable()["EFL_DIRTY_ABSVELOCITY"] <- (1<<12);
getconsttable()["EFL_DIRTY_ABSANGVELOCITY"] <- (1<<13);
getconsttable()["EFL_DIRTY_SURROUNDING_COLLISION_BOUNDS"] <- (1<<14);
getconsttable()["EFL_DIRTY_SPATIAL_PARTITION"] <- (1<<15);
getconsttable()["EFL_HAS_PLAYER_CHILD"] <- (1<<16);		/**< One of the child entities is a player. */
getconsttable()["EFL_IN_SKYBOX"] <- (1<<17);		/**< This is set if the entity detects that it's in the skybox. This forces it to pass the "in PVS" for transmission. */
getconsttable()["EFL_USE_PARTITION_WHEN_NOT_SOLID"] <- (1<<18);		/**< Entities with this flag set show up in the partition even when not solid */
getconsttable()["EFL_TOUCHING_FLUID"] <- (1<<19);		/**< Used to determine if an entity is floating */
getconsttable()["EFL_IS_BEING_LIFTED_BY_BARNACLE"] <- (1<<20);
getconsttable()["EFL_NO_ROTORWASH_PUSH"] <- (1<<21);		/**< I shouldn't be pushed by the rotorwash */
getconsttable()["EFL_NO_THINK_FUNCTION"] <- (1<<22);
getconsttable()["EFL_NO_GAME_PHYSICS_SIMULATION"] <- (1<<23);
getconsttable()["EFL_CHECK_UNTOUCH"] <- (1<<24);
getconsttable()["EFL_DONTBLOCKLOS"] <- (1<<25);		/**< I shouldn't block NPC line-of-sight */
getconsttable()["EFL_DONTWALKON"] <- (1<<26);		/**< NPC;s should not walk on this entity */
getconsttable()["EFL_NO_DISSOLVE"] <- (1<<27);		/**< These guys shouldn't dissolve */
getconsttable()["EFL_NO_MEGAPHYSCANNON_RAGDOLL"] <- (1<<28);		/**< Mega physcannon can't ragdoll these guys. */
getconsttable()["EFL_NO_WATER_VELOCITY_CHANGE"] <- (1<<29);		/**< Don't adjust this entity's velocity when transitioning into water */
getconsttable()["EFL_NO_PHYSCANNON_INTERACTION"] <- (1<<30);		/**< Physcannon can't pick these up or punt them */
getconsttable()["EFL_NO_DAMAGE_FORCES"] <- (1<<31);		/**< Doesn't accept forces from physics damage */

// RenderModes
getconsttable()["RENDER_NORMAL"] <- 0;		/**< src */
getconsttable()["RENDER_TRANSCOLOR"] <- 1;		/**< c*a+dest*(1-a) */
getconsttable()["RENDER_TRANSTEXTURE"] <- 2;		/**< src*a+dest*(1-a) */
getconsttable()["RENDER_GLOW"] <- 3;		/**< src*a+dest -- No Z buffer checks -- Fixed size in screen space */
getconsttable()["RENDER_TRANSALPHA"] <- 4;		/**< src*srca+dest*(1-srca) */
getconsttable()["RENDER_TRANSADD"] <- 5;		/**< src*a+dest */
getconsttable()["RENDER_ENVIRONMENTAL"] <- 6;		/**< not drawn, used for environmental effects */
getconsttable()["RENDER_TRANSADDFRAMEBLEND"] <- 7;		/**< use a fractional frame value to blend between animation frames */
getconsttable()["RENDER_TRANSALPHAADD"] <- 8;		/**< src + dest*(1-a) */
getconsttable()["RENDER_WORLDGLOW"] <- 9;		/**< Same as kRenderGlow but not fixed size in screen space */
getconsttable()["RENDER_NONE"] <- 10;		/**< Don't render. */

// RenderFx
getconsttable()["RENDERFX_NONE"] <- 0;
getconsttable()["RENDERFX_PULSE_SLOW"] <- 1;
getconsttable()["RENDERFX_PULSE_FAST"] <- 2;
getconsttable()["RENDERFX_PULSE_SLOW_WIDE"] <- 3;
getconsttable()["RENDERFX_PULSE_FAST_WIDE"] <- 4;
getconsttable()["RENDERFX_FADE_SLOW"] <- 5;
getconsttable()["RENDERFX_FADE_FAST"] <- 6;
getconsttable()["RENDERFX_SOLID_SLOW"] <- 7;
getconsttable()["RENDERFX_SOLID_FAST"] <- 8;
getconsttable()["RENDERFX_STROBE_SLOW"] <- 9;
getconsttable()["RENDERFX_STROBE_FAST"] <- 10;
getconsttable()["RENDERFX_STROBE_FASTER"] <- 11;
getconsttable()["RENDERFX_FLICKER_SLOW"] <- 12;
getconsttable()["RENDERFX_FLICKER_FAST"] <- 13;
getconsttable()["RENDERFX_NO_DISSIPATION"] <- 14;
getconsttable()["RENDERFX_DISTORT"] <- 15;		/**< Distort/scale/translate flicker */
getconsttable()["RENDERFX_HOLOGRAM"] <- 16;		/**< kRenderFxDistort + distance fade */
getconsttable()["RENDERFX_EXPLODE"] <- 17;		/**< Scale up really big! */
getconsttable()["RENDERFX_GLOWSHELL"] <- 18;		/**< Glowing Shell */
getconsttable()["RENDERFX_CLAMP_MIN_SCALE"] <- 19;		/**< Keep this sprite from getting very small (SPRITES only!) */
getconsttable()["RENDERFX_ENV_RAIN"] <- 20;		/**< for environmental rendermode, make rain */
getconsttable()["RENDERFX_ENV_SNOW"] <- 21;		/**<  "        "            "    , make snow */
getconsttable()["RENDERFX_SPOTLIGHT"] <- 22;		/**< TEST CODE for experimental spotlight */
getconsttable()["RENDERFX_RAGDOLL"] <- 23;		/**< HACKHACK: TEST CODE for signalling death of a ragdoll character */
getconsttable()["RENDERFX_PULSE_FAST_WIDER"] <- 24;
getconsttable()["RENDERFX_MAX"] <- 25;


// Upgrades that can be used with GiveUpgrade(), etc
getconsttable()["UPGRADE_INCENDIARY_AMMO"] <- 0;
getconsttable()["UPGRADE_EXPLOSIVE_AMMO"] <- 1;
getconsttable()["UPGRADE_LASER_SIGHT"] <- 2;

// Bash values that can be used with OnBash().
getconsttable()["ALLOW_BASH_ALL"] <- 0;
getconsttable()["ALLOW_BASH_PUSHONLY"] <- 1;
getconsttable()["ALLOW_BASH_NONE"] <- 2;

// Bot sense flags.
getconsttable()["BOT_CANT_SEE"] <- (1 << 0);
getconsttable()["BOT_CANT_HEAR"] <- (1 << 1);
getconsttable()["BOT_CANT_FEEL"] <- (1 << 2);

// Values that can be used to command bots.
getconsttable()["BOT_CMD_ATTACK"] <- 0;
getconsttable()["BOT_CMD_MOVE"] <- 1;
getconsttable()["BOT_CMD_RETREAT"] <- 2;
getconsttable()["BOT_CMD_RESET"] <- 3;

// Infected bot sense flags.
getconsttable()["INFECTED_FLAG_CANT_SEE_SURVIVORS"] <- (1 << 13);
getconsttable()["INFECTED_FLAG_CANT_HEAR_SURVIVORS"] <- (1 << 14);
getconsttable()["INFECTED_FLAG_CANT_FEEL_SURVIVORS"] <- (1 << 15);

// Trace masks for TraceLine().
getconsttable()["TRACE_MASK_ALL"] <- -1;
getconsttable()["TRACE_MASK_VISION"] <- 33579073;
getconsttable()["TRACE_MASK_VISIBLE_AND_NPCS"] <- 33579137;
getconsttable()["TRACE_MASK_PLAYER_SOLID"] <- 33636363;
getconsttable()["TRACE_MASK_NPC_SOLID"] <- 33701899;
getconsttable()["TRACE_MASK_SHOT"] <- 1174421507;


// Content flags
getconsttable()["CONTENTS_EMPTY"] <-			0;		/**< No contents. */
getconsttable()["CONTENTS_SOLID"] <-			0x1;		/**< an eye is never valid in a solid . */
getconsttable()["CONTENTS_WINDOW"] <-			0x2;		/**< translucent, but not watery (glass). */
getconsttable()["CONTENTS_AUX"] <-			0x4;
getconsttable()["CONTENTS_GRATE"] <-			0x8;		/**< alpha-tested "grate" textures.  Bullets/sight pass through, but solids don't. */
getconsttable()["CONTENTS_SLIME"] <-			0x10;
getconsttable()["CONTENTS_WATER"] <-			0x20;
getconsttable()["CONTENTS_MIST"] <-			0x40;
getconsttable()["CONTENTS_OPAQUE"] <-			0x80;		/**< things that cannot be seen through (may be non-solid though). */
getconsttable()["LAST_VISIBLE_CONTENTS"] <-	0x80;
getconsttable()["ALL_VISIBLE_CONTENTS"] <- 	(getconsttable()["LAST_VISIBLE_CONTENTS"] | (getconsttable()["LAST_VISIBLE_CONTENTS"]-1))
getconsttable()["CONTENTS_TESTFOGVOLUME"] <-	0x100;
getconsttable()["CONTENTS_UNUSED5"] <-		0x200;
getconsttable()["CONTENTS_UNUSED6"] <-		0x4000;
getconsttable()["CONTENTS_TEAM1"] <-			0x800;		/**< per team contents used to differentiate collisions. */
getconsttable()["CONTENTS_TEAM2"] <-			0x1000;		/**< between players and objects on different teams. */
getconsttable()["CONTENTS_IGNORE_NODRAW_OPAQUE"] <-	0x2000;		/**< ignore CONTENTS_OPAQUE on surfaces that have SURF_NODRAW. */
getconsttable()["CONTENTS_MOVEABLE"] <-		0x4000;		/**< hits entities which are MOVETYPE_PUSH (doors, plats, etc) */
getconsttable()["CONTENTS_AREAPORTAL"] <-		0x8000;		/**< remaining contents are non-visible, and don't eat brushes. */
getconsttable()["CONTENTS_PLAYERCLIP"] <-		0x10000;
getconsttable()["CONTENTS_MONSTERCLIP"] <-	0x20000;
getconsttable()["CONTENTS_ORIGIN"] <-			0x1000000;	/**< removed before bsping an entity. */
getconsttable()["CONTENTS_MONSTER"] <-		0x2000000;	/**< should never be on a brush, only in game. */
getconsttable()["CONTENTS_DEBRIS"] <-			0x4000000;
getconsttable()["CONTENTS_DETAIL"] <-			0x8000000;	/**< brushes to be added after vis leafs. */
getconsttable()["CONTENTS_TRANSLUCENT"] <-	0x10000000;	/**< auto set if any surface has trans. */
getconsttable()["CONTENTS_LADDER"] <-			0x20000000;
getconsttable()["CONTENTS_HITBOX"] <-			0x40000000;	/**< use accurate hitboxes on trace. */


// Many more masks
getconsttable()["MASK_WATER"] <- 16432 //(getconsttable()["CONTENTS_WATER"]|getconsttable()["CONTENTS_MOVEABLE"]|getconsttable()["CONTENTS_SLIME"]) /**< water physics in these contents */
getconsttable()["MASK_OPAQUE"] <- 16513 //(getconsttable()["CONTENTS_SOLID"]|getconsttable()["CONTENTS_MOVEABLE"]|getconsttable()["CONTENTS_OPAQUE"]) /**< everything that blocks line of sight for AI, lighting, etc */
getconsttable()["MASK_OPAQUE_AND_NPCS"] <- 33570945 //(getconsttable()["MASK_OPAQUE"]|getconsttable()["CONTENTS_MONSTER"])/**< everything that blocks line of sight for AI, lighting, etc, but with monsters added. */
getconsttable()["MASK_VISIBLE"] <- 24705 //(getconsttable()["MASK_OPAQUE"]|getconsttable()["CONTENTS_IGNORE_NODRAW_OPAQUE"]) /**< everything that blocks line of sight for players */
getconsttable()["MASK_VISIBLE_AND_NPCS"] <- 33579137 //(getconsttable()["MASK_OPAQUE_AND_NPCS"]|getconsttable()["CONTENTS_IGNORE_NODRAW_OPAQUE"]) /**< everything that blocks line of sight for players, but with monsters added. */
getconsttable()["MASK_SHOT_HULL"] <- 100679691 //(getconsttable()["CONTENTS_SOLID"]|getconsttable()["CONTENTS_MOVEABLE"]|getconsttable()["CONTENTS_MONSTER"]|getconsttable()["CONTENTS_WINDOW"]|getconsttable()["CONTENTS_DEBRIS"]|getconsttable()["CONTENTS_GRATE"]) /**< non-raycasted weapons see this as solid (includes grates) */
getconsttable()["MASK_SHOT_PORTAL"] <- 16387 //(getconsttable()["CONTENTS_SOLID"]|getconsttable()["CONTENTS_MOVEABLE"]|getconsttable()["CONTENTS_WINDOW"]) /**< hits solids (not grates) and passes through everything else */
getconsttable()["MASK_SOLID_BRUSHONLY"] <- 16395 //(getconsttable()["CONTENTS_SOLID"]|getconsttable()["CONTENTS_MOVEABLE"]|getconsttable()["CONTENTS_WINDOW"]|getconsttable()["CONTENTS_GRATE"]) /**< everything normally solid, except monsters (world+brush only) */
getconsttable()["MASK_PLAYERSOLID_BRUSHONLY"] <- 81931 //(getconsttable()["CONTENTS_SOLID"]|getconsttable()["CONTENTS_MOVEABLE"]|getconsttable()["CONTENTS_WINDOW"]|getconsttable()["CONTENTS_PLAYERCLIP"]|getconsttable()["CONTENTS_GRATE"]) /**< everything normally solid for player movement, except monsters (world+brush only) */
getconsttable()["MASK_NPCSOLID_BRUSHONLY"] <- 147467 //(getconsttable()["CONTENTS_SOLID"]|getconsttable()["CONTENTS_MOVEABLE"]|getconsttable()["CONTENTS_WINDOW"]|getconsttable()["CONTENTS_MONSTERCLIP"]|getconsttable()["CONTENTS_GRATE"]) /**< everything normally solid for npc movement, except monsters (world+brush only) */
getconsttable()["MASK_NPCWORLDSTATIC"] <- 131083 //(getconsttable()["CONTENTS_SOLID"]|getconsttable()["CONTENTS_WINDOW"]|getconsttable()["CONTENTS_MONSTERCLIP"]|getconsttable()["CONTENTS_GRATE"]) /**< just the world, used for route rebuilding */
getconsttable()["MASK_SPLITAREAPORTAL"] <- 48 //(getconsttable()["CONTENTS_WATER"]|getconsttable()["CONTENTS_SLIME"]) /**< These are things that can split areaportals */

/**
 * Constants in Player (VSLib)
 */
// @see DropWeaponSlot
getconsttable()["SLOT_PRIMARY"] <- 0;
getconsttable()["SLOT_SECONDARY"] <- 1;
getconsttable()["SLOT_THROW"] <- 2;
getconsttable()["SLOT_MEDKIT"] <- 3;
getconsttable()["SLOT_PILLS"] <- 4;
getconsttable()["SLOT_CARRIED"] <- 5;
getconsttable()["SLOT_HELD"] <- "Held";

// Hud Element hiding flags for use with m_Local.m_iHideHUD
getconsttable()["HIDEHUD_WEAPONSELECTION"] <- (1 << 0);		// Hide ammo count & weapon selection
getconsttable()["HIDEHUD_FLASHLIGHT"] <- (1 << 1);
getconsttable()["HIDEHUD_ALL"] <- (1 << 2);
getconsttable()["HIDEHUD_HEALTH"] <- (1 << 3);				// Hide health & armor / suit battery
getconsttable()["HIDEHUD_PLAYERDEAD"] <- (1 << 4);			// Hide when local player's dead
getconsttable()["HIDEHUD_NEEDSUIT"] <- (1 << 5);			// Hide when the local player doesn't have the HEV suit
getconsttable()["HIDEHUD_MISCSTATUS"] <- (1 << 6);			// Hide miscellaneous status elements (trains, pickup history, death notices, etc)
getconsttable()["HIDEHUD_CHAT"] <- (1 << 7);				// Hide all communication elements (saytext, voice icon, etc)
getconsttable()["HIDEHUD_CROSSHAIR"] <- (1 << 8);			// Hide crosshairs
getconsttable()["HIDEHUD_VEHICLE_CROSSHAIR"] <- (1 << 9);	// Hide vehicle crosshair
getconsttable()["HIDEHUD_INVEHICLE"] <- (1 << 10);
getconsttable()["HIDEHUD_BONUS_PROGRESS"] <- (1 << 11);		// Hide bonus progress display (for bonus map challenges)

// HUD destination for ClientPrint.
getconsttable()["HUD_PRINTNOTIFY"] <- 1;
getconsttable()["HUD_PRINTCONSOLE"] <- 2;
getconsttable()["HUD_PRINTTALK"] <- 3;
getconsttable()["HUD_PRINTCENTER"] <- 4;

/**
 * Constants in Utils (VSLib)
 */

// Campaigns to be used with GetCampaign()
getconsttable()["CUSTOM"] <- 0;
getconsttable()["DEAD_CENTER"] <- 1;
getconsttable()["DARK_CARNIVAL"] <- 2;
getconsttable()["SWAMP_FEVER"] <- 3;
getconsttable()["HARD_RAIN"] <- 4;
getconsttable()["THE_PARISH"] <- 5;
getconsttable()["THE_PASSING"] <- 6;
getconsttable()["THE_SACRIFICE"] <- 7;
getconsttable()["NO_MERCY"] <- 8;
getconsttable()["CRASH_COURSE"] <- 9;
getconsttable()["DEATH_TOLL"] <- 10;
getconsttable()["DEAD_AIR"] <- 11;
getconsttable()["BLOOD_HARVEST"] <- 12;
getconsttable()["COLD_STREAM"] <- 13;
getconsttable()["LAST_STAND"] <- 14;

// Stages to be used with GetNextStage() or Utils.TriggerStage().
getconsttable()["STAGE_PANIC"] <- 0;
getconsttable()["STAGE_TANK"] <- 1;
getconsttable()["STAGE_DELAY"] <- 2;
getconsttable()["STAGE_ONSLAUGHT"] <- 3;
getconsttable()["STAGE_SCRIPTED"] <- 3;
getconsttable()["STAGE_CLEAROUT"] <- 4;
getconsttable()["STAGE_SETUP"] <- 5;
getconsttable()["STAGE_UNKNOWN"] <- 6;
getconsttable()["STAGE_ESCAPE"] <- 7;
getconsttable()["STAGE_RESULTS"] <- 8;
getconsttable()["STAGE_NONE"] <- 9;

// Finale types to be used with Utils.GetFinaleType().
getconsttable()["FINALE_STANDARD"] <- 0;
getconsttable()["FINALE_GAUNTLET"] <- 1;
getconsttable()["FINALE_CUSTOM"] <- 2;
getconsttable()["FINALE_SCAVENGE"] <- 4;

/**
 * Constants in HUD (VSLib)
 */
// Timer enums to be used with HUDManageTimers().
getconsttable()["TIMER_DISABLE"] <- 0;
getconsttable()["TIMER_COUNTUP"] <- 1;
getconsttable()["TIMER_COUNTDOWN"] <- 2;
getconsttable()["TIMER_STOP"] <- 3;
getconsttable()["TIMER_SET"] <- 4;

/**
 * Constant in Left 4 DHooks (slightly modified)
 */
getconsttable()["L4D_TEAM_UNASSIGNED"] <- 0;
getconsttable()["L4D_TEAM_SPECTATOR"] <- 1;
getconsttable()["L4D_TEAM_SURVIVOR"] <- 2;
getconsttable()["L4D_TEAM_INFECTED"] <- 3;
getconsttable()["L4D_TEAM_FOUR"] <- 4;

getconsttable()["L4D_WEAPON_SLOT_PRIMARY"] <- 0;
getconsttable()["L4D_WEAPON_SLOT_SECONDARY"] <- 1;
getconsttable()["L4D_WEAPON_SLOT_GRENADE"] <- 2;
getconsttable()["L4D_WEAPON_SLOT_MEDKIT"] <- 3;		// Also upgrade ammo packs and defibrillator
getconsttable()["L4D_WEAPON_SLOT_PILLS"] <- 4;		// Also Adrenaline
getconsttable()["L4D_WEAPON_SLOT_CARRIED"] <- 5;	// Physics props such as GasCan etc.

getconsttable()["ZOMBIE_CLASS_SMOKER"] <- 1;
getconsttable()["ZOMBIE_CLASS_BOOMER"] <- 2;
getconsttable()["ZOMBIE_CLASS_HUNTER"] <- 3;
getconsttable()["ZOMBIE_CLASS_SPITTER"] <- 4;
getconsttable()["ZOMBIE_CLASS_JOCKEY"] <- 5;
getconsttable()["ZOMBIE_CLASS_CHARGER"] <- 6;
getconsttable()["ZOMBIE_CLASS_WITCH"] <- 7;
getconsttable()["ZOMBIE_CLASS_TANK"] <- 8;

getconsttable()["ZC_SMOKER"] <- 1;
getconsttable()["ZC_BOOMER"] <- 2;
getconsttable()["ZC_HUNTER"] <- 3;
getconsttable()["ZC_SPITTER"] <- 4;
getconsttable()["ZC_JOCKEY"] <- 5;
getconsttable()["ZC_CHARGER"] <- 6;
getconsttable()["ZC_WITCH"] <- 7;
getconsttable()["ZC_TANK"] <- 8;

// m_eDoorState
getconsttable()["DOOR_STATE_CLOSED"] <- 0;
getconsttable()["DOOR_STATE_OPENING_IN_PROGRESS"] <- 1;
getconsttable()["DOOR_STATE_OPENED"] <- 2;
getconsttable()["DOOR_STATE_CLOSING_IN_PROGRESS"]<- 3;

// m_spawnflags
getconsttable()["DOOR_FLAG_STARTS_OPEN"] <- 1;
getconsttable()["DOOR_FLAG_STARTS_LOCKED"] <- 2048;
getconsttable()["DOOR_FLAG_SILENT"] <- 4096;
getconsttable()["DOOR_FLAG_USE_CLOSES"] <- 8192;
getconsttable()["DOOR_FLAG_SILENT_NPC"] <- 16384;
getconsttable()["DOOR_FLAG_IGNORE_USE"] <- 32768;
getconsttable()["DOOR_FLAG_UNBREAKABLE"] <- 524288;

//m_Glow.m_iGlowType
getconsttable()["GlowType_None"] <- 0;
getconsttable()["GlowType_OnUse"] <- 1;
getconsttable()["GlowType_OnLookAt"] <- 2;
getconsttable()["GlowType_Constant"] <- 3;

//m_iCurrentUseAction
getconsttable()["UseAction_None"] <- 0;				// No use action active
getconsttable()["UseAction_Healing"] <- 1;			// Includes healing yourself or a teammate.
getconsttable()["UseAction_AmmoPack"] <- 2;			// When deploying the ammo pack that was never added into the game
getconsttable()["UseAction_Defibing"] <- 4;			// When defib'ing a dead body.
getconsttable()["UseAction_GettingDefibed"] <- 5;	// When comming back to life from a dead body.
getconsttable()["UseAction_DeployIncendiary"] <- 6;	// When deploying Incendiary ammo
getconsttable()["UseAction_DeployExplosive"] <- 7;	// When deploying Explosive ammo
getconsttable()["UseAction_PouringGas"] <- 8;		// Pouring gas into a generator
getconsttable()["UseAction_Cola"] <- 9;				// For Dead Center map 2 cola event, when handing over the cola to whitalker.
getconsttable()["UseAction_Button"] <- 10;			// Such as buttons, timed buttons, generators, etc.
getconsttable()["UseAction_UsePointScript"] <- 11;	// When using a "point_script_use_target" entity
/* List is not fully done, these are just the ones I have found so far */
//said by the original author

// NavArea Base Attributes:
getconsttable()["NAV_BASE_CROUCH"] <- 1;							// (1<<0)
getconsttable()["NAV_BASE_JUMP"] <- 2;								// (1<<1)
getconsttable()["NAV_BASE_PRECISE"] <- 4;							// (1<<2)
getconsttable()["NAV_BASE_NO_JUMP"] <- 8;							// (1<<3)
getconsttable()["NAV_BASE_STOP"] <- 16;								// (1<<4)
getconsttable()["NAV_BASE_RUN"] <- 32;								// (1<<5)
getconsttable()["NAV_BASE_WALK"] <- 64;								// (1<<6)
getconsttable()["NAV_BASE_AVOID"] <- 128;							// (1<<7)
getconsttable()["NAV_BASE_TRANSIENT"] <- 256;						// (1<<8)
getconsttable()["NAV_BASE_DONT_HIDE"] <- 512;						// (1<<9)
getconsttable()["NAV_BASE_STAND"] <- 1024;							// (1<<10)
getconsttable()["NAV_BASE_NO_HOSTAGES"] <- 2048;					// (1<<11)
getconsttable()["NAV_BASE_STAIRS"] <- 4096;							// (1<<12)
getconsttable()["NAV_BASE_NO_MERGE"] <- 8192;						// (1<<13)
getconsttable()["NAV_BASE_OBSTACLE_TOP"] <- 16384;					// (1<<14)
getconsttable()["NAV_BASE_CLIFF"] <- 32768;							// (1<<15)
getconsttable()["NAV_BASE_TANK_ONLY"] <- 65536;						// (1<<16)
getconsttable()["NAV_BASE_MOB_ONLY"] <- 131072;						// (1<<17)
getconsttable()["NAV_BASE_PLAYERCLIP"] <- 262144;					// (1<<18)
getconsttable()["NAV_BASE_BREAKABLEWALL"] <- 524288;				// (1<<19)
getconsttable()["NAV_BASE_FLOW_BLOCKED"] <- 134217728;				// (1<<27)
getconsttable()["NAV_BASE_OUTSIDE_WORLD"] <- 268435456;				// (1<<28)
getconsttable()["NAV_BASE_MOSTLY_FLAT"] <- 536870912;				// (1<<29)
getconsttable()["NAV_BASE_HAS_ELEVATOR"] <- 1073741824;				// (1<<30)
getconsttable()["NAV_BASE_NAV_BLOCKER"] <- -2147483648;				// (1<<31)

// NavArea Spawn Attributes:
getconsttable()["NAV_SPAWN_EMPTY"] <- 2;							// (1<<1)
getconsttable()["NAV_SPAWN_STOP_SCAN"] <- 4;						// (1<<5)
getconsttable()["NAV_SPAWN_BATTLESTATION"] <- 32;					// (1<<6)
getconsttable()["NAV_SPAWN_FINALE"] <- 64;							// (1<<7)
getconsttable()["NAV_SPAWN_PLAYER_START"] <- 128;					// (1<<8)
getconsttable()["NAV_SPAWN_BATTLEFIELD"] <- 256;					// (1<<9)
getconsttable()["NAV_SPAWN_IGNORE_VISIBILITY"] <- 512;				// (1<<10)
getconsttable()["NAV_SPAWN_NOT_CLEARABLE"] <- 1024;					// (1<<11)
getconsttable()["NAV_SPAWN_CHECKPOINT"] <- 2048;					// (1<<12)
getconsttable()["NAV_SPAWN_OBSCURED"] <- 4096;						// (1<<13)
getconsttable()["NAV_SPAWN_NO_MOBS"] <- 8192;						// (1<<14)
getconsttable()["NAV_SPAWN_THREAT"] <- 16384;						// (1<<15)
getconsttable()["NAV_SPAWN_RESCUE_VEHICLE"] <- 32768;				// (1<<16)
getconsttable()["NAV_SPAWN_RESCUE_CLOSET"] <- 65536;				// (1<<17)
getconsttable()["NAV_SPAWN_ESCAPE_ROUTE"] <- 131072;				// (1<<18)
getconsttable()["NAV_SPAWN_DESTROYED_DOOR"] <- 262144;				// (1<<19)
getconsttable()["NAV_SPAWN_NOTHREAT"] <- 524288;					// (1<<20)
getconsttable()["NAV_SPAWN_LYINGDOWN"] <- 1048576;					// (1<<24)
getconsttable()["NAV_SPAWN_COMPASS_NORTH"] <- 16777216;				// (1<<25)
getconsttable()["NAV_SPAWN_COMPASS_NORTHEAST"] <- 33554432;			// (1<<26)
getconsttable()["NAV_SPAWN_COMPASS_EAST"] <- 67108864;				// (1<<27)
getconsttable()["NAV_SPAWN_COMPASS_EASTSOUTH"] <- 134217728;		// (1<<28)
getconsttable()["NAV_SPAWN_COMPASS_SOUTH"] <- 268435456;			// (1<<29)
getconsttable()["NAV_SPAWN_COMPASS_SOUTHWEST"] <- 536870912;		// (1<<30)
getconsttable()["NAV_SPAWN_COMPASS_WEST"] <- 1073741824;			// (1<<31)
getconsttable()["NAV_SPAWN_COMPASS_WESTNORTH"] <- -2147483648;		// (1<<32)

// NavArea Spawn Attributes:
getconsttable()["NAV_NORTH"] <- 0;
getconsttable()["NAV_EAST"] <- 1;
getconsttable()["NAV_SOUTH"] <- 2;
getconsttable()["NAV_WEST"] <- 3;
getconsttable()["NAV_ALL"] <- 4;

// Button flags:
getconsttable()["IN_ATTACK"] <- 1;
getconsttable()["IN_JUMP"] <- 2;
getconsttable()["IN_DUCK"] <- 4;
getconsttable()["IN_FORWARD"] <- 8;
getconsttable()["IN_BACK"] <- 16;
getconsttable()["IN_USE"] <- 32;
getconsttable()["IN_CANCEL"] <- 64;
getconsttable()["IN_LEFT"] <- 128;
getconsttable()["IN_RIGHT"] <- 256;
getconsttable()["IN_MOVELEFT"] <- 512;
getconsttable()["IN_MOVERIGHT"] <- 1024;
getconsttable()["IN_ATTACK2"] <- 2048;
getconsttable()["IN_RUN"] <- 4096;
getconsttable()["IN_RELOAD"] <- 8192;
getconsttable()["IN_ALT1"] <- 16384;
getconsttable()["IN_ALT2"] <- 32768;
getconsttable()["IN_SCORE"] <- 65536; /**< Used by client.dll for when scoreboard is held down */
getconsttable()["IN_SPEED"] <- 131072; /**< Player is holding the speed key */
getconsttable()["IN_WALK"] <- 262144; /**< Player holding walk key */
getconsttable()["IN_ZOOM"] <- 524288; /**< Zoom key for HUD zoom */
getconsttable()["IN_WEAPON1"] <- 1048576; /**< weapon defines these bits */
getconsttable()["IN_WEAPON2"] <- 2097152; /**< weapon defines these bits */
getconsttable()["IN_BULLRUSH"] <- 4194304;
getconsttable()["IN_GRENADE1"] <- 8388608; /**< grenade 1 */
getconsttable()["IN_GRENADE2"] <- 16777216; /**< grenade 2 */
getconsttable()["IN_ATTACK3"] <- 33554432;

// m_CollisionGroup
getconsttable()["COLLISION_GROUP_NONE"] <- 0;
getconsttable()["COLLISION_GROUP_DEBRIS"] <- 1;
getconsttable()["COLLISION_GROUP_DEBRIS_TRIGGER"] <- 2;
getconsttable()["COLLISION_GROUP_INTERACTIVE_DEBRIS"] <- 3;
getconsttable()["COLLISION_GROUP_INTERACTIVE"] <- 4;
getconsttable()["COLLISION_GROUP_PLAYER"] <- 5;
getconsttable()["COLLISION_GROUP_BREAKABLE_GLASS"] <- 6;
getconsttable()["COLLISION_GROUP_VEHICLE"] <- 7;
getconsttable()["COLLISION_GROUP_PLAYER_MOVEMENT"] <- 8;
getconsttable()["COLLISION_GROUP_NPC"] <- 9;
getconsttable()["COLLISION_GROUP_IN_VEHICLE"] <- 10;
getconsttable()["COLLISION_GROUP_WEAPON"] <- 11;
getconsttable()["COLLISION_GROUP_VEHICLE_CLIP"] <- 12;
getconsttable()["COLLISION_GROUP_PROJECTILE"] <- 13;
getconsttable()["COLLISION_GROUP_DOOR_BLOCKER"] <- 14;
getconsttable()["COLLISION_GROUP_PASSABLE_DOOR"] <- 15;
getconsttable()["COLLISION_GROUP_DISSOLVING"] <- 16;
getconsttable()["COLLISION_GROUP_PUSHAWAY"] <- 17;
getconsttable()["COLLISION_GROUP_NPC_ACTOR"] <- 18;
getconsttable()["COLLISION_GROUP_NPC_SCRIPTED"] <- 19;

// m_Gender
getconsttable()["GENDER_MALE"] <- 1;
getconsttable()["GENDER_FEMALE"] <- 2;
getconsttable()["GENDER_BILL"] <- 3;
getconsttable()["GENDER_ZOEY"] <- 4;
getconsttable()["GENDER_FRANCIS"] <- 5;
getconsttable()["GENDER_LOUIS"] <- 6;
getconsttable()["GENDER_NICK"] <- 7;
getconsttable()["GENDER_ROCHELLE"] <- 8;
getconsttable()["GENDER_COACH"] <- 9;
getconsttable()["GENDER_ELLIS"] <- 10;
getconsttable()["GENDER_CEDA"] <- 11;
getconsttable()["GENDER_MUDMAN"] <- 12;
getconsttable()["GENDER_ROADCREW"] <- 13;
getconsttable()["GENDER_FALLENSURVIVOR"] <- 14;
getconsttable()["GENDER_RIOT"] <- 15;
getconsttable()["GENDER_CLOWN"] <- 16;
getconsttable()["GENDER_JIMMY"] <- 17;
getconsttable()["GENDER_WITCHBRIDE"] <- 19;
getconsttable()["GENDER_POLICE_L4D1"] <- 20;
getconsttable()["GENDER_MALE_L4D1"] <- 21;
getconsttable()["GENDER_FEMALE_L4D1"] <- 22;

//HUD
//Ticker_AddToHud
//flags
getconsttable()["HUD_FLAG_PRESTR"] <- 1;
getconsttable()["HUD_FLAG_POSTSTR"] <- 2;
getconsttable()["HUD_FLAG_BEEP"] <- 4;
getconsttable()["HUD_FLAG_BLINK"] <- 8;
getconsttable()["HUD_FLAG_AS_TIME"] <- 16;
getconsttable()["HUD_FLAG_COUNTDOWN_WARN"] <- 32;
getconsttable()["HUD_FLAG_NOBG"] <- 64;
getconsttable()["HUD_FLAG_ALLOWNEGTIMER"] <- 128;
getconsttable()["HUD_FLAG_ALIGN_LEFT"] <- 256;
getconsttable()["HUD_FLAG_ALIGN_CENTER"] <- 512;
getconsttable()["HUD_FLAG_ALIGN_RIGHT"] <- 768;
getconsttable()["HUD_FLAG_TEAM_SURVIVORS"] <- 1024;
getconsttable()["HUD_FLAG_TEAM_INFECTED"] <- 2048;
getconsttable()["HUD_FLAG_TEAM_MASK"] <- 3072;
getconsttable()["HUD_FLAG_UNKNOWN1"] <- 4096;
getconsttable()["HUD_FLAG_TEXT"] <- 8192;
getconsttable()["HUD_FLAG_NOTVISIBLE"] <- 16384;
//slots
getconsttable()["HUD_LEFT_TOP"] <- 0;
getconsttable()["HUD_LEFT_BOT"] <- 1;
getconsttable()["HUD_MID_TOP"] <- 2;
getconsttable()["HUD_MID_BOT"] <- 3;
getconsttable()["HUD_RIGHT_TOP"] <- 4;
getconsttable()["HUD_RIGHT_BOT"] <- 5;
getconsttable()["HUD_TICKER"] <- 6;
getconsttable()["HUD_FAR_LEFT"] <- 7;
getconsttable()["HUD_FAR_RIGHT"] <- 8;
getconsttable()["HUD_MID_BOX"] <- 9;
getconsttable()["HUD_SCORE_TITLE"] <- 10;
getconsttable()["HUD_SCORE_1"] <- 11;
getconsttable()["HUD_SCORE_2"] <- 12;
getconsttable()["HUD_SCORE_3"] <- 13;
getconsttable()["HUD_SCORE_4"] <- 14;
//special
getconsttable()["HUD_SPECIAL_TIMER0"] <- 0;
getconsttable()["HUD_SPECIAL_TIMER1"] <- 1;
getconsttable()["HUD_SPECIAL_TIMER2"] <- 2;
getconsttable()["HUD_SPECIAL_TIMER3"] <- 3;
getconsttable()["HUD_SPECIAL_COOLDOWN"] <- 4;
getconsttable()["HUD_SPECIAL_ROUNDTIME"] <- 5;
getconsttable()["HUD_SPECIAL_MAPNAME"] <- 6;
getconsttable()["HUD_SPECIAL_MODENAME"] <- 7;

//m_fEffects
getconsttable()["EF_BONEMERGE"] <- 1;
getconsttable()["EF_BRIGHTLIGHT"] <- 2;
getconsttable()["EF_DIMLIGHT"] <- 4;
getconsttable()["EF_NOINTERP"] <- 8;
getconsttable()["EF_NOSHADOW"] <- 16;
getconsttable()["EF_NODRAW"] <- 32;
getconsttable()["EF_NORECEIVESHADOW"] <- 64;
getconsttable()["EF_BONEMERGE_FASTCULL"] <- 128;
getconsttable()["EF_ITEM_BLINK"] <- 256;
getconsttable()["EF_PARENT_ANIMATES"] <- 512;

::ConstantLib <- true
printl(format("Loaded ConstantLib version %d", 20261130));