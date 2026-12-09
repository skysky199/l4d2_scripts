/*
	Tank Trigger Alarm Car by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnTakeDamage");

::EventLib.OnTakeDamage.Entity.TankTriggerAlarmCar <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!AttackerPlayer)
		return;
	if(AttackerPlayer.GetZombieType() != 8)
		return;
	
	local car = Victim.GetClassname();
	if(car != "prop_car_alarm")
		return;
	if(Victim.ValidateScriptScope())
	{
		if(Victim.GetScriptScope().rawin("TankTriggerAlarmCar"))
			return true;
	}
	
	Victim.GetScriptScope().TankTriggerAlarmCar <- true;
	
	if(NetProps.GetPropInt(Victim, "m_bDisabled"))
		return;
	
	DoEntFire("!self", "SurvivorStandingOnCar", "", 0.0, Victim, Victim);
	
	damagetable.DamageDone = -1.0;//stop the damage done to the car.
	
	if(!Inflictor)
		return;
	if(Inflictor.GetClassname() == "weapon_tank_claw")
	{
		local ang = AttackerPlayer.EyeAngles();
		local yaw = ang.Yaw()*0.01745329252;
		local pitch = -5.9341194568;
		
		Victim.ApplyAbsVelocityImpulse(Vector(
		cos(yaw) * cos(pitch), 
		sin(yaw) * cos(pitch), 
		sin(pitch)).Scale(800.0));
		
		Victim.ApplyLocalAngularVelocityImpulse(Vector(
		RandomFloat(-400.0,400.0),
		RandomFloat(-400.0,400.0),
		RandomFloat(-400.0,400.0)
		));
	}
}