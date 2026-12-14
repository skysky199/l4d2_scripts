# Glass Resistance Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Glass Resistance Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3659906873) (`steam://url/CommunityFilePage/3659906873`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Change glass' resistance. (gun/explosion/burn/shove/infecteds)  
※Not all glass is effective.

### Setting file

Path: `\ems\glassresistancemodifier\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `ForceBreak` | `false` | If `true` and the setting below is `1`, fire Break Input when damaged.<br>※Some glass (such as the alarm glass in Dead Center) may not break when fired. |
| `"Others"` | `0` | `0` = don't apply.<br>`1` = glass will be broken with a single hit.<br>`2` = glass is invulnerable to hit.<br>※It doesn’t always break. Some glass requires specific types of damage to break.<br>※Some glass breaks on touch, regardless of attacks.<br>※It’s recommended not to set both `Bullet` and `Melee` to `2` at the same time, otherwise the alarm glass may not be breakable. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

變更玻璃的抗打擊能力 (槍/炸/火/推/感染者)  
※非所有玻璃都有效

### 設定檔

路徑: `\ems\glassresistancemodifier\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `ForceBreak` | `false` | 如果為 `true` 且下面的設定為 `1`<br>受到攻擊的同時觸發Break Input<br>※有些玻璃(如死亡都心的警報玻璃) 即使觸發了也不一定會破 |
| `"Others"` | `0` | `0` = 不修改<br>`1` = 被打1次 玻璃就會壞<br>`2` = 玻璃不會被打壞<br>※不一定會破 有些玻璃需要特定條件的傷害才會破<br>※有些玻璃是碰到就破 與攻擊無關<br>※建議不要同時設定 `Bullet` 與 `Melee` = `2` 否則可能無法打破警報玻璃 |
