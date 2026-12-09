# Prohibit Heal Revive

[English](#english) | [中文](#中文)

> Steam Workshop: [Prohibit Heal Revive](https://steamcommunity.com/sharedfiles/filedetails/?id=3348694934) (`steam://url/CommunityFilePage/3348694934`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](https://steamcommunity.com/workshop/filedetails/?id=3426183287) (`steam://url/CommunityFilePage/3426183287`)

Prohibit you from taking actions if you are reviving and self healing at the same time.  
※Avoid the revived player getting black screen.

Plugin version: [Heal Revive Exploit Bug Fix](https://forums.alliedmods.net/showthread.php?p=2521272)

### Setting file

Path: `\ems\prohibithealrevive\settings.txt`

| Setting | Default | Description |
| :--- | :---: | :--- |
| `EffectiveTarget` | `0` | `EffectiveTarget = 0` → Script is always effective.<br>`EffectiveTarget = 1` → Script is effective if your target is a human (not a bot).<br>`EffectiveTarget = 2` → Script is effective if your target is the server host. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](https://steamcommunity.com/workshop/filedetails/?id=3426183287) (`steam://url/CommunityFilePage/3426183287`)

禁止同時拉人與使用醫療包補血  
※避免被拉的人黑畫面 然後悲劇 (特別是那個人是開區域伺服器的)

插件版本: [Heal Revive Exploit Bug Fix](https://forums.alliedmods.net/showthread.php?p=2521272)

### 設定檔

路徑: `\ems\prohibithealrevive\settings.txt`

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `EffectiveTarget` | `0` | `EffectiveTarget = 0` → 腳本總是生效<br>`EffectiveTarget = 1` → 腳本只在你的目標為真人(非電腦玩家)時生效<br>`EffectiveTarget = 2` → 腳本只在你的目標為伺服器主機(開房的人)時生效 |
