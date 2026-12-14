# Chainsaw Shove Knockback

[English](#english) | [中文](#中文)

> Steam Workshop: [Chainsaw Shove Knockback](https://steamcommunity.com/sharedfiles/filedetails/?id=3720509126) (`steam://url/CommunityFilePage/3720509126`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

While holding a chainsaw, using shove can knock back special infected and tank / stumble witch / hurt all infected.

### Setting file

Path: `\ems\chainsawshoveknockback\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `StumbleWitch`<br>`StumbleTank`<br>`StumbleCharger` | `1`<br>`0`<br>`0` | `0` = disable.<br>`1` = stumble the infected target by shoving with a chainsaw. |
| `Force` | `800.0` (for all) | The knockback force, i.e., how far the target is pushed back.<br>※Knockback and staggering cannot coexist.<br>※`0.0` = no knockback. |
| `Damage` | `100.0` (for all) | When holding a chainsaw, damage done to target when shoving. |
| `Sound` | `"weapons/knife /melee_knife_01.wav"` (for all) | When holding a chainsaw, play this sound when shoving.<br>※`""` = no sound is played. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

拿著電鋸使用推可擊退特感與Tank / 僵直Witch / 對所有感染者造成傷害

### 設定檔

路徑: `\ems\chainsawshoveknockback\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `StumbleWitch`<br>`StumbleTank`<br>`StumbleCharger` | `1`<br>`0`<br>`0` | `0` = 關閉<br>`1` = 拿著電鋸使用推可僵直該目標感染者 |
| `Force` | `800.0` (全部) | 擊退的力量 即擊退多遠<br>※擊退與僵直不可共存<br>※`0.0` = 不擊退 |
| `Damage` | `100.0` (全部) | 拿著電鋸使用推時 造成的傷害 |
| `Sound` | `"weapons/knife /melee_knife_01.wav"` (全部) | 拿著電鋸使用推時 播放該聲音<br>※`""` = 不播放 |
