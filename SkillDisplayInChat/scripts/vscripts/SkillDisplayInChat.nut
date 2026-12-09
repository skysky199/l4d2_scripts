/*
	Skill Display In Chat by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnSkeet");
IncludeScript("EventLib/OnDeadstop");
IncludeScript("EventLib/OnPounce");
IncludeScript("EventLib/OnLevel");
IncludeScript("EventLib/OnTongueRelease");
IncludeScript("EventLib/OnHelp");
IncludeScript("EventLib/OnDeathCharge");
IncludeScript("EventLib/OnTriggerCarAlarm");
IncludeScript("EventLib/OnStop");
IncludeScript("EventLib/OnRockKilled");
IncludeScript("EventLib/OnWitchDeathEx");
IncludeScript("EventLib/OnChatTriggers");


::SkillDisplayInChat <-
{
	Phrases = 
	{
		SkeetHunter = 
		{
			english = "{lightgreen}%s{default} was skeeted by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 空爆"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 空爆"
		}
		SkeetHunterAssist = 
		{
			english = "{lightgreen}%s{default} was team-skeeted by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 和隊友們合力空爆"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 和队友们合力空爆"
		}
		SkeetHunterMelee = 
		{
			english = "{lightgreen}%s{default} was melee-skeeted by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 近戰空爆"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 近战空爆"
		}
		SkeetHunterSniper = 
		{
			english = "{lightgreen}%s{default} was sniper-skeeted by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 狙擊空爆"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 狙击空爆"
		}
		SkeetHunterMagnum = 
		{
			english = "{lightgreen}%s{default} was magnum-skeeted by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 麥格農空爆"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 马格南空爆"
		}
		SkeetHunterGrenade = 
		{
			english = "{lightgreen}%s{default} was grenade-skeeted by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 榴彈空爆"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 榴弹空爆"
		}
		SkeetJockey = 
		{
			english = "{lightgreen}%s{default} was skeeted by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 空爆"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 空爆"
		}
		SkeetJockeyAssist = 
		{
			english = "{lightgreen}%s{default} was team-skeeted by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 和隊友們合力空爆"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 和队友们合力空爆"
		}
		SkeetJockeyMelee = 
		{
			english = "{lightgreen}%s{default} was melee-skeeted by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 近戰空爆"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 近战空爆"
		}
		SkeetJockeySniper = 
		{
			english = "{lightgreen}%s{default} was sniper-skeeted by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 狙擊空爆"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 狙击空爆"
		}
		SkeetJockeyMagnum = 
		{
			english = "{lightgreen}%s{default} was magnum-skeeted by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 麥格農空爆"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 马格南空爆"
		}
		SkeetJockeyGrenade = 
		{
			english = "{lightgreen}%s{default} was grenade-skeeted by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 榴彈空爆"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 榴弹空爆"
		}
		DeadstopHunter = 
		{
			english = "{lightgreen}%s{default} deadstopped {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 推停了飛撲的 {lightgreen}%s{default}"
			schinese = "{lightgreen}%s{default} 推停了飞扑的 {lightgreen}%s{default}"
		}
		DeadstopJockey = 
		{
			english = "{lightgreen}%s{default} deadstopped {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 推停了飛撲的 {lightgreen}%s{default}"
			schinese = "{lightgreen}%s{default} 推停了飞扑的 {lightgreen}%s{default}"
		}
		HighPounceHunter = 
		{
			english = "{lightgreen}%s{default} high-pounced {lightgreen}%s{default}. ({olive}%d{default} dmg, height: {olive}%0.2f{default})"
			tchinese = "{lightgreen}%s{default} 高撲到 {lightgreen}%s{default} ({olive}%d{default} 傷, 高度: {olive}%0.2f{default})"
			schinese = "{lightgreen}%s{default} 高扑到 {lightgreen}%s{default} ({olive}%d{default} 伤, 高度: {olive}%0.2f{default})"
		}
		HighPounceHunterNoDmg = 
		{
			english = "{lightgreen}%s{default} high-pounced {lightgreen}%s{default}. (height: {olive}%0.2f{default})"
			tchinese = "{lightgreen}%s{default} 高撲到 {lightgreen}%s{default} (高度: {olive}%0.2f{default})"
			schinese = "{lightgreen}%s{default} 高扑到 {lightgreen}%s{default} (高度: {olive}%0.2f{default})"
		}
		HighPounceJockey = 
		{
			english = "{lightgreen}%s{default} high-pounced {lightgreen}%s{default}. ({olive}%d{default} dmg, height: {olive}%0.2f{default})"
			tchinese = "{lightgreen}%s{default} 高撲到 {lightgreen}%s{default} ({olive}%d{default} 傷, 高度: {olive}%0.2f{default})"
			schinese = "{lightgreen}%s{default} 高扑到 {lightgreen}%s{default} ({olive}%d{default} 伤, 高度: {olive}%0.2f{default})"
		}
		HighPounceJockeyNoDmg = 
		{
			english = "{lightgreen}%s{default} high-pounced {lightgreen}%s{default}. (height: {olive}%0.2f{default})"
			tchinese = "{lightgreen}%s{default} 高撲到 {lightgreen}%s{default} (高度: {olive}%0.2f{default})"
			schinese = "{lightgreen}%s{default} 高扑到 {lightgreen}%s{default} (高度: {olive}%0.2f{default})"
		}
		LevelCharger =
		{
			english = "{lightgreen}%s{default} leveled {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 近戰砍死了衝鋒的 {lightgreen}%s{default}"
			schinese = "{lightgreen}%s{default} 近战砍死了冲锋的 {lightgreen}%s{default}"
		}
		LevelChargerAssist =
		{
			english = "{lightgreen}%s{default} team-leveled {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 和隊友們近戰砍死了衝鋒的 {lightgreen}%s{default}"
			schinese = "{lightgreen}%s{default} 和队友们近战砍死了冲锋的 {lightgreen}%s{default}"
		}
		LevelChargerFully =
		{
			english = "{lightgreen}%s{default} fully-leveled {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 近戰秒殺了衝鋒的 {lightgreen}%s{default}"
			schinese = "{lightgreen}%s{default} 近战秒杀了冲锋的 {lightgreen}%s{default}"
		}
		TongueSelfShove =
		{
			english = "{lightgreen}%s{default} self-cleared from {lightgreen}%s{default}'s tongue by shoving."
			tchinese = "{lightgreen}%s{default} 推開自解了 {lightgreen}%s{default} 的舌頭"
			schinese = "{lightgreen}%s{default} 推开自解了 {lightgreen}%s{default} 的舌头"
		}
		TongueSelfMeleeCut =
		{
			english = "{lightgreen}%s{default} cut {lightgreen}%s{default}'s tongue."
			tchinese = "{lightgreen}%s{default} 砍斷了 {lightgreen}%s{default} 的舌頭"
			schinese = "{lightgreen}%s{default} 砍断了 {lightgreen}%s{default} 的舌头"
		}
		TongueSelfClear =
		{
			english = "{lightgreen}%s{default} self-cleared from {lightgreen}%s{default}'s tongue."
			tchinese = "{lightgreen}%s{default} 自解了 {lightgreen}%s{default} 的舌頭"
			schinese = "{lightgreen}%s{default} 自解了 {lightgreen}%s{default} 的舌头"
		}
		TongueShoved =
		{
			english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from {lightgreen}{3}{default}'s tongue by shoving {lightgreen}{4}{default}. ({olive}%0.2f{default} seconds)"
			tchinese = "{lightgreen}{1}{default} 推了 {lightgreen}{4}{default} 並從 {lightgreen}{3}{default} 的手上救了 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
			schinese = "{lightgreen}{1}{default} 推了 {lightgreen}{4}{default} 并从 {lightgreen}{3}{default} 的手上救了 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
		}
		TongueShovedByTeam =
		{
			english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from {lightgreen}{3}{default}'s tongue by shoving {lightgreen}{4}{default}. ({olive}%0.2f{default} seconds)"
			tchinese = "{lightgreen}{1}{default} 推了 {lightgreen}{4}{default} 並從 {lightgreen}{3}{default} 的手上救了 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
			schinese = "{lightgreen}{1}{default} 推了 {lightgreen}{4}{default} 并从 {lightgreen}{3}{default} 的手上救了 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
		}
		TongueMeleeCut =
		{
			english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from {lightgreen}{3}{default}'s tongue by cutting. ({olive}%0.2f{default} seconds)"
			tchinese = "{lightgreen}{1}{default} 砍斷了 {lightgreen}{3}{default} 的舌頭並救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
			schinese = "{lightgreen}{1}{default} 砍断了 {lightgreen}{3}{default} 的舌头并救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
		}
		TongueShootCut =
		{
			english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from {lightgreen}{3}{default}'s tongue by shooting. ({olive}%0.2f{default} seconds)"
			tchinese = "{lightgreen}{1}{default} 射斷了 {lightgreen}{3}{default} 的舌頭並救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
			schinese = "{lightgreen}{1}{default} 射断了 {lightgreen}{3}{default} 的舌头并救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
		}
		TongueClear =
		{
			english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from {lightgreen}{3}{default}'s tongue. ({olive}%0.2f{default} seconds)"
			tchinese = "{lightgreen}{1}{default} 從 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
			schinese = "{lightgreen}{1}{default} 从 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
		}
		HunterClear =
		{
			english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from {lightgreen}{3}{default}. ({olive}%0.2f{default} seconds)"
			tchinese = "{lightgreen}{1}{default} 從 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
			schinese = "{lightgreen}{1}{default} 从 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
		}
		JockeyClear = 
		{
			english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from {lightgreen}{3}{default}. ({olive}%0.2f{default} seconds)"
			tchinese = "{lightgreen}{1}{default} 從 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
			schinese = "{lightgreen}{1}{default} 从 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
		}
		ChargerClearCarry = 
		{
			english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from the charging {lightgreen}{3}{default}. ({olive}%0.2f{default} seconds)"
			tchinese = "{lightgreen}{1}{default} 從正在衝鋒的 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
			schinese = "{lightgreen}{1}{default} 从正在冲锋的 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
		}
		ChargerClearPummel = 
		{
			english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from {lightgreen}{3}{default}. ({olive}%0.2f{default} seconds)"
			tchinese = "{lightgreen}{1}{default} 從 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
			schinese = "{lightgreen}{1}{default} 从 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
		}
		DeathChargeCarry = 
		{
			english = "{lightgreen}%s{default} death-charged {lightgreen}%s{default}. (height: {olive}%0.2f{default})"
			tchinese = "{lightgreen}%s{default} 衝鋒帶走了 {lightgreen}%s{default} (高度: {olive}%0.2f{default})"
			schinese = "{lightgreen}%s{default} 冲锋带走了  {lightgreen}%s{default} (高度: {olive}%0.2f{default})"
		}
		DeathChargeCarryDrown = 
		{
			english = "{lightgreen}%s{default} death-charged {lightgreen}%s{default} into the water. (height: {olive}%0.2f{default})"
			tchinese = "{lightgreen}%s{default} 衝鋒帶 {lightgreen}%s{default} 去游泳 (高度: {olive}%0.2f{default})"
			schinese = "{lightgreen}%s{default} 冲锋带  {lightgreen}%s{default} 去游泳 (高度: {olive}%0.2f{default})"
		}
		DeathChargeImpact =
		{
			english = "{lightgreen}%s{default} death-charged {lightgreen}%s{default} by bowling. (height: {olive}%0.2f{default})"
			tchinese = "{lightgreen}%s{default} 衝鋒撞飛了 {lightgreen}%s{default} (高度: {olive}%0.2f{default})"
			schinese = "{lightgreen}%s{default} 冲锋撞飞了  {lightgreen}%s{default} (高度: {olive}%0.2f{default})"
		}
		DeathChargeImpactDrown =
		{
			english = "{lightgreen}%s{default} death-charged {lightgreen}%s{default} into the water by bowling. (height: {olive}%0.2f{default})"
			tchinese = "{lightgreen}%s{default} 衝鋒撞飛 {lightgreen}%s{default} 去游泳 (高度: {olive}%0.2f{default})"
			schinese = "{lightgreen}%s{default} 冲锋撞飞  {lightgreen}%s{default} 去游泳 (高度: {olive}%0.2f{default})"
		}
		StopBomerVomit = 
		{
			english = "{lightgreen}%s{default} stopped {lightgreen}%s{default} from vomiting without anyone getting hit. ({olive}%0.2f{default} seconds)"
			tchinese = "{lightgreen}%s{default} 中斷了 {lightgreen}%s{default} 的嘔吐並且沒有人被噴 ({olive}%0.2f{default} 秒)"
			schinese = "{lightgreen}%s{default} 中断了 {lightgreen}%s{default} 的呕吐并且没有人被喷 ({olive}%0.2f{default} 秒)"
		}
		StopSpitterSpit = 
		{
			english = "{lightgreen}%s{default} stopped {lightgreen}%s{default} from spitting. ({olive}%0.2f{default} seconds)"
			tchinese = "{lightgreen}%s{default} 中斷了 {lightgreen}%s{default} 的吐痰 ({olive}%0.2f{default} 秒)"
			schinese = "{lightgreen}%s{default} 中断了 {lightgreen}%s{default} 的吐痰 ({olive}%0.2f{default} 秒)"
		}
		KillRock = 
		{
			english = "{lightgreen}%s{default} skeeted {lightgreen}%s{default}'s rock."
			tchinese = "{lightgreen}%s{default} 打碎了 {lightgreen}%s{default} 的石頭"
			schinese = "{lightgreen}%s{default} 打碎了 {lightgreen}%s{default} 的石头"
		}
		KillRockMelee = 
		{
			english = "{lightgreen}%s{default} melee-skeeted {lightgreen}%s{default}'s rock."
			tchinese = "{lightgreen}%s{default} 砍碎了 {lightgreen}%s{default} 的石頭"
			schinese = "{lightgreen}%s{default} 砍碎了 {lightgreen}%s{default} 的石头"
		}
		CarAlarm =
		{
			english = "{lightgreen}%s{default} triggered a car alarm."
			tchinese = "{lightgreen}%s{default} 觸發了汽車警報"
			schinese = "{lightgreen}%s{default} 触发了汽车警报"
		}
		CarAlarmSmoker =
		{
			english = "{lightgreen}%s{default} dragged {lightgreen}%s{default} away and triggered a car alarm."
			tchinese = "{lightgreen}%s{default} 將 {lightgreen}%s{default} 拉走並觸發了汽車警報"
			schinese = "{lightgreen}%s{default} 将 {lightgreen}%s{default} 拉走并触发了汽车警报"
		}
		CarAlarmHunter =
		{
			english = "{lightgreen}%s{default} pounced {lightgreen}%s{default} and triggered a car alarm."
			tchinese = "{lightgreen}%s{default} 撲到 {lightgreen}%s{default} 並觸發了汽車警報"
			schinese = "{lightgreen}%s{default} 扑到 {lightgreen}%s{default} 并触发了汽车警报"
		}
		CarAlarmJockey =
		{
			english = "{lightgreen}%s{default} rode {lightgreen}%s{default} to trigger a car alarm."
			tchinese = "{lightgreen}%s{default} 騎 {lightgreen}%s{default} 去觸發了汽車警報"
			schinese = "{lightgreen}%s{default} 骑 {lightgreen}%s{default} 去触发了汽车警报"
		}
		CarAlarmCharger =
		{
			english = "{lightgreen}%s{default} carried {lightgreen}%s{default} to trigger a car alarm."
			tchinese = "{lightgreen}%s{default} 攜帶 {lightgreen}%s{default} 去觸發了汽車警報"
			schinese = "{lightgreen}%s{default} 携带 {lightgreen}%s{default} 去触发了汽车警报"
		}
		CarAlarmBoomer =
		{
			english = "{lightgreen}%s{default} triggered a car alarm by killing {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 殺了 {lightgreen}%s{default} 而觸發了汽車警報"
			schinese = "{lightgreen}%s{default} 杀了 {lightgreen}%s{default} 而触发了汽车警报"
		}
		CarAlarmBomb =
		{
			english = "{lightgreen}%s{default} triggered a car alarm with an explosion."
			tchinese = "{lightgreen}%s{default} 製造爆炸觸發了警報車"
			schinese = "{lightgreen}%s{default} 制造爆炸触发了警报车"
		}
		CarAlarmBullet =
		{
			english = "{lightgreen}%s{default} triggered a car alarm with a gun."
			tchinese = "{lightgreen}%s{default} 射到了警報車"
			schinese = "{lightgreen}%s{default} 射到了警报车"
		}
		CarAlarmMelee =
		{
			english = "{lightgreen}%s{default} triggered a car alarm with a melee."
			tchinese = "{lightgreen}%s{default} 近戰打到了警報車"
			schinese = "{lightgreen}%s{default} 近战打到了警报车"
		}
		CarAlarmShove =
		{
			english = "{lightgreen}%s{default} triggered a car alarm with a shoving."
			tchinese = "{lightgreen}%s{default} 推到了警報車"
			schinese = "{lightgreen}%s{default} 推到了警報車"
		}
		KillWitchInstant =
		{
			english = "{lightgreen}%s{default} insta-killed {lightgreen}Witch{default}."
			tchinese = "{lightgreen}%s{default} 秒殺了 {lightgreen}Witch{default}"
			schinese = "{lightgreen}%s{default} 秒杀了 {lightgreen}Witch{default}"
		}
		KillWitchDraw =
		{
			english = "{lightgreen}%s{default} insta-killed a raging {lightgreen}Witch{default}."
			tchinese = "{lightgreen}%s{default} 秒殺了觸發的 {lightgreen}Witch{default}"
			schinese = "{lightgreen}%s{default} 秒杀了触发的 {lightgreen}Witch{default}"
		}
		KillWitchMeleeOnly =
		{
			english = "{lightgreen}%s{default} killed {lightgreen}Witch{default} by melee only."
			tchinese = "{lightgreen}%s{default} 只用近戰殺了 {lightgreen}Witch{default}"
			schinese = "{lightgreen}%s{default} 只用近战杀了 {lightgreen}Witch{default}"
		}
		BunnyHop =
		{
			english = "{lightgreen}%s{default} got {olive}%d{default} bunnyhops in a row. (top speed: {olive}%0.2f{default})"
			tchinese = "{lightgreen}%s{default} 連跳 {olive}%d{default} 次 (最高速度: {olive}%0.2f{default})"
			schinese = "{lightgreen}%s{default} 连跳 {olive}%d{default} 次 (最高速度: {olive}%0.2f{default})"
		}
		
		Add = 
		{
			english = "{orange}Skill Display{default}: Added your ID to the {orange}%s{default}!"
			tchinese = "{orange}Skill Display{default}: 已加入你的ID到{orange}%s{default}中!"
			schinese = "{orange}Skill Display{default}: 已加入你的ID到{orange}%s{default}中!"
		}
		Remove =
		{
			english = "{orange}Skill Display{default}: Removed your ID from the {orange}%s{default}!"
			tchinese = "{orange}Skill Display{default}: 已從{orange}%s{default}中移除你的ID!"
			schinese = "{orange}Skill Display{default}: 已從{orange}%s{default}中移除你的ID!"
		}
		Blacklist =
		{
			english = "blacklist"
			tchinese = "黑名單"
			schinese = "黑名单"
		}
		Whitelist =
		{
			english = "whitelist"
			tchinese = "白名單"
			schinese = "白名单"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/SkillDisplayInChat_1");
		
		if (Table == null)
		{
			Table = 
			{
				SkeetHunter = 
				{
					english = "{lightgreen}%s{default} was skeeted by {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 空爆"
					schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 空爆"
				}
				SkeetHunterAssist = 
				{
					english = "{lightgreen}%s{default} was team-skeeted by {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 和隊友們合力空爆"
					schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 和队友们合力空爆"
				}
				SkeetHunterMelee = 
				{
					english = "{lightgreen}%s{default} was melee-skeeted by {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 近戰空爆"
					schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 近战空爆"
				}
				SkeetHunterSniper = 
				{
					english = "{lightgreen}%s{default} was sniper-skeeted by {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 狙擊空爆"
					schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 狙击空爆"
				}
				SkeetHunterMagnum = 
				{
					english = "{lightgreen}%s{default} was magnum-skeeted by {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 麥格農空爆"
					schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 马格南空爆"
				}
				SkeetHunterGrenade = 
				{
					english = "{lightgreen}%s{default} was grenade-skeeted by {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 榴彈空爆"
					schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 榴弹空爆"
				}
				SkeetJockey = 
				{
					english = "{lightgreen}%s{default} was skeeted by {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 空爆"
					schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 空爆"
				}
				SkeetJockeyAssist = 
				{
					english = "{lightgreen}%s{default} was team-skeeted by {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 和隊友們合力空爆"
					schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 和队友们合力空爆"
				}
				SkeetJockeyMelee = 
				{
					english = "{lightgreen}%s{default} was melee-skeeted by {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 近戰空爆"
					schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 近战空爆"
				}
				SkeetJockeySniper = 
				{
					english = "{lightgreen}%s{default} was sniper-skeeted by {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 狙擊空爆"
					schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 狙击空爆"
				}
				SkeetJockeyMagnum = 
				{
					english = "{lightgreen}%s{default} was magnum-skeeted by {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 麥格農空爆"
					schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 马格南空爆"
				}
				SkeetJockeyGrenade = 
				{
					english = "{lightgreen}%s{default} was grenade-skeeted by {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 榴彈空爆"
					schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 榴弹空爆"
				}
				DeadstopHunter = 
				{
					english = "{lightgreen}%s{default} deadstopped {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 推停了飛撲的 {lightgreen}%s{default}"
					schinese = "{lightgreen}%s{default} 推停了飞扑的 {lightgreen}%s{default}"
				}
				DeadstopJockey = 
				{
					english = "{lightgreen}%s{default} deadstopped {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 推停了飛撲的 {lightgreen}%s{default}"
					schinese = "{lightgreen}%s{default} 推停了飞扑的 {lightgreen}%s{default}"
				}
				HighPounceHunter = 
				{
					english = "{lightgreen}%s{default} high-pounced {lightgreen}%s{default}. ({olive}%d{default} dmg, height: {olive}%0.2f{default})"
					tchinese = "{lightgreen}%s{default} 高撲到 {lightgreen}%s{default} ({olive}%d{default} 傷, 高度: {olive}%0.2f{default})"
					schinese = "{lightgreen}%s{default} 高扑到 {lightgreen}%s{default} ({olive}%d{default} 伤, 高度: {olive}%0.2f{default})"
				}
				HighPounceHunterNoDmg = 
				{
					english = "{lightgreen}%s{default} high-pounced {lightgreen}%s{default}. (height: {olive}%0.2f{default})"
					tchinese = "{lightgreen}%s{default} 高撲到 {lightgreen}%s{default} (高度: {olive}%0.2f{default})"
					schinese = "{lightgreen}%s{default} 高扑到 {lightgreen}%s{default} (高度: {olive}%0.2f{default})"
				}
				HighPounceJockey = 
				{
					english = "{lightgreen}%s{default} high-pounced {lightgreen}%s{default}. ({olive}%d{default} dmg, height: {olive}%0.2f{default})"
					tchinese = "{lightgreen}%s{default} 高撲到 {lightgreen}%s{default} ({olive}%d{default} 傷, 高度: {olive}%0.2f{default})"
					schinese = "{lightgreen}%s{default} 高扑到 {lightgreen}%s{default} ({olive}%d{default} 伤, 高度: {olive}%0.2f{default})"
				}
				HighPounceJockeyNoDmg = 
				{
					english = "{lightgreen}%s{default} high-pounced {lightgreen}%s{default}. (height: {olive}%0.2f{default})"
					tchinese = "{lightgreen}%s{default} 高撲到 {lightgreen}%s{default} (高度: {olive}%0.2f{default})"
					schinese = "{lightgreen}%s{default} 高扑到 {lightgreen}%s{default} (高度: {olive}%0.2f{default})"
				}
				LevelCharger =
				{
					english = "{lightgreen}%s{default} leveled {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 近戰砍死了衝鋒的 {lightgreen}%s{default}"
					schinese = "{lightgreen}%s{default} 近战砍死了冲锋的 {lightgreen}%s{default}"
				}
				LevelChargerAssist =
				{
					english = "{lightgreen}%s{default} team-leveled {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 和隊友們近戰砍死了衝鋒的 {lightgreen}%s{default}"
					schinese = "{lightgreen}%s{default} 和队友们近战砍死了冲锋的 {lightgreen}%s{default}"
				}
				LevelChargerFully =
				{
					english = "{lightgreen}%s{default} fully-leveled {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 近戰秒殺了衝鋒的 {lightgreen}%s{default}"
					schinese = "{lightgreen}%s{default} 近战秒杀了冲锋的 {lightgreen}%s{default}"
				}
			}
			
			HelperLib.SaveTable("Translations/SkillDisplayInChat_1", Table);
			
			Table = 
			{
				TongueSelfShove =
				{
					english = "{lightgreen}%s{default} self-cleared from {lightgreen}%s{default}'s tongue by shoving."
					tchinese = "{lightgreen}%s{default} 推開自解了 {lightgreen}%s{default} 的舌頭"
					schinese = "{lightgreen}%s{default} 推开自解了 {lightgreen}%s{default} 的舌头"
				}
				TongueSelfMeleeCut =
				{
					english = "{lightgreen}%s{default} cut {lightgreen}%s{default}'s tongue."
					tchinese = "{lightgreen}%s{default} 砍斷了 {lightgreen}%s{default} 的舌頭"
					schinese = "{lightgreen}%s{default} 砍断了 {lightgreen}%s{default} 的舌头"
				}
				TongueSelfClear =
				{
					english = "{lightgreen}%s{default} self-cleared from {lightgreen}%s{default}'s tongue."
					tchinese = "{lightgreen}%s{default} 自解了 {lightgreen}%s{default} 的舌頭"
					schinese = "{lightgreen}%s{default} 自解了 {lightgreen}%s{default} 的舌头"
				}
				TongueShoved =
				{
					english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from {lightgreen}{3}{default}'s tongue by shoving {lightgreen}{4}{default}. ({olive}%0.2f{default} seconds)"
					tchinese = "{lightgreen}{1}{default} 推了 {lightgreen}{4}{default} 並從 {lightgreen}{3}{default} 的手上救了 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
					schinese = "{lightgreen}{1}{default} 推了 {lightgreen}{4}{default} 并从 {lightgreen}{3}{default} 的手上救了 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
				}
				TongueShovedByTeam =
				{
					english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from {lightgreen}{3}{default}'s tongue by shoving {lightgreen}{4}{default}. ({olive}%0.2f{default} seconds)"
					tchinese = "{lightgreen}{1}{default} 推了 {lightgreen}{4}{default} 並從 {lightgreen}{3}{default} 的手上救了 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
					schinese = "{lightgreen}{1}{default} 推了 {lightgreen}{4}{default} 并从 {lightgreen}{3}{default} 的手上救了 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
				}
				TongueMeleeCut =
				{
					english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from {lightgreen}{3}{default}'s tongue by cutting. ({olive}%0.2f{default} seconds)"
					tchinese = "{lightgreen}{1}{default} 砍斷了 {lightgreen}{3}{default} 的舌頭並救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
					schinese = "{lightgreen}{1}{default} 砍断了 {lightgreen}{3}{default} 的舌头并救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
				}
				TongueShootCut =
				{
					english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from {lightgreen}{3}{default}'s tongue by shooting. ({olive}%0.2f{default} seconds)"
					tchinese = "{lightgreen}{1}{default} 射斷了 {lightgreen}{3}{default} 的舌頭並救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
					schinese = "{lightgreen}{1}{default} 射断了 {lightgreen}{3}{default} 的舌头并救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
				}
				TongueClear =
				{
					english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from {lightgreen}{3}{default}'s tongue. ({olive}%0.2f{default} seconds)"
					tchinese = "{lightgreen}{1}{default} 從 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
					schinese = "{lightgreen}{1}{default} 从 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
				}
				HunterClear =
				{
					english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from {lightgreen}{3}{default}. ({olive}%0.2f{default} seconds)"
					tchinese = "{lightgreen}{1}{default} 從 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
					schinese = "{lightgreen}{1}{default} 从 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
				}
				JockeyClear = 
				{
					english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from {lightgreen}{3}{default}. ({olive}%0.2f{default} seconds)"
					tchinese = "{lightgreen}{1}{default} 從 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
					schinese = "{lightgreen}{1}{default} 从 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
				}
				ChargerClearCarry = 
				{
					english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from the charging {lightgreen}{3}{default}. ({olive}%0.2f{default} seconds)"
					tchinese = "{lightgreen}{1}{default} 從正在衝鋒的 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
					schinese = "{lightgreen}{1}{default} 从正在冲锋的 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
				}
				ChargerClearPummel = 
				{
					english = "{lightgreen}{1}{default} saved {lightgreen}{2}{default} from {lightgreen}{3}{default}. ({olive}%0.2f{default} seconds)"
					tchinese = "{lightgreen}{1}{default} 從 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
					schinese = "{lightgreen}{1}{default} 从 {lightgreen}{3}{default} 的手中救下 {lightgreen}{2}{default} ({olive}%0.2f{default} 秒)"
				}
				DeathChargeCarry = 
				{
					english = "{lightgreen}%s{default} death-charged {lightgreen}%s{default}. (height: {olive}%0.2f{default})"
					tchinese = "{lightgreen}%s{default} 衝鋒帶走了 {lightgreen}%s{default} (高度: {olive}%0.2f{default})"
					schinese = "{lightgreen}%s{default} 冲锋带走了  {lightgreen}%s{default} (高度: {olive}%0.2f{default})"
				}
				DeathChargeCarryDrown = 
				{
					english = "{lightgreen}%s{default} death-charged {lightgreen}%s{default} into the water. (height: {olive}%0.2f{default})"
					tchinese = "{lightgreen}%s{default} 衝鋒帶 {lightgreen}%s{default} 去游泳 (高度: {olive}%0.2f{default})"
					schinese = "{lightgreen}%s{default} 冲锋带  {lightgreen}%s{default} 去游泳 (高度: {olive}%0.2f{default})"
				}
				DeathChargeImpact =
				{
					english = "{lightgreen}%s{default} death-charged {lightgreen}%s{default} by bowling. (height: {olive}%0.2f{default})"
					tchinese = "{lightgreen}%s{default} 衝鋒撞飛了 {lightgreen}%s{default} (高度: {olive}%0.2f{default})"
					schinese = "{lightgreen}%s{default} 冲锋撞飞了  {lightgreen}%s{default} (高度: {olive}%0.2f{default})"
				}
				DeathChargeImpactDrown =
				{
					english = "{lightgreen}%s{default} death-charged {lightgreen}%s{default} into the water by bowling. (height: {olive}%0.2f{default})"
					tchinese = "{lightgreen}%s{default} 衝鋒撞飛 {lightgreen}%s{default} 去游泳 (高度: {olive}%0.2f{default})"
					schinese = "{lightgreen}%s{default} 冲锋撞飞  {lightgreen}%s{default} 去游泳 (高度: {olive}%0.2f{default})"
				}
			}
			
			HelperLib.SaveTable("Translations/SkillDisplayInChat_2", Table);
			
			Table = 
			{
				StopBomerVomit = 
				{
					english = "{lightgreen}%s{default} stopped {lightgreen}%s{default} from vomiting without anyone getting hit. ({olive}%0.2f{default} seconds)"
					tchinese = "{lightgreen}%s{default} 中斷了 {lightgreen}%s{default} 的嘔吐並且沒有人被噴 ({olive}%0.2f{default} 秒)"
					schinese = "{lightgreen}%s{default} 中断了 {lightgreen}%s{default} 的呕吐并且没有人被喷 ({olive}%0.2f{default} 秒)"
				}
				StopSpitterSpit = 
				{
					english = "{lightgreen}%s{default} stopped {lightgreen}%s{default} from spitting. ({olive}%0.2f{default} seconds)"
					tchinese = "{lightgreen}%s{default} 中斷了 {lightgreen}%s{default} 的吐痰 ({olive}%0.2f{default} 秒)"
					schinese = "{lightgreen}%s{default} 中断了 {lightgreen}%s{default} 的吐痰 ({olive}%0.2f{default} 秒)"
				}
				KillRock = 
				{
					english = "{lightgreen}%s{default} skeeted {lightgreen}%s{default}'s rock."
					tchinese = "{lightgreen}%s{default} 打碎了 {lightgreen}%s{default} 的石頭"
					schinese = "{lightgreen}%s{default} 打碎了 {lightgreen}%s{default} 的石头"
				}
				KillRockMelee = 
				{
					english = "{lightgreen}%s{default} melee-skeeted {lightgreen}%s{default}'s rock."
					tchinese = "{lightgreen}%s{default} 砍碎了 {lightgreen}%s{default} 的石頭"
					schinese = "{lightgreen}%s{default} 砍碎了 {lightgreen}%s{default} 的石头"
				}
				CarAlarm =
				{
					english = "{lightgreen}%s{default} triggered a car alarm."
					tchinese = "{lightgreen}%s{default} 觸發了汽車警報"
					schinese = "{lightgreen}%s{default} 触发了汽车警报"
				}
				CarAlarmSmoker =
				{
					english = "{lightgreen}%s{default} dragged {lightgreen}%s{default} away and triggered a car alarm."
					tchinese = "{lightgreen}%s{default} 將 {lightgreen}%s{default} 拉走並觸發了汽車警報"
					schinese = "{lightgreen}%s{default} 将 {lightgreen}%s{default} 拉走并触发了汽车警报"
				}
				CarAlarmHunter =
				{
					english = "{lightgreen}%s{default} pounced {lightgreen}%s{default} and triggered a car alarm."
					tchinese = "{lightgreen}%s{default} 撲到 {lightgreen}%s{default} 並觸發了汽車警報"
					schinese = "{lightgreen}%s{default} 扑到 {lightgreen}%s{default} 并触发了汽车警报"
				}
				CarAlarmJockey =
				{
					english = "{lightgreen}%s{default} rode {lightgreen}%s{default} to trigger a car alarm."
					tchinese = "{lightgreen}%s{default} 騎 {lightgreen}%s{default} 去觸發了汽車警報"
					schinese = "{lightgreen}%s{default} 骑 {lightgreen}%s{default} 去触发了汽车警报"
				}
				CarAlarmCharger =
				{
					english = "{lightgreen}%s{default} carried {lightgreen}%s{default} to trigger a car alarm."
					tchinese = "{lightgreen}%s{default} 攜帶 {lightgreen}%s{default} 去觸發了汽車警報"
					schinese = "{lightgreen}%s{default} 携带 {lightgreen}%s{default} 去触发了汽车警报"
				}
				CarAlarmBoomer =
				{
					english = "{lightgreen}%s{default} triggered a car alarm by killing {lightgreen}%s{default}."
					tchinese = "{lightgreen}%s{default} 殺了 {lightgreen}%s{default} 而觸發了汽車警報"
					schinese = "{lightgreen}%s{default} 杀了 {lightgreen}%s{default} 而触发了汽车警报"
				}
				CarAlarmBomb =
				{
					english = "{lightgreen}%s{default} triggered a car alarm with an explosion."
					tchinese = "{lightgreen}%s{default} 製造爆炸觸發了警報車"
					schinese = "{lightgreen}%s{default} 制造爆炸触发了警报车"
				}
				CarAlarmBullet =
				{
					english = "{lightgreen}%s{default} triggered a car alarm with a gun."
					tchinese = "{lightgreen}%s{default} 射到了警報車"
					schinese = "{lightgreen}%s{default} 射到了警报车"
				}
				CarAlarmMelee =
				{
					english = "{lightgreen}%s{default} triggered a car alarm with a melee."
					tchinese = "{lightgreen}%s{default} 近戰打到了警報車"
					schinese = "{lightgreen}%s{default} 近战打到了警报车"
				}
				CarAlarmShove =
				{
					english = "{lightgreen}%s{default} triggered a car alarm with a shoving."
					tchinese = "{lightgreen}%s{default} 推到了警報車"
					schinese = "{lightgreen}%s{default} 推到了警報車"
				}
				KillWitchInstant =
				{
					english = "{lightgreen}%s{default} insta-killed {lightgreen}Witch{default}."
					tchinese = "{lightgreen}%s{default} 秒殺了 {lightgreen}Witch{default}"
					schinese = "{lightgreen}%s{default} 秒杀了 {lightgreen}Witch{default}"
				}
				KillWitchDraw =
				{
					english = "{lightgreen}%s{default} insta-killed a raging {lightgreen}Witch{default}."
					tchinese = "{lightgreen}%s{default} 秒殺了觸發的 {lightgreen}Witch{default}"
					schinese = "{lightgreen}%s{default} 秒杀了触发的 {lightgreen}Witch{default}"
				}
				KillWitchMeleeOnly =
				{
					english = "{lightgreen}%s{default} killed {lightgreen}Witch{default} by melee only."
					tchinese = "{lightgreen}%s{default} 只用近戰殺了 {lightgreen}Witch{default}"
					schinese = "{lightgreen}%s{default} 只用近战杀了 {lightgreen}Witch{default}"
				}
				BunnyHop =
				{
					english = "{lightgreen}%s{default} got {olive}%d{default} bunnyhops in a row. (top speed: {olive}%0.2f{default})"
					tchinese = "{lightgreen}%s{default} 連跳 {olive}%d{default} 次 (最高速度: {olive}%0.2f{default})"
					schinese = "{lightgreen}%s{default} 连跳 {olive}%d{default} 次 (最高速度: {olive}%0.2f{default})"
				}
				
				Add = 
				{
					english = "{orange}Skill Display{default}: Added your ID to the {orange}%s{default}!"
					tchinese = "{orange}Skill Display{default}: 已加入你的ID到{orange}%s{default}中!"
					schinese = "{orange}Skill Display{default}: 已加入你的ID到{orange}%s{default}中!"
				}
				Remove =
				{
					english = "{orange}Skill Display{default}: Removed your ID from the {orange}%s{default}!"
					tchinese = "{orange}Skill Display{default}: 已從{orange}%s{default}中移除你的ID!"
					schinese = "{orange}Skill Display{default}: 已從{orange}%s{default}中移除你的ID!"
				}
				Blacklist =
				{
					english = "blacklist"
					tchinese = "黑名單"
					schinese = "黑名单"
				}
				Whitelist =
				{
					english = "whitelist"
					tchinese = "白名單"
					schinese = "白名单"
				}
			}
			
			HelperLib.SaveTable("Translations/SkillDisplayInChat_3", Table);
		}
		else 
		{
			foreach(name, lan in Table)
			{
				if (name in Phrases)
				{
					Phrases[name] = {};
					
					foreach(lang, phrase in lan)
					{
						if(phrase && phrase != "")
							Phrases[name][lang] <- phrase;
					}
				}
			}
			
			Table = HelperLib.LoadTable("Translations/SkillDisplayInChat_2");
			
			foreach(name, lan in Table)
			{
				if (name in Phrases)
				{
					Phrases[name] = {};
					
					foreach(lang, phrase in lan)
					{
						if(phrase && phrase != "")
							Phrases[name][lang] <- phrase;
					}
				}
			}
			
			Table = HelperLib.LoadTable("Translations/SkillDisplayInChat_3");
			
			foreach(name, lan in Table)
			{
				if (name in Phrases)
				{
					Phrases[name] = {};
					
					foreach(lang, phrase in lan)
					{
						if(phrase && phrase != "")
							Phrases[name][lang] <- phrase;
					}
				}
			}
		}
		
		foreach(name, lan in Phrases)
		{
			foreach(lang, phrase in lan)
			{
				phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
				phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
				phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
				phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
				if(name != "Blacklist" && name != "Whitelist")
					Phrases[name][lang] = "\x01" + phrase;
			}
		}
		
		delete LoadPhrases;
	}
		
	Settings = 
	{
		BlacklistMode = true
		ShowType = 2147483647
		HeadshotSkeetOnly = false
		HighPounceHeightMin = 200.0
		DeathChargeHeightMin = 200.0
		DeathChargeIncludeIncap = true
		ClearTimeMax = 2.0
		StopTimeMax = 1.0
		BHopTimesMin = 3
		BHopSpeedMin = 300.0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("SkillDisplayInChat/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"BlacklistMode = true"
				"ShowType = 2147483647"
				"HeadshotSkeetOnly = false"
				"HighPounceHeightMin = 200.0"
				"DeathChargeHeightMin = 200.0"
				"DeathChargeIncludeIncap = true"
				"ClearTimeMax = 2.0"
				"StopTimeMax = 1.0"
				"BHopTimesMin = 3"
				"BHopSpeedMin = 300.0"
			]
			HelperLib.SaveTable("SkillDisplayInChat/Settings", {}, Array);
		}
		else 
		{
			foreach(setting, value in Table)
			{
				if (setting in SkillDisplayInChat.Settings)
				{
					if (typeof (value) != "bool")
					{
						if(value < 0)
							value = 0;
					}
					
					SkillDisplayInChat.Settings[setting] = value;
				}
			}
		}
		
		SkillDisplayInChat.Settings.ShowType = SkillDisplayInChat.Settings.ShowType.tointeger();
		
		if (!(SkillDisplayInChat.Settings.ShowType & 1))
			delete EventLib.OnSkeet.Hunter.SkillDisplayInChat;
		if (!(SkillDisplayInChat.Settings.ShowType & 2))
			delete EventLib.OnSkeet.Jockey.SkillDisplayInChat;
		if (!(SkillDisplayInChat.Settings.ShowType & 4))
			delete EventLib.OnDeadstop.Hunter.SkillDisplayInChat;
		if (!(SkillDisplayInChat.Settings.ShowType & 8))
			delete EventLib.OnDeadstop.Jockey.SkillDisplayInChat;
		if (!(SkillDisplayInChat.Settings.ShowType & 16))
			delete EventLib.OnPounce.Hunter.SkillDisplayInChat;
		if (!(SkillDisplayInChat.Settings.ShowType & 32))
			delete EventLib.OnPounce.Jockey.SkillDisplayInChat;
		if (!(SkillDisplayInChat.Settings.ShowType & 64))
			delete EventLib.OnLevel.Charger.SkillDisplayInChat;
		if (!(SkillDisplayInChat.Settings.ShowType & 128))
		{
			delete EventLib.OnTongueRelease.Smoker_SelfShove.SkillDisplayInChat;
			delete EventLib.OnTongueRelease.Smoker_SelfClear.SkillDisplayInChat;
			delete EventLib.OnTongueRelease.Smoker_SelfMeleeCut.SkillDisplayInChat;
		}
		if (!(SkillDisplayInChat.Settings.ShowType & 256))
			delete EventLib.OnHelp.Smoker.SkillDisplayInChat;
		if (!(SkillDisplayInChat.Settings.ShowType & 512))
			delete EventLib.OnHelp.Hunter.SkillDisplayInChat;
		if (!(SkillDisplayInChat.Settings.ShowType & 1024))
			delete EventLib.OnHelp.Jockey.SkillDisplayInChat;
		if (!(SkillDisplayInChat.Settings.ShowType & 2048))
			delete EventLib.OnHelp.Charger.SkillDisplayInChat;
		if (!(SkillDisplayInChat.Settings.ShowType & 4096))
		{
			delete EventLib.OnDeathCharge.Charger_Carry.SkillDisplayInChat;
			delete EventLib.OnDeathCharge.Charger_Impact.SkillDisplayInChat;
		}
		if (!(SkillDisplayInChat.Settings.ShowType & 8192))
			delete EventLib.OnStop.Boomer.SkillDisplayInChat;
		if (!(SkillDisplayInChat.Settings.ShowType & 16384))
			delete EventLib.OnStop.Spitter.SkillDisplayInChat;
		if (!(SkillDisplayInChat.Settings.ShowType & 32768))
			delete EventLib.OnRockKilled.Tank.SkillDisplayInChat;
		if (!(SkillDisplayInChat.Settings.ShowType & 65536))
		{
			delete EventLib.OnTriggerCarAlarm.Smoker.SkillDisplayInChat;
			delete EventLib.OnTriggerCarAlarm.Hunter.SkillDisplayInChat;
			delete EventLib.OnTriggerCarAlarm.Jockey.SkillDisplayInChat;
			delete EventLib.OnTriggerCarAlarm.Charger.SkillDisplayInChat;
			delete EventLib.OnTriggerCarAlarm.Boomer.SkillDisplayInChat;
			delete EventLib.OnTriggerCarAlarm.Bomb.SkillDisplayInChat;
			delete EventLib.OnTriggerCarAlarm.Bullet.SkillDisplayInChat;
			delete EventLib.OnTriggerCarAlarm.Melee.SkillDisplayInChat;
			delete EventLib.OnTriggerCarAlarm.Shove.SkillDisplayInChat;
			delete EventLib.OnTriggerCarAlarm.Other.SkillDisplayInChat;
		}
		if (!(SkillDisplayInChat.Settings.ShowType & 131072))
			delete EventLib.OnWitchDeathEx.Witch.SkillDisplayInChat;
		if (!(SkillDisplayInChat.Settings.ShowType & 262144))
		{
			SkillDisplayInChatEvents.OnGameEvent_player_jump = function(params) {};
			SkillDisplayInChatEvents.OnGameEvent_player_jump_apex = function(params) {};
		}
		
		delete LoadSettings;
	}
	
	PlayerList = {}
	
	function LoadPlayerList()
	{
		local fileContents;
		
		if (SkillDisplayInChat.Settings.BlacklistMode)
			fileContents = FileToString("SkillDisplayInChat/Blacklist.txt");
		else
			fileContents = FileToString("SkillDisplayInChat/Whitelist.txt");
			
		if (fileContents == null)
		{
			StringToFile("SkillDisplayInChat/Blacklist.txt", "\n");
			StringToFile("SkillDisplayInChat/Whitelist.txt", "\n");
			return;
		}
		
		local ListPlayers = split(fileContents, "\r\n");
		
		foreach (Player in ListPlayers)
		{
			if (Player.find("//") != null)
			{
				Player = HelperLib.StringReplace(Player, "//.*", "");
				Player = rstrip(Player);
			}
			if (Player.find("STEAM_0") != null)
				Player = HelperLib.StringReplace(Player, "STEAM_0", "STEAM_1");
			if (Player != "")
				SkillDisplayInChat.PlayerList[Player] <- true;
		}
	}
	
	HopTimes = {}
	HopTopSpeed = {}
	
	CheckHopEnd = function (args)
	{
		if(!args.Player.IsValid())
		{
			SkillDisplayInChat.HopTimes[args.PlayerID] <- 0;
			delete SkillDisplayInChat.HopTimes[args.PlayerID];
			SkillDisplayInChat.HopTopSpeed[args.PlayerID] <- 0;
			delete SkillDisplayInChat.HopTopSpeed[args.PlayerID];
			return false;
		}
		
		local NowOnGround = NetProps.GetPropInt(args.Player, "m_fFlags") & FL_ONGROUND;
		local Vel = args.Player.GetVelocity();
		Vel.z = 0.0;
		Vel = Vel.Length();
		
		if(Vel > SkillDisplayInChat.HopTopSpeed[args.PlayerID])
			SkillDisplayInChat.HopTopSpeed[args.PlayerID] = Vel;
		
		if(args.OnGround && NowOnGround)
		{
			if(SkillDisplayInChat.HopTimes[args.PlayerID] >= SkillDisplayInChat.Settings.BHopTimesMin && SkillDisplayInChat.HopTopSpeed[args.PlayerID] >= SkillDisplayInChat.Settings.BHopSpeedMin)
			{
				local PlayerName = args.Player.GetPlayerName();
				foreach (player in HelperLib.GetHumans())
				{
					if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
						continue;
					if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
						continue;
							
					local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
					local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.BunnyHop, PlayerName, SkillDisplayInChat.HopTimes[args.PlayerID], SkillDisplayInChat.HopTopSpeed[args.PlayerID]);
					
					ClientPrint(player, HUD_PRINTTALK, Text);
				}
			}
			
			SkillDisplayInChat.HopTimes[args.PlayerID] <- 0;
			delete SkillDisplayInChat.HopTimes[args.PlayerID];
			SkillDisplayInChat.HopTopSpeed[args.PlayerID] <- 0;
			delete SkillDisplayInChat.HopTopSpeed[args.PlayerID];
			return false;
		}
		
		args.OnGround = NowOnGround;
		return true;
	}
}

::SkillDisplayInChatEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		SkillDisplayInChat.LoadSettings();
		SkillDisplayInChat.LoadPlayerList();
		SkillDisplayInChat.LoadPhrases();
		
		SkillDisplayInChatEvents.OnGameEvent_round_start_post_nav = function (params) {};
	}
	
	OnGameEvent_player_jump = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local PlayerID = params.userid;
		
		if(PlayerID in SkillDisplayInChat.HopTimes)
			SkillDisplayInChat.HopTimes[PlayerID]++;
		else
		{
			local vel = Player.GetVelocity();
			vel.z = 0.0;
			vel = vel.Length();
			
			if(vel >= 100.0)
			{
				SkillDisplayInChat.HopTimes[PlayerID] <- 1;
				SkillDisplayInChat.HopTopSpeed[PlayerID] <- vel;
				TimerLib.AddTimerByName("SDIC_BHOP" + PlayerID.tostring(), 0.1, SkillDisplayInChat.CheckHopEnd, {Player = Player, PlayerID = PlayerID, OnGround = false}, TIMER_REPEAT|TIMER_NO_REPLACE);
			}
		}
	}
	
	OnGameEvent_player_jump_apex = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local PlayerID = params.userid;
		
		if(PlayerID in SkillDisplayInChat.HopTopSpeed)
		{
			local Vel = Player.GetVelocity();
			Vel.z = 0.0;
			Vel = Vel.Length();
			
			if(Vel > SkillDisplayInChat.HopTopSpeed[PlayerID])
				SkillDisplayInChat.HopTopSpeed[PlayerID] = Vel;
		}
	}
}

__CollectEventCallbacks(::SkillDisplayInChatEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnSkeet::Hunter::SkillDisplayInChat (Player, PlayerID, Attacker, AttackerID, Inflictor, Damage, DamageType, Weapon, HitGroup, AttackersTable)
{
	if(SkillDisplayInChat.Settings.HeadshotSkeetOnly && !(DamageType & DMG_HEADSHOT) && (DamageType & DMG_BULLET))
		return;
	
	local PlayerName = Player.GetPlayerName();
	local AttackerName = Attacker ? Attacker.GetPlayerName() : "Console";
	
	Weapon = Weapon ? Weapon.GetClassname() : null;
	Inflictor = Inflictor ? Inflictor.GetClassname() : null;
	local Type = 0;
	if (DamageType & DMG_SLOWBURN)
		Type = 1;
	else if (DamageType & DMG_BULLET)
	{
		if (Weapon == "weapon_hunting_rifle" || Weapon == "weapon_sniper_military" || Weapon == "weapon_sniper_scout" || Weapon == "weapon_sniper_awp")
			Type = 2;
		else if (Weapon == "weapon_pistol_magnum")
			Type = 3;
		else if (Weapon == "weapon_melee" || Weapon == "weapon_chainsaw")
			Type = 4;
	}
	else if (DamageType & DMG_BLAST)
	{
		if (Inflictor == "grenade_launcher_projectile")
			Type = 5;
	}
	if (!Type && AttackersTable.len() > 1)
		Type = 6;
	
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
				
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = "";
		
		if (Type == 1)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.SkeetHunterMelee, PlayerName, AttackerName);
		else if (Type == 2)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.SkeetHunterSniper, PlayerName, AttackerName);
		else if (Type == 3)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.SkeetHunterMagnum, PlayerName, AttackerName);
		else if (Type == 4)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.SkeetHunterMelee, PlayerName, AttackerName);
		else if (Type == 5)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.SkeetHunterGrenade, PlayerName, AttackerName);
		else if (Type == 6)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.SkeetHunterAssist, PlayerName, AttackerName);
		else
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.SkeetHunter, PlayerName, AttackerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnSkeet::Jockey::SkillDisplayInChat (Player, PlayerID, Attacker, AttackerID, Inflictor, Damage, DamageType, Weapon, HitGroup, AttackersTable)
{
	if(SkillDisplayInChat.Settings.HeadshotSkeetOnly && !(DamageType & DMG_HEADSHOT) && (DamageType & DMG_BULLET))
		return;
		
	local PlayerName = Player.GetPlayerName();
	local AttackerName = Attacker ? Attacker.GetPlayerName() : "Console";
	
	Weapon = Weapon ? Weapon.GetClassname() : null;
	Inflictor = Inflictor ? Inflictor.GetClassname() : null;
	local Type = 0;
	if (DamageType & DMG_SLOWBURN)
		Type = 1;
	else if (DamageType & DMG_BULLET)
	{
		if (Weapon == "weapon_hunting_rifle" || Weapon == "weapon_sniper_military" || Weapon == "weapon_sniper_scout" || Weapon == "weapon_sniper_awp")
			Type = 2;
		else if (Weapon == "weapon_pistol_magnum")
			Type = 3;
		else if (Weapon == "weapon_melee" || Weapon == "weapon_chainsaw")
			Type = 4;
	}
	else if (DamageType & DMG_BLAST)
	{
		if (Inflictor == "grenade_launcher_projectile")
			Type = 5;
	}
	if (!Type && AttackersTable.len() > 1)
		Type = 6;
	
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
				
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = "";
		
		if (Type == 1)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.SkeetJockeyMelee, PlayerName, AttackerName);
		else if (Type == 2)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.SkeetJockeySniper, PlayerName, AttackerName);
		else if (Type == 3)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.SkeetJockeyMagnum, PlayerName, AttackerName);
		else if (Type == 4)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.SkeetJockeyMelee, PlayerName, AttackerName);
		else if (Type == 5)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.SkeetJockeyGrenade, PlayerName, AttackerName);
		else if (Type == 6)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.SkeetJockeyAssist, PlayerName, AttackerName);
		else 
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.SkeetJockey, PlayerName, AttackerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}

function EventLib::OnDeadstop::Hunter::SkillDisplayInChat (Player, PlayerID, Attacker, AttackerID)
{
	local PlayerName = Player.GetPlayerName();
	local AttackerName = Attacker ? Attacker.GetPlayerName() : "Console";
		
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
				
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.DeadstopHunter, AttackerName, PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnDeadstop::Jockey::SkillDisplayInChat (Player, PlayerID, Attacker, AttackerID)
{
	local PlayerName = Player.GetPlayerName();
	local AttackerName = Attacker ? Attacker.GetPlayerName() : "Console";
		
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
				
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.DeadstopJockey, AttackerName, PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}

function EventLib::OnPounce::Hunter::SkillDisplayInChat (Player, PlayerID, Victim, VictimID, StartPosition, PouncePosition, Damage)
{
	local Dist;
	Dist = StartPosition.z - PouncePosition.z;
	if(Dist < SkillDisplayInChat.Settings.HighPounceHeightMin)
		return;
	
	Damage = Damage.tointeger();
	local PlayerName = Victim.GetPlayerName();
	local AttackerName = Player.GetPlayerName();
		
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
				
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = "";
		
		if (Damage)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.HighPounceHunter, AttackerName, PlayerName, Damage, Dist);
		else
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.HighPounceHunterNoDmg, AttackerName, PlayerName, Dist);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnPounce::Jockey::SkillDisplayInChat (Player, PlayerID, Victim, VictimID, StartPosition, PouncePosition, Damage)
{
	local Dist;
	Dist = StartPosition.z - PouncePosition.z;
	if(Dist < SkillDisplayInChat.Settings.HighPounceHeightMin)
		return;
		
	Damage = Damage.tointeger();
	local PlayerName = Victim.GetPlayerName();
	local AttackerName = Player.GetPlayerName();
		
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
				
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = "";
		
		if (Damage)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.HighPounceJockey, AttackerName, PlayerName, Damage, Dist);
		else
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.HighPounceJockeyNoDmg, AttackerName, PlayerName, Dist);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}

function EventLib::OnLevel::Charger::SkillDisplayInChat (Player, PlayerID, Attacker, AttackerID, Inflictor, Damage, DamageType, Weapon, HitGroup, AttackersTable)
{
	local PlayerName = Player.GetPlayerName();
	local AttackerName = Attacker ? Attacker.GetPlayerName() : "Console";
	local Type = 0;
	
	if(DamageType & DMG_HEADSHOT || Damage >= Player.GetMaxHealth())
	{
		Type = 1;
		local dmg = 0;
		foreach(id, damage in AttackersTable)
		{
			if (AttackerID == id)
				continue;
			dmg += damage;
		}
		
		if(dmg >= 100) // 600/2*5.2/3 = 520, means the assist damage should lower than 80 → select 100.
			Type = 2;
	}
	else if (AttackersTable.len() > 1)
		Type = 2;
	
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
				
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = "";
		
		if (Type == 1)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.LevelChargerFully, AttackerName, PlayerName);
		else if (Type == 2)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.LevelChargerAssist, AttackerName, PlayerName);
		else
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.LevelCharger, AttackerName, PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnTongueRelease::Smoker_SelfShove::SkillDisplayInChat (Smoker, SmokerID, Attacker, AttackerID, IsChoking)
{
	local PlayerName = Smoker.GetPlayerName();
	local AttackerName = Attacker.GetPlayerName();
		
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
				
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.TongueSelfShove, AttackerName, PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnTongueRelease::Smoker_SelfClear::SkillDisplayInChat (Smoker, SmokerID, Attacker, AttackerID, IsChoking)
{
	local PlayerName = Smoker.GetPlayerName();
	local AttackerName = Attacker.GetPlayerName();
		
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
				
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.TongueSelfClear, AttackerName, PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnTongueRelease::Smoker_SelfMeleeCut::SkillDisplayInChat (Smoker, SmokerID, Attacker, AttackerID, IsChainsaw)
{
	local PlayerName = Smoker.GetPlayerName();
	local AttackerName = Attacker.GetPlayerName();
		
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
				
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.TongueSelfMeleeCut, AttackerName, PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnHelp::Smoker::SkillDisplayInChat (Player, PlayerID, Victim, VictimID, Helper, HelperID, Duration, Type)
{
	if(Duration > SkillDisplayInChat.Settings.ClearTimeMax)
		return;
	
	local PlayerName = Player.GetPlayerName();
	local VictimName = Victim.GetPlayerName();
	local HelperName = Helper ? Helper.GetPlayerName() : "Console";
		
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
				
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = "";
		
		if(Type == 0)
		{
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.TongueShoved, Duration);
			
			Text = HelperLib.StringReplace(Text, "{1}", HelperName);
			Text = HelperLib.StringReplace(Text, "{2}", VictimName);
			Text = HelperLib.StringReplace(Text, "{3}", PlayerName);
			Text = HelperLib.StringReplace(Text, "{4}", PlayerName);
		}
		else if (Type == 1)
		{
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.TongueShovedByTeam, Duration);
			
			Text = HelperLib.StringReplace(Text, "{1}", HelperName);
			Text = HelperLib.StringReplace(Text, "{2}", VictimName);
			Text = HelperLib.StringReplace(Text, "{3}", PlayerName);
			Text = HelperLib.StringReplace(Text, "{4}", VictimName);
		}
		else if (Type == 2)
		{
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.TongueClear, Duration);
			
			Text = HelperLib.StringReplace(Text, "{1}", HelperName);
			Text = HelperLib.StringReplace(Text, "{2}", VictimName);
			Text = HelperLib.StringReplace(Text, "{3}", PlayerName);
		}
		else if (Type == 3)
		{
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.TongueMeleeCut, Duration);
			
			Text = HelperLib.StringReplace(Text, "{1}", HelperName);
			Text = HelperLib.StringReplace(Text, "{2}", VictimName);
			Text = HelperLib.StringReplace(Text, "{3}", PlayerName);
		}
		else if (Type == 4)
		{
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.TongueShootCut, Duration);
			
			Text = HelperLib.StringReplace(Text, "{1}", HelperName);
			Text = HelperLib.StringReplace(Text, "{2}", VictimName);
			Text = HelperLib.StringReplace(Text, "{3}", PlayerName);
		}
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnHelp::Hunter::SkillDisplayInChat (Player, PlayerID, Victim, VictimID, Helper, HelperID, Duration)
{
	if(Duration > SkillDisplayInChat.Settings.ClearTimeMax)
		return;
		
	local PlayerName = Player.GetPlayerName();
	local VictimName = Victim.GetPlayerName();
	local HelperName = Helper ? Helper.GetPlayerName() : "Console";
		
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
				
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.HunterClear, Duration);
		
		Text = HelperLib.StringReplace(Text, "{1}", HelperName);
		Text = HelperLib.StringReplace(Text, "{2}", VictimName);
		Text = HelperLib.StringReplace(Text, "{3}", PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnHelp::Jockey::SkillDisplayInChat (Player, PlayerID, Victim, VictimID, Helper, HelperID, Duration)
{
	if(Duration > SkillDisplayInChat.Settings.ClearTimeMax)
		return;
		
	if(Player.IsHangingFromLedge() || Player.IsIncapacitated())
		return;
	
	local PlayerName = Player.GetPlayerName();
	local VictimName = Victim.GetPlayerName();
	local HelperName = Helper ? Helper.GetPlayerName() : "Console";
	
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
				
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.JockeyClear, Duration);
		
		Text = HelperLib.StringReplace(Text, "{1}", HelperName);
		Text = HelperLib.StringReplace(Text, "{2}", VictimName);
		Text = HelperLib.StringReplace(Text, "{3}", PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnHelp::Charger::SkillDisplayInChat (Player, PlayerID, Victim, VictimID, Helper, HelperID, Duration, IsCarrying)
{
	if(Victim == Helper)
	{
		local ActiveWeapon = Victim.GetActiveWeapon();
		if(ActiveWeapon)
		{
			if(ActiveWeapon.GetClassname() == "weapon_melee")
				return;
		}
	}
	
	if(Duration > SkillDisplayInChat.Settings.ClearTimeMax)
		return;
	
	if(Player.IsDead() || Player.IsDying())
		return;
		
	local PlayerName = Player.GetPlayerName();
	local VictimName = Victim.GetPlayerName();
	local HelperName = Helper ? Helper.GetPlayerName() : "Console";
		
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
				
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = "";
		
		if(IsCarrying)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.ChargerClearCarry, Duration);
		else
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.ChargerClearPummel, Duration);
		
		Text = HelperLib.StringReplace(Text, "{1}", HelperName);
		Text = HelperLib.StringReplace(Text, "{2}", VictimName);
		Text = HelperLib.StringReplace(Text, "{3}", PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnDeathCharge::Charger_Carry::SkillDisplayInChat (Player, PlayerID, Victim, VictimID, StartPosition, EndPosition, DamageType, IsIncapped)
{
	if(!SkillDisplayInChat.Settings.DeathChargeIncludeIncap && IsIncapped && !(DamageType & DMG_DROWN))
		return;
	
	local Dist = StartPosition.z - EndPosition.z;
	if(!(DamageType & DMG_DROWN) && Dist < SkillDisplayInChat.Settings.DeathChargeHeightMin)
		return;
		
	local PlayerName = Player.GetPlayerName();
	local VictimName = Victim.GetPlayerName();
		
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
				
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = "";
		
		if(DamageType & DMG_DROWN)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.DeathChargeCarryDrown, PlayerName, VictimName, Dist);
		else
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.DeathChargeCarry, PlayerName, VictimName, Dist);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnDeathCharge::Charger_Impact::SkillDisplayInChat (Player, PlayerID, Victim, VictimID, HighestPosition, LowestPosition, DamageType, IsIncapped)
{
	if(!SkillDisplayInChat.Settings.DeathChargeIncludeIncap && IsIncapped && !(DamageType & DMG_DROWN))
		return;
		
	local Dist = HighestPosition.z - LowestPosition.z;
	if(!(DamageType & DMG_DROWN) && Dist < SkillDisplayInChat.Settings.DeathChargeHeightMin)
		return;
		
	local PlayerName = Player ? Player.GetPlayerName() : "Charger";
	local VictimName = Victim.GetPlayerName();
	
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
				
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = "";
		
		if(DamageType & DMG_DROWN)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.DeathChargeImpactDrown, PlayerName, VictimName, Dist);
		else
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.DeathChargeImpact, PlayerName, VictimName, Dist);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}

function EventLib::OnStop::Boomer::SkillDisplayInChat (Player, PlayerID, Attacker, AttackerID, Duration, VomitAmount)
{
	if(Duration > SkillDisplayInChat.Settings.StopTimeMax)
		return;
		
	local PlayerName = Player.GetPlayerName();
	local AttackerName = Attacker ? Attacker.GetPlayerName() : "Console";
	
	if (!VomitAmount)
	{
		foreach (player in HelperLib.GetHumans())
		{
			if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
				continue;
			if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
				continue;
				
			local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
			local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.StopBomerVomit, AttackerName, PlayerName, Duration);
			
			ClientPrint(player, HUD_PRINTTALK, Text);
		}
	}
}

function EventLib::OnStop::Spitter::SkillDisplayInChat (Player, PlayerID, Attacker, AttackerID, Duration, HasSpitted)
{
	if(Duration > SkillDisplayInChat.Settings.StopTimeMax)
		return;
		
	local PlayerName = Player.GetPlayerName();
	local AttackerName = Attacker ? Attacker.GetPlayerName() : "Console";
	
	if (!HasSpitted)
	{
		foreach (player in HelperLib.GetHumans())
		{
			if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
				continue;
			if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
				continue;
			
			local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
			local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.StopSpitterSpit, AttackerName, PlayerName, Duration);
			
			ClientPrint(player, HUD_PRINTTALK, Text);
		}
	}
}

function EventLib::OnRockKilled::Tank::SkillDisplayInChat (Player, PlayerID, Rock, Tank, DamageType, Weapon)
{
	local PlayerName = Tank ? Tank.GetPlayerName() : "Tank";
	local AttackerName = Player.GetPlayerName();
	
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = "";
		
		if(DamageType & DMG_SLOWBURN)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.KillRockMelee, AttackerName, PlayerName);
		else
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.KillRock, AttackerName, PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}

function EventLib::OnTriggerCarAlarm::Smoker::SkillDisplayInChat (Player, PlayerID, Attacker, AttackerID)
{
	local PlayerName = Player.GetPlayerName();
	local AttackerName = Attacker.GetPlayerName();
	
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.CarAlarmSmoker, AttackerName, PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnTriggerCarAlarm::Hunter::SkillDisplayInChat (Player, PlayerID, Attacker, AttackerID)
{
	local PlayerName = Player.GetPlayerName();
	local AttackerName = Attacker.GetPlayerName();
	
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.CarAlarmHunter, AttackerName, PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnTriggerCarAlarm::Jockey::SkillDisplayInChat (Player, PlayerID, Attacker, AttackerID)
{
	local PlayerName = Player.GetPlayerName();
	local AttackerName = Attacker.GetPlayerName();
	
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.CarAlarmJockey, AttackerName, PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnTriggerCarAlarm::Charger::SkillDisplayInChat (Player, PlayerID, Attacker, AttackerID)
{
	local PlayerName = Player.GetPlayerName();
	local AttackerName = Attacker.GetPlayerName();
	
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.CarAlarmCharger, AttackerName, PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnTriggerCarAlarm::Boomer::SkillDisplayInChat (Player, PlayerID, Inflictor, InflictorIndex, Weapon, DamageType)
{
	local PlayerName = Player.GetPlayerName();
	local InflictorName = Inflictor.GetPlayerName();
	
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.CarAlarmBoomer, PlayerName, InflictorName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnTriggerCarAlarm::Bomb::SkillDisplayInChat (Player, PlayerID, Inflictor, InflictorIndex, Weapon, DamageType)
{
	local PlayerName = Player.GetPlayerName();
	
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.CarAlarmBomb, PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnTriggerCarAlarm::Bullet::SkillDisplayInChat(Player, PlayerID, Inflictor, InflictorIndex, Weapon, DamageType)
{
	local PlayerName = Player.GetPlayerName();
	
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.CarAlarmBullet, PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnTriggerCarAlarm::Melee::SkillDisplayInChat (Player, PlayerID, Inflictor, InflictorIndex, Weapon, DamageType)
{
	local PlayerName = Player.GetPlayerName();
	
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.CarAlarmMelee, PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnTriggerCarAlarm::Shove::SkillDisplayInChat (Player, PlayerID, Inflictor, InflictorIndex, Weapon, DamageType)
{
	local PlayerName = Player.GetPlayerName();
	
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.CarAlarmShove, PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}
function EventLib::OnTriggerCarAlarm::Other::SkillDisplayInChat (Player, PlayerID, Inflictor, InflictorIndex, Weapon, DamageType)
{
	local PlayerName = Player.GetPlayerName();
	
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.CarAlarm, PlayerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}

function EventLib::OnWitchDeathEx::Witch::SkillDisplayInChat (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, HitGroup, IsSolo, IsMeleeOnly, IsInstaKill, IsDrawKill)
{	
	if (!AttackerPlayer)
		return;
		
	local Type = 0;
	
	if(IsDrawKill)
		Type = 1;
	else if (IsSolo)
	{
		if(IsMeleeOnly)
			Type = 2;
		else if (IsInstaKill)
			Type = 3;
	}
	
	if(!Type)
		return;
		
	local AttackerName = AttackerPlayer.GetPlayerName();
	
	foreach (player in HelperLib.GetHumans())
	{
		if (SkillDisplayInChat.Settings.BlacklistMode && HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		if (!SkillDisplayInChat.Settings.BlacklistMode && !HelperLib.IsIDInList(player, SkillDisplayInChat.PlayerList))
			continue;
		
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local Text = "";
		
		if (Type == 1)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.KillWitchDraw, AttackerName);
		else if (Type == 2)
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.KillWitchMeleeOnly, AttackerName);
		else
			Text = PrintLib.FormatPhrase(UserLan, SkillDisplayInChat.Phrases.KillWitchInstant, AttackerName);
		
		ClientPrint(player, HUD_PRINTTALK, Text);
	}
}

function EventLib::OnChatTriggers::Player::SkillDisplayInChat (Player, PlayerID, args, length, text)
{
	if (args[0].tolower() == "skill")
	{
		local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
		local steamid = Player.GetNetworkIDString();
		local fileContents;
		local Text;
		local mode;
		
		if (SkillDisplayInChat.Settings.BlacklistMode)
		{
			fileContents = FileToString("SkillDisplayInChat/Blacklist.txt");
			if (UserLan in SkillDisplayInChat.Phrases.Blacklist)
				mode = SkillDisplayInChat.Phrases.Blacklist[UserLan];
			else 
				mode = SkillDisplayInChat.Phrases.Blacklist.english;
		}
		else
		{
			fileContents = FileToString("SkillDisplayInChat/Whitelist.txt");
			if (UserLan in SkillDisplayInChat.Phrases.Whitelist)
				mode = SkillDisplayInChat.Phrases.Whitelist[UserLan];
			else 
				mode = SkillDisplayInChat.Phrases.Whitelist.english;
		}
		
		if (HelperLib.IsIDInList(Player, SkillDisplayInChat.PlayerList))
		{
			local ListPlayers = split(fileContents, "\r\n");
			local newfileContents = null;
			
			foreach (player in ListPlayers)
			{
				if (player == "\n" || player.find(steamid) != null)
					continue;
				if (newfileContents == null)
					newfileContents = player;
				else
					newfileContents += "\n" + player;
			}
			
			fileContents = newfileContents;
			
			PrintLib.TPrintToChatEx(0.1, Player, SkillDisplayInChat.Phrases.Remove, mode);
		}
		else
		{
			if (fileContents == null || fileContents == "\n")
				fileContents = steamid + " //" + Player.GetPlayerName();
			else
				fileContents += "\n" + steamid + " //" + Player.GetPlayerName();
				
			PrintLib.TPrintToChatEx(0.1, Player, SkillDisplayInChat.Phrases.Add, mode);
		}
		
		if (fileContents != null)
		{
			if (SkillDisplayInChat.Settings.BlacklistMode)
				StringToFile("SkillDisplayInChat/Blacklist.txt", fileContents);
			else
				StringToFile("SkillDisplayInChat/Whitelist.txt", fileContents);
		}
		else 
		{
			if (SkillDisplayInChat.Settings.BlacklistMode)
				StringToFile("SkillDisplayInChat/Blacklist.txt", "\n");
			else
				StringToFile("SkillDisplayInChat/Whitelist.txt", "\n");
		}
		
		SkillDisplayInChat.PlayerList <- {};
		SkillDisplayInChat.LoadPlayerList();
	}
}