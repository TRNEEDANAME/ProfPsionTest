class X2AbilityMultiTarget_PowerOfMany extends X2AbilityMultiTarget_BurstFire;

var int NumExtraShots;

simulated function GetMultiTargetOptions(const XComGameState_Ability Ability, out array<AvailableTarget> Targets)
{
	local array<StateObjectReference> NetworkedEnemyRefs;

	NumExtraShots = 0;
	if (Ability != none)
	{
		class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(Ability.OwnerStateObject, NetworkedEnemyRefs);
		NumExtraShots = NetworkedEnemyRefs.Length;
	}

	super.GetMultiTargetOptions(Ability, Targets);
}

DefaultProperties
{
	bAllowSameTarget=true
}