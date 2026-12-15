# Allow Grenade Hit Detonation

[English](#english) | [中文](#中文)

> Steam Workshop: [Allow Grenade Hit Detonation](https://steamcommunity.com/sharedfiles/filedetails/?id=3767864599) (`steam://url/CommunityFilePage/3767864599`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allow projectiles/throwables to be attacked and detonate immediately instead of waiting to hit the ground, for the fuse to expire, or to be picked up and thrown.  
※Only projectiles are affected by default.

### Setting file

Path: `\ems\allowgrenadehitdetonation\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Targets` | `"table"` | Applies to: five projectile types and the three throwable items.<br>0 = disabled.<br>1 = detonate and trigger its effect when attacked.<br>2 = remove it without triggering its effect when attacked. |
| `ValidWeapons` | `3` | 1 = "weapon_" includes throwables that are not spawner entities.<br>2 = "weapon_" includes throwables that are spawner entities.<br>Add numbers together. |
| `ValidDamages` | `1` | Allowed attack types:<br>1 = bullet damage.<br>2 = fire.<br>4 = explosion.<br>8 = (survivor) shove.<br>Add numbers together. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

允許投射物/投擲物被攻擊並立即引爆 不必等到砸到地上或倒數時間到或被拿起來丟  
※預設只有對投射物有效

### 設定檔

路徑: `\ems\allowgrenadehitdetonation\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Targets` | `"table"` | 對象包含: 5種投射物與投擲物御三家<br>0 = 無效<br>1 = 被攻擊時 引爆並產生效果<br>2 = 被攻擊時 移除並沒收效果 |
| `ValidWeapons` | `3` | 1 = "weapon_" 為 spawner 實體以外的投擲物<br>2 = "weapon_" 為 spawner 實體的投擲物<br>將數字相加 |
| `ValidDamages` | `1` | 允許的攻擊類型<br>1 = 子彈傷害<br>2 = 火燒<br>4 = 爆炸<br>8 = (倖存者)推擊<br>將數字相加 |
