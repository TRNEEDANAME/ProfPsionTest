class X2Effect_PsiPP_MindBurstDamage extends X2Effect_ApplyWeaponDamage;

function WeaponDamageValue GetBonusEffectDamageValue(XComGameState_Ability AbilityState, XComGameState_Unit SourceUnit, XComGameState_Item SourceWeapon, StateObjectReference TargetRef)
{
	local WeaponDamageValue PsiPP_MindBurstDamage;
	local X2WeaponTemplate WeaponTemplate;
	local XComGameStateHistory History;
	local XComGameState_Unit TargetUnit;
	local int DamageBonus;

	WeaponTemplate = SourceWeapon != none ? X2WeaponTemplate(SourceWeapon.GetMyTemplate()) : none;

	if (WeaponTemplate != none && WeaponTemplate.WeaponTech == 'beam')
	{
		PsiPP_MindBurstDamage = class'X2Ability_PsiPP_AWC'.default.PsiPP_MindBurst_Damage_BM;
	}
	else if (WeaponTemplate != none && WeaponTemplate.WeaponTech == 'magnetic')
	{
		PsiPP_MindBurstDamage = class'X2Ability_PsiPP_AWC'.default.PsiPP_MindBurst_Damage_MG;
	}
	else
	{
		PsiPP_MindBurstDamage = class'X2Ability_PsiPP_AWC'.default.PsiPP_MindBurst_Damage_CV;
	}

	History = `XCOMHISTORY;
	TargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(TargetRef.ObjectID));
	if (TargetUnit != none)
	{
		DamageBonus = class'X2Ability_PsiPP_AWC'.static.GetMindBurstDamageBonusForTarget(TargetUnit);
	}

	PsiPP_MindBurstDamage.Damage += DamageBonus;

	return PsiPP_MindBurstDamage;
}

DefaultProperties
{
	bExplosiveDamage = false
	bIgnoreBaseDamage = false
}