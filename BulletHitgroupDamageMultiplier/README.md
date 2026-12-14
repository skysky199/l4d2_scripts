# Bullet Hitgroup Damage Multiplier

[English](#english) | [中文](#中文)

> Steam Workshop: [Bullet Hitgroup Damage Multiplier](https://steamcommunity.com/sharedfiles/filedetails/?id=3658826596) (`steam://url/CommunityFilePage/3658826596`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Change bullet damage done to SI/Tank/Witch/CI/Survivors, respectively, based on hitgroups.  
※Not a weapon script.  
※Explosive bullets don't have hitgroup detection.

### Setting file

Path: `\ems\bullethitgroupdamagemultiplier\multiplier.tbl`

Part of default:

```
{
Smoker = 
{
["0"] = 1.0,
["1"] = 1.0,
["2"] = 1.0,
["3"] = 1.0,
["4"] = 1.0,
["5"] = 1.0,
["6"] = 1.0,
["7"] = 1.0,
}
...
}
```

※Valid value is 0 or any positive decimal.

Hitgroup reference:

| Target | Hitgroups |
| :--- | :--- |
| `jockey`<br>`spitter`<br>`charger` | `0` = chest and stomach<br>`1` = head<br>`2` = left arm<br>`3` = right arm<br>`4` = right leg<br>`5` = left leg<br>(left-right-right-left, yes.) |
| `others` | `1` = head<br>`2` = chest<br>`3` = stomach<br>`4` = left arm<br>`5` = right arm<br>`6` = left leg<br>`7` = right leg |

※If it is not mentioned, it normally does not exist.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

根據命中位置 變更子彈分別對於特感/Tank/Witch/普感/倖存者的傷害  
※不是武器腳本  
※爆炸系沒有命中位置判定

### 設定檔

路徑: `\ems\bullethitgroupdamagemultiplier\multiplier.tbl`

部分預設值:

```
{
Smoker = 
{
["0"] = 1.0,
["1"] = 1.0,
["2"] = 1.0,
["3"] = 1.0,
["4"] = 1.0,
["5"] = 1.0,
["6"] = 1.0,
["7"] = 1.0,
}
...
}
```

※可設為 0 或 任意正小數

位置對應參考:

| 目標 | 命中位置 |
| :--- | :--- |
| `jockey`<br>`spitter`<br>`charger` | `0` = 胸與腹<br>`1` = 頭<br>`2` = 左臂<br>`3` = 右臂<br>`4` = 右腳<br>`5` = 左腳<br>(左右右左 對) |
| `others` | `1` = 頭<br>`2` = 胸<br>`3` = 腹<br>`4` = 左臂<br>`5` = 右臂<br>`6` = 左腳<br>`7` = 右腳 |

※沒提到就是正常不存在
