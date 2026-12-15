# Allow Bot Hunter Pounce Interruption

[English](#english) | [中文](#中文)

> Steam Workshop: [Allow Bot Hunter Pounce Interruption](https://steamcommunity.com/sharedfiles/filedetails/?id=3813473924) (`steam://url/CommunityFilePage/3813473924`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allow bot hunters to be instantly killed by skeets, just like human hunters.  
※The damage threshold is determined by the z_pounce_damage_interrupt ConVar, modify it yourself.  
※The default value is 50 in Campaign and 150 in Versus.

Q&A that nobody cars:  
Q:  
What is an instant-kill skeet?  
A:  
A special kill mechanic exclusive to human hunters.  
When a hunter is using its ability and is in the air (simply being in the air does not count), taking cumulative damage exceeding z_pounce_damage_interrupt causes it to die instantly. (The accumulated damage resets each time the ability is used.)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

允許 Bot Hunter 如 真人Hunter 一樣可以被空爆即死  
※傷害閥值為z_pounce_damage_interrupt ConVar 自行修改  
※戰役預設值為50 對抗為150

沒人在乎的Q&A:  
Q:  
空爆即死是什麼意思?  
A:  
只有真人Hunter才有的特殊擊殺方式  
在Hunter使用技能且滯空時(單純滯空不算) 若受到累計超過z_pounce_damage_interrupt的傷害則立即死亡(每次使用技能時累計傷害歸零)
