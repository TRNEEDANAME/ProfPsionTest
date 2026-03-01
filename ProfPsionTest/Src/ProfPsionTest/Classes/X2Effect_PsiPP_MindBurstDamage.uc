class X2Effect_PsiPP_MindBurstDamage extends X2Effect_ApplyWeaponDamage;

function WeaponDamageValue GetBonusEffectDamageValue(XComGameState_Ability AbilityState, XComGameState_Unit SourceUnit, XComGameState_Item SourceWeapon, StateObjectReference TargetRef)
{
	local WeaponDamageValue PsiPP_MindBurstDamage;

    PsiPP_MindBurstDamage = class'X2Ability_PsiPP_AWC'.default.PsiPP_MindBurstDamage_Damage;

	return PsiPP_MindBurstDamage;
}

DefaultProperties
{
	bExplosiveDamage = false
	bIgnoreBaseDamage = false
}