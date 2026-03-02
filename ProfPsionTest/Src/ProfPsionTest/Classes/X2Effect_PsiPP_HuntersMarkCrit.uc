class X2Effect_PsiPP_HuntersMarkCrit extends X2Effect_Persistent;

var int CritBonus;

function GetToHitAsTargetModifiers(XComGameState_Effect EffectState, XComGameState_Unit Attacker, XComGameState_Unit Target, XComGameState_Ability AbilityState, class<X2AbilityToHitCalc> ToHitType, bool bMelee, bool bFlanking, bool bIndirectFire, out array<ShotModifierInfo> ShotModifiers)
{
	local ShotModifierInfo CritModifier;

	if (CritBonus <= 0)
	{
		return;
	}

	CritModifier.ModType = eHit_Crit;
	CritModifier.Value = CritBonus;
	CritModifier.Reason = FriendlyName;
	ShotModifiers.AddItem(CritModifier);
}

defaultproperties
{
	bDisplayInSpecialDamageMessageUI = true
}
