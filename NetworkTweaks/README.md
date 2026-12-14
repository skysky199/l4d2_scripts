# Network Tweaks

[English](#english) | [中文](#中文)

> Steam Workshop: [Network Tweaks](https://steamcommunity.com/sharedfiles/filedetails/?id=3728948119) (`steam://url/CommunityFilePage/3728948119`)

---

## English

> Works on local/dedicated servers only.

Modify network-related ConVars to increase network bandwidth and reduce choke.  
※Refer to [this post](https://forums.alliedmods.net/showpost.php?p=2643551&postcount=3) for details.  
※Parameters are not optimal, since everyone’s hardware and network environment is different.  
※When is this needed? When using scripts that spawn a large number of effects/entities, spawn lots of infecteds instantly, or when playing on custom maps.

For servers that are 60-tick:
```
sm_cvar net_splitpacket_maxrate 60000 //ticks*1000
sm_cvar net_splitrate 2
sm_cvar net_maxcleartime 0.00001
sm_cvar net_queued_packet_thread 1
```

※Usually, net_splitrate = 2 (3 for 30-tick servers) should already be sufficient. However, if choke still occurs, you can increase it further, assuming the server has sufficient network bandwidth.

---

## 中文

> 僅於區域/專用伺服器生效

調整網路相關的Convar 提升網絡頻寬 減少choke  
※詳細請參考[這篇](https://forums.alliedmods.net/showpost.php?p=2643551&postcount=3)  
※參數不一定是最佳的 畢竟每個人使用的設備不同  
※什麼時候需要? 使用會產生大量特效/實體的腳本 瞬間生成大量感染者 或者非官方地圖

對於60-tick的伺服器:
```
sm_cvar net_splitpacket_maxrate 60000 //ticks*1000
sm_cvar net_splitrate 2
sm_cvar net_maxcleartime 0.00001
sm_cvar net_queued_packet_thread 1
```

※通常 net_splitrate = 2 (30-tick要開到3) 已足夠應付 但如果還是會產生choke 可以再往上加 前提是伺服端的網路頻寬足夠
