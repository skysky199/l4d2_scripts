/*
	Jetpack by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnPlayerRunCmd");

if(!("JetpackCache" in getroottable()))
{
	::JetpackCache <- {};
	RestoreTable("Jetpack_Data", ::JetpackCache);
	
	if(JetpackCache == null)
		JetpackCache = {};
}

::Jetpack <-
{
	Phrases = 
	{
		Building = 
		{
			english = "Building a jetpack..."
			tchinese = "正在製作一個噴射背包..."
			schinese = "正在制作一个喷射背包..."
		}
		Refueling =
		{
			english = "Refueling a jetpack..."
			tchinese = "正在為噴射背包補充燃料..."
			schinese = "正在为喷射背包补充燃料..."
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/Jetpack");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/Jetpack", Jetpack.Phrases);
		}
		else 
		{
			foreach(name, lan in Table)
			{
				if (name in Phrases)
				{
					Phrases[name] = {};
					
					foreach(lang, phrase in lan)
					{
						if(phrase && phrase != "")
							Phrases[name][lang] <- phrase;
					}
				}
			}
		}
		
		foreach(name, lan in Phrases)
		{
			foreach(lang, phrase in lan)
			{
				phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
				phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
				phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
				phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
				Phrases[name][lang] = "\x01" + phrase;
			}
		}
		
		delete LoadPhrases;
	}
	
	Settings = 
	{
		BuildingDuration = 5.0
		RefuelingDuration = 2.0
		
		Speed = 200.0
		DownSpeed = 300.0
		UpSpeed = 200.0
		
		FuelSize = 9000
		FuelAmount = 4500
		FuelLoss = 2
		FuelLossDown = 1
		FuelLossUp = 4
		
		SlowFalling = 0
		VelocityEasing = 1
		DisplayFuel = 1
		
		RandomColor = 0
		Color1 = [10 52 99]
		Color2 = [50 30 255]
		Color3 = [242 55 55]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("Jetpack/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"BuildingDuration = 5.0"
				"RefuelingDuration = 2.0"
				""
				"Speed = 200.0"
				"DownSpeed = 300.0"
				"UpSpeed = 200.0"
				""
				"FuelSize = 9000"
				"FuelAmount = 4500"
				"FuelLoss = 2"
				"FuelLossDown = 1"
				"FuelLossUp = 4"
				""
				"SlowFalling = 0"
				"VelocityEasing = 1"
				"DisplayFuel = 1"
				""
				"RandomColor = 0"
				"Color1 = [10 52 99]"
				"Color2 = [50 30 255]"
				"Color3 = [242 55 55]"
			]
			HelperLib.SaveTable("Jetpack/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in Jetpack.Settings)
				{
					Jetpack.Settings[name] = val;
				}
			}
		}
		
		Jetpack.Settings.BuildingDuration = Jetpack.Settings.BuildingDuration.tofloat();
		if(Jetpack.Settings.BuildingDuration < 0.0)
			Jetpack.Settings.BuildingDuration = 0.0;
		
		Jetpack.Settings.RefuelingDuration = Jetpack.Settings.RefuelingDuration.tofloat();
		if(Jetpack.Settings.RefuelingDuration < 0.0)
			Jetpack.Settings.RefuelingDuration = 0.0;
		
		Jetpack.Settings.Speed = Jetpack.Settings.Speed.tofloat();
		if(Jetpack.Settings.Speed < 0.0)
			Jetpack.Settings.Speed = 0.0;
		
		Jetpack.Settings.DownSpeed = Jetpack.Settings.DownSpeed.tofloat();
		if(Jetpack.Settings.DownSpeed < 0.0)
			Jetpack.Settings.DownSpeed = 0.0;
		
		Jetpack.Settings.UpSpeed = Jetpack.Settings.UpSpeed.tofloat();
		if(Jetpack.Settings.UpSpeed < 0.0)
			Jetpack.Settings.UpSpeed = 0.0;
		
		Jetpack.Settings.FuelSize = Jetpack.Settings.FuelSize.tointeger();
		if(Jetpack.Settings.FuelSize < 1)
			Jetpack.Settings.FuelSize = 1;
		
		Jetpack.Settings.FuelAmount = Jetpack.Settings.FuelAmount.tointeger();
		if(Jetpack.Settings.FuelAmount < 1)
			Jetpack.Settings.FuelAmount = 1;
		
		Jetpack.Settings.FuelLoss = Jetpack.Settings.FuelLoss.tointeger();
		if(Jetpack.Settings.FuelLoss < 0)
			Jetpack.Settings.FuelLoss = 0;
		
		Jetpack.Settings.FuelLossDown = Jetpack.Settings.FuelLossDown.tointeger();
		if(Jetpack.Settings.FuelLossDown < 0)
			Jetpack.Settings.FuelLossDown = 0;
		
		Jetpack.Settings.FuelLossUp = Jetpack.Settings.FuelLossUp.tointeger();
		if(Jetpack.Settings.FuelLossUp < 0)
			Jetpack.Settings.FuelLossUp = 0;
		
		Jetpack.Settings.SlowFalling = !!Jetpack.Settings.SlowFalling;
		Jetpack.Settings.VelocityEasing = !!Jetpack.Settings.VelocityEasing;
		Jetpack.Settings.DisplayFuel = !!Jetpack.Settings.DisplayFuel;
		
		Jetpack.Settings.RandomColor = Jetpack.Settings.RandomColor.tointeger();
		
		try
		{
			Jetpack.Settings.Color1[0] = Jetpack.Settings.Color1[0].tointeger() & 255;
			Jetpack.Settings.Color1[1] = Jetpack.Settings.Color1[1].tointeger() & 255;
			Jetpack.Settings.Color1[2] = Jetpack.Settings.Color1[2].tointeger() & 255;
		}
		catch(aaa)
		{
			Jetpack.Settings.Color1 = [10 52 99];
		}
		
		try
		{
			Jetpack.Settings.Color2[0] = Jetpack.Settings.Color2[0].tointeger() & 255;
			Jetpack.Settings.Color2[1] = Jetpack.Settings.Color2[1].tointeger() & 255;
			Jetpack.Settings.Color2[2] = Jetpack.Settings.Color2[2].tointeger() & 255;
		}
		catch(aaa)
		{
			Jetpack.Settings.Color2 = [50 30 255];
		}
		
		try
		{
			Jetpack.Settings.Color3[0] = Jetpack.Settings.Color3[0].tointeger() & 255;
			Jetpack.Settings.Color3[1] = Jetpack.Settings.Color3[1].tointeger() & 255;
			Jetpack.Settings.Color3[2] = Jetpack.Settings.Color3[2].tointeger() & 255;
		}
		catch(aaa)
		{
			Jetpack.Settings.Color3 = [242 55 55];
		}
		
		delete LoadSettings;
	}
	
	CreateJetPack = function(Player)
	{
		local name = UniqueString();
		local name_main = "Jetpack_main" + name;
		local name_child = "Jetpack_child" + name;
		local name_flame = "Jetpack_flame" + name;
		
		local pos = Player.GetOrigin();
		
		local jetpack1 = SpawnEntityFromTable("prop_dynamic_override", 
		{
			targetname = name_main
			origin = pos
			model = "models/props_equipment/oxygentank01.mdl"
			solid = 0
			rendermode = 0
			disableshadows = 1
			spawnflags = 256
		});
		
		local jetpack2 = SpawnEntityFromTable("prop_dynamic_override", 
		{
			targetname = name_child
			origin = pos
			model = "models/props_equipment/oxygentank01.mdl"
			solid = 0
			rendermode = 0
			disableshadows = 1
			spawnflags = 256
		});
		
		local flame11 = SpawnEntityFromTable("env_steam", 
		{
			targetname = name_flame
			origin = pos
			spawnflags = 1
			Type = 0
			InitialState = 0
			SpreadSpeed = 1
			Speed = 250
			StartSize = 2
			EndSize = 4
			Rate = 555
			JetLength = 20
			rendercolor = "242 55 55"
			//renderamt = 180 //No working, use Alpha input instead.
		});
		
		local flame12 = SpawnEntityFromTable("env_steam", 
		{
			targetname = name_flame
			origin = pos
			spawnflags = 1
			Type = 0
			InitialState = 0
			SpreadSpeed = 1
			Speed = 300
			StartSize = 3
			EndSize = 10
			Rate = 555
			JetLength = 50
			rendercolor = "242 55 55"
			//renderamt = 180 //No working, use Alpha input instead.
		});
		
		local flame13 = SpawnEntityFromTable("env_steam", 
		{
			targetname = name_flame
			origin = pos
			spawnflags = 1
			Type = 0
			InitialState = 0
			SpreadSpeed = 10
			Speed = 350
			StartSize = 5
			EndSize = 15
			Rate = 555
			JetLength = 70
			rendercolor = "242 55 55"
			//renderamt = 180 //No working, use Alpha input instead.
		});
		
		local flame21 = SpawnEntityFromTable("env_steam", 
		{
			targetname = name_flame
			origin = pos
			spawnflags = 1
			Type = 0
			InitialState = 0
			SpreadSpeed = 1
			Speed = 250
			StartSize = 2
			EndSize = 4
			Rate = 555
			JetLength = 20
			rendercolor = "242 55 55"
			//renderamt = 180 //No working, use Alpha input instead.
		});
		
		local flame22 = SpawnEntityFromTable("env_steam", 
		{
			targetname = name_flame
			origin = pos
			spawnflags = 1
			Type = 0
			InitialState = 0
			SpreadSpeed = 1
			Speed = 300
			StartSize = 3
			EndSize = 10
			Rate = 555
			JetLength = 50
			rendercolor = "242 55 55"
			//renderamt = 180 //No working, use Alpha input instead.
		});
		
		local flame23 = SpawnEntityFromTable("env_steam", 
		{
			targetname = name_flame
			origin = pos
			spawnflags = 1
			Type = 0
			InitialState = 0
			SpreadSpeed = 10
			Speed = 350
			StartSize = 5
			EndSize = 15
			Rate = 555
			JetLength = 70
			rendercolor = "242 55 55"
			//renderamt = 180 //No working, use Alpha input instead.
		});
		
		if(!jetpack1 || !jetpack2 || !flame11 || !flame12 || !flame13 || !flame21 || !flame22 || !flame23)
		{
			if(jetpack1)
				jetpack1.Kill();
			if(jetpack2)
				jetpack2.Kill();
			if(flame11)
				flame11.Kill();
			if(flame12)
				flame12.Kill();
			if(flame13)
				flame13.Kill();
			if(flame21)
				flame21.Kill();
			if(flame22)
				flame22.Kill();
			if(flame23)
				flame23.Kill();
			
			return;
		}
		
		NetProps.SetPropInt(jetpack1, "m_takedamage", 0);
		NetProps.SetPropInt(jetpack2, "m_takedamage", 0);
		
		DoEntFire("!self", "SetParent", "!activator", 0.0, Player, jetpack1);
		DoEntFire("!self", "SetParent", "!activator", 0.0, jetpack1, jetpack2);
		DoEntFire("!self", "SetParent", "!activator", 0.0, jetpack1, flame11);
		DoEntFire("!self", "SetParent", "!activator", 0.0, jetpack1, flame12);
		DoEntFire("!self", "SetParent", "!activator", 0.0, jetpack1, flame13);
		DoEntFire("!self", "SetParent", "!activator", 0.0, jetpack2, flame21);
		DoEntFire("!self", "SetParent", "!activator", 0.0, jetpack2, flame22);
		DoEntFire("!self", "SetParent", "!activator", 0.0, jetpack2, flame23);
		
		DoEntFire("!self", "SetParentAttachment", "medkit", 0.0, Player, jetpack1);
		
		DoEntFire("!self", "RunScriptCode", @"
		self.SetLocalOrigin(Vector(-1.0, -5.0, 6.0));
		self.SetLocalAngles(QAngle(-90.0, 0.0, -90.0));", 0.0, null, jetpack1);
		
		DoEntFire("!self", "RunScriptCode", @"
		self.SetLocalOrigin(Vector(-6.0, 0.0, 0.0));", 0.0, null, jetpack2);
		
		DoEntFire(name_flame, "RunScriptCode", @"
		self.SetLocalOrigin(Vector(-2.0, 0.0, 26.0));
		self.SetLocalAngles(QAngle(-90.0, 0.0, -90.0));", 0.0, null, null);
		
		DoEntFire(name_flame, "Alpha", "255", 0.0, null, null);
		
		if(jetpack1.ValidateScriptScope())
		{
			::Jetpack.Equipping[Player.GetPlayerUserId()] <- jetpack1;
			
			local scope = jetpack1.GetScriptScope();
			
			scope.child <- jetpack2;
			scope.flames <- [flame11, flame12, flame13, flame21, flame22, flame23];
			scope.flame_mode <- 0;
			
			scope.equipping <- Jetpack.Equipping;
			scope.flyer <- Player;
			scope.isflying <- false;
			scope.speed <- Jetpack.Settings.Speed;
			scope.downspeed <- Jetpack.Settings.DownSpeed;
			scope.upspeed <- Jetpack.Settings.UpSpeed;
			scope.threshold_up <- scope.upspeed/4.0;
			scope.threshold_down <- -scope.downspeed/4.0;
			scope.fuel_max <- Jetpack.Settings.FuelSize;
			scope.fuel <- Jetpack.Settings.FuelAmount;
			scope.loss <- Jetpack.Settings.FuelLoss;
			scope.loss_up <- Jetpack.Settings.FuelLossUp;
			scope.loss_down <- Jetpack.Settings.FuelLossDown;
			scope.timeset <- Vector(0.0,0.0,0.0);
			scope.speedtime <- Vector(0.0,0.0,0.0);
			scope.slow <- Jetpack.Settings.SlowFalling;
			scope.easing <- Jetpack.Settings.VelocityEasing;
			
			switch(Jetpack.Settings.RandomColor)
			{
				case 1:
				{
					local color = RandomInt(0, 255) | (RandomInt(0, 255) << 8) | (RandomInt(0, 255) << 16);
					NetProps.SetPropInt(flame11, "m_clrRender", color);
					NetProps.SetPropInt(flame21, "m_clrRender", color);
					color = RandomInt(0, 255) | (RandomInt(0, 255) << 8) | (RandomInt(0, 255) << 16);
					NetProps.SetPropInt(flame12, "m_clrRender", color);
					NetProps.SetPropInt(flame22, "m_clrRender", color);
					color = RandomInt(0, 255) | (RandomInt(0, 255) << 8) | (RandomInt(0, 255) << 16);
					NetProps.SetPropInt(flame13, "m_clrRender", color);
					NetProps.SetPropInt(flame23, "m_clrRender", color);
					break;
				}
				case 2:
				{
					scope.t <- RandomFloat(0.0, 6.28319);
					scope.Rainbow <- function()
					{
						t += 0.05;
						
						switch(this.flame_mode)
						{
							case 1:
							{
								local color =  
								((( sin(t         ) * 0.5 + 0.5) * 255.0).tointeger() & 255)       | 
								((((sin(t + 4.1888) * 0.5 + 0.5) * 255.0).tointeger() & 255) << 8) | 
								((((sin(t + 2.0944) * 0.5 + 0.5) * 255.0).tointeger() & 255) << 16);
								
								NetProps.SetPropInt(this.flames[0], "m_clrRender", color);
								NetProps.SetPropInt(this.flames[3], "m_clrRender", color);
								
								DoEntFire("!self", "Alpha", "255", 0.0, null, this.flames[0]);
								DoEntFire("!self", "Alpha", "255", 0.0, null, this.flames[3]);
								
								break;
							}
							case 2:
							{
								local color =  
								((( sin(t         ) * 0.5 + 0.5) * 255.0).tointeger() & 255)       | 
								((((sin(t + 4.1888) * 0.5 + 0.5) * 255.0).tointeger() & 255) << 8) | 
								((((sin(t + 2.0944) * 0.5 + 0.5) * 255.0).tointeger() & 255) << 16);
								
								NetProps.SetPropInt(this.flames[1], "m_clrRender", color);
								NetProps.SetPropInt(this.flames[4], "m_clrRender", color);
								
								DoEntFire("!self", "Alpha", "255", 0.0, null, this.flames[1]);
								DoEntFire("!self", "Alpha", "255", 0.0, null, this.flames[4]);
								
								break;
							}
							case 3:
							{
								local color =  
								((( sin(t         ) * 0.5 + 0.5) * 255.0).tointeger() & 255)       | 
								((((sin(t + 4.1888) * 0.5 + 0.5) * 255.0).tointeger() & 255) << 8) | 
								((((sin(t + 2.0944) * 0.5 + 0.5) * 255.0).tointeger() & 255) << 16);
								
								NetProps.SetPropInt(this.flames[2], "m_clrRender", color);
								NetProps.SetPropInt(this.flames[5], "m_clrRender", color);
								
								DoEntFire("!self", "Alpha", "255", 0.0, null, this.flames[2]);
								DoEntFire("!self", "Alpha", "255", 0.0, null, this.flames[5]);
								
								break;
							}
						}
						
						DoEntFire("!self", "RunScriptCode", "this.Rainbow()", 0.1, null, self);
					}
					
					DoEntFire("!self", "RunScriptCode", "this.Rainbow()", 0.0, null, jetpack1);
					break;
				}
				default:
				{
					local colors = Jetpack.Settings.Color1;
					local color = colors[0] | (colors[1] << 8) | (colors[2] << 16);
					NetProps.SetPropInt(flame11, "m_clrRender", color);
					NetProps.SetPropInt(flame21, "m_clrRender", color);
					local colors = Jetpack.Settings.Color2;
					local color = colors[0] | (colors[1] << 8) | (colors[2] << 16);
					NetProps.SetPropInt(flame12, "m_clrRender", color);
					NetProps.SetPropInt(flame22, "m_clrRender", color);
					local colors = Jetpack.Settings.Color3;
					local color = colors[0] | (colors[1] << 8) | (colors[2] << 16);
					NetProps.SetPropInt(flame13, "m_clrRender", color);
					NetProps.SetPropInt(flame23, "m_clrRender", color);
					break;
				}
			}
			
			scope.ChangeFlame <- function(mode = 0)
			{
				if(mode == this.flame_mode)
					return;
				
				if(this.flame_mode > 0)
				{
					DoEntFire("!self", "TurnOff", "", 0.0, null, this.flames[this.flame_mode-1]);
					DoEntFire("!self", "TurnOff", "", 0.0, null, this.flames[this.flame_mode+2]);
				}
				
				if(mode > 0 && mode < 4)
				{
					DoEntFire("!self", "TurnOn", "", 0.0, null, this.flames[mode-1]);
					DoEntFire("!self", "TurnOn", "", 0.0, null, this.flames[mode+2]);
					
					this.flame_mode = mode;
				}
				else
				{
					this.flame_mode = 0;
				}
			}
			
			scope.OnFly <- function(init = true)
			{
				if(init)
				{
					if(this.fuel <= 0)
						return;
					
					this.isflying = true;
					this.timeset = Vector(0.0,0.0,0.0);
					this.speedtime = Vector(0.0,0.0,0.0);
					NetProps.SetPropInt(this.flyer, "movetype", MOVETYPE_FLY);
				}
				
				if(!this.isflying)
					return;
				if(this.fuel <= 0)
				{
					this.fuel = 0;
					this.StopFlying(this.slow);
					return;
				}
				if(!this.flyer)
				{
					this.StopFlying();
					return;
				}
				if(!this.flyer.IsValid())
				{
					this.StopFlying();
					this.Remove();
					return;
				}
				
				if(this.flyer.IsDead() || this.flyer.IsDying())
				{
					this.StopFlying();
					this.Remove();
					return;
				}
				
				if(this.flyer.IsGettingUp() || this.flyer.IsDominatedBySpecialInfected())
				{
					this.StopFlying();
					return;
				}
				
				if(this.flyer.IsIncapacitated() || NetProps.GetPropInt(this.flyer, "m_fFlags") & FL_ONGROUND)
				{
					this.StopFlying(this.slow);
					return;
				}
				
				local GameTime = Time();
				local buttons = this.flyer.GetButtonMask();
				local velocity = this.flyer.GetVelocity();
				
				local dir = Vector(0.0,0.0,0.0);
				local ang = this.flyer.EyeAngles();
				
				local forward = ang.Forward();
				local right = ang.Left();//Left means right, great.
				
				forward.z = 0.0;
				right.z = 0.0;
				
				if(buttons & IN_FORWARD)
					dir += forward;
				if(buttons & IN_BACK)
					dir -= forward;
				
				if(buttons & IN_MOVELEFT)
					dir -= right;
				if(buttons & IN_MOVERIGHT)
					dir += right;
				
				local len = dir.LengthSqr();
				if(len > 0.0)
				{
					dir = dir.Scale(this.speed/sqrt(len));
				}
				
				if(buttons & IN_JUMP)
					dir.z = (buttons & IN_SPEED) ? 0.0 : this.upspeed;
				else if(buttons & IN_SPEED)
					dir.z = -this.downspeed;
				
				if(this.easing)
				{
					foreach(axis, value in dir)
					{
						if(value != 0.0)
						{
							if(this.timeset[axis] != value)
							{
								this.timeset[axis] = value;
								this.speedtime[axis] = GameTime;
							}
							
							dir[axis] = value + (velocity[axis] - value) * (exp(-0.5 * (GameTime - this.speedtime[axis])));
						}
						else
						{
							if(this.timeset[axis] != value)
							{
								this.timeset[axis] = value;
								this.speedtime[axis] = GameTime;
							}
							
							dir[axis] = velocity[axis] * (exp(-0.1 * (GameTime - this.speedtime[axis])));
						}
					}
				}
				
				if(dir.LengthSqr() > 25.0)
				{
					velocity = dir;
				}
				else
				{
					velocity = Vector(0.0,0.0,0.0);
				}
				
				this.flyer.SetVelocity(velocity);
				
				if(velocity.z > this.threshold_up)
				{
					this.fuel -= this.loss_up;
					this.ChangeFlame(3);
				}
				else if(velocity.z < this.threshold_down)
				{
					this.fuel -= this.loss_down;
					this.ChangeFlame(1);
				}
				else
				{
					this.fuel -= this.loss;
					this.ChangeFlame(2);
				}
				
				this.ShowFuel(this.flyer);
				
				DoEntFire("!self", "RunScriptCode", "this.OnFly(false)", 0.01, null, self);
			}
			
			scope.StopFlying <- function(slowfalling = false)
			{
				this.isflying = false;
				this.timeset = Vector(0.0,0.0,0.0);
				this.speedtime = Vector(0.0,0.0,0.0);
				
				if(this.flyer && this.flyer.IsValid())
				{
					if(slowfalling)
					{
						this.ChangeFlame(1);
						
						this.SlowFalling();
					}
					else
					{
						this.ChangeFlame(0);
						
						NetProps.SetPropInt(this.flyer, "movetype", MOVETYPE_WALK);
					}
				}
				else
				{
					this.ChangeFlame(0);
				}
			}
			
			scope.SlowFalling <- function()
			{
				if(this.isflying)
					return;
				if(!this.flyer)
					return;
				if(!this.flyer.IsValid())
					return;
				
				if(NetProps.GetPropInt(this.flyer, "m_fFlags") & FL_ONGROUND)
				{
					NetProps.SetPropInt(this.flyer, "movetype", MOVETYPE_WALK);
					this.ChangeFlame(0);
				}
				else
				{
					this.fuel--;
					if(this.fuel < 0)
						this.fuel = 0;
					else
						this.ShowFuel(this.flyer);
					
					local velocity = this.flyer.GetVelocity();
					
					velocity.z -= this.downspeed;
					
					if(velocity.z < -this.downspeed)
						velocity.z = -this.downspeed;
					
					this.flyer.SetVelocity(velocity);
					
					DoEntFire("!self", "RunScriptCode", "this.SlowFalling()", 0.01, null, self);
				}
			}
			
			if(Jetpack.Settings.DisplayFuel)
			{
				scope.ShowFuel <- function(player)
				{
					local value = this.fuel*100/this.fuel_max;
					if(value < 0)
						value = 0;
					ClientPrint(player, HUD_PRINTCENTER, format("%d%%", value));
				}
			}
			else
			{
				scope.ShowFuel <- function(player)
				{
					
				}
			}
			
			scope.Refuel <- function(amount)
			{
				this.fuel += amount;
				if(this.fuel > this.fuel_max)
					this.fuel = this.fuel_max;
			}
			
			scope.Equip <- function(player)
			{
				this.flyer = player;
				this.equipping[player.GetPlayerUserId()] <- self;
				
				DoEntFire("!self", "SetParent", "!activator", 0.0, player, self);
				DoEntFire("!self", "SetParentAttachment", "medkit", 0.0, player, self);
				
				DoEntFire("!self", "RunScriptCode", @"
				self.SetLocalOrigin(Vector(-1.0, -5.0, 6.0));
				self.SetLocalAngles(QAngle(-90.0, 0.0, -90.0));", 0.0, null, self);
				
				DoEntFire("!self", "RunScriptCode", @"
				NetProps.SetPropInt(self, ""m_fEffects"", 0);", 0.0, null, self);
				DoEntFire("!self", "RunScriptCode", @"
				NetProps.SetPropInt(self, ""m_fEffects"", 0);", 0.0, null, this.child);
			}
			
			scope.Remove <- function()
			{
				if(this.flame_mode != 0)
					return false;
				if(this.flyer == null)
					return false;
				
				this.flyer = null;
				
				local name = "Jetpack_prop" + UniqueString();
				
				local physics = SpawnEntityFromTable("prop_physics_override",
				{
					origin = self.GetOrigin()
					model = "models/props_equipment/oxygentank01.mdl"
					spawnflags = 4
					effects = 32
					solid = 0
				});
				
				local prop = SpawnEntityFromTable("prop_dynamic_override",
				{
					targetname = name
					origin = self.GetOrigin()
					model = "models/props_equipment/oxygentank01.mdl"
					solid = 0
				});
				
				local prop_use = SpawnEntityFromTable("point_script_use_target", {model = name});
				
				if(!physics || !prop || !prop_use)
				{
					if(physics)
						physics.Kill();
					if(prop)
						prop.Kill();
					if(prop_use)
						prop_use.Kill();
					
					return false;
				}
				
				prop_use.CanShowBuildPanel(false);
				
				if(prop.ValidateScriptScope())
				{
					local scope_prop = prop.GetScriptScope();
					scope_prop.jetpack <- this;
					scope_prop.physics <- physics;
					
					scope_prop.InputUse <- function()
					{
						if(activator.IsSurvivor() && !activator.IsDead() && !activator.IsDying() && !activator.IsIncapacitated())
						{
							local id = activator.GetPlayerUserId();
							if(!Jetpack.Equipping.rawin(id))
							{
								if(this.physics.IsValid())
									this.physics.Kill();
								
								if(this.jetpack.self.IsValid())
								{
									this.jetpack.Equip(activator);
								}
								else
								{
									Jetpack.CreateJetPack(activator);
									if(Jetpack.Equipping.rawin(id))
									{
										Jetpack.Equipping[id].GetScriptScope().fuel = this.jetpack.fuel;
									}
								}
							}
						}
						
						return false;
					}
				}
				else
				{
					return false;
				}
				
				DoEntFire("!self", "ClearParent", "", 0.0, null, self);
				
				DoEntFire("!self", "SetParent", "!activator", 0.0, physics, prop);
				DoEntFire("!self", "SetParent", "!activator", 0.0, prop, prop_use);
				
				NetProps.SetPropInt(self, "m_fEffects", 32);
				NetProps.SetPropInt(this.child, "m_fEffects", 32);
				
				HelperLib.SetEntityGlow(prop, 2, 75, 0, 16777215);
				
				return true;
			}
		}
	}
	
	Equipping = {}
	WaitDoubleClick = {}
	Cache = clone(::JetpackCache)
}

::JetpackEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		Jetpack.LoadPhrases();
		Jetpack.LoadSettings();
		
		if(Jetpack.Cache.len() > 0)
		{
			TimerLib.AddTimer(0.1, function()
			{
				local name;
				local id;
				
				foreach(player in HelperLib.GetAliveSurvivors())
				{
					if(Jetpack.Cache.len() <= 0)
						return false;
					
					id = player.GetPlayerUserId();
					if(Jetpack.Equipping.rawin(id))
						continue;
					
					name = GetCharacterDisplayName(player);
					if(name)
					{
						if(Jetpack.Cache.rawin(name))
						{
							Jetpack.CreateJetPack(player);
							if(Jetpack.Equipping.rawin(id))
							{
								Jetpack.Equipping[id].GetScriptScope().fuel = Jetpack.Cache[name];
								delete Jetpack.Cache[name];
							}
						}
					}
				}
				
				return false;
			});
		}
		
		JetpackEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_transitioned = function (params)
    {
		if(Jetpack.Cache.len() > 0)
		{
			TimerLib.AddTimer(0.1, function()
			{
				local name;
				local id;
				
				foreach(player in HelperLib.GetAliveSurvivors())
				{
					if(Jetpack.Cache.len() <= 0)
						return false;
					
					id = player.GetPlayerUserId();
					if(Jetpack.Equipping.rawin(id))
						continue;
					
					name = GetCharacterDisplayName(player);
					if(name)
					{
						if(Jetpack.Cache.rawin(name))
						{
							Jetpack.CreateJetPack(player);
							if(Jetpack.Equipping.rawin(id))
							{
								Jetpack.Equipping[id].GetScriptScope().fuel = Jetpack.Cache[name];
								delete Jetpack.Cache[name];
							}
						}
					}
				}
				
				return false;
			});
		}
    }
	
	OnGameEvent_player_disconnect = function (params)
	{
		local PlayerID = params.userid;
		if(this.rawin(PlayerID))
		{
			local jetpack = this[PlayerID];
			delete this[PlayerID];
			if(jetpack && jetpack.IsValid())
			{
				local Scope = jetpack.GetScriptScope();
				Scope.StopFlying();
				Scope.Remove();
			}
		}
	}.bindenv(::Jetpack.Equipping)
	
	OnGameEvent_player_bot_replace = function (params)
	{
		local PlayerID = params.player;
		local Player = GetPlayerFromUserID(PlayerID);
		local BotID = params.bot;
		local Bot = GetPlayerFromUserID(BotID);
		
		if(this.rawin(PlayerID))
		{
			local jetpack = this[PlayerID];
			delete this[PlayerID];
			if(jetpack && jetpack.IsValid())
			{
				local Scope = jetpack.GetScriptScope();
				Scope.StopFlying();
				Scope.Remove();
				NetProps.SetPropInt(Bot, "movetype", MOVETYPE_WALK);
			}
		}
	}.bindenv(::Jetpack.Equipping)
	
	OnGameEvent_bot_player_replace = function (params)
	{
		local PlayerID = params.player;
		local Player = GetPlayerFromUserID(PlayerID);
		local BotID = params.bot;
		local Bot = GetPlayerFromUserID(BotID);
		
		if(this.rawin(BotID))
		{
			local jetpack = this[BotID];
			delete this[BotID];
			if(jetpack && jetpack.IsValid())
			{
				local Scope = jetpack.GetScriptScope();
				Scope.StopFlying();
				Scope.Remove();
				NetProps.SetPropInt(Player, "movetype", MOVETYPE_WALK);
			}
		}
	}.bindenv(::Jetpack.Equipping)
	
	OnGameEvent_map_transition = function (params)
	{
		local ent = null;
		local scope;
		local table = {};
		local name;
		while(ent = Entities.FindByName(ent, "Jetpack_main*"))
		{
			if(ent.ValidateScriptScope())
			{
				scope = ent.GetScriptScope();
				if(scope.rawin("flyer"))
				{
					if(scope.flyer && scope.flyer.IsValid())
					{
						name = GetCharacterDisplayName(scope.flyer);
						if(name)
							table[name] <- scope.fuel;
					}
				}
			}
		}
		
		if(table.len())
			SaveTable("Jetpack_Data", table);
	}.bindenv(::Jetpack.Equipping)
	
	OnGameEvent_player_death = function (params)
	{
		if(params.rawin("userid"))
		{
			local PlayerID = params.userid;
			if(this.rawin(PlayerID))
			{
				local jetpack = this[PlayerID];
				delete this[PlayerID];
				if(jetpack && jetpack.IsValid())
				{
					local Scope = jetpack.GetScriptScope();
					Scope.StopFlying();
					Scope.Remove();
				}
			}
		}
	}.bindenv(::Jetpack.Equipping)
}

__CollectEventCallbacks(::JetpackEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnPlayerRunCmd.Scanner.Jetpack <- function(Player, PlayerID, Button)
{
	if(!Player.IsSurvivor())
		return;
	
	if(Button & IN_JUMP)
	{
		if(!Player.IsDead() && !Player.IsDying())
		{
			if(this.WaitDoubleClick.rawin(PlayerID))
			{
				delete this.WaitDoubleClick[PlayerID];
				
				if(this.Equipping.rawin(PlayerID))
				{
					local jetpack = this.Equipping[PlayerID];
					if(jetpack && jetpack.IsValid())
					{
						local scope = jetpack.GetScriptScope();
						local isflying = scope.isflying;
						if(isflying)
						{
							scope.StopFlying(scope.slow);
						}
						else
						{
							scope.OnFly();
						}
					}
				}
			}
			else
			{
				this.WaitDoubleClick[PlayerID] <- true;
				TimerLib.AddTimer(0.2, function(scope)
				{
					if(scope.WaitDoubleClick.rawin(PlayerID))
						delete scope.WaitDoubleClick[PlayerID];
					return false;
				}, this)
			}
		}
	}
	
	if(Button & IN_ZOOM && Player.GetButtonMask() & IN_RELOAD)
	{
		if(this.Equipping.rawin(PlayerID))
		{
			local jetpack = this.Equipping[PlayerID];
			if(jetpack && jetpack.IsValid())
			{
				local scope = jetpack.GetScriptScope();
				if(scope.Remove())
				{
					delete this.Equipping[PlayerID];
				}
			}
			else
				delete this.Equipping[PlayerID];
		}
	}
	
	if(Button & IN_RELOAD)
	{
		local Weapon = Player.GetActiveWeapon();
		if(Weapon && Weapon.GetClassname() == "weapon_oxygentank" && NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
		{
			local name = UniqueString();
			local FakeButton = SpawnEntityFromTable("prop_dynamic_override", {targetname = name, origin = Player.GetOrigin(), model = Player.GetModelName(), solid = 0, rendermode = 10});
			if(!FakeButton)
				return;
			
			local UseTarget = SpawnEntityFromTable("point_script_use_target", {model = name});
			if(!UseTarget)
			{
				FakeButton.Kill();
				return;
			}
			if(!UseTarget.ValidateScriptScope())
			{
				FakeButton.Kill();
				return;
			}
			
			EntityOutputs.AddOutput(UseTarget, "OnUseStarted", "!activator", "RunScriptCode", "self.SetModel(self.GetModelName());", 0.0, 1);
			
			local equipping = this.Equipping.rawin(PlayerID);
			
			local Scope = UseTarget.GetScriptScope();
			Scope.Clear <- function()
			{
				if(FakeButton.IsValid())
					FakeButton.Kill();
				self.Kill();
			}
			Scope.OnUseStarted <- function()
			{
				if(!Player.IsValid())
				{
					this.Clear();
					return;
				}
				
				if(!Weapon.IsValid())
				{
					NetProps.SetPropInt(Player, "m_afButtonForced", NetProps.GetPropInt(Player, "m_afButtonForced") & (~IN_USE));
					this.Clear();
					return;
				}
				
				TimerLib.AddTimer(0.01, function()
				{
					if(!Player.IsValid())
					{
						if(FakeButton.IsValid())
							FakeButton.Kill();
						if(UseTarget.IsValid())
							UseTarget.Kill();
						return false;
					}
					
					if(!Weapon.IsValid())
					{
						if(FakeButton.IsValid())
							FakeButton.Kill();
						if(UseTarget.IsValid())
							UseTarget.Kill();
							
						NetProps.SetPropInt(Player, "m_afButtonForced", NetProps.GetPropInt(Player, "m_afButtonForced") & (~IN_USE));
						
						return false;
					}
					
					if(Weapon.GetOwnerEntity() != null)
					{
						if(FakeButton.IsValid())
							FakeButton.Kill();
						if(UseTarget.IsValid())
							UseTarget.Kill();
						
						NetProps.SetPropInt(Player, "m_afButtonForced", NetProps.GetPropInt(Player, "m_afButtonForced") & (~IN_USE));
						
						return false;
					}
					
					if(!(Player.GetButtonMask() & IN_RELOAD) || equipping != ::Jetpack.Equipping.rawin(PlayerID))
					{
						if(FakeButton.IsValid())
							FakeButton.Kill();
						if(UseTarget.IsValid())
							UseTarget.Kill();
						
						NetProps.SetPropInt(Player, "m_afButtonForced", NetProps.GetPropInt(Player, "m_afButtonForced") & (~IN_USE));
						
						DoEntFire("!self", "Use", "", 0.0, Player, Weapon);
						
						return false;
					}
					
					return true;
				}, null, TIMER_REPEAT);
			}
			
			Scope.OnUseCanceled <- function()
			{
				this.Clear();
				
				if(Player.IsValid())
				{
					NetProps.SetPropInt(Player, "m_afButtonForced", NetProps.GetPropInt(Player, "m_afButtonForced") & (~IN_USE));
					
					if(Weapon.IsValid())
					{
						DoEntFire("!self", "Use", "", 0.0, Player, Weapon);
					}
				}
				
				return;
			}
			
			Scope.OnUseFinished <- function()
			{
				this.Clear();
				
				if(!Player.IsValid())
					return;
				
				NetProps.SetPropInt(Player, "m_afButtonForced", NetProps.GetPropInt(Player, "m_afButtonForced") & (~IN_USE));
				
				if(!Weapon.IsValid())
					return;
				
				Weapon.Kill();
					
				if(Jetpack.Equipping.rawin(PlayerID))
				{
					local jetpack = Jetpack.Equipping[PlayerID];
					if(jetpack && jetpack.IsValid())
					{
						jetpack.GetScriptScope().Refuel(Jetpack.Settings.FuelAmount);
						return;
					}
				}
				
				Jetpack.CreateJetPack(Player);
			}
			
			UseTarget.ConnectOutput("OnUseStarted", "OnUseStarted");
			UseTarget.ConnectOutput("OnUseCanceled", "OnUseCanceled");
			UseTarget.ConnectOutput("OnUseFinished", "OnUseFinished");
			
			UseTarget.CanShowBuildPanel(false);
			
			local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
			local Text = "";
			
			if(equipping)
			{
				UseTarget.SetProgressBarFinishTime(this.Settings.RefuelingDuration);
				
				Text = PrintLib.FormatPhrase(UserLan, this.Phrases.Refueling);
				if(Text)
				{
					UseTarget.SetProgressBarText(Text);
				}
			}
			else
			{
				UseTarget.SetProgressBarFinishTime(this.Settings.BuildingDuration);
				
				Text = PrintLib.FormatPhrase(UserLan, this.Phrases.Building);
				if(Text)
				{
					UseTarget.SetProgressBarText(Text);
				}
			}
			
			DoEntFire("!self", "Use", "", 0.0, Player, UseTarget);
			
			Player.DropItem("weapon_oxygentank");
			NetProps.SetPropInt(Weapon, "m_fEffects", 32);
			NetProps.SetPropInt(Weapon, "movetype", MOVETYPE_NONE);
			NetProps.SetPropInt(Weapon, "m_Collision.m_nSolidType", 0);
			Weapon.SetOrigin(Vector(0.0,0.0,0.0));
			NetProps.SetPropInt(Player, "m_afButtonForced", NetProps.GetPropInt(Player, "m_afButtonForced") | IN_USE);
		}
	}
}.bindenv(::Jetpack)