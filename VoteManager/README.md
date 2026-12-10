# Vote Manager

[English](#english) | [中文](#中文)

> Steam Workshop: [Vote Manager](https://steamcommunity.com/sharedfiles/filedetails/?id=3429895959) (`steam://url/CommunityFilePage/3429895959`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Invalidate the votes cast by random people.  
※Admins ignore all restrictions and cannot be kicked out.

### Setting file

Path: `\ems\votemanager\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Disable` | `true` for all | If true, abort this type of vote. (Force XXXX) |
| `AdminCanAbort` | `true` | If true, admin's vote = ✓✓✓✓ or XXXX. |
| `AutoKickOut` | `false` | If true, and the initiator is not an admin while the kick target is an admin, autoly kick out the initiator. |
| `DeadCanVote` | `false` | If false, abort vote when the initiator is dead. |

Reference:
1. [Left 4 Grief](https://steamcommunity.com/sharedfiles/filedetails/?id=2250557219&searchtext=left+4+grief)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

讓亂投票的人吃鱉  
※Admin 無視所有限制且不會被踢出

### 設定檔

路徑: `\ems\votemanager\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Disable` | `true` (全部) | 如果為`true` 中止此類型的投票 (強制為 XXXX) |
| `AdminCanAbort` | `true` | 如果為`true`, admin 的票 = ✓✓✓✓ 或 XXXX |
| `AutoKickOut` | `false` | 如果為`true` 發起者不是admin 且踢出的目標是admin, 自動踢出發起者 |
| `DeadCanVote` | `false` | 如果為`false` 發起者為死亡狀態時 中止投票 |

Reference:
1. [Left 4 Grief](https://steamcommunity.com/sharedfiles/filedetails/?id=2250557219&searchtext=left+4+grief)
