/*
	Wild Ride Infinite Melee Usage by skysky199 (STEAM_1:0:56199937)
*/

::WhildRide_StaticArrows <- [];

::WildRideInfiniteMeleeUsageEvents <-
{
	OnGameEvent_item_pickup = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Inv = {};
		GetInvTable(Player, Inv);
		foreach(s, w in Inv)
		{
			if(w.GetClassname() == "weapon_melee")
			{
				local model = w.GetModelName();
				switch(model)
				{
					case "models/weapons/melee/v_bow.mdl":
					{
						DoEntFire("!self", "RunScriptCode", @"
						this.OnStartFiring <- function()
						{
							infiniteAmmo <- true;
						}
						this.ReleaseArrow <- function()
						{
							if(!infiniteAmmo)
							{
								if(arrowCount < 1)
								{
									return
								}
								arrowCount--
							}
							
							local keyvalues = clone ARROW_ENTITY
							
							local eyeVec = VectorFromQAngle(currentPlayer.EyeAngles(), 1)
							local spawnPoint = currentPlayer.EyePosition() + eyeVec * 24 + eyeVec.Cross(Vector(0, 0, 1)) * 6 + Vector(0, 0, -8)
							keyvalues.origin = spawnPoint
							keyvalues.angles = currentPlayer.EyeAngles() + QAngle(-1, 1, 0)
							
							//keyvalues.origin = currentPlayer.EyePosition() + VectorFromQAngle(currentPlayer.EyeAngles(), 16) + Vector(0, 0, -8)
							//keyvalues.angles = currentPlayer.EyeAngles() + QAngle(-1, 0, 0)
							local arrow = g_ModeScript.CreateSingleSimpleEntityFromTable(keyvalues)
							NetProps.SetPropInt(arrow, ""m_CollisionGroup"", 8)
							arrow.ValidateScriptScope()
							arrow.GetScriptScope().bowScript <- this
							arrow.GetScriptScope().usingPlayer <- currentPlayer
							arrow.GetScriptScope().SetColor(arrowColors[RandomInt(0, arrowColors.len() - 1)])
							if(!arrow.GetScriptScope().TraceDirectHit(false))
							{
								arrow.ApplyAbsVelocityImpulse(VectorFromQAngle(currentPlayer.EyeAngles() + QAngle(-1, 0, 0), 5000))
								arrow.ApplyLocalAngularVelocityImpulse(VectorFromQAngle(QAngle(0, 0, 0), 5000))
							}
							EmitSoundOn(""weapons/bow/bowstring.wav"", currentPlayer)
							
							arrow.GetScriptScope().SpawnStaticArrow <- function(penetration, entity = null, sound = null)
							{
								local keyvalues = clone bowScript.ARROW_STATIC
								if(penetration > 32)
								{
									keyvalues.origin = self.GetOrigin() + VectorFromQAngle(self.GetAngles(), penetration - 28)
								}
								else
								{
									keyvalues.origin = self.GetOrigin()
								}
								keyvalues.angles = self.GetAngles()
								keyvalues.rendercolor <- color
								local statArrow = g_ModeScript.CreateSingleSimpleEntityFromTable(keyvalues)

								DoEntFire(""!self"", ""Kill"", """", 150, statArrow, statArrow)
								
								if(entity)
								{
									DoEntFire(""!self"", ""SetParent"", ""!activator"", 0 , entity, statArrow)	
									if(entity.GetClassname() == ""player"" && entity.IsSurvivor())
									{
										DoEntFire(""!self"", ""SetParentAttachmentMaintainOffset"", ""spine"", 0.1 , statArrow, statArrow)
									}
								}
								if(sound)
								{
									EmitSoundOn(sound, statArrow)
									EmitSoundOnClient(sound, usingPlayer)
								}
								
								self.Kill()
								
								local arr = [];
								foreach(idx, ent in DirectorScript.WhildRide_StaticArrows)
								{
									if(ent.IsValid())
										arr.append(ent);
								}
								
								if(arr.len() >= 20)
								{
									local ent = arr[0];
									ent.Kill();
									arr.remove(0);
								}
								
								arr.append(statArrow);
								DirectorScript.WhildRide_StaticArrows = arr;
							}
						}
						
						", 0.123, null, w);
						break;
					}
					case "models/weapons/melee/v_flamethrower.mdl":
					{
						DoEntFire("!self", "RunScriptCode", @"
						this.OnStartFiring <- function()
						{
							infinteFuel <- true;
							
							activeFiring <- true
							
							if(!firing && fuel > 0 && currentPlayer)
							{
								firing = true
								animationFramesLeft = FIRE_ANIMATION_FRAMES
								DoEntFire(""!self"", ""Start"", """", 0, self, fireball)
								DoEntFire(""!self"", ""Start"", """", 0, self, firestream)
								EmitSoundOn(""PropaneTank.Burst"", currentPlayer)
								EmitSoundOn(""c1m1.Fireloop03"", currentPlayer)
							}
						}", 0.123, null, w);
						break;
					}
					case "models/weapons/melee/v_m72law.mdl":
					{
						DoEntFire("!self", "RunScriptCode", @"
						this.OnStartFiring <- function()
						{
							infiniteAmmo <- true;
							if(deployReadyTimer > 0)
							{
								deployHoldFire = true
							}
						}", 0.123, null, w);
						break;
					}
					case "models/weapons/melee/v_syringe_gun.mdl":
					{
						DoEntFire("!self", "RunScriptCode", @"
						this.OnStartFiring <- function()
						{
							infiniteAmmo <- true;
						}
						", 0.123, null, w);
						break;
					}
					case "models/weapons/melee/v_sentry.mdl":
					{
						DoEntFire("!self", "RunScriptCode", @"this.PlaceSentry <- function()
						{
							if(!placing) {return}
							placing = false
							if(!currentPlayer) {return}

							local infAmmoCvar = Convars.GetFloat(""sv_infinite_ammo"") > 0
							
							EmitSoundOnClient(""Player.PickupWeapon"", currentPlayer) 
							
							SENTRY_PROP.origin = placePoint + PLACE_OFFSET
							SENTRY_PROP.angles = currentPlayer.GetAngles()
							SENTRY_GUN.origin = placePoint + PLACE_OFFSET
							SENTRY_GUN.angles = currentPlayer.GetAngles()
							local sentryBase = g_ModeScript.CreateSingleSimpleEntityFromTable(SENTRY_PROP)
							sentryBase.SetHealth(200)
							
							SENTRY_GUN.parentname = sentryBase.GetName()
							local sentry = g_ModeScript.CreateSingleSimpleEntityFromTable(SENTRY_GUN)
							
							if(sentry.ValidateScriptScope())
							{
								sentry.GetScriptScope().Initialize(currentPlayer, weaponController, ammoFrac)
								
								sentry.GetScriptScope().Gun.FireWeapon <- function(origin, direction)
								{
									//DebugDrawLine(origin, origin + direction.Forward() * 32, 255, 0, 0, false, 5)
									local infiniteAmmo = true

									if(!infiniteAmmo && ammoLeft-- <= 0)
									{
										ammoLeft = 0
										return false
									}
									
									EmitSoundOn(""SMG.Fire"", owningTurret) 
									
									FirePointBlank(origin, direction)
									TraceShot(origin, direction)
									
									if(muzzleFlash && muzzleFlash.IsValid())
									{
										DoEntFire(""!self"", ""Stop"", """", 0, muzzleFlash, muzzleFlash)
										DoEntFire(""!self"", ""Start"", """", 0.01, muzzleFlash, muzzleFlash)
									}
									
									if(brassParticle && brassParticle.IsValid())
									{
										brassParticle.SetAngles(RotateOrientation(direction, QAngle(0, 180, 0)))
										DoEntFire(""!self"", ""Stop"", """", 0, brassParticle, brassParticle)
										DoEntFire(""!self"", ""Start"", """", 0.01, brassParticle, brassParticle)
									}
									
									return true
								}
							}
							
							if(!infAmmoCvar)
							{
								currentPlayer.GiveItem(""pistol"")
								self.Kill()
							}
						}", 0.123, null, w);
						break;
					}
				}
				
				break;
			}
		}
	}
}

__CollectEventCallbacks(::WildRideInfiniteMeleeUsageEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);