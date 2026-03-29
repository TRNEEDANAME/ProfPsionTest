class X2Effect_PsiPP_PowerOfManyBurst extends X2Effect_Persistent;

var name PowerOfManyExtraShotsValueName;

static function int GetNumExtraShots(StateObjectReference CasterRef)
{
	local array<StateObjectReference> NetworkedEnemyRefs;

	class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(CasterRef, NetworkedEnemyRefs);
	return Max(0, NetworkedEnemyRefs.Length);
}

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameState_Unit TargetUnit;
	local int ExtraShots;

	super.OnEffectAdded(ApplyEffectParameters, kNewTargetState, NewGameState, NewEffectState);

	TargetUnit = XComGameState_Unit(kNewTargetState);
	if (TargetUnit == none)
	{
		TargetUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.TargetStateObjectRef.ObjectID));
	}
	if (TargetUnit == none)
	{
		return;
	}

	ExtraShots = GetNumExtraShots(ApplyEffectParameters.SourceStateObjectRef);
	TargetUnit.SetUnitFloatValue(default.PowerOfManyExtraShotsValueName, ExtraShots, eCleanup_BeginTurn);
}

simulated function OnEffectRemoved(const out EffectAppliedData ApplyEffectParameters, XComGameState NewGameState, bool bCleansed, XComGameState_Effect RemovedEffectState)
{
	local XComGameState_Unit TargetUnit;

	super.OnEffectRemoved(ApplyEffectParameters, NewGameState, bCleansed, RemovedEffectState);

	TargetUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.TargetStateObjectRef.ObjectID));
	if (TargetUnit == none)
	{
		return;
	}

	TargetUnit.ClearUnitValue(default.PowerOfManyExtraShotsValueName);
}

defaultproperties
{
	PowerOfManyExtraShotsValueName = "PsiPP_PowerOfManyExtraShots"
}
