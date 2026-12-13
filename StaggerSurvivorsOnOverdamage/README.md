# Stagger Survivors On Overdamage

[English](#english) | [中文](#中文)

> Steam Workshop: [Stagger Survivors On Overdamage](https://steamcommunity.com/sharedfiles/filedetails/?id=3646496227) (`steam://url/CommunityFilePage/3646496227`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Survivors taking too much damage in a short period will cause stagger.

### Setting file

Path: `\ems\staggersurvivorsonoverdamage\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Duration` | `1.0` | The “short period” in seconds. |
| `Cooldown` | `10.0` | After being staggered, accumulation will start again after this many seconds. |
| `Threshold` | `20` | The “too much damage”. |
| `StaggerTypes` | `255` | Stagger types, randomly selected one from below.<br>`1` = push (1.5 sec)<br>`2` = interrupted reviving animation (2 sec)<br>`4` = defibbed respawning animation (3 sec)<br>`8` = incapped reviving animation (5.33 sec)<br>`16` = getting up after being impacted by Charger animation (2.83 sec)<br>`32` = getting up after being hit by Tank animation (1.5 sec)<br>`64` = getting up after being hit by Tank's rock animation (1.5 sec)<br>`128` = getting up after being pounced by Hunter animation (2.13 sec)<br>Add numbers together. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

倖存者一定時間內受到過多傷害會僵直

### 設定檔

路徑: `\ems\staggersurvivorsonoverdamage\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Duration` | `1.0` | "一定時間" 以秒為單位 |
| `Cooldown` | `10.0` | 僵直後 間隔多久(秒)才會再開始計算 |
| `Threshold` | `20` | "過多傷害" |
| `StaggerTypes` | `255` | 僵直類型 隨機挑選一種<br>`1` = 推 (1.5秒)<br>`2` = 被拉起中斷動畫 (2秒)<br>`4` = 電起動畫 (3秒)<br>`8` = 被拉起動畫 (5.33秒)<br>`16` = 被Charger撞飛後起身動畫 (2.83秒)<br>`32` = 被Tank揍飛後起身動畫 (1.5秒)<br>`64` = 被Tank俗頭砸到起身動畫 (1.5秒)<br>`128` = 被Hunter撲起身動畫 (2.13秒)<br>將數字相加 |
