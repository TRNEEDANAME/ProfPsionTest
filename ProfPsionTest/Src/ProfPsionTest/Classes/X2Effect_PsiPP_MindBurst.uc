class X2Effect_PsiPP_MindBurst extends X2Effect_Persistent;

var int DamageMod;


function int GetDamageModifier(XComGameState_Effect EffectState, XComGameState_Unit Attacker, Damageable TargetDamageable, XComGameState_Ability AbilityState,
                                const out EffectAppliedData AppliedData, const int CurrentDamage, X2Effect_ApplyWeaponDamage WeaponDamageEffect, optional XComGameState NewGameState)
{
	local XComGameState_Unit TargetUnit;
	local bool Panick, Stun, MindControlled;
	local int DamageBuff;

	TargetUnit = XComGameState_Unit(TargetDamageable);
	if (TargetUnit == none)
	{
		return 0;
	}

	Stun = TargetUnit.IsStunned();
	Panick = TargetUnit.IsPanicked();
	MindControlled = TargetUnit.IsMindControlled();

	if (Panick)
	{
		DamageBuff += DamageMod;
	}

	if (Stun)
	{
		DamageBuff += DamageMod;
	}

	if (MindControlled)
	{
		DamageBuff += DamageMod;
	}

    // The damage effect's DamageTypes must be psionic in order to adjust the damage
    if( (WeaponDamageEffect.DamageTag == 'PsiPP_MindBurst'))
    {
		return DamageBuff;
	}
    return 0;
}

DefaultProperties
{
	bDisplayInSpecialDamageMessageUI = true
}
