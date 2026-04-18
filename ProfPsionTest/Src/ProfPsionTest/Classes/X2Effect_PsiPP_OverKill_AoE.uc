class X2Effect_PsiPP_OverKill_AoE extends X2Effect_ApplyWeaponDamage config(PsiPPSkills);

function WeaponDamageValue GetBonusEffectDamageValue(XComGameState_Ability AbilityState, XComGameState_Unit SourceUnit, XComGameState_Item SourceWeapon, StateObjectReference TargetRef)
{
	local XComGameState_Unit AoETargetUnit;
	local XComGameStateHistory History;
	local UnitValue OverKillValue;
	local WeaponDamageValue BonusDamage;
	local int OverKillDamage;

	History = `XCOMHISTORY;
	AoETargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(TargetRef.ObjectID));
	if (AoETargetUnit == none || AoETargetUnit.IsDead() || AoETargetUnit.bRemovedFromPlay)
	{
		return BonusDamage;
	}

	if (SourceUnit == none)
	{
		return BonusDamage;
	}

	SourceUnit.GetUnitValue('PsiPP_Disconnect_OverKillDamagePending', OverKillValue);
	OverKillDamage = int(OverKillValue.fValue);
	if (OverKillDamage <= 0)
	{
		return BonusDamage;
	}

	BonusDamage.Damage = OverKillDamage;
	BonusDamage.Spread = 0;
	BonusDamage.PlusOne = 0;
	BonusDamage.Crit = 0;
	BonusDamage.Pierce = 0;
	BonusDamage.Shred = 0;
	BonusDamage.Rupture = 0;
	BonusDamage.DamageType = 'Psi';

	`LOG("[DisconnectOverkillAoE] BonusDamage for target" @ AoETargetUnit.ObjectID @ AoETargetUnit.GetMyTemplateName() @ "from source unit" @ SourceUnit.ObjectID @ SourceUnit.GetMyTemplateName() @ "PendingOverKillDamageRaw:" @ OverKillValue.fValue @ "PendingOverKillDamageInt:" @ OverKillDamage, class'X2Ability_PsiPPAbilitySet'.default.EnableLog, 'PsiPP_PsiSpecialist');

	return BonusDamage;
}

DefaultProperties
{
	bIgnoreBaseDamage = true
}