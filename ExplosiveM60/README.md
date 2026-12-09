# Explosive M60 fix

> Steam Workshop: [Explosive M60 fix](https://steamcommunity.com/sharedfiles/filedetails/?id=3381316756) (`steam://url/CommunityFilePage/3381316756`)

---

Origin: [Everice - Explosive M60](https://steamcommunity.com/sharedfiles/filedetails/?id=2903783203)<br>
Requested by [Gumbs](https://steamcommunity.com/profiles/76561199376575199) @[Comment](https://steamcommunity.com/sharedfiles/filedetails/comments/3380941515)

> **Important matters**: The script not only makes the m60 bullet explode, but change bots' behavior by ConVars, Game Events and Scanning, which is not mentioned in the original descriptions.

### Patch Notes

1. Delete unnecessary files and rename script. **(Prevent conflicts)**
2. Use "director_base_addon" to load script, instead of "scriptedmode_addon". **(Prevent conflicts)**
3. Replace "scriptedmode_addon" with Admin System's. **(Prevent conflicts)**
4. Update VSLib to 5.0 ver.
5. "IsIncapacitated" is missing "()" and lake of "IsHangingFromLedge()".
6. Convert the format of the game events (round_start_post_nav, weapon_reload and weapon_fire) to the VSLib format. (For consistency)
7. Encapsulate all functions, variables, and everything. **(Prevent conflicts)**
8. OnDamage -> OnTakeDamage. **(Prevent conflicts)**
9. Rename all events defined in VSLib Notifications table. **(Prevent conflicts)**
10. Delete/Revise unnecessary expressions/functions. (some can be replaced by VSLib)
11. Correction of usage of DirectorOptions. **(Prevent conflicts)**
12. !IsDead() -> IsAlive() (Can be used if includes VSLib)<br>
    ※BTW, should use !(IsDead() || IsDying()) with official script functions.
13. Use Timers in VSLib to replace Update function. **(Prevent conflicts)**