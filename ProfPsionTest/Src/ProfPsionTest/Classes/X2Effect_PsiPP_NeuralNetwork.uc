class X2Effect_PsiPP_NeuralNetwork extends X2Effect_PersistentStatChange;

var localized string NeuralNetworkEffectAcquiredString;

simulated private function bool ShouldReportDeadUnitsForVisualization(XComGameState VisualizeGameState, XComGameState_Effect EffectState)
{
	local XComGameState_Unit SourceUnit;
	local XComGameStateHistory History;

	if (EffectState == none)
	{
		return false;
	}

	SourceUnit = XComGameState_Unit(VisualizeGameState.GetGameStateForObjectID(EffectState.ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	if (SourceUnit == none)
	{
		History = `XCOMHISTORY;
		SourceUnit = XComGameState_Unit(History.GetGameStateForObjectID(EffectState.ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	}

	return SourceUnit != none && SourceUnit.HasSoldierAbility('PsiPP_ProficiencyTier2');
}

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameState_Unit SourceUnit;

	super.OnEffectAdded(ApplyEffectParameters, kNewTargetState, NewGameState, NewEffectState);

		// If the effect was applied to the source itself (self-target), don't keep the network effect.
		if (ApplyEffectParameters.SourceStateObjectRef.ObjectID == ApplyEffectParameters.TargetStateObjectRef.ObjectID)
		{
			if (NewEffectState != none)
			{
				NewEffectState.RemoveEffect(NewGameState, NewGameState);
			}
			return;
		}

	SourceUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	if (SourceUnit == none)
	{
		SourceUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	}

	if (SourceUnit != none)
	{
		`XEVENTMGR.TriggerEvent(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_PsiBuff_TriggerEventName, SourceUnit, SourceUnit, NewGameState);
	}
}

simulated function OnEffectRemoved(const out EffectAppliedData ApplyEffectParameters, XComGameState NewGameState, bool bCleansed, XComGameState_Effect RemovedEffectState)
{
	local XComGameState_Unit SourceUnit;

	super.OnEffectRemoved(ApplyEffectParameters, NewGameState, bCleansed, RemovedEffectState);

	SourceUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	if (SourceUnit == none)
	{
		SourceUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	}

	if (SourceUnit != none)
	{
		`XEVENTMGR.TriggerEvent(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_PsiBuff_TriggerEventName, SourceUnit, SourceUnit, NewGameState);
	}
}
simulated function AddX2ActionsForVisualization(XComGameState VisualizeGameState, out VisualizationActionMetadata BuildTrack, name EffectApplyResult)
{
	local XComGameState_Unit UnitState;

	super.AddX2ActionsForVisualization(VisualizeGameState, BuildTrack, EffectApplyResult);

	if (EffectApplyResult != 'AA_Success')
	{
		return;
	}

	UnitState = XComGameState_Unit(BuildTrack.StateObject_NewState);
	if (UnitState == None)
	{
		return;
	}

	class'X2Action_MindControlled'.static.AddToVisualizationTree(BuildTrack, VisualizeGameState.GetContext(), false, BuildTrack.LastActionAdded);
	
	// pan to the networked unit
	class'X2StatusEffects'.static.AddEffectCameraPanToAffectedUnitToTrack(BuildTrack, VisualizeGameState.GetContext());
	class'X2StatusEffects'.static.AddEffectSoundAndFlyOverToTrack(BuildTrack, VisualizeGameState.GetContext(), FriendlyName, '', eColor_Bad,,8.0f);
	/*class'X2StatusEffects'.static.AddEffectMessageToTrack(
		BuildTrack,
		default.NeuralNetworkEffectAcquiredString,
		VisualizeGameState.GetContext(),
		FriendlyName,
		"img:///UILibrary_MZChimeraIcons.Ability_PsiDomain",
		eUIState_Good);*/
}

simulated function AddX2ActionsForVisualization_Tick(XComGameState VisualizeGameState, out VisualizationActionMetadata BuildTrack, const int TickIndex, XComGameState_Effect EffectState)
{
	local XComGameState_Unit UnitState;
	local bool bReportDeadUnits;

	super.AddX2ActionsForVisualization_Tick(VisualizeGameState, BuildTrack, TickIndex, EffectState);
	bReportDeadUnits = ShouldReportDeadUnitsForVisualization(VisualizeGameState, EffectState);

	UnitState = XComGameState_Unit(BuildTrack.StateObject_NewState);
	if (UnitState == None || (!bReportDeadUnits && !UnitState.IsAlive()))
	{
		return; // dead units should not be reported
	}

	class'X2StatusEffects'.static.UpdateUnitFlag(BuildTrack, VisualizeGameState.GetContext());
}

simulated function AddX2ActionsForVisualization_Removed(XComGameState VisualizeGameState, out VisualizationActionMetadata BuildTrack, const name EffectApplyResult, XComGameState_Effect RemovedEffect)
{
	local XComGameState_Unit UnitState;
	local bool bReportDeadUnits;

	super.AddX2ActionsForVisualization_Removed(VisualizeGameState, BuildTrack, EffectApplyResult, RemovedEffect);
	bReportDeadUnits = ShouldReportDeadUnitsForVisualization(VisualizeGameState, RemovedEffect);

	UnitState = XComGameState_Unit(BuildTrack.StateObject_NewState);
	if (UnitState == None || UnitState.IsUnconscious() || UnitState.bRemovedFromPlay || (!bReportDeadUnits && !UnitState.IsAlive()))
	{
		return; // dead units should not be reported
	}

	class'X2StatusEffects'.static.UpdateUnitFlag(BuildTrack, VisualizeGameState.GetContext());
}

static function GatherEnemiesInNeuralNetwork(StateObjectReference CasterUnitRef, out array<StateObjectReference> NetworkedEnemyRefs, optional int HistoryIndex = -1, optional XComGameState PendingGameState = none)
{
	local XComGameStateHistory History;
	local StateObjectReference EffectRef, TargetObjectRef;
	local XComGameState_Unit HistoryCasterUnitState, PendingCasterUnitState, TargetUnitState;
	local XComGameState_Effect EffectState;
	local array<StateObjectReference> AppliedEffectRefs;
	local int i;

	History = `XCOMHISTORY;
	NetworkedEnemyRefs.Length = 0;

	HistoryCasterUnitState = XComGameState_Unit(History.GetGameStateForObjectID(CasterUnitRef.ObjectID, eReturnType_Reference, HistoryIndex));
	if (PendingGameState != none)
	{
		PendingCasterUnitState = XComGameState_Unit(PendingGameState.GetGameStateForObjectID(CasterUnitRef.ObjectID));
	}

	if (HistoryCasterUnitState == none && PendingCasterUnitState == none)
	{
		return;
	}

	if (HistoryCasterUnitState != none)
	{
		foreach HistoryCasterUnitState.AppliedEffects(EffectRef)
		{
			if (AppliedEffectRefs.Find('ObjectID', EffectRef.ObjectID) == INDEX_NONE)
			{
				AppliedEffectRefs.AddItem(EffectRef);
			}
		}
	}

	if (PendingCasterUnitState != none)
	{
		foreach PendingCasterUnitState.AppliedEffects(EffectRef)
		{
			if (AppliedEffectRefs.Find('ObjectID', EffectRef.ObjectID) == INDEX_NONE)
			{
				AppliedEffectRefs.AddItem(EffectRef);
			}
		}
	}

	// Find all applied Neural Networks by this caster
	for (i = 0; i < AppliedEffectRefs.Length; ++i)
	{
		EffectRef = AppliedEffectRefs[i];
		EffectState = none;
		TargetUnitState = none;

		if (PendingGameState != none)
		{
			EffectState = XComGameState_Effect(PendingGameState.GetGameStateForObjectID(EffectRef.ObjectID));
		}

		if (EffectState == none)
		{
			EffectState = XComGameState_Effect(History.GetGameStateForObjectID(EffectRef.ObjectID, eReturnType_Reference, HistoryIndex));
		}
		if (EffectState != None && EffectState.GetX2Effect().EffectName == default.EffectName)
		{
			TargetObjectRef = EffectState.ApplyEffectParameters.TargetStateObjectRef;

			if (PendingGameState != none)
			{
				TargetUnitState = XComGameState_Unit(PendingGameState.GetGameStateForObjectID(TargetObjectRef.ObjectID));
			}

			if (TargetUnitState == none)
			{
				TargetUnitState = XComGameState_Unit(History.GetGameStateForObjectID(TargetObjectRef.ObjectID, eReturnType_Reference, HistoryIndex));
			}
			if (TargetUnitState != None && !TargetUnitState.IsDead())
			{
				if (NetworkedEnemyRefs.Find('ObjectID', TargetObjectRef.ObjectID) == INDEX_NONE)
				{
					NetworkedEnemyRefs.AddItem(TargetObjectRef);
				}
			}
		}
	}
}

defaultproperties
{
	EffectName="NeuralNetworkEffect"
	bRemoveWhenTargetDies=false
}
