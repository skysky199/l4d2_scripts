Msg("Initiating Custom Coop Gauntlet\n");

DirectorOptions <-
{
	cm_MaxSpecials = 2
	BoomerLimit = 1
	HunterLimit = 1
	SmokerLimit = 0
	ChargerLimit = 0
	SpitterLimit = 1
	JockeyLimit = 1
	PanicForever = true
	PausePanicWhenRelaxing = true

	IntensityRelaxThreshold = 0.99
	RelaxMinInterval = 25
	RelaxMaxInterval = 35
	RelaxMaxFlowTravel = 700

	LockTempo = 0
	SpecialRespawnInterval = 35
	ZombieSpawnRange = 3000
	ZombieSpawnInFog = true

	CommonLimit = 20

	GauntletMovementThreshold = 500.0
	GauntletMovementTimerLength = 5.0
	GauntletMovementBonus = 2.0
	GauntletMovementBonusMax = 30.0

	// length of bridge to test progress against.
	//BridgeSpan = 20000

	MobSpawnMinTime = 15
	MobSpawnMaxTime = 20

	MobSpawnSizeMin = 10
	MobSpawnSizeMax = 20
}