/*
	Laser Health Bar by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D1 & L4D2] HP Laser
*	Author	:	Mart
*	Descrp	:	Shows a laser beam at the client head based on its HP
*	Link	:	https://forums.alliedmods.net/showthread.php?t=330590
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("CacheLib/Beams");

::LaserHealthBar <-
{
	Settings = 
	{
		Targets = 384
		BarWidth = 1.0
		BarLength = 20.0
		BarHeight = 15.0
		
		ShowBaseColor = 1
		UpdateRate = 0.01
		HibernateRate = 1.0
		
		Color1 = [0 255 0]
		Color2 = [255 255 0]
		Color3 = [255 0 0]
		
		BaseColor1 = [0 32 0]
		BaseColor2 = [32 32 0]
		BaseColor3 = [32 0 0]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("LaserHealthBar/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Targets = 384"
				"BarWidth = 1.0"
				"BarLength = 20.0"
				"BarHeight = 15.0"
				""
				"ShowBaseColor = 1"
				"UpdateRate = 0.01"
				"HibernateRate = 1.0"
				""
				"Color1 = [0 255 0]"
				"Color2 = [255 255 0]"
				"Color3 = [255 0 0]"
				""
				"BaseColor1 = [0 32 0]"
				"BaseColor2 = [32 32 0]"
				"BaseColor3 = [32 0 0]"
			]
			HelperLib.SaveTable("LaserHealthBar/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in LaserHealthBar.Settings)
				{
					LaserHealthBar.Settings[name] = val;
				}
			}
		}
		
		LaserHealthBar.Settings.Targets = LaserHealthBar.Settings.Targets.tointeger();
		
		LaserHealthBar.Settings.BarWidth = LaserHealthBar.Settings.BarWidth.tofloat();
		if(LaserHealthBar.Settings.BarWidth < 0.1)
			LaserHealthBar.Settings.BarWidth = 0.1;
		
		LaserHealthBar.Settings.BarLength = LaserHealthBar.Settings.BarLength.tofloat();
		if(LaserHealthBar.Settings.BarLength < 1.0)
			LaserHealthBar.Settings.BarLength = 1.0;
		
		LaserHealthBar.Settings.BarHeight = LaserHealthBar.Settings.BarHeight.tofloat();
		
		LaserHealthBar.Settings.ShowBaseColor = !!LaserHealthBar.Settings.ShowBaseColor;
		
		LaserHealthBar.Settings.UpdateRate = LaserHealthBar.Settings.UpdateRate.tofloat();
		if(LaserHealthBar.Settings.UpdateRate < 0.01)
			LaserHealthBar.Settings.UpdateRate = 0.01;
		
		LaserHealthBar.Settings.HibernateRate = LaserHealthBar.Settings.HibernateRate.tofloat();
		if(LaserHealthBar.Settings.HibernateRate < 0.01)
			LaserHealthBar.Settings.HibernateRate = 0.01;
		
		if(typeof(LaserHealthBar.Settings.Color1) != "array")
		{
			LaserHealthBar.Settings.Color1 = [0 255 0];
		}
		else if(LaserHealthBar.Settings.Color1.len() < 3)
		{
			LaserHealthBar.Settings.Color1 = [0 255 0];
		}
		else
		{
			foreach(i, v in LaserHealthBar.Settings.Color1)
			{
				v = v.tointeger();
				if(v < 0)
					v = 0;
				else if (v > 255)
					v = 255;
				LaserHealthBar.Settings.Color1[i] = v;
			}
		}
		
		if(typeof(LaserHealthBar.Settings.Color2) != "array")
		{
			LaserHealthBar.Settings.Color2 = [255 255 0];
		}
		else if(LaserHealthBar.Settings.Color2.len() < 3)
		{
			LaserHealthBar.Settings.Color2 = [255 255 0];
		}
		else
		{
			foreach(i, v in LaserHealthBar.Settings.Color2)
			{
				v = v.tointeger();
				if(v < 0)
					v = 0;
				else if (v > 255)
					v = 255;
				LaserHealthBar.Settings.Color2[i] = v;
			}
		}
		
		if(typeof(LaserHealthBar.Settings.Color3) != "array")
		{
			LaserHealthBar.Settings.Color3 = [255 0 0];
		}
		else if(LaserHealthBar.Settings.Color3.len() < 3)
		{
			LaserHealthBar.Settings.Color3 = [255 0 0];
		}
		else
		{
			foreach(i, v in LaserHealthBar.Settings.Color3)
			{
				v = v.tointeger();
				if(v < 0)
					v = 0;
				else if (v > 255)
					v = 255;
				LaserHealthBar.Settings.Color3[i] = v;
			}
		}
		
		if(typeof(LaserHealthBar.Settings.BaseColor1) != "array")
		{
			LaserHealthBar.Settings.BaseColor1 = [0 32 0];
		}
		else if(LaserHealthBar.Settings.BaseColor1.len() < 3)
		{
			LaserHealthBar.Settings.BaseColor1 = [0 32 0];
		}
		else
		{
			foreach(i, v in LaserHealthBar.Settings.BaseColor1)
			{
				v = v.tointeger();
				if(v < 0)
					v = 0;
				else if (v > 255)
					v = 255;
				LaserHealthBar.Settings.BaseColor1[i] = v;
			}
		}
		
		if(typeof(LaserHealthBar.Settings.BaseColor2) != "array")
		{
			LaserHealthBar.Settings.BaseColor2 = [32 32 0];
		}
		else if(LaserHealthBar.Settings.BaseColor2.len() < 3)
		{
			LaserHealthBar.Settings.BaseColor2 = [32 32 0];
		}
		else
		{
			foreach(i, v in LaserHealthBar.Settings.BaseColor2)
			{
				v = v.tointeger();
				if(v < 0)
					v = 0;
				else if (v > 255)
					v = 255;
				LaserHealthBar.Settings.BaseColor2[i] = v;
			}
		}
		
		if(typeof(LaserHealthBar.Settings.BaseColor3) != "array")
		{
			LaserHealthBar.Settings.BaseColor2 = [32 0 0];
		}
		else if(LaserHealthBar.Settings.BaseColor3.len() < 3)
		{
			LaserHealthBar.Settings.BaseColor3 = [32 0 0];
		}
		else
		{
			foreach(i, v in LaserHealthBar.Settings.BaseColor3)
			{
				v = v.tointeger();
				if(v < 0)
					v = 0;
				else if (v > 255)
					v = 255;
				LaserHealthBar.Settings.BaseColor3[i] = v;
			}
		}
		
		delete LoadSettings;
	}
	
	CreateHealthBar = function(target, width, length, height, rate, hibernate, IsPlayer)
	{
		if(LaserHealthBar.Settings.ShowBaseColor)
		{
			local ent_laser_base = CacheLib.GetBeam();
			if(!ent_laser_base)
				return;
			
			local ent_laser = CacheLib.GetBeam();
			if(!ent_laser)
			{
				ent_laser_base.Kill();
				return;
			}
			
			ent_laser_base.SetModel("materials/sprites/laserbeam.vmt");
			NetProps.SetPropFloat(ent_laser_base, "m_fWidth", width);
			NetProps.SetPropFloat(ent_laser_base, "m_fEndWidth", width);
			
			ent_laser.SetModel("materials/sprites/laserbeam.vmt");
			NetProps.SetPropFloat(ent_laser, "m_fWidth", width);
			NetProps.SetPropFloat(ent_laser, "m_fEndWidth", width);
			
			target.GetScriptScope().LaserHealthBar_Created <- ent_laser;
			
			local scope = ent_laser.GetScriptScope();
			
			scope.rate <- rate;
			scope.hibernate <- hibernate;
			scope.target <- target;
			scope.height <- height;
			scope.length <- length;
			scope.parent_ent <- ent_laser_base;
			scope.isbot <- IsPlayer ? IsPlayerABot(target) : true;
			
			if(IsPlayer)
			{
				scope.Think <- function()
				{
					if(!target.IsValid())
					{
						NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
						self.SetModel("");
						NetProps.SetPropVector(parent_ent, "m_vecEndPos", parent_ent.GetOrigin());
						parent_ent.SetModel("");
						
						NetProps.SetPropString(self, "m_iszScriptThinkFunction", "");
						
						CacheLib.Beams.append(parent_ent);
						CacheLib.Beams.append(self);
						
						local _self = this.self;
						local _vname = this.__vname;
						local _vrefs = this.__vrefs;
						this.clear();
						this.self <- _self;
						this.__vname <- _vname;
						this.__vrefs <- _vrefs;
						
						return 9999999999.9;
					}
					
					local ang = target.EyeAngles();
					if(!isbot && ang.x <= -70.0)
					{
						NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
						NetProps.SetPropVector(parent_ent, "m_vecEndPos", parent_ent.GetOrigin());
						return hibernate;
					}
					
					local type = target.GetZombieType();
					if(!(LaserHealthBar.Settings.Targets & (1 << (type-1))))
					{
						NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
						NetProps.SetPropVector(parent_ent, "m_vecEndPos", parent_ent.GetOrigin());
						return hibernate;
					}
					
					switch(type)
					{
						case 1: case 2: case 3: case 4: case 5: case 6:
						{
							if(target.IsDead() || target.IsDying() || target.IsGhost())
							{
								NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
								NetProps.SetPropVector(parent_ent, "m_vecEndPos", parent_ent.GetOrigin());
								return hibernate;
							}
							
							local pos = target.GetOrigin();
							pos.z += height + NetProps.GetPropVector(target, "m_Collision.m_vecMaxs").z;
							
							local yaw = ang.y*0.01745329252;
							
							local right = Vector(-sin(yaw), cos(yaw), 0.0).Scale(length);
							
							local start = pos + right;
							local end = pos - right;
							
							local maxhealth = target.GetMaxHealth();
							local health = target.GetHealth();
							if(maxhealth <= 0)
								maxhealth = 1;
							
							if(health > maxhealth)
								health = maxhealth;
							
							local current = pos + right.Scale(2.0*(health.tofloat()/maxhealth.tofloat())-1.0);
							
							parent_ent.SetOrigin(start);
							NetProps.SetPropVector(parent_ent, "m_vecEndPos", current);
							
							self.SetOrigin(current);
							NetProps.SetPropVector(self, "m_vecEndPos", end);
							
							if (health >= (maxhealth >> 1))
							{
								local basecolor = LaserHealthBar.Settings.BaseColor1;
								local color = LaserHealthBar.Settings.Color1;
								NetProps.SetPropInt(parent_ent, "m_clrRender", basecolor[0] | (basecolor[1] << 8) | (basecolor[2] << 16));
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							else if (health >= (maxhealth >> 2))
							{
								local basecolor = LaserHealthBar.Settings.BaseColor2;
								local color = LaserHealthBar.Settings.Color2;
								NetProps.SetPropInt(parent_ent, "m_clrRender", basecolor[0] | (basecolor[1] << 8) | (basecolor[2] << 16));
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							else
							{
								local basecolor = LaserHealthBar.Settings.BaseColor3;
								local color = LaserHealthBar.Settings.Color3;
								NetProps.SetPropInt(parent_ent, "m_clrRender", basecolor[0] | (basecolor[1] << 8) | (basecolor[2] << 16));
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							break;
						}
						case 8:
						{
							if(target.IsIncapacitated() || target.IsDead() || target.IsDying() || target.IsGhost() || (target.IsImmobilized() && !NetProps.GetPropInt(target, "m_hasVisibleThreats")))
							{
								NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
								NetProps.SetPropVector(parent_ent, "m_vecEndPos", parent_ent.GetOrigin());
								return hibernate;
							}
							
							local pos = target.GetOrigin();
							pos.z += height + NetProps.GetPropVector(target, "m_Collision.m_vecMaxs").z;
							
							local yaw = ang.y*0.01745329252;
							
							local right = Vector(-sin(yaw), cos(yaw), 0.0).Scale(length);
							
							local start = pos + right;
							local end = pos - right;
							
							local maxhealth = target.GetMaxHealth();
							local health = target.GetHealth();
							if(maxhealth <= 0)
								maxhealth = 1;
							
							if(health > maxhealth)
								health = maxhealth;
							
							local current = pos + right.Scale(2.0*(health.tofloat()/maxhealth.tofloat())-1.0);
							
							parent_ent.SetOrigin(start);
							NetProps.SetPropVector(parent_ent, "m_vecEndPos", current);
							
							self.SetOrigin(current);
							NetProps.SetPropVector(self, "m_vecEndPos", end);
							
							if (health >= (maxhealth >> 1))
							{
								local basecolor = LaserHealthBar.Settings.BaseColor1;
								local color = LaserHealthBar.Settings.Color1;
								NetProps.SetPropInt(parent_ent, "m_clrRender", basecolor[0] | (basecolor[1] << 8) | (basecolor[2] << 16));
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							else if (health >= (maxhealth >> 2))
							{
								local basecolor = LaserHealthBar.Settings.BaseColor2;
								local color = LaserHealthBar.Settings.Color2;
								NetProps.SetPropInt(parent_ent, "m_clrRender", basecolor[0] | (basecolor[1] << 8) | (basecolor[2] << 16));
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							else
							{
								local basecolor = LaserHealthBar.Settings.BaseColor3;
								local color = LaserHealthBar.Settings.Color3;
								NetProps.SetPropInt(parent_ent, "m_clrRender", basecolor[0] | (basecolor[1] << 8) | (basecolor[2] << 16));
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							break;
						}
						case 9:
						{
							if(target.IsDead() || target.IsDying())
							{
								NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
								NetProps.SetPropVector(parent_ent, "m_vecEndPos", parent_ent.GetOrigin());
								return hibernate;
							}
							
							local pos = target.GetOrigin();
							pos.z += height + NetProps.GetPropVector(target, "m_Collision.m_vecMaxs").z;
							
							local yaw = ang.y*0.01745329252;
							
							local right = Vector(-sin(yaw), cos(yaw), 0.0).Scale(length);
							
							local start = pos + right;
							local end = pos - right;
							
							local IsIncapped = target.IsIncapacitated();
							local maxhealth = IsIncapped ? LaserHealthBar.survivor_incap_health : target.GetMaxHealth();
							local health = target.GetHealth() + target.GetHealthBuffer().tointeger();
							
							if(maxhealth <= 0)
								maxhealth = 1;
							
							if(health > maxhealth)
								health = maxhealth;
							
							local current = pos + right.Scale(2.0*(health.tofloat()/maxhealth.tofloat())-1.0);
							
							parent_ent.SetOrigin(start);
							NetProps.SetPropVector(parent_ent, "m_vecEndPos", current);
							
							self.SetOrigin(current);
							NetProps.SetPropVector(self, "m_vecEndPos", end);
							
							if(IsIncapped)
							{
								local basecolor = LaserHealthBar.Settings.BaseColor3;
								local color = LaserHealthBar.Settings.Color3;
								NetProps.SetPropInt(parent_ent, "m_clrRender", basecolor[0] | (basecolor[1] << 8) | (basecolor[2] << 16));
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							else if (health >= LaserHealthBar.survivor_limp_health)
							{
								local basecolor = LaserHealthBar.Settings.BaseColor1;
								local color = LaserHealthBar.Settings.Color1;
								NetProps.SetPropInt(parent_ent, "m_clrRender", basecolor[0] | (basecolor[1] << 8) | (basecolor[2] << 16));
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							else if (health >= (maxhealth >> 2))
							{
								local basecolor = LaserHealthBar.Settings.BaseColor2;
								local color = LaserHealthBar.Settings.Color2;
								NetProps.SetPropInt(parent_ent, "m_clrRender", basecolor[0] | (basecolor[1] << 8) | (basecolor[2] << 16));
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							else
							{
								local basecolor = LaserHealthBar.Settings.BaseColor3;
								local color = LaserHealthBar.Settings.Color3;
								NetProps.SetPropInt(parent_ent, "m_clrRender", basecolor[0] | (basecolor[1] << 8) | (basecolor[2] << 16));
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							break;
						}
						default:
						{
							NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
							NetProps.SetPropVector(parent_ent, "m_vecEndPos", parent_ent.GetOrigin());
							return hibernate;
						}
					}
					
					return rate;
				}
			}
			else
			{
				scope.Think <- function()
				{
					if(!target.IsValid())
					{
						NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
						self.SetModel("");
						NetProps.SetPropVector(parent_ent, "m_vecEndPos", parent_ent.GetOrigin());
						parent_ent.SetModel("");
						
						NetProps.SetPropString(self, "m_iszScriptThinkFunction", "");
						
						CacheLib.Beams.append(parent_ent);
						CacheLib.Beams.append(self);
						
						local _self = this.self;
						local _vname = this.__vname;
						local _vrefs = this.__vrefs;
						this.clear();
						this.self <- _self;
						this.__vname <- _vname;
						this.__vrefs <- _vrefs;
						
						return 9999999999.9;
					}
					
					if(NetProps.GetPropInt(target, "m_lifeState") != 0)
					{
						NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
						self.SetModel("");
						NetProps.SetPropVector(parent_ent, "m_vecEndPos", parent_ent.GetOrigin());
						parent_ent.SetModel("");
						
						NetProps.SetPropString(self, "m_iszScriptThinkFunction", "");
						
						CacheLib.Beams.append(parent_ent);
						CacheLib.Beams.append(self);
						
						local _self = this.self;
						local _vname = this.__vname;
						local _vrefs = this.__vrefs;
						this.clear();
						this.self <- _self;
						this.__vname <- _vname;
						this.__vrefs <- _vrefs;
						
						return 9999999999.9;
					}
					
					local pos = target.GetOrigin();
					pos.z += height + NetProps.GetPropVector(target, "m_Collision.m_vecMaxs").z;
					
					local yaw = target.GetAngles().y*0.01745329252;
					
					local right = Vector(-sin(yaw), cos(yaw), 0.0).Scale(length);
					
					local start = pos + right;
					local end = pos - right;
					
					local maxhealth = target.GetMaxHealth();
					local health = target.GetHealth();
					if(maxhealth <= 0)
						maxhealth = 1;
					
					if(health > maxhealth)
						health = maxhealth;
					
					local current = pos + right.Scale(2.0*(health.tofloat()/maxhealth.tofloat())-1.0);
					
					parent_ent.SetOrigin(start);
					NetProps.SetPropVector(parent_ent, "m_vecEndPos", current);
					
					self.SetOrigin(current);
					NetProps.SetPropVector(self, "m_vecEndPos", end);
					
					if (health >= (maxhealth >> 1))
					{
						local basecolor = LaserHealthBar.Settings.BaseColor1;
						local color = LaserHealthBar.Settings.Color1;
						NetProps.SetPropInt(parent_ent, "m_clrRender", basecolor[0] | (basecolor[1] << 8) | (basecolor[2] << 16));
						NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
					}
					else if (health >= (maxhealth >> 2))
					{
						local basecolor = LaserHealthBar.Settings.BaseColor2;
						local color = LaserHealthBar.Settings.Color2;
						NetProps.SetPropInt(parent_ent, "m_clrRender", basecolor[0] | (basecolor[1] << 8) | (basecolor[2] << 16));
						NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
					}
					else
					{
						local basecolor = LaserHealthBar.Settings.BaseColor3;
						local color = LaserHealthBar.Settings.Color3;
						NetProps.SetPropInt(parent_ent, "m_clrRender", basecolor[0] | (basecolor[1] << 8) | (basecolor[2] << 16));
						NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
					}
					
					return rate;
				}
			}
			
			AddThinkToEnt(ent_laser, "Think");
		}
		else
		{
			local ent_laser = CacheLib.GetBeam();
			if(!ent_laser)
				return;
			
			ent_laser.SetModel("materials/sprites/laserbeam.vmt");
			NetProps.SetPropFloat(ent_laser, "m_fWidth", width);
			NetProps.SetPropFloat(ent_laser, "m_fEndWidth", width);
			
			target.GetScriptScope().LaserHealthBar_Created <- ent_laser;
			
			local scope = ent_laser.GetScriptScope();
			
			scope.rate <- rate;
			scope.hibernate <- hibernate;
			scope.target <- target;
			scope.height <- height;
			scope.length <- length;
			scope.isbot <- IsPlayer ? IsPlayerABot(target) : true;
			
			if(IsPlayer)
			{
				scope.Think <- function()
				{
					if(!target.IsValid())
					{
						NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
						self.SetModel("");
						
						NetProps.SetPropString(self, "m_iszScriptThinkFunction", "");
						
						CacheLib.Beams.append(self);
						
						local _self = this.self;
						local _vname = this.__vname;
						local _vrefs = this.__vrefs;
						this.clear();
						this.self <- _self;
						this.__vname <- _vname;
						this.__vrefs <- _vrefs;
						
						return 9999999999.9;
					}
					
					local ang = target.EyeAngles();
					if(!isbot && ang.x <= -70.0)
					{
						NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
						return hibernate;
					}
					
					local type = target.GetZombieType();
					if(!(LaserHealthBar.Settings.Targets & (1 << (type-1))))
					{
						NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
						return hibernate;
					}
						
					switch(type)
					{
						case 1: case 2: case 3: case 4: case 5: case 6:
						{
							if(target.IsDead() || target.IsDying() || target.IsGhost())
							{
								NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
								return hibernate;
							}
							
							local pos = target.GetOrigin();
							pos.z += height + NetProps.GetPropVector(target, "m_Collision.m_vecMaxs").z;
							
							local yaw = ang.y*0.01745329252;
							
							local right = Vector(-sin(yaw), cos(yaw), 0.0).Scale(length);
							
							local end = pos - right;
							
							local maxhealth = target.GetMaxHealth();
							local health = target.GetHealth();
							if(maxhealth <= 0)
								maxhealth = 1;
							
							if(health > maxhealth)
								health = maxhealth;
							
							local current = pos + right.Scale(2.0*(health.tofloat()/maxhealth.tofloat())-1.0);
							
							self.SetOrigin(current);
							NetProps.SetPropVector(self, "m_vecEndPos", end);
							
							if (health >= (maxhealth >> 1))
							{
								local color = LaserHealthBar.Settings.Color1;
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							else if (health >= (maxhealth >> 2))
							{
								local color = LaserHealthBar.Settings.Color2;
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							else
							{
								local color = LaserHealthBar.Settings.Color3;
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							break;
						}
						case 8:
						{
							if(target.IsIncapacitated() || target.IsDead() || target.IsDying() || target.IsGhost() || (target.IsImmobilized() && !NetProps.GetPropInt(target, "m_hasVisibleThreats")))
							{
								NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
								return hibernate;
							}
							
							local pos = target.GetOrigin();
							pos.z += height + NetProps.GetPropVector(target, "m_Collision.m_vecMaxs").z;
							
							local yaw = ang.y*0.01745329252;
							
							local right = Vector(-sin(yaw), cos(yaw), 0.0).Scale(length);
							
							local end = pos - right;
							
							local maxhealth = target.GetMaxHealth();
							local health = target.GetHealth();
							if(maxhealth <= 0)
								maxhealth = 1;
							
							if(health > maxhealth)
								health = maxhealth;
							
							local current = pos + right.Scale(2.0*(health.tofloat()/maxhealth.tofloat())-1.0);
							
							self.SetOrigin(current);
							NetProps.SetPropVector(self, "m_vecEndPos", end);
							
							if (health >= (maxhealth >> 1))
							{
								local color = LaserHealthBar.Settings.Color1;
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							else if (health >= (maxhealth >> 2))
							{
								local color = LaserHealthBar.Settings.Color2;
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							else
							{
								local color = LaserHealthBar.Settings.Color3;
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							break;
						}
						case 9:
						{
							if(target.IsDead() || target.IsDying())
							{
								NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
								return hibernate;
							}
							
							local pos = target.GetOrigin();
							pos.z += height + NetProps.GetPropVector(target, "m_Collision.m_vecMaxs").z;
							
							local yaw = ang.y*0.01745329252;
							
							local right = Vector(-sin(yaw), cos(yaw), 0.0).Scale(length);
							
							local end = pos - right;
							
							local IsIncapped = target.IsIncapacitated();
							local maxhealth = IsIncapped ? LaserHealthBar.survivor_incap_health : target.GetMaxHealth();
							local health = target.GetHealth() + target.GetHealthBuffer().tointeger();
							
							if(maxhealth <= 0)
								maxhealth = 1;
							
							if(health > maxhealth)
								health = maxhealth;
							
							local current = pos + right.Scale(2.0*(health.tofloat()/maxhealth.tofloat())-1.0);
							
							self.SetOrigin(current);
							NetProps.SetPropVector(self, "m_vecEndPos", end);
							
							if(IsIncapped)
							{
								local color = LaserHealthBar.Settings.Color3;
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							else if (health >= LaserHealthBar.survivor_limp_health)
							{
								local color = LaserHealthBar.Settings.Color1;
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							else if (health >= (maxhealth >> 2))
							{
								local color = LaserHealthBar.Settings.Color2;
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							else
							{
								local color = LaserHealthBar.Settings.Color3;
								NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
							}
							break;
						}
						default:
						{
							NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
							return hibernate;
						}
					}
					
					return rate;
				}
			}
			else
			{
				scope.Think <- function()
				{
					if(!target.IsValid())
					{
						NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
						self.SetModel("");
						
						NetProps.SetPropString(self, "m_iszScriptThinkFunction", "");
						
						CacheLib.Beams.append(self);
						
						local _self = this.self;
						local _vname = this.__vname;
						local _vrefs = this.__vrefs;
						this.clear();
						this.self <- _self;
						this.__vname <- _vname;
						this.__vrefs <- _vrefs;
						
						return 9999999999.9;
					}
					
					if(NetProps.GetPropInt(target, "m_lifeState") != 0)
					{
						NetProps.SetPropVector(self, "m_vecEndPos", self.GetOrigin());
						self.SetModel("");
						
						NetProps.SetPropString(self, "m_iszScriptThinkFunction", "");
						
						CacheLib.Beams.append(self);
						
						local _self = this.self;
						local _vname = this.__vname;
						local _vrefs = this.__vrefs;
						this.clear();
						this.self <- _self;
						this.__vname <- _vname;
						this.__vrefs <- _vrefs;
						
						return 9999999999.9;
					}
					
					local pos = target.GetOrigin();
					pos.z += height + NetProps.GetPropVector(target, "m_Collision.m_vecMaxs").z;
					
					local yaw = target.GetAngles().y*0.01745329252;
					
					local right = Vector(-sin(yaw), cos(yaw), 0.0).Scale(length);
					
					local end = pos - right;
					
					local maxhealth = target.GetMaxHealth();
					local health = target.GetHealth();
					if(maxhealth <= 0)
						maxhealth = 1;
					
					if(health > maxhealth)
						health = maxhealth;
					
					local current = pos + right.Scale(2.0*(health.tofloat()/maxhealth.tofloat())-1.0);
					
					self.SetOrigin(current);
					NetProps.SetPropVector(self, "m_vecEndPos", end);
					
					if (health >= (maxhealth >> 1))
					{
						local color = LaserHealthBar.Settings.Color1;
						NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
					}
					else if (health >= (maxhealth >> 2))
					{
						local color = LaserHealthBar.Settings.Color2;
						NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
					}
					else
					{
						local color = LaserHealthBar.Settings.Color3;
						NetProps.SetPropInt(self, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
					}
					
					return rate;
				}
			}
			
			AddThinkToEnt(ent_laser, "Think");
		}
	}
	
	survivor_limp_health = 40
	survivor_incap_health = 300
}

::LaserHealthBarEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		LaserHealthBar.LoadSettings();
		
		if(!IsModelPrecached("materials/sprites/laserbeam.vmt"))
			PrecacheModel("materials/sprites/laserbeam.vmt");
			
		DoEntFire("!self", "RunScriptCode", @"
		::LaserHealthBar.survivor_limp_health <- Convars.GetFloat(""survivor_limp_health"").tointeger();
		::LaserHealthBar.survivor_incap_health <- Convars.GetFloat(""survivor_incap_health"").tointeger();
		", 1.0, null, Entities.First());
		
		if((LaserHealthBar.Settings.Targets & 447))
		{
			LaserHealthBarEvents.OnGameEvent_player_spawn = function (params)
			{
				local Player = GetPlayerFromUserID(params.userid);
				if(!Player)
					return;
				
				if(Player.ValidateScriptScope())
				{
					local scope = Player.GetScriptScope();
					if("LaserHealthBar_Created" in scope && scope.LaserHealthBar_Created.IsValid())
						return;
					
					LaserHealthBar.CreateHealthBar(Player, LaserHealthBar.Settings.BarWidth, LaserHealthBar.Settings.BarLength, LaserHealthBar.Settings.BarHeight, LaserHealthBar.Settings.UpdateRate, LaserHealthBar.Settings.HibernateRate, true);
				}
			}
			
			foreach(player in HelperLib.GetPlayers())
			{
				if(player.ValidateScriptScope())
				{
					local scope = player.GetScriptScope();
					if("LaserHealthBar_Created" in scope && scope.LaserHealthBar_Created.IsValid())
						return;
					
					LaserHealthBar.CreateHealthBar(player, LaserHealthBar.Settings.BarWidth, LaserHealthBar.Settings.BarLength, LaserHealthBar.Settings.BarHeight, LaserHealthBar.Settings.UpdateRate, LaserHealthBar.Settings.HibernateRate, true);
				}
			}
		}
		
		if((LaserHealthBar.Settings.Targets & 64))
		{
			OnGameEvent_witch_spawn = function (params)
			{
				local Witch = EntIndexToHScript(params.witchid);
				if(!Witch)
					return;
				
				if(Witch.ValidateScriptScope())
				{
					local scope = Witch.GetScriptScope();
					if("LaserHealthBar_Created" in scope && scope.LaserHealthBar_Created.IsValid())
						return;
					
					LaserHealthBar.CreateHealthBar(Witch, LaserHealthBar.Settings.BarWidth, LaserHealthBar.Settings.BarLength, LaserHealthBar.Settings.BarHeight, LaserHealthBar.Settings.UpdateRate, LaserHealthBar.Settings.HibernateRate, false);
				}
			}
			
			foreach(witch in HelperLib.GetEntities("witch"))
			{
				if(witch.ValidateScriptScope())
				{
					local scope = witch.GetScriptScope();
					if("LaserHealthBar_Created" in scope && scope.LaserHealthBar_Created.IsValid())
						return;
					
					LaserHealthBar.CreateHealthBar(witch, LaserHealthBar.Settings.BarWidth, LaserHealthBar.Settings.BarLength, LaserHealthBar.Settings.BarHeight, LaserHealthBar.Settings.UpdateRate, LaserHealthBar.Settings.HibernateRate, false);
				}
			}
		}
		
		if(LaserHealthBar.Settings.Targets & 512)
		{
			IncludeScript("EventLib/OnInfectedSpawned");
			
			EventLib.OnInfectedSpawned.Scanner.LaserHealthBar <- function(Infected, InfectedID, Gender)
			{
				if(Infected.ValidateScriptScope())
				{
					local scope = Infected.GetScriptScope();
					if("LaserHealthBar_Created" in scope && scope.LaserHealthBar_Created.IsValid())
						return;
					
					LaserHealthBar.CreateHealthBar(Infected, LaserHealthBar.Settings.BarWidth, LaserHealthBar.Settings.BarLength, LaserHealthBar.Settings.BarHeight, LaserHealthBar.Settings.UpdateRate, LaserHealthBar.Settings.HibernateRate, false);
				}
			}
			
			foreach(infected in HelperLib.GetEntities("infected"))
			{
				if(infected.ValidateScriptScope())
				{
					local scope = infected.GetScriptScope();
					if("LaserHealthBar_Created" in scope && scope.LaserHealthBar_Created.IsValid())
						return;
					
					LaserHealthBar.CreateHealthBar(infected, LaserHealthBar.Settings.BarWidth, LaserHealthBar.Settings.BarLength, LaserHealthBar.Settings.BarHeight, LaserHealthBar.Settings.UpdateRate, LaserHealthBar.Settings.HibernateRate, false);
				}
			}
		}
		else
		{
			try
			{
				delete EventLib.OnInfectedSpawned.Scanner.LaserHealthBar;
			}
			catch(aaa)
			{
				
			}
		}
		
		LaserHealthBarEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_spawn = function (params)
    {
		
	}
	
	OnGameEvent_witch_spawn = function (params)
    {
		
	}
}

__CollectEventCallbacks(::LaserHealthBarEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);