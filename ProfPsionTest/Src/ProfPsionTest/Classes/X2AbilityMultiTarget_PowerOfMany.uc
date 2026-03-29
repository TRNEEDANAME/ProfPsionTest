class X2AbilityMultiTarget_PowerOfMany extends X2AbilityMultiTarget_BurstFire;

simulated function GetMultiTargetOptions(const XComGameState_Ability Ability, out array<AvailableTarget> Targets)
{
	NumExtraShots = 0;
	if (Ability != none)
	{
		NumExtraShots = class'X2Effect_PsiPP_PowerOfManyBurst'.static.GetNumExtraShots(Ability.OwnerStateObject);
	}

	`log("Power of Many - NumExtraShots: " $ NumExtraShots, class'X2Ability_PsiPPAbilitySet'.default.bLog);

	super.GetMultiTargetOptions(Ability, Targets);
}

DefaultProperties
{
	bAllowSameTarget=true
}