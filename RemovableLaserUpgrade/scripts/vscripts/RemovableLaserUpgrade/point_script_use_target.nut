function OnUseStart()
{
	if(!this.Laser.IsValid())
		self.Kill();
	else if(!this.Owner.IsValid())
	{
		this.Laser.Kill();
		self.Kill();
	}
	else if(this.Owner.GetEntityHandle() == PlayerUsingMe)
	{
		local Inv = {};
		GetInvTable(this.Owner, Inv);
		
		if("slot0" in Inv)
		{
			if(NetProps.GetPropInt(Inv.slot0, "m_upgradeBitVec") & 4)
				return false;
			
			this.Owner.GiveUpgrade(2);
			this.Laser.Kill();
			self.Kill();
		}
	}
	
	return false;
}