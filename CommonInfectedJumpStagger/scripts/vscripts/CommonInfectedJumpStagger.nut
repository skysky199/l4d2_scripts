/*
	Common Infected Jump Stagger by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
//IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnInfectedSpawned");

::CommonInfectedJumpStagger <-
{
	Settings = 
	{
		Threshold = 300.0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("CommonInfectedJumpStagger/Settings");
		
		if (Table == null)
		{
			local Array =
			[
				"Threshold = 300.0"
			]
			HelperLib.SaveTable("CommonInfectedJumpStagger/Settings", {}, Array);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in CommonInfectedJumpStagger.Settings)
				{
					CommonInfectedJumpStagger.Settings[setting] = val;
				}
			}
		}
		
		CommonInfectedJumpStagger.Settings.Threshold = CommonInfectedJumpStagger.Settings.Threshold.tofloat();
		
		delete LoadSettings;
	}
	
	DummyEnt = Entities.FindByName(null, "DummyEntityForStumble")
}

::CommonInfectedJumpStaggerEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{	
		CommonInfectedJumpStagger.LoadSettings();
		
		CommonInfectedJumpStaggerEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
}

__CollectEventCallbacks(::CommonInfectedJumpStaggerEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnInfectedSpawned.Scanner.CommonInfectedJumpStagger <- function(Entity, EntityIndex, Gender)
{
	if(Entity.ValidateScriptScope())
	{
		local scope = Entity.GetScriptScope();
		
		scope.CommonInfectedJumpStagger_Data <- {isonground = true, highest = 0.0, threshold = this.Settings.Threshold, dummy_ent = this.DummyEnt};
		scope.CommonInfectedJumpStagger_CheckOnGround <- function(Data)
		{
			if(NetProps.GetPropInt(self, "m_lifeState") != 0)
				return;
				
			local IsOnGround = NetProps.GetPropInt(self, "m_fFlags") & FL_ONGROUND;
			local IsOnGroundLast = Data.isonground;
			
			if(IsOnGround && !IsOnGroundLast)
			{
				local highest = Data.highest;
				local height = self.GetOrigin().z;
				if((highest - height) > Data.threshold)
				{
					CommandABot({bot = self, cmd = BOT_CMD_RESET});
					
					if(Data.dummy_ent && Data.dummy_ent.IsValid())
					{
					}
					else if((Data.dummy_ent = Entities.FindByName(null, "DummyEntityForStumble")) == null)
					{
						Data.dummy_ent = SpawnEntityFromTable("info_target", {targetname = "DummyEntityForStumble"});
						::CommonInfectedJumpStagger.DummyEnt = Data.dummy_ent;
					}
					
					DoEntFire("!self", "RunScriptCode", @"
					activator.SetOrigin(self.GetOrigin() - self.GetForwardVector());
					self.TakeDamage(0.001, DMG_STUMBLE, activator);
					", 0.1, Data.dummy_ent, self);
				}
				
				Data.highest = 0.0;
			}
			else if(!IsOnGround)
			{
				local height = self.GetOrigin().z;
				if(IsOnGroundLast || height > Data.highest)
					Data.highest = height;
			}
			
			Data.isonground = IsOnGround;
			
			DoEntFire("!self", "RunScriptCode", "this.CommonInfectedJumpStagger_CheckOnGround(this.CommonInfectedJumpStagger_Data)", 0.1, null, self);
		};
		
		DoEntFire("!self", "RunScriptCode", "this.CommonInfectedJumpStagger_CheckOnGround(this.CommonInfectedJumpStagger_Data)", 0.1, null, Entity);
	}
}.bindenv(::CommonInfectedJumpStagger)

if(!(CommonInfectedJumpStagger.DummyEnt && CommonInfectedJumpStagger.DummyEnt.IsValid()))
{
	CommonInfectedJumpStagger.DummyEnt = SpawnEntityFromTable("info_target", {targetname = "DummyEntityForStumble", origin = Vector(0.0,0.0,0.0)});
}