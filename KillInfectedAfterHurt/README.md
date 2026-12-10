# Kill Infected after Survivor Gets Hurt

[English](#english) | [中文](#中文)

> Steam Workshop: [Kill Infected after Survivor Gets Hurt](https://steamcommunity.com/sharedfiles/filedetails/?id=3403441546) (`steam://url/CommunityFilePage/3403441546`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) *(if you want no damage function)*
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`) *(same as above)*
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Kill the infected attackers when survivors are hurt/incapped/dead.

### Setting file

Path: `\ems\killinfectedafterhurt\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `"infected type"` | `1` for specials, `0` for tanks/witches/commons | Kill the infected attacker when:<br>1 = incap<br>2 = death<br>4 = hurt<br>8 = hurt but no damage<br>add numbers together. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) *(如果你要無傷功能)*
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`) *(同上)*
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

倖存者受傷/倒地/死亡時 殺死攻擊的感染者

### 設定檔

路徑: `\ems\killinfectedafterhurt\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `"infected type"` | `1` (特感), `0` (Tank/Witch/普感) | 當...時 殺死攻擊者:<br>1 = 倒地<br>2 = 死亡<br>4 = 受傷<br>8 = 受傷並且設定傷害為0<br>將數字相加 |
