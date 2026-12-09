/*
	Dimensional Defib by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnPlayerRunCmd");

function EventLib::OnPlayerRunCmd::Scanner::DimensionalDefib (Player, PlayerID, Button)
{
	if(Button & IN_ATTACK)
	{
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		if(Weapon.GetClassname() != "weapon_defibrillator")
			return;
		
		if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND && NetProps.GetPropInt(Player, "m_iCurrentUseAction") == UseAction_None && (NetProps.GetPropFloat(Weapon, "m_flNextPrimaryAttack") - Time()) <= 0.0)
		{
			local Deads = HelperLib.GetEntities("survivor_death_model");
			local len = Deads.len();
			if(len <= 0)
				return;
			
			local DeathModel = Deads[RandomInt(0, len-1)];
			local startpos = Player.EyePosition();
			local TraceTable = 
			{
				start = startpos
				end = startpos + Player.EyeAngles().Forward().Scale(25.0)
				ignore = Player
			}
			if (!TraceLine(TraceTable))
				return;
			
			local pos = DeathModel.GetOrigin();
			DeathModel.SetOrigin(TraceTable.pos);
			NetProps.SetPropInt(DeathModel, "m_nRenderMode", RENDER_NONE);
			
			DoEntFire("!self", "RunScriptCode", format(@"
			self.SetOrigin(Vector(%f, %f, %f));
			NetProps.SetPropInt(self, ""m_nRenderMode"", RENDER_NORMAL);
			", pos.x, pos.y, pos.z), 0.01, null, DeathModel);
		}
		else
		{
			TimerLib.AddTimer(0.1, function()
			{
				if(Player.IsValid() && Player.GetButtonMask() & IN_ATTACK)
					EventLib.OnPlayerRunCmd.Scanner.DimensionalDefib(Player, PlayerID, IN_ATTACK)
			});
		}
	}
}