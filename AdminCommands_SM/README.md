# Admin Commands \<SourceMod\>

[English](#english) | [中文](#中文)

> Steam Workshop: [Admin Commands \<SourceMod\>](https://steamcommunity.com/sharedfiles/filedetails/?id=3489716522) (`steam://url/CommunityFilePage/3489716522`)

---

## English

### Requirements

- [Left 4 DHooks Direct](https://forums.alliedmods.net/showthread.php?t=321696)

[VScript ver.](../../main/AdminCommands_Core)

※Requires SourceMod version v1.11 or higher. Older versions may not supported.

SourceMod version requires unpacking this `.vpk` manually and compiling the `.sp` file.  
<u>If you don't plan to use the Director feature, there's no need to place the `.vpk` into the addons folder (or subscribe to it). (not `<Core>`)</u>

`adminmenu_sorting.txt` is used to modify the display order in the admin menu. Refer to and edit the corresponding file in `sourcemod/configs/`.  
By default, all command permissions are set to `generic`. You can modify them either in the `.sp` file or via `sourcemod/configs/admin_overrides.cfg`.

Support listening for the `scripted_user_func` command.  
To use it, you need to type the following command in `server.cfg`:
```
sm_cvar admin_commands_allow_scripted_user_func 1
```

※`sm_script`, `sm_console`, `sm_tp` (coordinates), `sm_ent_fire` are not in the admin menu.  
※The command usage is mostly the same as the VScript version; you can access the command menu via `!admin`.  
※The noclip command is `sm_noclip2`, and the drop command is `sm_drop_wep`.  
※`sm_admin_commands` shows a menu of commands provided by this plugin.  
※`sm_health` shows the health change menu, `sm_zspawn` shows the infected spawn menu, `sm_others` shows the other commands, and `sm_upgrade` shows weapon upgrade menu.

The following commands do not exist in the VScript version:  
`sm_drop_vomit` - spawn a bile bomb at the aim position.  
`sm_disablecmd <#userid|name>` - disable a player's ability to use idle/vocalize commands and in-game vote.  
`sm_resetdisablecmd` - resets the disabled command settings.  
`sm_switchplayer <#userid|name> [#userid|name]` - <u>swap</u> the characters used by two survivors.  
`sm_switchteam <#userid|name> [team num]` - change player's team, valid value is -1~4.

---

## 中文

### 需求

- [Left 4 DHooks Direct](https://forums.alliedmods.net/showthread.php?t=321696)

[VScript版本](../../main/AdminCommands_Core)

※SourceMod版本 v1.11 或以上 版本太舊可能不能用

SourceMod版本需要自行拆包`.vpk` 編譯`.sp`  
<u>如果你沒有要使用 Director 功能 則不需要將此`.vpk`放入addon (或訂閱) (不是放`<Core>`)</u>

`adminmenu_sorting.txt` 為修改 admin menu 顯示順序用 自行參考並修改 `sourcemod/configs/` 對應之檔案  
預設所有指令權限皆為 `generic` 自行修改`.sp` 或 `sourcemod/configs/admin_overrides.cfg`

支援監聽`scripted_user_func`指令  
需要在`server.cfg`內輸入以下指令才能使用:
```
sm_cvar admin_commands_allow_scripted_user_func 1
```

※`sm_script` `sm_console` `sm_tp` (座標) `sm_ent_fire` 不在admin menu內  
※指令用法與 VScript 版本大致相同 可透過 `!admin` 進入指令清單  
※穿牆指令為 `sm_noclip2` 丟出武器指令為 `sm_drop_wep`  
※`sm_admin_commands` 顯示本插件提供之指令清單  
※`sm_health` 顯示血量變更清單 `sm_zspawn` 顯示感染者生成清單 `sm_others` 顯示其他指令清單  `sm_upgrade` 顯示武器升級清單

以下指令 VScript 版本沒有  
`sm_drop_vomit` - 生成膽汁罐於瞄準位置  
`sm_disablecmd <#userid|name>` - 禁止玩家使用 閒置/語音命令/遊戲內建投票 3種指令  
`sm_resetdisablecmd` - 重置 禁止玩家使用... 設定  
`sm_switchplayer <#userid|name> [#userid|name]` - <u>交換</u>兩玩家使用的倖存者角色  
`sm_switchteam <#userid|name> [team num]` - 變更玩家的隊伍 有效值為 -1~4
