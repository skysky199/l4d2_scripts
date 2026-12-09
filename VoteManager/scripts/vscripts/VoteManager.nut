/*
	Vote Manager by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnJoined");

/*
Vote types:
	ChangeDifficulty = 0
	RestartGame = 1
	Kick = 2
	ChangeMission = 3
	ReturnToLobby = 4
	ChangeChapter = 5
	ChangeAllTalk = 6
*/

::VoteManager <-
{
	Settings = 
	{
		Disable = 
		{
			ChangeDifficulty = true
			RestartGame = true
			Kick = true
			ChangeMission = true
			ReturnToLobby = true
			ChangeChapter = true
			ChangeAllTalk = true
		}
		AdminCanAbort = true
		AutoKickOut = false
		DeadCanVote = false
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("VoteManager/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Disable = "
				"{"
				"	ChangeDifficulty = true"
				"	RestartGame = true"
				"	Kick = true"
				"	ChangeMission = true"
				"	ReturnToLobby = true"
				"	ChangeChapter = true"
				"	ChangeAllTalk = true"
				"}"
				"AdminCanAbort = true"
				"AutoKickOut = false"
				"DeadCanVote = false"
			]
			HelperLib.SaveTable("VoteManager/Settings", {}, Array);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in VoteManager.Settings)
				{
					VoteManager.Settings[setting] = val;
				}
			}
		}
		
		delete LoadSettings;
	}
	
	AdminList = {}
	
	LoadAdmins = function ()
	{
		local table = HelperLib.LoadList("VoteManager/admins.txt");
		
		if (table == null)
		{
			table = {};
			if(IsDedicatedServer())
			{
				StringToFile("VoteManager/admins.txt", "\n");
			}
			else
			{
				EventLib.OnJoined.Player.VoteManager <- function (Player, PlayerID, IP, xuid)
				{
					if(IsPlayerABot(Player))
						return;
					
					foreach(player in HelperLib.GetHumans())
					{
						if(player == GetListenServerHost() || Director.IsSinglePlayerGame())
						{
							StringToFile("VoteManager/admins.txt", player.GetNetworkIDString() + " //" + player.GetPlayerName());
							VoteManager.LoadAdmins();
							delete EventLib.OnJoined.Player.VoteManager;
							break;
						}
					}
				}
				
				return;
			}
		}
		
		VoteManager.AdminList <- table;
		
		delete LoadAdmins;
	}
	
	AbortVote = function(votectrl, PotentialVotes, ForcePass = false)
	{
		local Abort = function()
		{
			if(votectrl.IsValid())
			{
				if(ForcePass)
				{
					NetProps.SetPropInt(votectrl, "m_votesYes", PotentialVotes);
					NetProps.SetPropInt(votectrl, "m_votesNo", 0);
				}
				else
				{
					NetProps.SetPropInt(votectrl, "m_votesYes", 0);
					NetProps.SetPropInt(votectrl, "m_votesNo", PotentialVotes);
				}
			}
		}
		
		HelperLib.RequestFrame(Abort);
	}
	
	AdminVoteChoice = 0
	WhoStartVote = null
	WhoIsKickTarget = null
	IsStartByAdmin = false
}

::VoteManagerEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		VoteManager.LoadSettings();
		VoteManager.LoadAdmins();
		
		VoteManagerEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_vote_cast_yes = function (params)
	{
		local votectrl = Entities.FindByClassname(null, "vote_controller");
		
		if (!votectrl)
			return;
			
		local Caster = "entityid" in params ? PlayerInstanceFromIndex(params.entityid) : null;
		
		local IssueIndex = NetProps.GetPropInt(votectrl, "m_activeIssueIndex");
		//local OnlyTeam = NetProps.GetPropInt(votectrl, "m_onlyTeamToVote");
		local YesVotes = NetProps.GetPropInt(votectrl, "m_votesYes");
		local NoVotes = NetProps.GetPropInt(votectrl, "m_votesNo");
		local PotentialVotes = NetProps.GetPropInt(votectrl, "m_potentialVotes");
		/*
		printl(IssueIndex)
		printl(YesVotes)
		printl(NoVotes)
		printl(PotentialVotes)
		*/
		if(!YesVotes && !NoVotes)//Vote starts.
		{
			VoteManager.WhoStartVote = Caster;
			VoteManager.WhoIsKickTarget = null;
			VoteManager.AdminVoteChoice = 0;
			VoteManager.IsStartByAdmin = false;
			
			if(Caster)
			{
				if(HelperLib.IsIDInList(Caster, VoteManager.AdminList))
					VoteManager.IsStartByAdmin = true;
				
				if(!VoteManager.IsStartByAdmin && !VoteManager.Settings.DeadCanVote && (Caster.IsDead() || Caster.IsDying()))
				{
					VoteManager.AdminVoteChoice = -1;
					VoteManager.AbortVote(votectrl, PotentialVotes, false);
					return;
				}
			}
			
			if(IssueIndex == 2)//Kick
			{
				local KickCheck = function()
				{
					if(!VoteManager.WhoIsKickTarget)//null if kick target is idle or kick self.
					{
						foreach(human in HelperLib.GetHumans())//Abort vote if one admin is idle, as there is no way to identify who is the target.
						{
							local Bot = NetProps.GetPropInt(human, "m_humanSpectatorUserID");
							if(Bot < 1)
								continue;
							
							Bot = GetPlayerFromUserID(Bot);
							if (Bot)
							{
								if(HelperLib.IsIDInList(human, VoteManager.AdminList))
								{
									VoteManager.AdminVoteChoice = -1;
									VoteManager.AbortVote(votectrl, PotentialVotes, false);
									break;
								}
							}
						}
						
						VoteManager.WhoIsKickTarget = -1;
					}
				}
				
				HelperLib.RequestFrame(KickCheck);
			}
		}
		
		if(!VoteManager.IsStartByAdmin)
		{
			switch(IssueIndex)
			{
				case 0://ChangeDifficulty
				{
					if(VoteManager.Settings.Disable.ChangeDifficulty)
					{
						VoteManager.AdminVoteChoice = -1;
						VoteManager.AbortVote(votectrl, PotentialVotes, false);
						return;
					}
					break;
				}
				case 1://RestartGame
				{
					if(VoteManager.Settings.Disable.RestartGame)
					{
						VoteManager.AdminVoteChoice = -1;
						VoteManager.AbortVote(votectrl, PotentialVotes, false);
						return;
					}
					break;
				}
				case 2://Kick
				{
					if(VoteManager.Settings.Disable.Kick)
					{
						VoteManager.AdminVoteChoice = -1;
						VoteManager.AbortVote(votectrl, PotentialVotes, false);
						return;
					}
					break;
				}
				case 3://ChangeMission
				{
					if(VoteManager.Settings.Disable.ChangeMission)
					{
						VoteManager.AdminVoteChoice = -1;
						VoteManager.AbortVote(votectrl, PotentialVotes, false);
						return;
					}
					break;
				}
				case 4://ReturnToLobby
				{
					if(VoteManager.Settings.Disable.ReturnToLobby)
					{
						VoteManager.AdminVoteChoice = -1;
						VoteManager.AbortVote(votectrl, PotentialVotes, false);
						return;
					}
					break;
				}
				case 5://ChangeChapter
				{
					if(VoteManager.Settings.Disable.ChangeChapter)
					{
						VoteManager.AdminVoteChoice = -1;
						VoteManager.AbortVote(votectrl, PotentialVotes, false);
						return;
					}
					break;
				}
				case 6://ChangeAllTalk
				{
					if(VoteManager.Settings.Disable.ChangeAllTalk)
					{
						VoteManager.AdminVoteChoice = -1;
						VoteManager.AbortVote(votectrl, PotentialVotes, false);
						return;
					}
					break;
				}
				default:
				{
					break;
				}
			}
		}
		
		if(VoteManager.Settings.AdminCanAbort)
		{
			if(Caster && !VoteManager.AdminVoteChoice)
			{
				if(HelperLib.IsIDInList(Caster, VoteManager.AdminList))
					VoteManager.AdminVoteChoice = 1;
			}
		}
		
		if(VoteManager.AdminVoteChoice == 1)
			VoteManager.AbortVote(votectrl, PotentialVotes, true);
		else if(VoteManager.AdminVoteChoice == -1)
			VoteManager.AbortVote(votectrl, PotentialVotes, false);
	}
	OnGameEvent_vote_cast_no = function (params)
	{
		local votectrl = Entities.FindByClassname(null, "vote_controller");
		
		if (!votectrl)
			return;
			
		local Caster = "entityid" in params ? PlayerInstanceFromIndex(params.entityid) : null;
		
		local IssueIndex = NetProps.GetPropInt(votectrl, "m_activeIssueIndex");
		//local OnlyTeam = NetProps.GetPropInt(votectrl, "m_onlyTeamToVote");
		local YesVotes = NetProps.GetPropInt(votectrl, "m_votesYes");
		local NoVotes = NetProps.GetPropInt(votectrl, "m_votesNo");
		local PotentialVotes = NetProps.GetPropInt(votectrl, "m_potentialVotes");
		/*
		printl(IssueIndex)
		printl(YesVotes)
		printl(NoVotes)
		printl(PotentialVotes)
		*/
		if(!VoteManager.WhoIsKickTarget && IssueIndex == 2 && YesVotes == 1 && !NoVotes)//Kick vote starts.
		{
			if(Caster)
			{
				VoteManager.WhoIsKickTarget = Caster;
				if(!VoteManager.IsStartByAdmin && HelperLib.IsIDInList(Caster, VoteManager.AdminList))
				{
					VoteManager.AdminVoteChoice = -1;
					
					if(VoteManager.Settings.AutoKickOut)
					{
						local KickPlayer = function ()
						{
							if(VoteManager.WhoStartVote)
							{
								if(VoteManager.WhoStartVote.IsValid())
								{
									SendToServerConsole("kick " + VoteManager.WhoStartVote.GetPlayerName());
								}
							}
						}
						
						TimerLib.AddTimer(3.0, KickPlayer);
					}
				}
			}
			else
			{
				VoteManager.WhoIsKickTarget = -1;
			}
		}
		
		if(VoteManager.Settings.AdminCanAbort)
		{
			if(Caster && !VoteManager.AdminVoteChoice)
			{
				if(HelperLib.IsIDInList(Caster, VoteManager.AdminList))
					VoteManager.AdminVoteChoice = -1;
			}
		}
		
		if(VoteManager.AdminVoteChoice == 1)
			VoteManager.AbortVote(votectrl, PotentialVotes, true);
		else if(VoteManager.AdminVoteChoice == -1)
			VoteManager.AbortVote(votectrl, PotentialVotes, false);
	}
}

__CollectEventCallbacks(::VoteManagerEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);