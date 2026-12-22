# Left 4 Dead 2 Scripts

[English](README.md) | 中文

Left 4 Dead 2 (L4D2) 的 VScript 腳本與一點 SourceMod 插件

| 腳本 | 概述 |
| --- | --- |
| [Enable Scripted Mode](EnableScriptedMode) | 啟用Scripted Mode 用於導演選項(director options)/特定掛鉤(hooks)等 |
| [Scripted Mode Hooks Loader](ScriptedModeHooksLoader) | 適用於`Lib Collections`的Scripted Mode掛鉤讀取器 |
| [Lib Collections](LibCollections) | 共用的 VScript 函式庫 |
| [Admin Commands \<SourceMod\>](AdminCommands_SM) | `Admin Commands` 的 SourceMod 版本 |
| [Admin Commands \<Core\>](AdminCommands_Core) | 提供基礎指令與 `Admin Commands` 模組載入器 |
| [Admin Commands \<Filter Patch\>](AdminCommands_FilterPatch) | `<Core>` 附加元件 擴充目標過濾器 |
| [Admin Commands \<Ban\>](AdminCommands_Ban) | `<Core>` 模組 提供封禁玩家的指令 |
| [Admin Commands \<ConVar\>](AdminCommands_ConVar) | `<Core>` 模組 提供修改控制台變數(ConVar)的指令 |
| [Admin Commands \<Director\>](AdminCommands_Director) | `<Core>` 模組 提供修改導演系統(Director)的指令 |
| [Admin Commands \<Drop\>](AdminCommands_Drop) | `<Core>` 模組 提供丟棄玩家武器的指令 |
| [Admin Commands \<Entity\>](AdminCommands_Entity) | `<Core>` 模組 提供生成實體的指令 |
| [Admin Commands \<Finale\>](AdminCommands_Finale) | `<Core>` 模組 提供救援關卡與遊戲結局相關指令 |
| [Admin Commands \<Give\>](AdminCommands_Give) | `<Core>` 模組 提供給予玩家武器的指令 |
| [Admin Commands \<God\>](AdminCommands_God) | `<Core>` 模組 提供無敵模式及重設所有無敵模式設定的指令 |
| [Admin Commands \<Health\>](AdminCommands_Health) | `<Core>` 模組 提供修改血量的指令 |
| [Admin Commands \<Kick\>](AdminCommands_Kick) | `<Core>` 模組 提供踢出玩家的指令 |
| [Admin Commands \<Kill\>](AdminCommands_Kill) | `<Core>` 模組 提供擊殺玩家/感染者 使倖存者倒地及清除實體的指令 |
| [Admin Commands \<Noclip\>](AdminCommands_Noclip) | `<Core>` 模組 提供穿牆模式及重設所有穿牆模式設定的指令 |
| [Admin Commands \<Others\>](AdminCommands_Others) | `<Core>` 模組 提供其他雜項指令 |
| [Admin Commands \<Remove\>](AdminCommands_Remove) | `<Core>` 模組 提供移除玩家武器的指令 |
| [Admin Commands \<Revive\>](AdminCommands_Revive) | `<Core>` 模組 提供救起/重生倖存者的指令 |
| [Admin Commands \<Search\>](AdminCommands_Search) | `<Core>` 模組 提供搜尋實體的指令 |
| [Admin Commands \<Teleport\>](AdminCommands_Teleport) | `<Core>` 模組 提供傳送指令 |
| [Admin Commands \<Timescale\>](AdminCommands_Timescale) | `<Core>` 模組 提供修改時間縮放的指令 |
| [Admin Commands \<Upgrade\>](AdminCommands_Upgrade) | `<Core>` 模組 提供給予/移除玩家武器升級的指令 |
| [Admin Commands \<ZSpawn\>](AdminCommands_ZSpawn) | `<Core>` 模組 提供生成感染者的指令 |
| [Admin System Drop Command Patch](AdminSystemDropPatch) | `Admin System` 附加元件 允許非管理員玩家使用 `!drop` 指令丟棄**屬於自己**的物品 |
| [Admin System Give Command Patch](AdminSystemGivePatch) | `Admin System` 附加元件 允許使用 give 指令給予物品欄中已擁有的物品 |
| [Admin System Kick Command Patch](AdminSystemKickPatch) | `Admin System` 附加元件 允許使用 kick 指令一次踢出所有機器人 |
| [Admin System Kill Command Patch](AdminSystemKillPatch) | `Admin System` 附加元件 新增無敵/穿牆屬性檢查並允許刪除實體 |
| [Adrenaline Damage Multiplier](AdrenalineDamageMultiplier) | 腎上腺素效果中的 真人/Bot 倖存者 受到的傷害具有加成 |
| [Adrenaline Revive Takeover](AdrenalineReviveTakeover) | 腎上腺素效果期間 若目標正在被救起且你的救援時間比目前救援者更短 則中斷目前的救援者 |
| [Advanced Grenades](AdvancedGrenades) | 新增投擲物的使用方式 |
| [Advanced Upgrade Packs](AdvancedUpgradePacks) | 攜帶升級彈藥包時 每次武器換彈時將子彈轉為升級彈藥 |
| [Allow Bot Hunter Pounce Interruption](AllowBotHunterPounceInterruption) | 允許 Bot Hunter 如 真人Hunter 一樣可以被空爆即死 |
| [Allow Chainsaw Refuel](AllowChainsawRefuel) | 允許電鋸補充燃料 |
| [Allow Door Locking](AllowDoorLocking) | 允許鎖門 |
| [Allow Fire In Water](AllowFireInWater) | 允許水中生火 |
| [Allow Grenade Hit Detonation](AllowGrenadeHitDetonation) | 允許投射物/投擲物被攻擊並立即引爆 不必等到砸到地上或倒數時間到或被拿起來丟 |
| [Allow Infected Break Safe Door](AllowInfectedBreakSafeDoor) | 允許 普通感染者 將安全室的門打壞 |
| [Allow Item Pickup When Incapped](AllowItemPickupWhenIncapped) | 倒地時可以撿物品/與部分按鈕或門互動 |
| [Allow Item Stacking](AllowItemStacking) | 允許同物品堆疊 |
| [Allow Item Swap](AllowItemSwap) | 允許切換物品 |
| [Allow Jumping When Hurt](AllowJumpingWhenHurt) | 倖存者被感染者揍時可以跳 |
| [Allow Pickup Identical Item](AllowPickupIdenticalItem) | 允許撿起身上已有的同物品 |
| [Allow Player Collision](AllowPlayerCollision) | 允許玩家當門神並可當墊腳石用 |
| [Allow SI Release Victim](AllowSIReleaseVictim) | 允許你手動釋放被你控的倖存者 |
| [Allow Smoker to Move While Dragging](AllowSmokerToMoveWhileDragging) | Smoker在拖行倖存者時可以移動 |
| [Allow Survivor Swim](AllowSurvivorSwim) | 允許倖存者在水中游泳和潛水 |
| [Allow Tank Break Safe Door](AllowTankBreakSafeDoor) | 允許Tank將安全室的門打壞 |
| [Allow Temporary Health Overflow](AllowTemporaryHealthOverflow) | 允許虛血量超出最大血量 |
| [Allow Upgrade Ammo Switching](AllowUpgradeAmmoSwitching) | 已裝備升級的武器上可切換升級彈藥與普通彈藥 |
| [Allow Witch Break Safe Door](AllowWitchBreakSafeDoor) | 允許Witch將安全室的門打壞 |
| [Allow Witch Trigger While Retreating](AllowWitchTriggerWhileRetreating) | 當 Witch 在撤退時 若對他造成傷害達一定值 會攻擊最後一次的攻擊者 |
| [Armless Infected Damage Mutiplier](ArmlessInfectedDamageMutiplier) | 斷手的普感具有傷害加成 |
| [Auto Pickup Nearby Ammo](AutoPickupNearbyAmmo) | 玩家附近有彈藥堆時 自動撿取 |
| [Auto Pickup Weapons on Revive](PickupOnRevive) | 被電擊器救活時 如果你的武器在地上 自動撿起 |
| [Black and White Notifier](BWNotifier) | 有人黑白時 在聊天欄提示 |
| [Black and White Vision](BWVision) | 可以切換黑白狀態視覺效果 |
| [Block Kill Input Kick Humans](BlockKillInputKickHumans) | 禁止真人玩家被 Kill input 踢出遊戲 |
| [Boomer No Fall Damage](BoomerNoFallDamage) | (Bot) Boomer不會摔傷 |
| [Borrow Health with Adrenaline](BorrowHealthWithAdrenaline) | 使用腎上腺素後獲得200點實血量 效果結束後歸還 |
| [Bot Can Use Defibrillator](BotCanUseDefibrillator) | Bot會使用電擊器 |
| [Bot Shooting Witch Rage Prevention](BotShootingWitchRagePrevention) | Witch在觸發前不會受到遠距離倖存者Bot的子彈傷害 以避免誤觸發 |
| [Bot Tank Bunny Hop](BotTankBunnyHop) | Bot Tank 學會了如何連跳 |
| [Breakable Guns](BreakableGuns) | 槍射久了會壞 |
| [Breakable Melees](BreakableMelees) | 近戰用久了會壞 |
| [Bullet Hitgroup Damage Multiplier](BulletHitgroupDamageMultiplier) | 根據命中位置 變更子彈分別對於特感/Tank/Witch/普感/倖存者的傷害 |
| [Chainsaw Damage Multiplier](ChainsawDamageMultiplier) | 變更電鋸分別對於特感/Tank/Witch/普感/倖存者的傷害 |
| [Chainsaw Drop Patch](ChainsawDropPatch) | 電鋸在0油量時不會掉落 |
| [Chainsaw Shove Knockback](ChainsawShoveKnockback) | 拿著電鋸使用推可擊退特感與Tank / 僵直Witch / 對所有感染者造成傷害 |
| [Change Difficulty After Retry](ChangeDifficultyAfterRetry) | 團滅後 自動變更難度 |
| [Change Level Modifier](ChangeLevelModifier) | 自定義接關 |
| [Charge Kill Instant Recharge Fix](ChargeKillInstantRechargeFix) | Charger 衝鋒過後 強制重置技能冷卻時間 |
| [Charging Charger Damage Multiplier](ChargingChargerDamageMultiplier) | 衝鋒中的 真人/Bot Charger 受到的傷害具有加成 |
| [Checkpoint Medkit Reservation](CheckpointMedkitReservation) | 特定條件下 禁止拿取起點與終點安全區域的醫療包 |
| [Church Guy Transformation](ChurchGuyTransformation) | (`死亡喪鐘`)教堂裡的那傢伙可以變成其他種類的感染者 |
| [CI Head-Step Consistency](CIHeadStepConsistency) | 踩邊緣(如梯子)並站普感頭上保證能確實殺死他 (應該) |
| [CI Melee Attached on Spawn](CIMeleeAttachedOnSpawn) | 普感生成時 附加近戰在手上 |
| [CI Melee Attached on Spawn Damage Multiplier](CIMeleeAttachedOnSpawnDamageMultiplier) | 附加近戰的普感具有傷害加成 |
| [CI No Head-Step Kill](CINoHeadStepKill) | 踩普感頭上無法殺死他 |
| [Client Announcement](ClientAnnouncement) | 有玩家加入/進入/離開時 顯示訊息與播放聲音 |
| [Cold Stream Light Removal](ColdStreamLightRemoval) | 移除`Cold Stream` 地圖2 隧道處的瞎眼亮光 |
| [Common Infected Group Damage Multiplier](CommonInfectedGroupDamageMultiplier) | 普感聚在一起時 對倖存者具有傷害加成 |
| [Common Infected Jump Stagger](CommonInfectedJumpStagger) | 普感從一定高度跳下來會僵直 |
| [Common Infected Limiter](CILimiter) | 限制普感的數量 避免遊戲lag |
| [Common Infected No Collision On Death](CommonNoCollisionOnDeath) | 普感死後立即取消碰撞判定 |
| [Common Infected Shove Fix](CommonInfectedShoveFix) | 掉落中/蹲下的普感可被推僵直 |
| [Console Variables Modifier](ConsoleVariablesModifier) | 變更控制台變數的設定值 |
| [CS Kill HUD](CSKillHUD) | HUD上增加CS遊戲的擊殺列表提示 |
| [Custom Boss Spawner](CustomBossSpawner) | 自定義Tank與Witch位置生成器 |
| [Custom Death's Door](CustomDeathsDoor) | 自定義死神之門模式 |
| [Custom Headshot! Mode](CustomHeadshot) | 自定義 爆頭! 模式 |
| [Cutscene No Damage](CutsceneNoDamage) | 播放地圖的過場動畫時 倖存者不會受傷 |
| [Damage Display in Chat](DamageDisplayInChat) | 擊殺特感時 在聊天欄顯示造成的傷害 |
| [Dark Carnival: Remix Force Easter Egg Ending](DarkCarnivalRemixForceEasterEggEnding) | `Dark Carnival: Remix` - 強制救援結束後進入彩蛋場景 |
| [Dead Center Holdout Finale](DeadCenterHoldoutFinale) | 將 `Dead Center` 的收油救援改為防守 |
| [Death from Above Puzzle Hacker](DeathfromAbovePuzzleHacker) | `Death from Above` 第3關 直接告訴你答案 |
| [Default Item Modifier](DefaultItemModifier) | 變更倖存者的初始裝備 |
| [Deploy Mine](DeployMine) | 部署升級彈藥包改為部署地雷 |
| [Dimensional Defib](DimensionalDefib) | 電擊器無使用距離限制 |
| [Director Options Modifier](DirectorOptionsModifier) | 在非突變模式下 變更導演選項設定 |
| [Disable Auto Reload](DisableAutoReload) | 彈匣為0時不會自動換彈 |
| [Disable Auto Reload \<Sound\>](DisableAutoReloadSound) | 嘗試在0彈匣時射擊會播放聲音 |
| [Disable Shoot Slow Down](DisableShootSlowDown) | 特感被射時不會減速 |
| [Disable Tank Taunt](DisableTankTaunt) | Tank 成功攻擊倖存者時 加快嘲諷動畫 |
| [Disable Witch Startle Animation](DisableWitchAnimation) | (站立的) Witch 被騷擾時 加快驚嚇動畫 |
| [Disable Witch Stagger](DisableWitchStagger) | 爆頭之類震退Witch時 加快動畫<br>爆炸系無法震退Witch |
| [Disallow Shove on Tongue Grab](DisallowShoveOnTongueGrab) | 被舌頭綁住時 不可使用推 |
| [Dismember Infected on Bullet Kill](DismemberInfectedOnBulletKill) | 普感被子彈系殺死時 分裂部分身體 (如 m60 攻擊效果) |
| [Dissolve Infected](DissolveInfected) | Witch/普感/特感死亡後 消散掉 |
| [Door Resistance Modifier](DoorResistanceModifier) | 變更門的抗打擊能力 (槍/炸/火/推/感染者) |
| [Drop Secondary Weapon on Death](DropSecondaryWeapon) | 死亡時掉落副武器 被電擊器救活時會自動撿起 |
| [Drop Secondary Weapon on Death \<Custom\>](DropSecondaryWeaponCustom) | 同 `Drop Secondary Weapon on Death <Varient>` 但可以自定義哪些副武器可以掉落 |
| [Drop Secondary Weapon on Death \<Varient\>](DropSecondaryWeaponVarient) | 同 `Drop Secondary Weapon on Death` 但武器不會自動撿起 |
| [Drown Health Fix](DrownHealthFix) | 水中窒息後不會回復血量與回復(黑白)狀態 |
| [Dynamic Common Limit](DynamicCommonLimit) | 根據有效倖存者數量 變更部分跟普感有關的導演選項 |
| [Enhanced Bot Shove Ability](EnhancedBotShoveAbility) | 提升 Bot 使用推的積極性(對特感與隊友) |
| [Entity Marker](EntityMarker) | 使用 "看" (語音) 或 按按鍵 可標記實體(發光) 包含倖存者/感染者/武器/警報車/石頭 |
| [Explodable Cars](ExplodableCars) | 車可以被打爆 |
| [Explosion Damage Multiplier](ExplosionDamageMultiplier) | 變更爆炸分別對於特感/Tank/Witch/普感/倖存者的傷害 |
| [Explosive Flash](ExplosiveFlash) | 爆炸時產生動態閃光效果 |
| [Explosive Knockback](ExplosiveKnockback) | 爆炸會讓附近的倖存者與特感飛起來 |
| [Explosive Prop Breaking Notifier](ExplosivePropBreakingNotifier) | 有人引爆油桶/瓦斯罐/氧氣罐/煙火/爆炸桶時 在聊天欄提示 |
| [Extra Spitter Goo](ExtraSpitterGoo) | 額外增加 Spitter 吐的酸液球數量 |
| [Fallen Survivor Item Controller](FallenSurvivorItemController) | 控制墮落倖存者的裝備 |
| [Fast Actions in Safe and Finale Area](FastActions) | 特定條件下 變更醫療包/電擊器/彈藥包/拉人的執行時間 |
| [Finale Tank Amount Modifier](FinaleTank) | 覆寫地圖腳本中救援的導演Tank生成數量 並以 zspawn 輔助 |
| [Finale Witch Spawner](FinaleWitchSpawner) | 救援的Tank階段(波數)會生成已觸發的Witch |
| [FirstSpecialSpawnSound](FirstSpecialSpawnSound) | 回合初次感染者隊伍玩家生成時 播放聲音 |
| [Fixed Healing Amount Medkit](FixedHealingAmountMedkit) | 醫療包補血量改為固定值 |
| [Force Climbing CI Push Survivors Up](ForceClimbingCIPushSurvivorsUp) | 踩邊緣並阻擋普感攀爬 會將倖存者頂起來 |
| [Force Survivor Bot Crouch](ForceSurvivorBotCrouch) | 倖存者Bot沒在移動的時候會蹲下 |
| [Force Tank Rock Animation](ForceTankRockAnimation) | 強制 Tank 依照自訂的動作循環丟石頭 |
| [Force Tank to Turn Around](ForceTankToTurnAround) | 當有人在 (Bot) Tank 周圍時 Tank會看向他 |
| [Force Third-Person View on Flying](ForceThirdPersonViewOnFlying) | 被 Tank 擊飛時 進入第三人稱視角 |
| [Force Third-Person View on Ladder](ForceThirdPersonViewOnLadder) | 爬梯時 進入第三人稱視角 |
| [Force Third-Person View on Round End](ForceThirdPersonViewOnRoundEnd) | 回合結束時 進入第三人稱視角 |
| [Force Tongue Release on Timeout](ForceTongueReleaseOnTimeout) | 當 Smoker 拖行目標超過一定時間仍未讓其窒息時 強制釋放該目標 |
| [Freely Healing](FreelyHealing) | 允許邊走邊使用醫療包 |
| [Freely Reviving](FreelyReviving) | 允許邊走邊拉人 |
| [Friendly Fire Damage Multiplier](FFDamageMultiplier) | 變更對自己與倖存者隊友的友好傷害(可反射) |
| [Friendly Fire Display in Chat](FFDisplayInChat) | 顯示友好傷害 (包含自傷) |
| [Full Auto SCAR](FullAutoSCAR) | SCAR(三連發步槍)可以切換成全自動模式 |
| [Glass Resistance Modifier](GlassResistanceModifier) | 變更玻璃的抗打擊能力 (槍/炸/火/推/感染者) |
| [Glowing Tank Rock](GlowingTankRock) | Tank丟石頭時 石頭會發光 |
| [Glowing Tank Toy](GlowingTankToy) | Tank擊飛物件時 物件會發光 |
| [Grenade Launcher Ammo Patch](GrenadeLauncherAmmoPatch) | 榴彈發射器 可以補子彈 |
| [Grenade Throwing Notifier](GrenadeThrowingNotifier) | 有人丟投擲物時 在聊天欄提示 |
| [Gun Back Attack Damage Multiplier](GunBackAttackMultiplier) | 槍分別對於特感/Tank/Witch/普感/倖存者具有背後加成傷害 |
| [Gun Damage Multiplier](GunDamageMultiplier) | 變更槍分別對於特感/Tank/Witch/普感/倖存者的傷害 |
| [Gun Headshot Damage Multiplier](GunHeadshotDamageMultiplier) | 變更槍分別對於特感/Tank/Witch/普感/倖存者的爆頭傷害 |
| [Gun Reload Time Modifier](GunReloadTimeModifier) | 變更槍的換彈時間 |
| [Headshot Sound Adder](HeadshotSoundAdder) | 爆頭與部分情況擊殺感染者時 播放聲音 |
| [Hold Forward to Sprint](HoldForwardToSprint) | 倖存者按住前進鍵(`+forward`)一定時間後 移動速度提升 x 倍 |
| [Hold Shove and Switch Fix](HoldShoveAndSwitchFix) | 修復當玩家按住推(滑鼠右鍵)並切換武器時 無法推的問題 |
| [Hunter Deadstop Stagger](HunterDeadstopStagger) | Hunter被推停時 僵直推停他的人 |
| [Idle Penalty](IdlePenalty) | 閒置超過一定次數 會被懲罰 |
| [Idle Reload Fix](IdleReloadFix) | 換彈時閒置無法補滿彈夾 |
| [Idle Witch Retreat Fix](IdleWitchRetreatFix) | 使用閒置將無法使Witch撤退或不攻擊 |
| [Infected Damage Multiplier](InfectedDamageMultiplier) | 變更感染者的攻擊傷害 |
| [Infected Fast Extinguish On Death](InfectedFastExtinguishOnDeath) | 特感與Tank死亡後 立即滅火<br>普感與Witch死亡後 立即滅火 & (如果著火)快速變成布娃娃 |
| [Infected Gascan Drop in Scavenge Finale](InfectedGascanDropInScavengeFinale) | 感染者在收油救援開始後會掉油桶 |
| [Infected Like Alarm Cars](InfectedLikeAlarmCars) | 警報車響起時 普感會去追該警報車 |
| [Infinite Shove With Specific Weapon](InfiniteShoveWithSpecificWeapon) | 拿著指定武器時 推不會進入冷卻 |
| [Interrupt Reload On Shove](InterruptReloadOnShove) | 在換彈時使用推 中止換彈 |
| [Item Transfer](ItemTransfer) | 允許轉移物品(投擲物包電) 電腦可以自動撿起與給予物品 |
| [Jetpack](Jetpack) | 允許使用氧氣罐製作噴射背包 |
| [Jockey Ride Damage Delay Fix](JockeyRideDamageDelayFix) | 修復 ConVar `z_jockey_ride_damage_delay` 無作用的問題 |
| [Jockey Ride Stuck and Teleport Fix](JockeyRideStuckTeleportFix) | 修復當被 Jockey 控制的倖存者Bot被踢出遊戲時 Jockey 會卡在空中的問題<br>修復當 Jockey 正在控制倖存者時換隊 會被傳送到地圖外的問題 |
| [Keep Temp Health on Heal Success](KeepTempHealthOnHealSuccess) | 補血後保留虛血 |
| [Kill Boomer by Single Shove](KillBoomerSingleShove) | 只要被推一次 Boomer就會受傷 |
| [Kill Infected after Survivor Gets Hurt](KillInfectedAfterHurt) | 倖存者受傷/倒地/死亡時 殺死攻擊的感染者 |
| [Kill Infected Drop Item](KillInfectedDropItem) | 感染者死亡後會掉落物品 |
| [Ladder Editor](LadderEditor) | 複製現存之梯子 放置並設定完成後可存檔給`Ladder Spawner`使用 |
| [Ladder Spawner](LadderSpawner) | 複製並生成自訂梯子 |
| [Laser Beam Bullets](LaserBeamBullets) | 開槍會有子彈光線 |
| [Laser Health Bar](LaserHealthBar) | 根據血量在玩家與感染者頭部上方顯示雷射光線 |
| [Locked Door Resistance](LockedDoorResistance) | 未上鎖的門被感染者攻擊時 直接開門(不是破壞) |
| [Low Health Black and White](LowHealthBW) | 血量低於一定值會進入黑白狀態 |
| [M60 Ammo Patch](M60AmmoPatch) | M60 可以補子彈 |
| [M60 Drop Patch](M60DropPatch) | M60 在0彈匣時不會掉落<br>M60 因換武器而掉落時 不會損失備彈 |
| [M60 Upgrade Patch](M60UpgradePatch) | M60 拾取升級彈藥時 給予1個彈匣而不是直接取代現有 |
| [Max Health Modifier](MaxHealthModifier) | 根據遊戲難度 變更特感/普感的血量 |
| [Medicine Return on Giving Failure](MedicineReturnOnGivingFailure) | 給藥失敗時 自動撿回來 |
| [Melee Damage Degradation](MeleeDamageDegradation) | 近戰用久了有額外的傷害倍率 |
| [Melee Damage Modifier](MeleeDamageModifier) | 變更近戰武器對於個別SI/CI的攻擊傷害 |
| [Melee Pistol Swap](MeleePistolSwap) | 副武器為近戰時 可以切換為小槍 |
| [Melee Swing Speed Modifier](MeleeSwingSpeedModifier) | 變更進近戰武器的攻擊間隔 |
| [Minigun Heat Display](MinigunHeatDisplay) | 使用機槍時 在畫面中央顯示熱度 |
| [Minigun Launch Fix](MinigunLaunchFix) | 無法利用特定操作讓機槍使用者飛 |
| [Network Tweaks](NetworkTweaks) | 調整網路相關的Convar 提升網絡頻寬 減少choke |
| [Night Vision](NightVision) | 倖存者與感染者可以開啟夜視功能 |
| [No Damages in Safe Area](NoDamages) | 尚未有人離開安全區域前, 免疫除摔落/溺水的傷害 |
| [No Dropped Weapon Absorb](NoDroppedWeaponAbsorb) | 掉落的武器(槍)不會被附近的 Spawner 實體吸收 |
| [No Fast Healing on Map Transition](NoFastHealingOnMapTransition) | 地圖結算時 無法使用快速補血的特性 |
| [No Fast Ladder Climb](NoFastLadderClimb) | 禁止使用快速爬梯特性 |
| [No Grenade Throwing](NoGrenadeThrowing) | 禁止丟出投擲物 |
| [No Revive Interrupt](NoReviveInterrupt) | 當倒地的倖存者被感染者或陷阱攻擊時 拉人不會被中斷 |
| [No Shove Fire Rate Increase](NoShoveFireRateIncrease) | 使用單發武器時使用推 無法加快射速 |
| [No Temp Health Decay in Safe Area](NoTempHealthDecay) | 尚未有人離開安全區域前 虛血不會減少 |
| [One 4 Nine Visual Effect Removal (Server-side)](One4NineVisualRemoval) | 移除 `One 4 Nine` 的救援瞎眼特效 |
| [Overkill Errors Fix](OverkillErrorsFix) | 修正 `Overkill` 的錯誤 |
| [Overkill Gas Nerf](OverkillGasNerf) | 降低 `Overkill` 的煙霧傷害 |
| [Pass Through Infected While Climbing](PassThroughInfectedWhileClimbing) | 爬梯子時 允許穿透普通感染者 |
| [Passive Reloading](PassiveReloading) | 允許背景換彈 |
| [Permanent Upgrade Ammo](PermanentUpgradeAmmo) | 拿取升級彈藥後 該槍枝之彈藥升級永久有效 |
| [Pipe Bomb Hand Detonation](PipeBombHandDetonation) | 拿著小白炸彈時就會開始倒數 |
| [Prevent Common Headshot Instant Kill](PreventCommonHeadshotInstantKill) | 爆頭普感無法秒殺 |
| [Prevent Scope Cancel](PreventScopeCancel) | 防止狙擊系與SG552被強制反開鏡(例如: 滯空) 除非手動取消開鏡或切換武器 |
| [Prioritize Temp Health](PrioritizeTempHealth) | 受到攻擊時 優先扣除虛血 |
| [Prohibit Heal Revive](ProhibitHealRevive) | 禁止同時拉人與使用醫療包補血 |
| [Prohibit Jumping Off](ProhibitJumpingOff) | 自動復活一進遊戲就跳樓的人 |
| [Projectile Grabing](ProjectileGrabing) | 允許倖存者抓住飛行中的投射物 |
| [Projectile Line Predict](ProjectileLinePredict) | 拿著投擲物/使用榴彈發射器時按按鍵可顯示預測線供參考 |
| [Projectile Trail Effects](ProjectileTrailEffects) | 投擲系投出時 會有拖尾效果 |
| [Prop Color Randomizer](PropColorRandomizer) | 回合開始時 隨機變換物件的顏色一次 |
| [Prop Loot](PropLoot) | 破壞物件會掉落物品 |
| [Prop Modifier](PropModifier) | 刪除/新增地圖上的物件(實體) |
| [Prop Modifier Addon](PropModifier_Addon) | 編輯物件 並存入`Prop Modifier`設定檔中 |
| [Quiet Director Based on Kill Count](QuietDirectorBasedOnKillCount) | 根據感染者擊殺數量 暫時停止導演生成 |
| [Ragdoll Fader](RagdollFader) | 感染者死亡後 移除伺服端布娃娃(Ragdoll) |
| [Randomize Gun Ammo On Pickup](RandomizeGunAmmoOnPickup) | 變更槍的初始備彈與彈匣內子彈數 |
| [Record Display in Chat](RecordDisplayInChat) | 回合結束時 在聊天欄顯示紀錄 |
| [Refusable Actions](RefusableActions) | 允許你拒絕他人的治療/倒地拉起/電擊復活 |
| [Reload Magazine Count Modifier](ReloadMagazineCountModifier) | 將武器變更為類霰彈槍的補彈方式<br>可以指定每次補幾發 |
| [Removable Laser Upgrade](RemovableLaserUpgrade) | 可移除槍上的雷射瞄準器並放置於地上 |
| [Remove Slow Movement](RemoveSlowMovement) | 移除緩速效果 如 水窪地 冷澗溪流獨木橋 犧牲垃圾(?)山 |
| [Remove The Sacrifice Alive Survivor Limit](RemoveTheSacrificeAliveSurvivorLimit) | 將 `The Sacrifice` 的救援倖存者存活人數限制移除 使得救援不會失敗 |
| [Remove Upgrades Limit](RemoveUpgradesLimit) | 移除升級彈藥一人只能拿一次的限制 |
| [Remove Upgrades Limit with Ammo Check](RemoveUpgradesLimitWithAmmoCheck) | 同 `Remove Upgrades Limit`<br>但需用完目前的升級彈藥或丟棄武器後才會重置 |
| [Reposition Minigun](RepositionMinigun) | 可移除並重新放置機槍 |
| [Rescue Vehicle Indicator](RescueVehicleIndicator) | 救援載具來臨時 在載具處放置一個會發光的透明實體 |
| [Reserve Ammo Modifier](ReserveAmmoModifier) | 變更武器的備彈量 |
| [Reset Reload On Shove](ResetReloadOnShove) | 在換彈時使用推 重置換彈進度 |
| [Reusable Rescue Closet](ReusableRescueCloset) | 復活室可重複使用 |
| [Revive Tank By Defib](ReviveTankByDefib) | 允許使用電擊器將Tank救活 |
| [Road To F18 Infinite Melee Usage](RoadToF18InfiniteMeleeUsage) | `Road To F18` - 近戰不會用壞 |
| [Road To Nowhere Infected Limiter](RoadToNowhereInfectedLimiter) | `Road To Nowhere` - 攔截普感生成 |
| [Round Start Check](RoundStartCheck) | 驗證並修正回合開始時的玩家重生與出生位置 |
| [RoundStartSound](RoundStartSound) | 回合初次倖存者離開安全區時 播放聲音 |
| [Running CI Random Stumble](RunningCIRandomStumble) | 隨機僵直奔跑中的普感 |
| [Safer Finale Before Starting](SaferFinale) | 當所有人在救援區及救援尚未開始 禁止導演生成特感與普感爆走 |
| [Screen Fade On Friendly Fire](ScreenFadeOnFF) | 對造成友好傷害的人放螢幕效果 |
| [Shield Mechanism](ShieldMechanism) | 給每個倖存者護盾屬性 在數值消耗殆盡之前減免傷害 |
| [Shotgun Headshot Damage](ShotgunHeadshot) | 為霰彈槍增加對特感的爆頭判定與傷害補正 |
| [Shotgun Reload Animation Fix](ShotgunReloadAnimationFix) | 修復霰彈槍換彈超過15發之後 動畫會卡住的問題 |
| [Shove Damage Modifier](ShoveDamageModifier) | 變更推造成的傷害 |
| [Shove Mechanic Modifier](ShoveMechanicModifier) | 變更推的機制 包含受傷害前需要在一定時間內推幾下/傷害/強制僵直 |
| [SI Head-Step Kill](SIHeadStepKill) | 踩特感頭上可立即殺死他 |
| [SI Spawner](SI%20Spawner) | 使用 "z_spawn" 基於時間/距離生成特感而非讓導演決定生成 或者混在一起 |
| [SI Stagger Damage Multiplier](SIStaggerDamageMultiplier) | 特感僵直與浮空時 對倖存者具有傷害加成 |
| [Silent Hill Key Auto Get](SilentHillKeyAutoGet) |  |
| [SilentHillEndingOverride](SilentHillEndingOverride) | `Silent Hill` - 倒數第2關可選擇 無論進入哪個安全室 強制進入指定的救援地圖 |
| [Skill Display in Chat](SkillDisplayInChat) |`Silent Hill` - 對門或讀卡機按使用鍵(`+use`)即可直接取得鑰匙/卡片 並為物品與目標提供發光提示 |
| [Smoker Drag Damage](SmokerDragDamage) | 被 Smoker 拖行至窒息開始期間 會受傷 |
| [Spawn Tank on Cola Pickup](SpawnTankOnColaPickup) | 撿起可樂時 生成Tank |
| [Spawn Weapons on Round Start](SpawnWeaponsOnRoundStart) | 回合開始時 生成武器於地上 |
| [Special Infected Headshot Instant Kill](SpecialsHeadshot) | 爆頭可立即擊殺特殊感染者 |
| [Special Infected Jump Stagger](SpecialInfectedJumpStagger) | 特感從一定高度跳下來會僵直 |
| [Specials Assault](SpecialsAssault) | 特感出生後會直接去找倖存者們出來打球而不是在原地偷懶 |
| [Specials Speed Multiplier](SpecialsSpeedMultiplier) | 變更特感的移動速度 |
| [Split Boomer](SplitBoomer) | `Split Tank` 但是 Boomer |
| [Split Charger](SplitCharger) | `Split Tank` 但是 Charger |
| [Split Hunter](SplitHunter) | `Split Tank` 但是 Hunter |
| [Split Jockey](SplitJockey) | `Split Tank` 但是 Jockey |
| [Split Smoker](SplitSmoker) | `Split Tank` 但是 Smoker |
| [Split Spitter](SplitSpitter) | `Split Tank` 但是 Spitter |
| [Split Tank](SplitTank) | Tank 死亡後會分裂成數個 Tank |
| [Split Witch](SplitWitch) | `Split Tank` 但是 Witch |
| [Spitter Death Acid Modifier](SpitterDeathAcidModifier) | 變更 Spitter 死亡後產生的酸液行為 |
| [Spitter Goo Elevator No Damage](SpitterGooElevatorNoDamage) | 倖存者站在電梯上不會受到酸液傷害 |
| [Spitter Goo Fly Fix](SpitterGooFlyFix) | 特定情況下 當玩家被酸液打到時不會向上漂浮 |
| [Stagger Away From Danger](StaggerAwayFromDanger) | 讓倖存者Bot或真人玩家在受到火焰或酸液傷害時 進入僵直狀態 |
| [Stagger Infected After Survivors Gets Hurt](StaggerInfectedAfterHurt) | 倖存者受傷/倒地/死亡時 僵直攻擊的感染者 |
| [Stagger Nearby Survivors on Grab](StaggerNearbySurvivorsOnGrab) | 當倖存者被控時 僵直附近的人 |
| [Stagger on Charge Failure](StaggerOnChargeFailure) | Charger 衝鋒結束且無命中目標時 僵直他 |
| [Stagger on Tongue Failure](StaggerOnTongueFailure) | Smoker 舌頭在拉目標時斷裂或無命中目標時 僵直他 |
| [Stagger Survivors On Overdamage](StaggerSurvivorsOnOverdamage) | 倖存者一定時間內受到過多傷害會僵直 |
| [Stop Bot on Round Start](StopBotOnRoundStart) | 回合開始時 禁止倖存者Bot執行動作 直至第一位真人玩家讀取完成後數秒 |
| [Stop Bot Revival When Hurt](StopBotRevivalWhenHurt) | 當倒地的倖存者被感染者攻擊時 Bot拉人將會被中斷 |
| [Strong Shove with Adrenaline](StrongShoveWithAdrenaline) | 腎上腺素期間 能 推 所有類型感染者/倖存者 造成 僵直/擊飛 |
| [Stumble Infected When Shot](StumbleInfectedWhenShot) | 普通感染者在近距離被射擊時會被僵直 類被霰彈槍擊中的效果 |
| [Suicide When Map Transitions](SuicideWhenMapTrans) | 地圖將結算時, 自動執行自殺並保存武器資料 下關開始時自動裝備保存的武器 |
| [Survivor Bot Self-Revival](SurvivorBotSelfRevival) | 允許Bot自救 |
| [Survivor Respawn](SurvivorRespawn) | 倖存者死亡一定時間後會復活 |
| [Survivor Self-Revival](SurvivorSelfRevival) | 允許倖存者自救 |
| [Switch to Infected Team on Death](InfectedTeamOnDeath) | 當真人倖存者為死亡狀態, 轉換為特感隊伍進行搗蛋 |
| [Take Medicine For Teammate](TakeMedicineForTeammate) | 可以代替玩家吃藥 |
| [Tank Assault](TankAssault) | Tank出生後會直接去找倖存者們出來打球而不是在原地偷懶 |
| [Tank Feature Modifier](TankFeatureModifier) | 變更Tank的各種能力 |
| [Tank Melee Attached on Spawn](TankMeleeAttachedOnSpawn) | Tank生成時 附加近戰在手上 |
| [Tank Rock Aim Assist](TankRockAimAssist) | Tank丟石頭時輔助瞄準 |
| [Tank Rock Ex](TankRockEx) | 增加 Tank 石頭的效果 |
| [Tank Rock Ignition](TankRockIgnition) | Tank 著火時會丟燃燒中的石頭 |
| [Tank Trigger Alarm Car](TankTriggerAlarmCar) | Tank 攻擊警報車後會響 |
| [Tank Yelling On Fire](TankYellingOnFire) | Tank 著火後會持續性的吼叫 |
| [Teammate Requirement For Safe Door](TeammateRequirementForSafeDoor) | 終點安全室附近必須有特定數量的倖存者才能開門 |
| [Teleport Command](TeleportCmd) | 傳送玩家至指定目標或座標 |
| [The Last Stand Holdout Finale](TheLastStandHoldoutFinale) | 將 `The Last Stand` 的收油部分移除 |
| [The Passing Holdout Finale](ThePassingHoldoutFinale) | 將 `The Passing` 的收油救援改為防守 |
| [Time Info HUD](TimeInfoHUD) | HUD上增加(伺服器的)本地時間與日期 |
| [Tongue Release Feature Modifier](TongueReleaseFeatureModifier) | Smoker解控後 被攻擊者的疲勞值不會超過 `tongue_release_fatigue_penalty` ConVar |
| [Train Tank Transformation](TrainTankTransformation) | (犧牲)火車裡的Tank可以變成其他種類的感染者 |
| [Uncommon Infected Headshot Instant Kill](UncommonHeadshot) | 爆頭可立即擊殺稀有普通感染者 |
| [Uncommon Limiter](UncommonLimiter) | 限制每回合能夠生成稀有普感的數量 |
| [Unforgiving Witch](UnforgivingWitch) | 如果 Witch 讓非第一觸發者的倖存者倒地或死亡 強制將他的目標轉回該玩家 |
| [Upgrade Deployed Notifier](UpgradeDeployedNotifier) | 有人部署升級彈藥時 在聊天欄提示 |
| [Upgrade Packs Ladder Stuck Fix](UpgradePacksLadderStuckFix) | 移除碰撞判定 使得放置升級彈藥包於梯子上方無法卡住普感與Witch |
| [Upgraded Ammo Damage Multiplier](UpgradedAmmoDamageMultiplier) | 變更燃燒/高爆彈分別對於特感/Tank/Witch/普感/倖存者的傷害 |
| [Upgrades Amount Modifier](UpgradesAmountModifier) | 自定義升級彈藥包的數量/補充的彈匣量/轉換為其他升級類物品 |
| [Validate Vomit Jar](ValidateVomitJar) | 當膽汁罐丟在特定位置時(如bug點) 移除吸引普感的效果 使之不會原地揮手 |
| [Vocalization Controller](VocalController) | 控制語音輸出 耳朵的救星 |
| [Vote Manager](VoteManager) | 讓亂投票的人吃鱉 |
| [VSLib Timer Fix](VSLibTimerFix) | `VSLib` Timer功能修正 |
| [Wan Li Finale Fix](WanLiFinaleFix) | 修復 `Wan Li` 救援無法在寫實或突變模式下正常執行的 Bug |
| [Wandering Witch Random Stumble](WanderingWitchRandomStumble) | 隨機僵直站立且未觸發的 Witch |
| [Weak Boss Spawner](WeakBossSpawner) | 生成特感時 有機率額外生成額外的(弱)Tank/Witch |
| [Weapon Auto Reload](WeaponAutoReload) | 所有武器在未攻擊時會觸發換彈 |
| [Weapon Cleaner](WeaponCleaner) | 定時清除在地上的武器 |
| [Weapon Collision Modifier](WeaponCollisionModifier) | 修改武器的碰撞 使之只會與世界與物件碰撞 |
| [Weapon Count Modifier](WeaponCountModifier) | 變更武器可拿取的數量 |
| [Weapon Deploy Time Modifier](WeaponDeployTimeModifier) | 變更武器的切換時間 |
| [Weapon Pickup Restriction](WeaponPickupRestriction) | 撿起武器時 若身上有被禁止之武器 將被禁止之武器丟出 |
| [Weapon Transfer](WeaponTransfer) | 允許與Bot轉移武器(槍近戰) |
| [Weapons Converter](WeaponsConverter) | 回合開始時 轉換武器 |
| [Wild Ride Infinite Melee Usage](WildRideInfiniteMeleeUsage) | `Wild Ride` - 近戰武器與哨兵砲塔無限使用 嗑藥槍無需充電 附加場上最多同時存在20支箭矢 |
| [Witch Assault](WitchAssault) | Witch出生後會直接去找倖存者們刮痧(強制觸發)而不是在原地哭. |
| [Witch Behind Fix](WitchBehindFix) | 當有人在背後驚嚇Witch Witch會秒轉身攻擊 |
| [Witch Burn Mechanic Modifier](WitchBurnMechanicModifier) | 使 Witch 的燃燒機制與 Tank 一致: 限制燃燒彈藥燃燒時間 按百分比扣血 且在水中可熄滅 |
| [Witch Burn Mechanic Modifier \<Variant\>](WitchBurnMechanicModifierVariant) | Witch Burn Mechanic Modifier 的改版 僅保留燃燒彈藥的有限燃燒時間限制 並使其在水中可熄滅 |
| [Witch Environmental Fire Rage](WitchEnvironmentalFireRage) | 被環境火點燃的Witch會隨機找一位倖存者打球 |
| [Witch Fast Ragdoll](WitchFastRagdoll) | Witch 死亡後 立即變成布娃娃(Ragdoll) |
| [Witch Melee Attached on Spawn](WitchMeleeAttachedOnSpawn) | Witch生成時 附加近戰在手上 |
| [Witch Replace SI](WitchReplaceSI) | 特感生成時會被 Witch 取代 |
| [Witch Stumble Bug Fix](WitchStumbleBugFix) | 修復當Witch被爆炸系震退時 有機率卡在僵直動畫的問題 |
| [Witch Victim Gibs](WitchVictimGibs) | Witch攻擊倖存者時 將該倖存者的血肉剝下來 & 生成血液貼圖 |
| [Zoom Damage Multiplier](ZoomDamageMultiplier) | 變更開鏡時分別對於特感/Tank/Witch/普感/倖存者的傷害 |
