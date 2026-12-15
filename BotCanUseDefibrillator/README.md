# Bot Can Use Defibrillator

[English](#english) | [中文](#中文)

> Steam Workshop: [Bot Can Use Defibrillator](https://steamcommunity.com/sharedfiles/filedetails/?id=3840952645) (`steam://url/CommunityFilePage/3840952645`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Bots know how to use a defibrillator.  
※Human survivors have priority. However, if multiple dead survivors are too close to each other, the target will be chosen randomly.

### Setting file

Path: `\ems\botcanusedefibrillator\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Targets` | `3` | Allowed revive target:<br>1 = humans.<br>2 = bots.<br>Add numbers together. |
| `Range` | `1000.0` | Bots will only attempt to revive if the flow distance to the dead survivor `<=` this value. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Bot會使用電擊器  
※真人玩家優先 但如果有複數屍體距離過近就看運氣

### 設定檔

路徑: `\ems\botcanusedefibrillator\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Targets` | `3` | 允許的使用目標<br>1 = 真人<br>2 = Bot<br>將數字相加 |
| `Range` | `1000.0` | Bot與屍體間的流程距離 `<=` 此值才會前往 |
