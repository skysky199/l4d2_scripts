# Headshot Sound Adder

[English](#english) | [中文](#中文)

> Steam Workshop: [Headshot Sound Adder](https://steamcommunity.com/sharedfiles/filedetails/?id=3574579103) (`steam://url/CommunityFilePage/3574579103`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Plays a sound when a infected is killed by a headshot or under certain conditions.

### Setting file path
`\ems\headshotsoundadder\settings.tbl`

| Setting's name | Default | Description |
| :--- | :--- | :--- |
| `IsKillerOnly` | `true` | If `false`, all players can hear the sound.<br>※Available only in single player. (forced to `false` in multiplayer) |
| `SI`<br>`Tank`<br>`Witch`<br>`CI` | `"npc/infected/gore/bullets/bullet_impact_01.wav"` | Plays this sound when the corresponding type is killed with a headshot.<br><br>`""` means no sound will be played. |
| `SkeetHunter`<br>`HeadshotSkeetHunter`<br>`SkeetJockey`<br>`HeadshotSkeetJockey`<br>`DragingSmoker`<br>`ChargingCharger` | `"player/hunter/hit/tackled_1.wav"` | Plays this sound when the corresponding condition occurs.<br>※Sound is played in addition to the above.<br><br>`Skeet*` = in mid-air.<br>`HeadshotSkeet*` = in mid-air and killed by a headshot.<br>`Draging*` = dragging with tongue<br>`Charging*` = dashing |

※All sound can be found at `(path)\Left 4 Dead 2\left4dead2\sound`.

※Changes will take effect only after restarting the campaign.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

爆頭與部分情況擊殺感染者時 播放聲音

### 設定檔路徑
`\ems\headshotsoundadder\settings.tbl`

| 名稱 | 預設值 | 說明 |
| :--- | :--- | :--- |
| `IsKillerOnly` | `true` | 如果為`false` 所有人都可聽到聲音<br>※僅單人遊戲有效 (多人遊戲強制為`false`) |
| `SI`<br>`Tank`<br>`Witch`<br>`CI` | `"npc/infected/gore/bullets/bullet_impact_01.wav"` | 對應種類爆頭擊殺時 播放此聲音<br><br>`""`代表不播放 |
| `SkeetHunter`<br>`HeadshotSkeetHunter`<br>`SkeetJockey`<br>`HeadshotSkeetJockey`<br>`DragingSmoker`<br>`ChargingCharger` | `"player/hunter/hit/tackled_1.wav"` | 對應情況發生時 播放此聲音<br>※聲音與上述疊加<br><br>`Skeet*` = 正在飛的<br>`HeadshotSkeet*` = 正在飛的且爆頭<br>`Draging*` = 正在用舌頭拖的<br>`Charging*` = 正在衝的 |

※所有聲音可在 `(path)\Left 4 Dead 2\left4dead2\sound` 找到

※重開戰役 修改才會生效
