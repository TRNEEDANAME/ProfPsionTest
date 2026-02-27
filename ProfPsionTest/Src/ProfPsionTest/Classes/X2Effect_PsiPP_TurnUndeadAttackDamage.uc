class X2Effect_PsiPP_TurnUndeadAttackDamage extends X2Effect_ApplyWeaponDamage;

function WeaponDamageValue GetBonusEffectDamageValue(XComGameState_Ability AbilityState, XComGameState_Unit SourceUnit, XComGameState_Item SourceWeapon, StateObjectReference TargetRef)
{
	local WeaponDamageValue PsiPP_TurnUndeadAttackDamage;

    PsiPP_TurnUndeadAttackDamage = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_TurnUndead_Attack_Damage;

	return PsiPP_TurnUndeadAttackDamage;
}

DefaultProperties
{
	bExplosiveDamage = false
	bIgnoreBaseDamage = false
}