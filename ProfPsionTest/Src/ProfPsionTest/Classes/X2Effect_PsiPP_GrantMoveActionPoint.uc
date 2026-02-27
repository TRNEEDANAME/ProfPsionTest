class X2Effect_PsiPP_GrantMoveActionPoint extends X2Effect;

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameState_Unit TargetUnit;
	local name MovePointName;

	TargetUnit = XComGameState_Unit(kNewTargetState);
	if (TargetUnit == none || TargetUnit.IsDead())
	{
		return;
	}

	MovePointName = class'X2CharacterTemplateManager'.default.MoveActionPoint;
	TargetUnit.ActionPoints.AddItem(MovePointName);
}
