# No Temp Health Decay in Safe Area

[English](#english) | [中文](#中文)

> Steam Workshop: [No Temp Health Decay in Safe Area](https://steamcommunity.com/sharedfiles/filedetails/?id=3327311495) (`steam://url/CommunityFilePage/3327311495`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](https://steamcommunity.com/workshop/filedetails/?id=3426183287) (`steam://url/CommunityFilePage/3426183287`)

Temp health won’t decrease until someone has left the safe area.
※"Temp health" here refers to health gained from medicine and health while incapped.

### Setting file

Path: `\ems\nodamages\settings.tbl`

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Situation` | `0` | When should the script be turned off?<br>(It will still be turned off when someone leaves the safe area, regardless of the setting.)<br>1 = when door has unlocked.<br>2 = when door has opened. |
| `UseConVar` | `true` | If false, it will not use ConVars to block decay.<br>※This may resolve some conflicts. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](https://steamcommunity.com/workshop/filedetails/?id=3426183287) (`steam://url/CommunityFilePage/3426183287`)

尚未有人離開安全區域前,  虛血不會減少
※此處虛血 = 吃藥的血量與倒地的血量

### 設定檔

路徑: `\ems\nodamages\settings.tbl`

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Situation` | `0` | 於何時關閉腳本?<br>(無論設定為何 仍會在有人離開安全區時關閉)<br>1 = 當門解鎖時<br>2 = 當門打開時 |
| `UseConVar` | `true` | 如果為 false, 腳本不會用 ConVars 禁止血量衰減.<br>※可能可以解決腳本衝突 |
