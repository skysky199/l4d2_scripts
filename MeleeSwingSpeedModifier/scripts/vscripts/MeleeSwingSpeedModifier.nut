/*
	Melee Swing Speed Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("WeaponLib/WeaponLib");

::MeleeSwingSpeedModifier <-
{
	Settings = 
	{
		baseball_bat = 
		{	
			a3 = 0.858, //←
			a5 = 0.858, //↘
			a7 = 0.858  //↙
		}
		cricket_bat = 
		{	
			a3 = 0.858, //←
			a5 = 0.858, //↘
			a7 = 0.858  //↙
		}
		crowbar =
		{
			a4 = 0.967, //←
			a6 = 0.9,   //↘
			a8 = 0.967  //←
		}
		electric_guitar = 
		{
			a3 = 0.925,	//←
			a5 = 0.925, //←
			a7 = 0.925, //↙
			a9 = 0.925, //→
			a11 = 0.925 //→
		}
		fireaxe = 
		{
			a3 = 0.925, //←(↙)
			a5 = 0.925, //←
			a7 = 0.925, //←
			a9 = 0.925, //→
			a11 = 0.925 //→
		}
		frying_pan = 
		{		
			a4 = 0.8,  //←
			a6 = 1.0 //→
		}
		golfclub = 
		{
			a3 = 0.829, //←
			a5 = 0.725, //←
			a7 = 0.725,  //→
			a9 = 0.829  //→
		}
		katana = 
		{
			a3 = 0.829, //←
			a5 = 0.725, //←(↙)
			a7 = 0.725, //→
			a9 = 0.829  //→(↘)
		}
		knife = 
		{
			a4 = 0.8    //→
		}
		machete = 
		{	
			a3 = 0.725, //↙
			a5 = 0.575, //↙
			a7 = 0.714  //↘
			
		}
		pitchfork = 
		{
			a3 = 0.794, //↑
			a5 = 0.781, //↖
			a7 = 1.0    //→
		}
		shovel = 
		{
			a3 = 0.882, //←
			a5 = 0.882, //↖
			a7 = 1.065, //→
			a9 = 0.968  //↘
		}
		tonfa = 
		{
			a3 = 0.725, //←
			a5 = 0.725, //←
			a7 = 0.725, //↙
			a9 = 0.6    //↘
		}
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("MeleeSwingSpeedModifier/Simple");
		local SimpleMode = false;
		if (Table == null)
		{
			local Array =
			[
				"SimpleMode		= false"
				"baseball_bat	= 0.0"
				"cricket_bat		= 0.0"
				"crowbar			= 0.0"
				"electric_guitar	= 0.0"
				"fireaxe			= 0.0"
				"frying_pan		= 0.0"
				"golfclub		= 0.0"
				"katana			= 0.0"
				"knife			= 0.0"
				"machete			= 0.0"
				"pitchfork		= 0.0"
				"shovel			= 0.0"
				"tonfa			= 0.0"
			]
			
			HelperLib.SaveTable("MeleeSwingSpeedModifier/Simple", {}, Array);
		}
		else
		{
			if("SimpleMode" in Table)
			{
				SimpleMode = !!Table.SimpleMode;
				delete Table.SimpleMode;
			}
		}
		
		if(!SimpleMode)
		{
			Table = HelperLib.LoadTable("MeleeSwingSpeedModifier/Settings");
			
			if (Table == null)
			{
				local Array =
				[
					"baseball_bat ="
					"{"
					"	a3 = 0.858 //←"
					"	a5 = 0.858 //↘"
					"	a7 = 0.858 //↙"
					"}"
					"cricket_bat ="
					"{"
					"	a3 = 0.858 //←"
					"	a5 = 0.858 //↘"
					"	a7 = 0.858 //↙"
					"}"
					"crowbar ="
					"{"
					"	a4 = 0.967 //←"
					"	a6 = 0.9   //↘"
					"	a8 = 0.967 //←"
					"}"
					"electric_guitar ="
					"{"
					"	a3 = 0.925	//←"
					"	a5 = 0.925  //←"
					"	a7 = 0.925  //↙"
					"	a9 = 0.925  //→"
					"	a11 = 0.925 //→"
					"}"
					"fireaxe ="
					"{"
					"	a3 = 0.925  //←(↙)"
					"	a5 = 0.925  //←"
					"	a7 = 0.925  //←"
					"	a9 = 0.925  //→"
					"	a11 = 0.925 //→"
					"}"
					"frying_pan ="
					"{"
					"	a4 = 0.8 //←"
					"	a6 = 1.0 //→"
					"}"
					"golfclub ="
					"{"
					"	a3 = 0.829 //←"
					"	a5 = 0.725 //←"
					"	a7 = 0.725 //→"
					"	a9 = 0.829 //→"
					"}"
					"katana ="
					"{"
					"	a3 = 0.829 //←"
					"	a5 = 0.725 //←(↙)"
					"	a7 = 0.725 //→"
					"	a9 = 0.829 //→(↘)"
					"}"
					"knife ="
					"{"
					"	a4 = 0.8  //→"
					"}"
					"machete ="
					"{"
					"	a3 = 0.725 //↙"
					"	a5 = 0.575 //↙"
					"	a7 = 0.714 //↘"	
					"}"
					"pitchfork ="
					"{"
					"	a3 = 0.794 //↑"
					"	a5 = 0.781 //↖"
					"	a7 = 1.0   //→"
					"}"
					"shovel ="
					"{"
					"	a3 = 0.882 //←"
					"	a5 = 0.882 //↖"
					"	a7 = 1.065 //→"
					"	a9 = 0.968 //↘"
					"}"
					"tonfa ="
					"{"
					"	a3 = 0.725 //←"
					"	a5 = 0.725 //←"
					"	a7 = 0.725 //↙"
					"	a9 = 0.6   //↘"
					"}"
				]
				
				HelperLib.SaveTable("MeleeSwingSpeedModifier/Settings", {}, Array);
			}
		}
		
		MeleeSwingSpeedModifier.Settings.clear();
		
		foreach(melee, animations in Table)
		{
			if(!SimpleMode)
			{
				foreach(anim, time in animations)
				{
					time = time.tofloat();
					
					if(time > 0.0)
					{
						if(typeof(anim) == "string")
						{
							if (!(melee in MeleeSwingSpeedModifier.Settings))
								MeleeSwingSpeedModifier.Settings[melee] <- {};
							
							anim = anim.slice(1, anim.len()).tointeger();
							MeleeSwingSpeedModifier.Settings[melee][anim] <- time;
						}
					}	
				}
			}
			else
			{
				animations = animations.tofloat();
				if(animations > 0.0)
					MeleeSwingSpeedModifier.Settings[melee] <- animations;
			}
		}
		
		MeleeSwingSpeedModifier.IsSimpleMode <- SimpleMode;
		
		delete LoadSettings;
	}
	
	IsSimpleMode = false
}

::MeleeSwingSpeedModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		MeleeSwingSpeedModifier.LoadSettings();
		
		MeleeSwingSpeedModifierEvents.OnGameEvent_round_start_post_nav = function (params){}
	}
	
	OnGameEvent_weapon_fire = function (params)
	{
		if (params.weaponid != 19)
			return;
		
		local PlayerID = params.userid;
		local Player = GetPlayerFromUserID(PlayerID);
		if(!Player)
			return;
		
		local ActiveWeapon = Player.GetActiveWeapon();
		if (!ActiveWeapon)
			return;
		
		local WeaponName = ::WeaponLib.GetMeleeName(ActiveWeapon);
		if (!WeaponName)
			return;
		
		if (WeaponName in this.Settings)
		{
			if(this.IsSimpleMode)
			{
				local NextAttack = this.Settings[WeaponName];
				if(NextAttack >= 0.3)
				{
					NextAttack += Time();
					
					::TimerLib.AddTimer(0.0, function()
					{
						NetProps.SetPropFloat(ActiveWeapon, "m_flNextPrimaryAttack", NextAttack);
						return false;
					});
				}
				else
				{
					NextAttack += Time();
					
					::TimerLib.AddTimerByName("MSSM" + PlayerID.tostring(), 0.01, function()
					{
						if(Player.IsValid() && Player.GetActiveWeapon() == ActiveWeapon)
						{
							local t = Time();
							if(t >= NextAttack)
							{
								NetProps.SetPropFloat(ActiveWeapon, "m_flNextPrimaryAttack", t);
								//NetProps.SetPropFloat(Player, "m_flNextAttack", t);
							}
							else
							{
								return true;
							}
						}
						
						return false;
					}, null, TIMER_REPEAT|TIMER_NO_REPLACE);
				}
			}
			else
			{
				::HelperLib.ForceButtons(Player, IN_ATTACK, 0.01);
				
				local settings = this.Settings[WeaponName];
				::TimerLib.AddTimer(0.0, function()
				{
					if(Player.IsValid() && Player.GetActiveWeapon() == ActiveWeapon)
					{
						local Sequence = ActiveWeapon.GetSequence();
						//ClientPrint(null, HUD_PRINTTALK, "[" + (ActiveWeapon.GetSequence()).tostring() + "]" + " = " + (NetProps.GetPropFloat(ActiveWeapon, "m_flNextPrimaryAttack") - Time()).tostring());
						
						if(Sequence in settings)
						{
							local NextAttack = settings[Sequence];
							//ClientPrint(null, HUD_PRINTTALK, "[" + (ActiveWeapon.GetSequence()).tostring() + "]" + " = " + (ActiveWeapon.GetSequenceActivityName(ActiveWeapon.GetSequence())).tostring());
							
							if(NextAttack >= 0.3)
							{
								NextAttack += Time();
								
								NetProps.SetPropFloat(ActiveWeapon, "m_flNextPrimaryAttack", NextAttack);
							}
							else
							{
								NextAttack += Time();
								
								::TimerLib.AddTimerByName("MSSM" + PlayerID.tostring(), 0.01, function()
								{
									if(Player.IsValid() && Player.GetActiveWeapon() == ActiveWeapon)
									{
										local t = Time();
										if(t >= NextAttack)
										{
											NetProps.SetPropFloat(ActiveWeapon, "m_flNextPrimaryAttack", t);
											//NetProps.SetPropFloat(Player, "m_flNextAttack", t);
										}
										else
										{
											return true;
										}
									}
									
									return false;
								}, null, TIMER_REPEAT|TIMER_NO_REPLACE);
							}
						}
					}
					
					return false;
				});
			}
		}
	}.bindenv(::MeleeSwingSpeedModifier)
}

__CollectEventCallbacks(::MeleeSwingSpeedModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);