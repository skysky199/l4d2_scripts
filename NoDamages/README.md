# No Damages in Safe Area

[English](#english) | [中文](#中文)

> Steam Workshop: [No Damages in Safe Area](https://steamcommunity.com/sharedfiles/filedetails/?id=3327310982) (`steam://url/CommunityFilePage/3327310982`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](https://steamcommunity.com/workshop/filedetails/?id=3426183287) (`steam://url/CommunityFilePage/3426183287`)

Immune damages (except for falling and drown) until someone has left the safe area. (Entity property method, if Scripted Mode is not enabled.)
(Including the kill command of Admin System script.)

### Setting file

Path: `\ems\nodamages\settings.tbl`

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Situation` | `0` | When should the script be turned off?<br>(It will still be turned off when someone leaves the safe area, regardless of the setting.)<br>1 = when door has unlocked.<br>2 = when door has opened. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](https://steamcommunity.com/workshop/filedetails/?id=3426183287) (`steam://url/CommunityFilePage/3426183287`)

尚未有人離開安全區域前,  免疫除摔落/溺水的傷害 (實體屬性法 如果Scripted Mode不可用)
(包含Admin System腳本中的kill等指令)

### 設定檔

路徑: `\ems\nodamages\settings.tbl`

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Situation` | `0` | 於何時關閉腳本?<br>(無論設定為何 仍會在有人離開安全區時關閉)<br>1 = 當門解鎖時<br>2 = 當門打開時 |
