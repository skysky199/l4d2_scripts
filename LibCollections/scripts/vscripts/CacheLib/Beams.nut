/*
	Cache Lib - Beams by skysky199 (STEAM_1:0:56199937)
	
	Stores Beams (beam).
*/

IncludeScript("CacheLib/CacheLib");

if("Beams" in ::CacheLib)
	return;

::CacheLib.Beams <- [];

::CacheLib._BeamIndex <- 0;
::CacheLib._BeamCount <- 0;

if(!("_BeamSafety" in ::CacheLib))
{
	::CacheLib._BeamErrorPrinted <- false;
	::CacheLib._BeamSafety <- 128;
	
	DoEntFire("!self", "RunScriptCode", @"
	local count = 1;
	local ent = Entities.First();
	while(ent = Entities.Next(ent))
		count++;
	count = 2048 - count - 384;
	if(count < 16)
		count = 16;
	::CacheLib._BeamSafety <- count;
	", 1.0, null, Entities.First());
}

::CacheLib.GetBeam <- function(SpawnIfNoIdle = true)
{
	while(this.Beams.len())
	{
		local beam = this.Beams.pop();
		
		if(beam.IsValid())
			return beam;
	}
	
	if(SpawnIfNoIdle)
	{
		if(this._BeamCount + 1 > this._BeamSafety)
		{
			if(this._BeamErrorPrinted)
				return null;
			else
			{
				this._BeamErrorPrinted = true;
				error("\n********\n");
				error("[CacheLib] Unable to spawn a beam due to the safety limit being reached!");
				error("\n********\n");
			}
			return null;
		}
		
		this._BeamIndex++;
		local name = "CacheLib_Beam_" + this._BeamIndex.tostring();
		
		local beam = SpawnEntityFromTable("beam", 
		{
			targetname = name
			origin = Vector(0,0,0)
			damage = "0"
			HDRColorScale = 1.0
			dissolvetype = -1
			rendercolor = "0 0 0"
		});
		
		if(beam)
		{
			this._BeamCount++;
			
			if(beam.ValidateScriptScope())
			{
				return beam;
			}
			else
			{
				beam.Kill();
			}
		}
	}
	
	return null;
}