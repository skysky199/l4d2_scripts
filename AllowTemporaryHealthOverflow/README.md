# Allow Temporary Health Overflow

[English](#english) | [中文](#中文)

> Steam Workshop: [Allow Temporary Health Overflow](https://steamcommunity.com/sharedfiles/filedetails/?id=3687336636) (`steam://url/CommunityFilePage/3687336636`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allow temporary health to exceed maximum health.  
※Due to compatibility issue, temporary health is capped at 200.  
※The health-loss requirement for using pain pills can be removed by modifying the `pain_pills_health_threshold` ConVar.

### Setting file

Path: `\ems\allowtemporaryhealthoverflow\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `TotalMax` | `0.0` | Real + temporary health will not exceed this value.<br>※`0.0` = no limit. |

---

Q&A that nobody cars:  
Q: What does compatibility issue mean?  
A: When temporary health exceeds 200, `GetHealthBuffer()` will not return the correct value, which can cause other scripts to misinterpret.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

允許虛血量超出最大血量  
※因相容性問題 虛血量最大200  
※自行修改 `pain_pills_health_threshold` ConVar 移除使用止痛藥的血量限制

### 設定檔

路徑: `\ems\allowtemporaryhealthoverflow\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `TotalMax` | `0.0` | 實+虛血量不允許超過該值<br>※`0.0` = 無限制 |

---

沒人在乎的Q&A:  
Q: 相容性問題是什麼意思?  
A: 當虛血量超過200時 `GetHealthBuffer()` 無法讀取正確的虛血量 因此會造成其他腳本誤判
