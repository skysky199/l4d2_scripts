/*
	Friendly Fire Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
//IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnTakeDamage2");
IncludeScript("EventLib/OnTakeDamage_Post_Player");

::FFDamageMultiplier <-
{
	Settings = 
	{
		IncapNoReflect = false
		BotNoReflect = true
		ReflectMode = 0
	}
	
	Multiplier = 
	{
		Bullet = 1.0,
		FireBullet = 1.0,
		ExplosiveBullet = 1.0,
		ExplosiveBulletSelf = 1.0,
		Melee = 1.0,
		Chainsaw = 1.0,
		Burn = 1.0,
		BurnSelf = 1.0,
		Explode = 1.0,
		ExplodeSelf = 1.0,
		Fall = 1.0
	}
	
	Reflect = 
	{
		Bullet = 0.0,
		FireBullet = 0.0,
		ExplosiveBullet = 0.0,
		Melee = 0.0,
		Chainsaw = 0.0,
		Burn = 0.0,
		Explode = 0.0,
	}
	
	CheckHurt = {}
	
	SelfFunctions = {}
	FFFunctions = {}
	ReflectFunctions = {}
	
	function LoadSettings()
	{
		local Settings = HelperLib.LoadTable("FFDamageMultiplier/Settings", FFDamageMultiplier.Settings.len());
		local Table = HelperLib.LoadTable("FFDamageMultiplier/Multiplier", FFDamageMultiplier.Multiplier.len());
		local ReflectTable = HelperLib.LoadTable("FFDamageMultiplier/Reflect", FFDamageMultiplier.Reflect.len());
		
		if (Settings == null)
		{
			HelperLib.SaveTable("FFDamageMultiplier/Settings", FFDamageMultiplier.Settings);
		}
		else 
		{
			foreach(setting, val in Settings)
			{
				if (setting in FFDamageMultiplier.Settings)
				{
					FFDamageMultiplier.Settings[setting] = val;
				}
			}
		}
		
		FFDamageMultiplier.Settings.IncapNoReflect = !!FFDamageMultiplier.Settings.IncapNoReflect;
		FFDamageMultiplier.Settings.BotNoReflect = !!FFDamageMultiplier.Settings.BotNoReflect;
		FFDamageMultiplier.Settings.ReflectMode = FFDamageMultiplier.Settings.ReflectMode.tointeger();
		
		if (Table == null)
		{
			local Array = 
			[
				"Bullet = 1.0"
				"FireBullet = 1.0"
				"ExplosiveBullet = 1.0"
				"ExplosiveBulletSelf = 1.0"
				"Melee = 1.0"
				"Chainsaw = 1.0"
				"Burn = 1.0"
				"BurnSelf = 1.0"
				"Explode = 1.0"
				"ExplodeSelf = 1.0"
				"Fall = 1.0"
			]
			
			HelperLib.SaveTable("FFDamageMultiplier/Multiplier.tbl", {}, Array);
		}
		else 
		{
			foreach(Type, mul in Table)
			{
				if (Type in FFDamageMultiplier.Multiplier)
				{
					FFDamageMultiplier.Multiplier[Type] = mul.tofloat();
				}
			}
		}
		
		if (ReflectTable == null)
		{
			local Array = 
			[
				"Bullet = 0.0"
				"FireBullet = 0.0"
				"ExplosiveBullet = 0.0"
				"Melee = 0.0"
				"Chainsaw = 0.0"
				"Burn = 0.0"
				"Explode = 0.0"
			]
			
			HelperLib.SaveTable("FFDamageMultiplier/Reflect.tbl", {}, Array);
		}
		else 
		{
			foreach(Type, mul in ReflectTable)
			{
				if (Type in FFDamageMultiplier.Reflect)
				{
					FFDamageMultiplier.Reflect[Type] = fabs(mul.tofloat());
				}
			}
		}
		
		if(Multiplier.Bullet == 1.0)
		{
			if (Multiplier.FireBullet != 1.0 && Multiplier.ExplosiveBullet != 1.0)
			{
				FFDamageMultiplier.FFFunctions.Bullet <- function (DamageType, damagetable)
				{
					if (DamageType & DMG_BULLET)
					{
						if (DamageType & DMG_BURN)
							damagetable.DamageDone *= this.FireBullet;
						else if (DamageType & DMG_BLAST)
							damagetable.DamageDone *= this.ExplosiveBullet;
					}
				}.bindenv(::FFDamageMultiplier.Multiplier)
			}
			else if (Multiplier.FireBullet != 1.0 && Multiplier.ExplosiveBullet == 1.0)
			{
				FFDamageMultiplier.FFFunctions.Bullet <- function (DamageType, damagetable)
				{
					if (DamageType & DMG_BULLET)
					{
						if (DamageType & DMG_BURN)
							damagetable.DamageDone *= this.FireBullet;
					}
				}.bindenv(::FFDamageMultiplier.Multiplier)
			}
			else if (Multiplier.FireBullet == 1.0 && Multiplier.ExplosiveBullet != 1.0)
			{
				FFDamageMultiplier.FFFunctions.Bullet <- function (DamageType, damagetable)
				{
					if (DamageType & DMG_BULLET)
					{
						if (DamageType & DMG_BLAST)
							damagetable.DamageDone *= this.ExplosiveBullet;
					}
				}.bindenv(::FFDamageMultiplier.Multiplier)
			}
		}
		else
		{
			if (Multiplier.FireBullet != 1.0 && Multiplier.ExplosiveBullet != 1.0)
			{
				FFDamageMultiplier.FFFunctions.Bullet <- function (DamageType, damagetable)
				{
					if (DamageType & DMG_BULLET)
					{
						if (DamageType & DMG_BURN)
							damagetable.DamageDone *= this.FireBullet;
						else if (DamageType & DMG_BLAST)
							damagetable.DamageDone *= this.ExplosiveBullet;
						else
							damagetable.DamageDone *= this.Bullet;
					}
				}.bindenv(::FFDamageMultiplier.Multiplier)
			}
			else if (Multiplier.FireBullet != 1.0 && Multiplier.ExplosiveBullet == 1.0)
			{
				FFDamageMultiplier.FFFunctions.Bullet <- function (DamageType, damagetable)
				{
					if (DamageType & DMG_BULLET)
					{
						if (DamageType & DMG_BURN)
							damagetable.DamageDone *= this.FireBullet;
						else if (!(DamageType & DMG_BLAST))
							damagetable.DamageDone *= this.Bullet;
					}
				}.bindenv(::FFDamageMultiplier.Multiplier)
			}
			else if (Multiplier.FireBullet == 1.0 && Multiplier.ExplosiveBullet != 1.0)
			{
				FFDamageMultiplier.FFFunctions.Bullet <- function (DamageType, damagetable)
				{
					if (DamageType & DMG_BULLET)
					{
						if (DamageType & DMG_BLAST)
							damagetable.DamageDone *= this.ExplosiveBullet;
						else if (!(DamageType & DMG_BURN))
							damagetable.DamageDone *= this.Bullet;
					}
				}.bindenv(::FFDamageMultiplier.Multiplier)
			}
			else if (Multiplier.FireBullet == 1.0 && Multiplier.ExplosiveBullet == 1.0)
			{
				FFDamageMultiplier.FFFunctions.Bullet <- function (DamageType, damagetable)
				{
					if (DamageType & DMG_BULLET)
					{
						if (!(DamageType & (DMG_BLAST|DMG_BURN)))
							damagetable.DamageDone *= this.Bullet;
					}
				}.bindenv(::FFDamageMultiplier.Multiplier)
			}
		}
		if (Multiplier.Melee != 1.0)
		{
			FFDamageMultiplier.FFFunctions.Melee <- function (DamageType, damagetable)
			{
				if (DamageType & DMG_SLOWBURN)
					damagetable.DamageDone *= this.Melee;
			}.bindenv(::FFDamageMultiplier.Multiplier)
		}
		if (Multiplier.Chainsaw != 1.0)
		{
			FFDamageMultiplier.FFFunctions.Chainsaw <- function (DamageType, damagetable)
			{
				if (DamageType & DMG_DISSOLVE)
					damagetable.DamageDone *= this.Chainsaw;
			}.bindenv(::FFDamageMultiplier.Multiplier)
		}
		if (Multiplier.Burn != 1.0)
		{
			FFDamageMultiplier.FFFunctions.Burn <- function (DamageType, damagetable)
			{
				if (DamageType & DMG_BULLET)
					return;
				if (DamageType & DMG_BURN)
					damagetable.DamageDone *= this.Burn;
			}.bindenv(::FFDamageMultiplier.Multiplier)
		}
		if (Multiplier.Explode != 1.0)
		{
			FFDamageMultiplier.FFFunctions.Explode <- function (DamageType, damagetable)
			{
				if (DamageType & DMG_BULLET)
					return;
				//DMG_AIRBOAT/DMG_STUMBLE used for grande launcher
				if (DamageType & DMG_BLAST || DamageType == DMG_AIRBOAT || DamageType == (DMG_AIRBOAT|DMG_HEADSHOT))
					damagetable.DamageDone *= this.Explode;
			}.bindenv(::FFDamageMultiplier.Multiplier)
		}
		
		if (Multiplier.ExplosiveBulletSelf != 1.0)
		{
			if(Multiplier.ExplosiveBulletSelf < 0.0)
				Multiplier.ExplosiveBulletSelf = 0.0;
			
			FFDamageMultiplier.SelfFunctions.ExplosiveBullet <- function (DamageType, damagetable)
			{
				if (DamageType & DMG_BULLET && DamageType & DMG_BLAST)
					damagetable.DamageDone *= this.ExplosiveBulletSelf;
			}.bindenv(::FFDamageMultiplier.Multiplier)
		}
		if (Multiplier.BurnSelf != 1.0)
		{
			if(Multiplier.BurnSelf < 0.0)
				Multiplier.BurnSelf = 0.0;
				
			FFDamageMultiplier.SelfFunctions.Burn <- function (DamageType, damagetable)
			{
				if (DamageType & DMG_BURN)
					damagetable.DamageDone *= this.BurnSelf;
			}.bindenv(::FFDamageMultiplier.Multiplier)
		}
		if (Multiplier.ExplodeSelf != 1.0)
		{
			if(Multiplier.ExplodeSelf < 0.0)
				Multiplier.ExplodeSelf = 0.0;
				
			FFDamageMultiplier.SelfFunctions.Explode <- function (DamageType, damagetable)
			{
				//DMG_AIRBOAT/DMG_STUMBLE used for grande launcher
				if (DamageType & DMG_BLAST || DamageType == DMG_AIRBOAT || DamageType == (DMG_AIRBOAT|DMG_HEADSHOT))
					damagetable.DamageDone *= this.ExplodeSelf;
			}.bindenv(::FFDamageMultiplier.Multiplier)
		}
		
		Multiplier.Fall = fabs(Multiplier.Fall);
		
		if(Multiplier.Fall == 1.0)
		{
			delete EventLib.OnTakeDamage.Survivor.FFDamageMultiplier_Fall;
		}
		
		if(FFDamageMultiplier.Settings.ReflectMode == 1)
		{
			if(Reflect.Bullet == 1.0)
			{
				if (Reflect.FireBullet != 1.0 && Reflect.ExplosiveBullet != 1.0)
				{
					FFDamageMultiplier.ReflectFunctions.Bullet <- function (DamageType, damagetable)
					{
						if (DamageType & DMG_BULLET)
						{
							if (DamageType & DMG_BURN)
								damagetable.DamageDone *= this.FireBullet;
							else if (DamageType & DMG_BLAST)
								damagetable.DamageDone *= this.ExplosiveBullet;
						}
					}.bindenv(::FFDamageMultiplier.Reflect)
				}
				else if (Reflect.FireBullet != 1.0 && Reflect.ExplosiveBullet == 1.0)
				{
					FFDamageMultiplier.ReflectFunctions.Bullet <- function (DamageType, damagetable)
					{
						if (DamageType & DMG_BULLET)
						{
							if (DamageType & DMG_BURN)
								damagetable.DamageDone *= this.FireBullet;
						}
					}.bindenv(::FFDamageMultiplier.Reflect)
				}
				else if (Reflect.FireBullet == 1.0 && Reflect.ExplosiveBullet != 1.0)
				{
					FFDamageMultiplier.ReflectFunctions.Bullet <- function (DamageType, damagetable)
					{
						if (DamageType & DMG_BULLET)
						{
							if (DamageType & DMG_BLAST)
								damagetable.DamageDone *= this.ExplosiveBullet;
						}
					}.bindenv(::FFDamageMultiplier.Reflect)
				}
			}
			else
			{
				if (Reflect.FireBullet != 1.0 && Reflect.ExplosiveBullet != 1.0)
				{
					FFDamageMultiplier.ReflectFunctions.Bullet <- function (DamageType, damagetable)
					{
						if (DamageType & DMG_BULLET)
						{
							if (DamageType & DMG_BURN)
								damagetable.DamageDone *= this.FireBullet;
							else if (DamageType & DMG_BLAST)
								damagetable.DamageDone *= this.ExplosiveBullet;
							else
								damagetable.DamageDone *= this.Bullet;
						}
					}.bindenv(::FFDamageMultiplier.Reflect)
				}
				else if (Reflect.FireBullet != 1.0 && Reflect.ExplosiveBullet == 1.0)
				{
					FFDamageMultiplier.ReflectFunctions.Bullet <- function (DamageType, damagetable)
					{
						if (DamageType & DMG_BULLET)
						{
							if (DamageType & DMG_BURN)
								damagetable.DamageDone *= this.FireBullet;
							else if (!(DamageType & DMG_BLAST))
								damagetable.DamageDone *= this.Bullet;
						}
					}.bindenv(::FFDamageMultiplier.Reflect)
				}
				else if (Reflect.FireBullet == 1.0 && Reflect.ExplosiveBullet != 1.0)
				{
					FFDamageMultiplier.ReflectFunctions.Bullet <- function (DamageType, damagetable)
					{
						if (DamageType & DMG_BULLET)
						{
							if (DamageType & DMG_BLAST)
								damagetable.DamageDone *= this.ExplosiveBullet;
							else if (!(DamageType & DMG_BURN))
								damagetable.DamageDone *= this.Bullet;
						}
					}.bindenv(::FFDamageMultiplier.Reflect)
				}
				else if (Reflect.FireBullet == 1.0 && Reflect.ExplosiveBullet == 1.0)
				{
					FFDamageMultiplier.ReflectFunctions.Bullet <- function (DamageType, damagetable)
					{
						if (DamageType & DMG_BULLET)
						{
							if (!(DamageType & (DMG_BLAST|DMG_BURN)))
								damagetable.DamageDone *= this.Bullet;
						}
					}.bindenv(::FFDamageMultiplier.Reflect)
				}
			}
			if (Reflect.Melee != 1.0)
			{
				FFDamageMultiplier.ReflectFunctions.Melee <- function (DamageType, damagetable)
				{
					if (DamageType & DMG_SLOWBURN)
						damagetable.DamageDone *= this.Melee;
				}.bindenv(::FFDamageMultiplier.Reflect)
			}
			if (Reflect.Chainsaw != 1.0)
			{
				FFDamageMultiplier.ReflectFunctions.Chainsaw <- function (DamageType, damagetable)
				{
					if (DamageType & DMG_DISSOLVE)
						damagetable.DamageDone *= this.Chainsaw;
				}.bindenv(::FFDamageMultiplier.Reflect)
			}
			if (Reflect.Burn != 1.0)
			{
				FFDamageMultiplier.ReflectFunctions.Burn <- function (DamageType, damagetable)
				{
					if (DamageType & DMG_BULLET)
						return;
					if (DamageType & DMG_BURN)
						damagetable.DamageDone *= this.Burn;
				}.bindenv(::FFDamageMultiplier.Reflect)
			}
			if (Reflect.Explode != 1.0)
			{
				FFDamageMultiplier.ReflectFunctions.Explode <- function (DamageType, damagetable)
				{
					if (DamageType & DMG_BULLET)
						return;
					//DMG_AIRBOAT/DMG_STUMBLE used for grande launcher
					if (DamageType & DMG_BLAST || DamageType == DMG_AIRBOAT || DamageType == (DMG_AIRBOAT|DMG_HEADSHOT))
						damagetable.DamageDone *= this.Explode;
				}.bindenv(::FFDamageMultiplier.Reflect)
			}
		}
		
		delete LoadSettings;
	}
}

::FFDamageMultiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		FFDamageMultiplier.LoadSettings();
		
		FFDamageMultiplierEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::FFDamageMultiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Survivor2.FFDamageMultiplier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || !DamageType || !AttackerPlayer)
		return;
		
	if (VictimID == AttackerID)
	{
		foreach(func in this.SelfFunctions)
			func(DamageType, damagetable);
			
		damagetable.DamageDone = damagetable.DamageDone;
	}
	else
	{
		Damage = damagetable.DamageDone;
		
		foreach(func in this.FFFunctions)
			func(DamageType, damagetable);
			
		if (damagetable.DamageDone < 0.0)
		{
			if (this.Settings.IncapNoReflect)
			{
				if (Victim.IsIncapacitated() || Victim.IsHangingFromLedge())
				{
					damagetable.DamageDone = -damagetable.DamageDone;
					return;
				}
			}
			
			if (this.Settings.BotNoReflect)
			{
				if (IsPlayerABot(Victim))
				{
					damagetable.DamageDone = -damagetable.DamageDone;
					return;
				}
			}
			
			if (!(AttackerPlayer.IsDead() || AttackerPlayer.IsDying()))
			{
				this.CheckHurt[VictimID] <- 
				{
					DamageDone = -damagetable.DamageDone,
					UserID = AttackerID
					Delay = false
				}
				
				HelperLib.RequestFrame(function(scope)
				{
					if(VictimID in scope.CheckHurt)
						delete scope.CheckHurt[VictimID];
				}, this);
				
				//If weapon is a Mounted gun, hurt events will not be called, don't know why.
				if (!Weapon)
				{
					this.CheckHurt[VictimID].Delay = true;
					
					if("FFDamageMultiplier" in ::EventLib.OnTakeDamage.Survivor2)
					{
						local func = ::EventLib.OnTakeDamage.Survivor2.FFDamageMultiplier;
						::EventLib.OnTakeDamage.Survivor2.FFDamageMultiplier = function(a,b,c,d,e,f,g,h,i,j,k){};
						Victim.TakeDamage(0.0001, DamageType, AttackerPlayer);
						::EventLib.OnTakeDamage.Survivor2.FFDamageMultiplier <- func;
					}
					else
					{
						Victim.TakeDamage(0.0001, DamageType, AttackerPlayer);
					}
				}
				
				if(this.Settings.ReflectMode == 1)
				{
					damagetable.DamageDone = Damage;
					
					foreach(func in this.ReflectFunctions)
						func(DamageType, damagetable);
					
					if(damagetable.DamageDone < 0.0001)
					{
						damagetable.DamageDone = 0.0001;
					}
				}
				else
				{
					damagetable.DamageDone = 0.0001;
				}
				//Why use 0.0001 instead of 0.0? Because VSLib blocks 0.0 damage in some situations.
			}
		}
	}
}.bindenv(::FFDamageMultiplier)

::EventLib.OnTakeDamage.Survivor.FFDamageMultiplier_Fall <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage >= 1.0 && DamageType & DMG_FALL)
	{
		damagetable.DamageDone *= this.Multiplier.Fall;
	}
}.bindenv(::FFDamageMultiplier)

::EventLib.OnTakeDamage_Post.Survivor.FFDamageMultiplier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (this.CheckHurt.rawin(VictimID))
	{
		if (AttackerID == this.CheckHurt[VictimID].UserID)
		{
			if(this.CheckHurt[VictimID].Delay)
			{
				this.CheckHurt[VictimID].Delay = false;
				
				DoEntFire("!self", "RunScriptCode", format(@"
				if(%d in ::FFDamageMultiplier.CheckHurt)
				{
					local damage = ::FFDamageMultiplier.CheckHurt[%d].DamageDone;
					delete ::FFDamageMultiplier.CheckHurt[%d];
					
					self.TakeDamage(damage, 0, self);
				}
				", VictimID, VictimID, VictimID), 0.0, null, AttackerPlayer)
			}
			else
			{
				local damage = this.CheckHurt[VictimID].DamageDone;
				delete this.CheckHurt[VictimID];
				
				if(damage > 0.0)
				{
					/*
						Game will crash if there is no delayed damage reflection for chainsaw when the attacker is about to be incapped. 
						Valve magic.
						(╯°□°）╯︵ ┻━┻
					*/
					if(DamageType & DMG_DISSOLVE && (AttackerPlayer.GetHealth() + AttackerPlayer.GetHealthBuffer() - 1.0) <= damage)
					{
						HelperLib.RequestFrame(function()
						{
							if(AttackerPlayer.IsValid())
							{
								if(!AttackerPlayer.IsIncapacitated())
								{
									AttackerPlayer.TakeDamage(damage, 0, AttackerPlayer);
								}
							}
						});
					}
					else
					{
						AttackerPlayer.TakeDamage(damage, 0, AttackerPlayer);
					}
				}
			}
		}
	}
}.bindenv(::FFDamageMultiplier)