class X2Effect_PsiPP_WitchHunter extends X2Effect_Persistent;

var int Pierce;

function int GetExtraArmorPiercing(XComGameState_Effect EffectState, XComGameState_Unit Attacker, Damageable TargetDamageable, XComGameState_Ability AbilityState, const out EffectAppliedData AppliedData)
{
	local XComGameState_Item SourceWeapon;
	local X2WeaponTemplate WeaponTemplate;

	SourceWeapon = AbilityState.GetSourceWeapon();
	if (SourceWeapon == none)
	{
		return 0;
	}

	WeaponTemplate = X2WeaponTemplate(SourceWeapon.GetMyTemplate());
	if (WeaponTemplate == none)
	{
		return 0;
	}

	if (WeaponTemplate.DataName == 'AlienHunterRifle_CV' || WeaponTemplate.DataName == 'AlienHunterRifle_MG' || WeaponTemplate.DataName == 'AlienHunterRifle_BM')
	{
		return Pierce;
	}

	return 0;
}

DefaultProperties
{
	DuplicateResponse = eDupe_Ignore
	bDisplayInSpecialDamageMessageUI = true
}
