/*
	Disable Auto Reload - Sound by skysky199 (STEAM_1:0:56199937)
*/

if(!("DisableAutoReload" in getroottable()))
	return;

IncludeScript("HelperLib/HelperLib");
//IncludeScript("TimerLib/TimerLib");

::DisableAutoReloadSound <-
{
	Settings = 
	{
		Sound = "weapons/clipempty_pistol.wav"
		Interval = 0.2
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("DisableAutoReloadSound/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Sound = \"weapons/clipempty_pistol.wav\""
				"Interval = 0.2"
			]
			HelperLib.SaveTable("DisableAutoReloadSound/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in DisableAutoReloadSound.Settings)
				{
					DisableAutoReloadSound.Settings[name] = val;
				}
			}
		}
		
		DisableAutoReloadSound.Settings.Sound = DisableAutoReloadSound.Settings.Sound.tostring();
		if(DisableAutoReloadSound.Settings.Sound == null)
			DisableAutoReloadSound.Settings.Sound = "";
		
		DisableAutoReloadSound.Settings.Interval = DisableAutoReloadSound.Settings.Interval.tofloat();
		if(DisableAutoReloadSound.Settings.Interval < 0.0)
			DisableAutoReloadSound.Settings.Interval = 0.0;
		
		delete LoadSettings;
	}
	
	Survivors = {}
	UpdateSurvivors = function()
	{
		local player = null;
		local table = clone(this.Survivors);
		foreach(userid, cooldown in table)
		{
			player = GetPlayerFromUserID(userid);
			if(!player)
				delete this.Survivors[id];
			else if(!player.IsSurvivor())
				delete this.Survivors[id];
		}
		
		player = null;
		local id = 0;
		while(player = Entities.FindByClassname(player, "player"))
		{
			id = player.GetPlayerUserId();
			if(!this.Survivors.rawin(id) && player.IsSurvivor() && !IsPlayerABot(player))
				this.Survivors[player.GetPlayerUserId()] <- 0.0;
		}
	}
	
	CheckClip = function(world)
	{
		local weapon;
		local player;
		local GameTime = Time();
		
		foreach(id, cooldown in this.Survivors)
		{
			player = GetPlayerFromUserID(id);
			if(!player)
				continue;
			if(!player.IsSurvivor())
				continue;
			
			weapon = player.GetActiveWeapon();
			if(!weapon)
				continue;
			
			if(!(player.GetButtonMask() & IN_ATTACK))
			{
				this.Survivors[id] = 0.0;
				continue;
			}
			
			if(cooldown - GameTime > 0.0)
				continue;
			
			
			if(this.LockedWeapons.find(weapon) != null)
			{
				EmitSoundOn(this.Settings.Sound, player);
				this.Survivors[id] = GameTime + this.Settings.Interval;
			}
		}
		
		DoEntFire("!self", "RunScriptCode", "::DisableAutoReloadSound.CheckClip(self)", 0.01, null, world);
	}
	
	LockedWeapons = []
}

::DisableAutoReloadSoundEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		DisableAutoReloadSound.LoadSettings();
	
		if(DisableAutoReloadSound.Settings.Sound == "")
		{
			delete ::DisableAutoReloadSound;
			delete ::DisableAutoReloadSoundEvents;
			return;
		}
		
		DisableAutoReloadSound.LockedWeapons = ::DisableAutoReload.LockedWeapons;
		
		if(DisableAutoReloadSound.Settings.Interval == 0.0)
		{
			DisableAutoReloadSound.CheckClip = function(world)
			{
				local weapon;
				local player;
				foreach(id, cooldown in this.Survivors)
				{
					player = GetPlayerFromUserID(id);
					if(!player)
						continue;
					if(!player.IsSurvivor())
						continue;
					
					weapon = player.GetActiveWeapon();
					if(!weapon)
						continue;
					
					if(!(player.GetButtonMask() & IN_ATTACK))
						continue;
					
					if(this.LockedWeapons.find(weapon) != null)
						EmitSoundOn(this.Settings.Sound, player);
				}
				
				DoEntFire("!self", "RunScriptCode", "::DisableAutoReloadSound.CheckClip(self)", 0.01, null, world);
			}
		}
		
		if(!IsSoundPrecached(DisableAutoReloadSound.Settings.Sound))
			PrecacheSound(DisableAutoReloadSound.Settings.Sound);
		
		foreach(player in HelperLib.GetPlayers())
		{
			player.PrecacheScriptSound(DisableAutoReloadSound.Settings.Sound);
		}
		
		DoEntFire("!self", "RunScriptCode", "::DisableAutoReloadSound.UpdateSurvivors()", 1.0, null, Entities.First());
		DoEntFire("!self", "RunScriptCode", "::DisableAutoReloadSound.CheckClip(self)", 0.01, null, Entities.First());
		
		DisableAutoReloadSoundEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_team = function (params)
	{
		if(params.isbot)
			return;
			
		DoEntFire("!self", "RunScriptCode", "::DisableAutoReloadSound.UpdateSurvivors()", 0.01, null, Entities.First());
	}
}

__CollectEventCallbacks(::DisableAutoReloadSoundEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);