/*
	Validate Vomit Jar by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnEntitySpawned");

function EventLib::OnEntitySpawned::Scanner::ValidateVomitJar (Entity, EntityIndex, Classname)
{
	if(Classname == "info_goal_infected_chase")
	{
		local pos = Entity.GetOrigin();
		local nav = NavMesh.GetNearestNavArea(pos, 50.0, true, true);
		if(nav == null)
		{
			Entity.Kill();
		}
		else
		{
			local test_target = Entities.FindByClassname(null, "infected");
			if(!test_target)
				test_target = Director.GetRandomSurvivor();
			if(!test_target)
				return;
			
			local nav_test = NavMesh.GetNearestNavArea(test_target.GetOrigin(), 50.0, true, true);
			
			if(nav_test)
			{
				if(NavMesh.NavAreaTravelDistance(nav_test, nav, 6000.0) < 0.0 || !NavMesh.NavAreaBuildPath(nav_test, nav, pos, 6000.0, 3, true))
				{
					Entity.Kill();
				}
			}
		}
	}
}