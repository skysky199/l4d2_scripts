# Shove Damage Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Shove Damage Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3357223481) (`steam://url/CommunityFilePage/3357223481`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Modifier for shoving damage.  
※Damage only, [mechanism](../ShoveMechanicModifier) is not included.

### Setting file

Path: `\ems\shovedamagemodifier\settings.tbl`

Default settings:
```
{
  Smoker = -1
  Boomer = -1
  Hunter = -1
  Spitter = -1
  Jockey = -1
  Charger = -1
  Tank = -1
  Witch = -1
  Common = -1
  Survivor = -1
}
```
※-1 = no modification.  
※You can hurt chargers by shoving only if you set `z_charger_allow_shove = 1`. (You can use [this](https://steamcommunity.com/sharedfiles/filedetails/?id=3356288201) to set the ConVar.)  
※The Survivor, Tank, and Witch will not be hurt by shoving, just in case you have a script that could do this.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

變更推造成的傷害  
※只有傷害 沒有[變更機制](../ShoveMechanicModifier)

### 設定檔

路徑: `\ems\shovedamagemodifier\settings.tbl`

Default settings:
```
{
  Smoker = -1
  Boomer = -1
  Hunter = -1
  Spitter = -1
  Jockey = -1
  Charger = -1
  Tank = -1
  Witch = -1
  Common = -1
  Survivor = -1
}
```
※-1 代表不修改  
※只有在 `z_charger_allow_shove = 1` 你才能用推對charger造成傷害. (你可以用[這個](https://steamcommunity.com/sharedfiles/filedetails/?id=3356288201)設定)  
※Survivor, Tank 與 Witch 並不會受到推的傷害 只是以防你有個腳本可以做到這件事
