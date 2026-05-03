//---------------------------------------------------------------------------------------
//  FILE:    X2Condition_PsiPP_ComeBackToMe
//  AUTHOR:  TRNEEDANAME
//  NOTE: Condition for checking the ComeBackToMe ability, why remake one ? Because yes
//---------------------------------------------------------------------------------------

class X2Condition_PsiPP_ComeBackToMe extends X2Condition;

event name CallMeetsCondition(XComGameState_BaseObject kTarget)
{
	local XComGameState_Unit TargetUnit;

	TargetUnit = XComGameState_Unit(kTarget);
	if (TargetUnit == none)
		return 'AA_NotAUnit';

	if (TargetUnit.IsAdvent() || TargetUnit.IsAlien() || TargetUnit.IsRobotic())
		return 'AA_UnitIsWrongType';

	if (TargetUnit.GetTeam() == 1)
		return 'AA_UnitIsWrongType';

	if (TargetUnit.IsStunned() || TargetUnit.IsDazed() || TargetUnit.IsDisoriented() || TargetUnit.bPanicked || TargetUnit.IsMindControlled() || TargetUnit.IsPanicked())
	{
		return 'AA_Success';
	}

	return 'AA_UnitIsNotImpaired';
}