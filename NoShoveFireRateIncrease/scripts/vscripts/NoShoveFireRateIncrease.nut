/*
	No Shove Fire Rate Increase by skysky199 (STEAM_1:0:56199937)
*/

::NoShoveFireRateIncrease <-
{
	CheckShove = function(Weapon, NextPrimaryAttack)
	{
		local GameTime = Time();
		
		local Player = Weapon.GetOwnerEntity();
		if(!Player)
			return;
		if(Player.GetActiveWeapon() != Weapon)
			return;
		
		if(Player.GetButtonMask() & 2048) //IN_ATTACK2
		{
			local NextSecondaryAttack = NetProps.GetPropFloat(Weapon, "m_flNextSecondaryAttack");
			local NextTime = NextSecondaryAttack - GameTime;
			
			if(NextTime > 0.005)//Avoid floating-point errors
			{
				if(NextPrimaryAttack > NextSecondaryAttack)
				{
					NetProps.SetPropFloat(Weapon, "m_flNextPrimaryAttack", NextPrimaryAttack);
					
					local ViewModel = NetProps.GetPropEntity(Player, "m_hViewModel");
					if(ViewModel)
						NetProps.SetPropInt(ViewModel, "m_nLayer", 0);
				}
			}
		}
		
		if(GameTime < NextPrimaryAttack)
			DoEntFire("!self", "RunScriptCode", "::NoShoveFireRateIncrease.CheckShove(self, this.NoShoveFireRateIncrease_NextPrimaryAttack)", 0.01, null, Weapon);
	}
}

::NoShoveFireRateIncreaseEvents <-
{
	OnGameEvent_weapon_fire = function (params)
	{
		switch(params.weaponid)
		{
			case 3://pump shotgun
			case 8://shotgun chrome
			{
				local Player = GetPlayerFromUserID(params.userid);
				if(!Player)
					return;
				if(IsPlayerABot(Player))
					return;
				
				local Weapon = Player.GetActiveWeapon();
				if(!Weapon)
					return;
				if(!Weapon.ValidateScriptScope())
					return;
				
				local Sequence = Weapon.LookupSequence("fire_layer");
				local Duration;
				if(Sequence <= 0)
				{
					Duration = 1.1;
				}
				else
				{
					Duration = Weapon.GetSequenceDuration(Sequence);
					if(Duration < 0.0)
						Duration = 1.1;
				}
				
				Weapon.GetScriptScope().NoShoveFireRateIncrease_NextPrimaryAttack <- Time() + Duration;
				
				DoEntFire("!self", "RunScriptCode", "::NoShoveFireRateIncrease.CheckShove(self, this.NoShoveFireRateIncrease_NextPrimaryAttack)", 0.01, null, Weapon);
				
				break;
			}
			case 35://awp
			{
				local Player = GetPlayerFromUserID(params.userid);
				if(!Player)
					return;
				if(IsPlayerABot(Player))
					return;
				
				local Weapon = Player.GetActiveWeapon();
				if(!Weapon)
					return;
				if(!Weapon.ValidateScriptScope())
					return;
				
				local Sequence = Weapon.LookupSequence("awm_fire_layer");
				local Duration;
				if(Sequence <= 0)
				{
					Duration = 0.85;
				}
				else
				{
					Duration = Weapon.GetSequenceDuration(Sequence);
					if(Duration < 0.0)
						Duration = 0.85;
					else
						Duration -= 0.25;
				}
				
				Weapon.GetScriptScope().NoShoveFireRateIncrease_NextPrimaryAttack <- Time() + Duration;
				
				DoEntFire("!self", "RunScriptCode", "::NoShoveFireRateIncrease.CheckShove(self, this.NoShoveFireRateIncrease_NextPrimaryAttack)", 0.01, null, Weapon);
				
				break;
			}
			case 36://scout
			{
				local Player = GetPlayerFromUserID(params.userid);
				if(!Player)
					return;
				if(IsPlayerABot(Player))
					return;
				
				local Weapon = Player.GetActiveWeapon();
				if(!Weapon)
					return;
				if(!Weapon.ValidateScriptScope())
					return;
				
				local Sequence = Weapon.LookupSequence("shoot_layer");
				local Duration;
				if(Sequence <= 0)
				{
					Duration = 0.6;
				}
				else
				{
					Duration = Weapon.GetSequenceDuration(Sequence);
					if(Duration < 0.0)
						Duration = 0.6;
					else
						Duration -= 0.5;
				}
				
				Weapon.GetScriptScope().NoShoveFireRateIncrease_NextPrimaryAttack <- Time() + Duration;
				
				DoEntFire("!self", "RunScriptCode", "::NoShoveFireRateIncrease.CheckShove(self, this.NoShoveFireRateIncrease_NextPrimaryAttack)", 0.01, null, Weapon);
				
				break;
			}
		}
	}
}

__CollectEventCallbacks(::NoShoveFireRateIncreaseEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);