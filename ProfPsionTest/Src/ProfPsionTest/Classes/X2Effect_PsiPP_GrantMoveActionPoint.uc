class X2Effect_PsiPP_GrantMoveActionPoint extends X2Effect;

var int AmountOfMovePointsGranted;

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameState_Unit TargetUnit;
	local name MovePointName;
	local int i;

	TargetUnit = XComGameState_Unit(kNewTargetState);
	if (TargetUnit == none || TargetUnit.IsDead())
	{
		return;
	}

	MovePointName = class'X2CharacterTemplateManager'.default.MoveActionPoint;
	for (i = 0; i < AmountOfMovePointsGranted; ++i)
	{
		TargetUnit.ActionPoints.AddItem(MovePointName);
	}
}

defaultproperties
{
	AmountOfMovePointsGranted = 1;
}