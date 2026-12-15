# Charging Charger Damage Multiplier

[English](#english) | [中文](#中文)

> Steam Workshop: [Charging Charger Damage Multiplier](https://steamcommunity.com/sharedfiles/filedetails/?id=3813470244) (`steam://url/CommunityFilePage/3813470244`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Human/Bot charger takes a damage multiplier while charging.

### Setting file

Path: `\ems\chargingchargerdamagemultiplier\multiplier.tbl`

Default settings:
```
{
    Bot = 1.0
    Human = 1.0
}
```

※If you aim to compensate for the damage reduction applied to bot chargers, it is recommended to set the value to 3.0031, which is slightly higher than the reciprocal of 33.3%.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

衝鋒中的 真人/Bot Charger 受到的傷害具有加成

### 設定檔

路徑: `\ems\chargingchargerdamagemultiplier\multiplier.tbl`

預設設定:
```
{
    Bot = 1.0
    Human = 1.0
}
```

※如果你是要補償Bot Charger的衝鋒減傷 建議設定為3.0031 即33.3%的倒數再多一點
