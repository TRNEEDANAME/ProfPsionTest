//---------------------------------------------------------------------------------------
//  FILE:    X2Condition_PsiPP_ValidAbilityName
//  AUTHOR:  TRNEEDANAME
//  NOTE: Copied from XMBCondition_AbilityName.uc
//---------------------------------------------------------------------------------------

class X2Condition_PsiPP_ValidAbilityName extends X2Condition;

var array<name> IncludeAbilityNames;
var array<name> ExcludeAbilityNames;

event name CallAbilityMeetsCondition(XComGameState_Ability kAbility, XComGameState_BaseObject kTarget)
{
	local name DataName;

	DataName = kAbility.GetMyTemplate().DataName;

	if (IncludeAbilityNames.Length > 0 && IncludeAbilityNames.Find(DataName) == INDEX_NONE)
		return 'AA_InvalidAbilityName';  // NOTE: Nonstandard AA code
	if (ExcludeAbilityNames.Length > 0 && ExcludeAbilityNames.Find(DataName) != INDEX_NONE)
		return 'AA_InvalidAbilityName';  // NOTE: Nonstandard AA code

	return 'AA_Success';
}