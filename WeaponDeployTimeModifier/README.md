# Weapon Deploy Time Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Weapon Deploy Time Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3621827937) (`steam://url/CommunityFilePage/3621827937`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Modifier for deploy duration of weapons.  
※**Not** weapon scripts.  
※Ineffective against chainsaw.  
※Melee name takes priority. If not available, use `weapon_melee`. If neither exists, leave unchanged.

### Setting file

Path: `\ems\weapondeploytimemodifier\settings.tbl`

※`0` ~ positive decimal (Actually, the minimum is 1 tick.)  
※Unused settings can either be set to `-1`/comment out/delete.

Q&A nobody cares about:  
Q: Why isn't the chainsaw supported?  
A: Because of a name conflict. VScript can only access `CBaseCombatWeapon`, not the `m_iState` of `CChainsaw`. Reading that property would require locating it via the offset, which VScript cannot do.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

變更武器的切換時間  
※非武器腳本  
※對電鋸無效  
※近戰名優先 再來是 `weapon_melee` 不存在則不修改

### 設定檔

路徑: `\ems\weapondeploytimemodifier\settings.tbl`

※`0` ~ 正小數 (其實最小是1 tick)  
※沒用到的設定可 `-1`/註解/刪除

沒人想知道的Q&A:  
Q: 為什麼不支援電鋸?  
A: 因為重名問題 VScript只能取得 `CBaseCombatWeapon` 而非 `CChainsaw` 的 `m_iState`  
只能透過Offset定位 而VScript做不到
