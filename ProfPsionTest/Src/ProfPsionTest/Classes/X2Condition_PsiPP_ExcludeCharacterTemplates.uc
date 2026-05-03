//---------------------------------------------------------------------------------------
//  FILE:    X2Condition_PsiPP_ExcludeCharacterTemplates
//  AUTHOR:  TRNEEDANAME
//  NOTE: Over engineered exclusion logic
//---------------------------------------------------------------------------------------

class X2Condition_PsiPP_ExcludeCharacterTemplates extends X2Condition;

var array<name> ExcludedCharacterTemplates;

event name CallAbilityMeetsCondition(XComGameState_Ability kAbility, XComGameState_BaseObject kTarget)
{
	local XComGameState_Unit TargetUnit;
	local name TargetTemplateName;

	TargetUnit = XComGameState_Unit(kTarget);
	if (TargetUnit == none)
	{
		return 'AA_NotAUnit';
	}

	TargetTemplateName = TargetUnit.GetMyTemplateName();
	if (ExcludedCharacterTemplates.Find(TargetTemplateName) != INDEX_NONE)
	{
		return 'AA_UnitIsImmune';
	}

	return 'AA_Success';
}