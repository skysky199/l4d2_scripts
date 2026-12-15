# Shotgun Reload Animation Fix

[English](#english) | [中文](#中文)

> Steam Workshop: [Shotgun Reload Animation Fix](https://steamcommunity.com/sharedfiles/filedetails/?id=3846150200) (`steam://url/CommunityFilePage/3846150200`)

---

## English

> Works on local/dedicated servers only.

Fixed an issue where the shotgun reload animation would get stuck when reloading more than 15 shells.  
(Wondering why it can hold more than 15 shells? It's because of a weapon script or plugin or something.)

---

※If you prefer using plugin:  
[Reload Fix - Max Clip Size](https://forums.alliedmods.net/showthread.php?t=327105)  
or  
(For SourceMod 1.12 only)  
Use [SendTable Extension](https://github.com/Crimson-DawnLight/L4D2MutiMod/tree/main/extensions/sendtable) ([release](https://github.com/Crimson-DawnLight/L4D2MutiMod/releases?q=sendtable))  
Refer to the example file (`test_sendtable.sp`) and add the following code:

```sourcepawn
SendTable.SetBits("CBaseShotgun", "m_reloadNumShells", 16, 4);
SendTable.SetBits("CBaseShotgun", "m_shellsInserted", 16, 4);
```

The example file gives reserve ammo (1023 -> 65535) and health (65535 -> 2147483647) display expansion.  
I give you the extra magazine size display expansion (255 -> 65535) for free.

```sourcepawn
SendTable.SetBits("CBaseCombatWeapon", "m_iClip1", 16, 8);
```

---

## 中文

> 僅於區域/專用伺服器生效

修復霰彈槍換彈超過15發之後 動畫會卡住的問題  
(你問為什麼會超過15發? 武器腳本或插件之類的)

---

※如果你比較喜歡用插件:  
[Reload Fix - Max Clip Size](https://forums.alliedmods.net/showthread.php?t=327105)  
或  
(限SourceMod 1.12)  
使用[SendTable Extension](https://github.com/Crimson-DawnLight/L4D2MutiMod/tree/main/extensions/sendtable) ([release](https://github.com/Crimson-DawnLight/L4D2MutiMod/releases?q=sendtable))  
自行參考範例檔(`test_sendtable.sp`)並加入以下:

```sourcepawn
SendTable.SetBits("CBaseShotgun", "m_reloadNumShells", 16, 4);
SendTable.SetBits("CBaseShotgun", "m_shellsInserted", 16, 4);
```

範例檔提供了備彈(1023 -> 65535)與血量(65535 -> 2147483647)顯示擴展  
這邊加碼彈匣顯示擴展(255 -> 65535)

```sourcepawn
SendTable.SetBits("CBaseCombatWeapon", "m_iClip1", 16, 8);
```
