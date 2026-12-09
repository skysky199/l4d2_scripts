/*
	Print Lib by skysky199 (STEAM_1:0:56199937)
*/

if("PrintLib" in getroottable())
	return;

IncludeScript("TimerLib/TimerLib");
IncludeScript("HelperLib/HelperLib");

::PrintLib <-
{
	_StringReplace = ::HelperLib.StringReplace.bindenv(::HelperLib)
	_AddTimer = ::TimerLib.AddTimer.bindenv(::TimerLib)
	_MaxClients = 18
	
	FormatPhrase = function(UserLan, phrases, ...)
	{
		if(phrases.len() == 0)
			return "";
			
		local text = "";
		
		if (phrases.rawin(UserLan))
			text = phrases[UserLan];
		else 
		{
			try
			{
				text = phrases.english;
			}
			catch(exception)
			{
				foreach(lan, pha in phrases)
				{
					text = pha;
					break;
				}
			}
		}
		
		if(text == "")
			return text;
		
		switch (vargv.len())
		{
			case 0:
				break;
			case 1:
			{
				text = format(text, vargv[0]);
				break;
			}
			case 2:
			{
				text = format(text, vargv[0], vargv[1]);
				break;
			}
			case 3:
			{
				text = format(text, vargv[0], vargv[1], vargv[2]);
				break;
			}
			case 4:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3]);
				break;
			}
			case 5:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4]);
				break;
			}
			case 6:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4], vargv[5]);
				break;
			}
			default:
			{
				error("\n********\n");
				error("[PrintLib] Too many parameters! Maximum is 6.");
				error("\nAt " + this.getinfos().src);
				error("\n********\n");
				return "";
			}
		}
		
		return text;
	}
	
	FormatPhraseEx = function(UserLan, phrases, ...)
	{
		if(phrases.len() == 0)
			return "";
			
		local text = "";
		
		if (phrases.rawin(UserLan))
			text = phrases[UserLan];
		else 
		{
			try
			{
				text = phrases.english;
			}
			catch(exception)
			{
				foreach(lan, pha in phrases)
				{
					text = pha;
					break;
				}
			}
		}
		
		if(text == "")
			return text;
		
		switch (vargv.len())
		{
			case 0:
				break;
			case 1:
			{
				text = this._StringReplace(text, "{1}", vargv[0].tostring());
				break;
			}
			case 2:
			{
				text = this._StringReplace(text, "{1}", vargv[0].tostring());
				text = this._StringReplace(text, "{2}", vargv[1].tostring());
				break;
			}
			case 3:
			{
				text = this._StringReplace(text, "{1}", vargv[0].tostring());
				text = this._StringReplace(text, "{2}", vargv[1].tostring());
				text = this._StringReplace(text, "{3}", vargv[2].tostring());
				break;
			}
			case 4:
			{
				text = this._StringReplace(text, "{1}", vargv[0].tostring());
				text = this._StringReplace(text, "{2}", vargv[1].tostring());
				text = this._StringReplace(text, "{3}", vargv[2].tostring());
				text = this._StringReplace(text, "{4}", vargv[3].tostring());
				break;
			}
			case 5:
			{
				text = this._StringReplace(text, "{1}", vargv[0].tostring());
				text = this._StringReplace(text, "{2}", vargv[1].tostring());
				text = this._StringReplace(text, "{3}", vargv[2].tostring());
				text = this._StringReplace(text, "{4}", vargv[3].tostring());
				text = this._StringReplace(text, "{5}", vargv[4].tostring());
				break;
			}
			case 6:
			{
				text = this._StringReplace(text, "{1}", vargv[0].tostring());
				text = this._StringReplace(text, "{2}", vargv[1].tostring());
				text = this._StringReplace(text, "{3}", vargv[2].tostring());
				text = this._StringReplace(text, "{4}", vargv[3].tostring());
				text = this._StringReplace(text, "{5}", vargv[4].tostring());
				text = this._StringReplace(text, "{6}", vargv[5].tostring());
				break;
			}
			default:
			{
				error("\n********\n");
				error("[PrintLib] Too many parameters! Maximum is 6.");
				error("\nAt " + this.getinfos().src);
				error("\n********\n");
				return "";
			}
		}
		
		return text;
	}
	
	PrintToChat = function(player, text, ...)
	{
		if(text == "")
			return;
		if(!player.IsValid())
			return;
		if(IsPlayerABot(player))
			return;
		
		switch (vargv.len())
		{
			case 0:
				break;
			case 1:
			{
				text = format(text, vargv[0]);
				break;
			}
			case 2:
			{
				text = format(text, vargv[0], vargv[1]);
				break;
			}
			case 3:
			{
				text = format(text, vargv[0], vargv[1], vargv[2]);
				break;
			}
			case 4:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3]);
				break;
			}
			case 5:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4]);
				break;
			}
			case 6:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4], vargv[5]);
				break;
			}
			default:
			{
				error("\n********\n");
				error("[PrintLib] Too many parameters! Maximum is 6.");
				error("\nAt " + this.getinfos().src);
				error("\n********\n");
				return;
			}
		}
		
		ClientPrint(player, 3, "\x01" + text);
	}
	
	PrintToChatAll = function(text, ...)
	{
		if(text == "")
			return;
		
		switch (vargv.len())
		{
			case 0:
				break;
			case 1:
			{
				text = format(text, vargv[0]);
				break;
			}
			case 2:
			{
				text = format(text, vargv[0], vargv[1]);
				break;
			}
			case 3:
			{
				text = format(text, vargv[0], vargv[1], vargv[2]);
				break;
			}
			case 4:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3]);
				break;
			}
			case 5:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4]);
				break;
			}
			case 6:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4], vargv[5]);
				break;
			}
			default:
			{
				error("\n********\n");
				error("[PrintLib] Too many parameters! Maximum is 6.");
				error("\nAt " + this.getinfos().src);
				error("\n********\n");
				return;
			}
		}
		
		local player;
		for(local i = 1; i <= this._MaxClients; i++)
		{
			player = PlayerInstanceFromIndex(i);
			if(player)
			{
				if(!IsPlayerABot(player))
					ClientPrint(player, 3, "\x01" + text);
			}
		}
	}
	
	PrintToChatEx = function(delay, player, text, ...)
	{
		if(text == "")
			return;
		if(!player.IsValid())
			return;
		if(IsPlayerABot(player))
			return;
		
		switch (vargv.len())
		{
			case 0:
				break;
			case 1:
			{
				text = format(text, vargv[0]);
				break;
			}
			case 2:
			{
				text = format(text, vargv[0], vargv[1]);
				break;
			}
			case 3:
			{
				text = format(text, vargv[0], vargv[1], vargv[2]);
				break;
			}
			case 4:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3]);
				break;
			}
			case 5:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4]);
				break;
			}
			case 6:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4], vargv[5]);
				break;
			}
			default:
			{
				error("\n********\n");
				error("[PrintLib] Too many parameters! Maximum is 6.");
				error("\nAt " + this.getinfos().src);
				error("\n********\n");
				return;
			}
		}
		
		if(delay <= 0.0)
			ClientPrint(player, 3, "\x01" + text);
		else
		{
			this._AddTimer(delay, function()
			{
				if(player.IsValid())
					ClientPrint(player, 3, "\x01" + text);
				return false;
			});
		}
	}
	
	PrintToChatAllEx = function(delay, text, ...)
	{
		if(text == "")
			return;
		
		switch (vargv.len())
		{
			case 0:
				break;
			case 1:
			{
				text = format(text, vargv[0]);
				break;
			}
			case 2:
			{
				text = format(text, vargv[0], vargv[1]);
				break;
			}
			case 3:
			{
				text = format(text, vargv[0], vargv[1], vargv[2]);
				break;
			}
			case 4:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3]);
				break;
			}
			case 5:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4]);
				break;
			}
			case 6:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4], vargv[5]);
				break;
			}
			default:
			{
				error("\n********\n");
				error("[PrintLib] Too many parameters! Maximum is 6.");
				error("\nAt " + this.getinfos().src);
				error("\n********\n");
				return;
			}
		}
		
		if(delay <= 0.0)
		{
			local player;
			for(local i = 1; i <= this._MaxClients; i++)
			{
				player = PlayerInstanceFromIndex(i);
				if(player)
				{
					if(!IsPlayerABot(player))
						ClientPrint(player, 3, "\x01" + text);
				}
			}
		}
		else
		{
			this._AddTimer(delay, function()
			{
				local player;
				for(local i = 1; i <= this._MaxClients; i++)
				{
					player = PlayerInstanceFromIndex(i);
					if(player)
					{
						if(!IsPlayerABot(player))
							ClientPrint(player, 3, "\x01" + text);
					}
				}
				return false;
			});
		}
	}
	
	TPrintToChat = function(player, phrases, ...)
	{
		if(!player.IsValid())
			return;
		if(IsPlayerABot(player))
			return;
		if(phrases.len() == 0)
			return;
			
		local text = "";
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		
		if (phrases.rawin(UserLan))
			text = phrases[UserLan];
		else 
		{
			try
			{
				text = phrases.english;
			}
			catch(exception)
			{
				foreach(lan, pha in phrases)
				{
					text = pha;
					break;
				}
			}
		}
		
		if(text == "")
			return;
		
		switch (vargv.len())
		{
			case 0:
				break;
			case 1:
			{
				text = format(text, vargv[0]);
				break;
			}
			case 2:
			{
				text = format(text, vargv[0], vargv[1]);
				break;
			}
			case 3:
			{
				text = format(text, vargv[0], vargv[1], vargv[2]);
				break;
			}
			case 4:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3]);
				break;
			}
			case 5:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4]);
				break;
			}
			case 6:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4], vargv[5]);
				break;
			}
			default:
			{
				error("\n********\n");
				error("[PrintLib] Too many parameters! Maximum is 6.");
				error("\nAt " + this.getinfos().src);
				error("\n********\n");
				return;
			}
		}
		
		ClientPrint(player, 3, "\x01" + text);
	}
	
	TPrintToChatAll = function(phrases, ...)
	{
		if(phrases.len() == 0)
			return;
		
		local formated = {}
		local player;
		for(local i = 1; i <= this._MaxClients; i++)
		{
			player = PlayerInstanceFromIndex(i);
			if(!player)
				continue;
			if (IsPlayerABot(player))
				continue;
			
			local text = "";
			local UserLan = Convars.GetClientConvarValue("cl_language", i);
			
			if(formated.rawin(UserLan))
			{
				text = formated[UserLan];
				if(text == "")
					continue;
			}
			else
			{
				if (phrases.rawin(UserLan))
					text = phrases[UserLan];
				else 
				{
					try
					{
						text = phrases.english;
					}
					catch(exception)
					{
						foreach(lan, pha in phrases)
						{
							text = pha;
							break;
						}
					}
				}
				
				if(text == "")
				{
					formated[UserLan] <- "";
					continue;
				}
				
				switch (vargv.len())
				{
					case 0:
						break;
					case 1:
					{
						text = format(text, vargv[0]);
						break;
					}
					case 2:
					{
						text = format(text, vargv[0], vargv[1]);
						break;
					}
					case 3:
					{
						text = format(text, vargv[0], vargv[1], vargv[2]);
						break;
					}
					case 4:
					{
						text = format(text, vargv[0], vargv[1], vargv[2], vargv[3]);
						break;
					}
					case 5:
					{
						text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4]);
						break;
					}
					case 6:
					{
						text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4], vargv[5]);
						break;
					}
					default:
					{
						error("\n********\n");
						error("[PrintLib] Too many parameters! Maximum is 6.");
						error("\nAt " + this.getinfos().src);
						error("\n********\n");
						return;
					}
				}
				
				formated[UserLan] <- text;
			}
			
			ClientPrint(player, 3, "\x01" + text);
		}
	}
	
	TPrintToChatEx = function(delay, player, phrases, ...)
	{
		if(!player.IsValid())
			return;
		if(IsPlayerABot(player))
			return;
		if(phrases.len() == 0)
			return;
			
		local text = "";
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		
		if (phrases.rawin(UserLan))
			text = phrases[UserLan];
		else 
		{
			try
			{
				text = phrases.english;
			}
			catch(exception)
			{
				foreach(lan, pha in phrases)
				{
					text = pha;
					break;
				}
			}
		}
		
		if(text == "")
			return;
		
		switch (vargv.len())
		{
			case 0:
				break;
			case 1:
			{
				text = format(text, vargv[0]);
				break;
			}
			case 2:
			{
				text = format(text, vargv[0], vargv[1]);
				break;
			}
			case 3:
			{
				text = format(text, vargv[0], vargv[1], vargv[2]);
				break;
			}
			case 4:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3]);
				break;
			}
			case 5:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4]);
				break;
			}
			case 6:
			{
				text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4], vargv[5]);
				break;
			}
			default:
			{
				error("\n********\n");
				error("[PrintLib] Too many parameters! Maximum is 6.");
				error("\nAt " + this.getinfos().src);
				error("\n********\n");
				return;
			}
		}
		
		if(delay <= 0.0)
			ClientPrint(player, 3, "\x01" + text);
		else
		{
			this._AddTimer(delay, function()
			{
				if(player.IsValid())
					ClientPrint(player, 3, "\x01" + text);
			});
		}
	}
	
	TPrintToChatAllEx = function(delay, phrases, ...)
	{
		if(phrases.len() == 0)
			return;
		
		local formated = {}
		local player;
		for(local i = 1; i <= this._MaxClients; i++)
		{
			player = PlayerInstanceFromIndex(i);
			if(!player)
				continue;
			if (IsPlayerABot(player))
				continue;
			
			local text = "";
			local UserLan = Convars.GetClientConvarValue("cl_language", i);
			
			if(formated.rawin(UserLan))
			{
				text = formated[UserLan];
				if(text == "")
					continue;
			}
			else
			{
				if (phrases.rawin(UserLan))
					text = phrases[UserLan];
				else 
				{
					try
					{
						text = phrases.english;
					}
					catch(exception)
					{
						foreach(lan, pha in phrases)
						{
							text = pha;
							break;
						}
					}
				}
				
				if(text == "")
				{
					formated[UserLan] <- "";
					continue;
				}
				
				switch (vargv.len())
				{
					case 0:
						break;
					case 1:
					{
						text = format(text, vargv[0]);
						break;
					}
					case 2:
					{
						text = format(text, vargv[0], vargv[1]);
						break;
					}
					case 3:
					{
						text = format(text, vargv[0], vargv[1], vargv[2]);
						break;
					}
					case 4:
					{
						text = format(text, vargv[0], vargv[1], vargv[2], vargv[3]);
						break;
					}
					case 5:
					{
						text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4]);
						break;
					}
					case 6:
					{
						text = format(text, vargv[0], vargv[1], vargv[2], vargv[3], vargv[4], vargv[5]);
						break;
					}
					default:
					{
						error("\n********\n");
						error("[PrintLib] Too many parameters! Maximum is 6.");
						error("\nAt " + this.getinfos().src);
						error("\n********\n");
						return;
					}
				}
				
				formated[UserLan] <- text;
			}
		
			if(delay <= 0.0)
				ClientPrint(player, 3, "\x01" + text);
			else
			{
				this._AddTimer(delay, function(p)
				{
					if(p.IsValid())
						ClientPrint(p, 3, "\x01" + text);
				}, player);
			}
		}
	}
	
}//Table End

printl(format("Loaded PrintLib version %d", 20260807));