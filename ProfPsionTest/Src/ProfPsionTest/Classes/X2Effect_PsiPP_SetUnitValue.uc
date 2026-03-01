class X2Effect_PsiPP_SetUnitValue extends X2Effect_Persistent;

var name UnitValueName;
var float NewValue;

simulated protected function OnEffectAdded(
	const out EffectAppliedData ApplyEffectParameters,
	XComGameState_BaseObject kNewTargetState,
	XComGameState NewGameState,
	XComGameState_Effect NewEffectState)
{
	local XComGameState_Unit TargetUnit;

	TargetUnit = XComGameState_Unit(kNewTargetState);
	if (TargetUnit == none)
	{
		return;
	}

	TargetUnit.SetUnitFloatValue(UnitValueName, NewValue);
}

DefaultProperties
{
	DuplicateResponse = eDupe_Refresh
	NewValue = 1.0f
}
