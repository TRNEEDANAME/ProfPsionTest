//---------------------------------------------------------------------------------------
//  FILE:    X2Action_PsiPP_Recall
//  AUTHOR:  TRNEEDANAME
//  NOTE: How the recall animation is played, copied from DenMother
//---------------------------------------------------------------------------------------

class X2Action_PsiPP_Recall extends X2Action_ViperGetOverHere;

// Same as original, except without the StartTargetFaceViper() part that uses idle state machine to face the shooter. This interrupts the Raise Hand play animation action.

var private CustomAnimParams PsiPP_Params;

simulated state Executing
{

Begin:
	PreviousWeapon = XComWeapon(UnitPawn.Weapon);
	UnitPawn.SetCurrentWeapon(XComWeapon(UseWeapon.m_kEntity));

	Unit.CurrentFireAction = self;
	PsiPP_Params.AnimName = StartAnimName;
	UnitPawn.GetAnimTreeController().PlayFullBodyDynamicAnim(PsiPP_Params);

	//Wait for our turn to complete so that we are facing mostly the right direction when the target's RMA animation starts
	while(FocusUnitPawn.m_kGameUnit.IdleStateMachine.IsEvaluatingStance())
	{
		Sleep(0.01f);
	}

	while (!ProjectileHit)
	{
		Sleep(0.01f);
	}

	PsiPP_Params.AnimName = StopAnimName;
	FinishAnim(UnitPawn.GetAnimTreeController().PlayFullBodyDynamicAnim(PsiPP_Params));

	FocusUnitPawn.m_kGameUnit.IdleStateMachine.CheckForStanceUpdateOnIdle();

	UnitPawn.SetCurrentWeapon(PreviousWeapon);

	CompleteAction();
}