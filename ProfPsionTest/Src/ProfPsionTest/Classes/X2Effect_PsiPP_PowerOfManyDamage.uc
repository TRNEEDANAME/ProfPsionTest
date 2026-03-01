class X2Effect_PsiPP_PowerOfManyDamage extends X2Effect_ApplyWeaponDamage;

var WeaponDamageValue BaseDamage;

function WeaponDamageValue GetBonusEffectDamageValue(XComGameState_Ability AbilityState, XComGameState_Unit SourceUnit, XComGameState_Item SourceWeapon, StateObjectReference TargetRef)
{
	local WeaponDamageValue FinalDamage;
	local StateObjectReference SourceRef;
	local array<StateObjectReference> NetworkedEnemyRefs;
	local int RepeatCount;

	FinalDamage = BaseDamage;
	RepeatCount = 1;

	if (SourceUnit != none)
	{
		SourceRef = SourceUnit.GetReference();
		class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(SourceRef, NetworkedEnemyRefs);
		RepeatCount += NetworkedEnemyRefs.Length;
	}

	FinalDamage.Damage = BaseDamage.Damage * Max(1, RepeatCount);
	FinalDamage.Spread = 0;
	FinalDamage.PlusOne = 0;

	return FinalDamage;
}

DefaultProperties
{
	bIgnoreBaseDamage = true
}
