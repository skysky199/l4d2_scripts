# Prohibit Jumping Off

[English](#english) | [中文](#中文)

> Steam Workshop: [Prohibit Jumping Off](https://steamcommunity.com/sharedfiles/filedetails/?id=3438979798) (`steam://url/CommunityFilePage/3438979798`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Respawn those who jump off immediately upon joining the game.  
※The <u>local server host</u> is excluded.  
※Drown is also considered as jumping off.  
※In some cases (such as being charged by a charger), it will not be considered as jumping off.

### Setting file

Path: `\ems\prohibitjumpingoff\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Height` | `500.0` | If the height between the jump start and end exceeds this value, it will be considered as jumping off.<br>※Ignore if drowned. |
| `Timer` | `60.0` | Detect players who joined in less than this time only. (in seconds)<br>※`0` = infinity<br>※Only when set to `0` will it carry over to the next round. |
| `KickJumpTimes` | `3` | Autoly kick the players who have tried jumping off more than this many times.<br>※Reset every round. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

自動復活一進遊戲就跳樓的人  
※<u>區域伺服器主</u>為目標外  
※跳水也算是一種跳樓  
※部份情況下(被charger撞等) 不視為跳樓

### 設定檔

路徑: `\ems\prohibitjumpingoff\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Height` | `500.0` | 如果跳躍起點與終點的高度差超過此數值 視為跳樓<br>※若為溺水則忽略 |
| `Timer` | `60.0` | 只偵測加入未滿此時間的玩家 (以秒為單位)<br>※`0` = 無限<br>※只有設為`0`才會跨回合計算 |
| `KickJumpTimes` | `3` | 自動踢出嘗試跳樓超過此次數的玩家<br>※每回合重置 |
