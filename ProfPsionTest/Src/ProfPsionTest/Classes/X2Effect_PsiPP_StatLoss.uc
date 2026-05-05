
class X2Effect_PsiPP_StatLoss extends X2Effect_Persistent;

var EWidgetColor Colour;
var localized string StatChangedMessage;
var float PercentStatLoss;
var ECharStatType StatType;
var name StatLossDeltaValueName;

simulated function name GetStatLossDeltaValueName(XComGameState_Effect EffectState)
{
	if (EffectState == none)
	{
		return default.StatLossDeltaValueName;
	}

	return name(string(default.StatLossDeltaValueName) $ "_" $ string(StatType) $ "_" $ string(EffectState.ObjectID));
}

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameStateHistory History;
	local XComGameState_Unit TargetUnit, TargetUnit_FinalStat;
	local XComGameState_Ability Ability;
	local int TargetUnit_Stat;
	local float StatDelta;
	local name DeltaValueName;

	History = `XCOMHISTORY;
	//ensure the ability exsists
	Ability = XComGameState_Ability(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.AbilityStateObjectRef.ObjectID));
	if (Ability == none)
	{
		Ability = XComGameState_Ability(History.GetGameStateForObjectID(ApplyEffectParameters.AbilityStateObjectRef.ObjectID));
	}

	TargetUnit = XComGameState_Unit(kNewTargetState);
	if (TargetUnit == none)
	{
		TargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(ApplyEffectParameters.TargetStateObjectRef.ObjectID));
		if (TargetUnit != none)
		{
			TargetUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', TargetUnit.ObjectID));
		}
	}

	TargetUnit_FinalStat = TargetUnit;
	if (TargetUnit != none  && Ability != none )
	{
		TargetUnit_Stat = TargetUnit.GetCurrentStat(StatType);
		StatDelta = -(float(TargetUnit_Stat) * PercentStatLoss);
		TargetUnit_FinalStat.ModifyCurrentStat(StatType, StatDelta);
		DeltaValueName = GetStatLossDeltaValueName(NewEffectState);
		TargetUnit_FinalStat.SetUnitFloatValue(DeltaValueName, StatDelta, eCleanup_BeginTactical);
		`log("StatLoss -- TargetUnit: " $ TargetUnit.ObjectID $ " StatType: " $ StatType $ " PercentStatLoss: " $ PercentStatLoss $ " Start Stat " $ TargetUnit_Stat $ " Delta " $ StatDelta $ " Final Stat " $ TargetUnit_FinalStat.GetCurrentStat(StatType), class'X2Ability_PsiPPAbilitySet'.default.EnableLog, 'PsiPP_Specialist');
	}
}

simulated function OnEffectRemoved(const out EffectAppliedData ApplyEffectParameters, XComGameState NewGameState, bool bCleansed, XComGameState_Effect RemovedEffectState)
{
	local XComGameStateHistory History;
	local XComGameState_Unit TargetUnit;
	local UnitValue StoredDeltaValue;
	local name DeltaValueName;

	History = `XCOMHISTORY;
	TargetUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.TargetStateObjectRef.ObjectID));
	if (TargetUnit == none)
	{
		TargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(ApplyEffectParameters.TargetStateObjectRef.ObjectID));
		if (TargetUnit != none)
		{
			TargetUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', TargetUnit.ObjectID));
		}
	}

	if (TargetUnit == none)
	{
		return;
	}

	DeltaValueName = GetStatLossDeltaValueName(RemovedEffectState);
	TargetUnit.GetUnitValue(DeltaValueName, StoredDeltaValue);
	if (StoredDeltaValue.fValue != 0.0f)
	{
		TargetUnit.ModifyCurrentStat(StatType, -StoredDeltaValue.fValue);
		`log("StatLoss removed -- TargetUnit: " $ TargetUnit.ObjectID $ " StatType: " $ StatType $ " Restored Delta " $ (-StoredDeltaValue.fValue) $ " Final Stat " $ TargetUnit.GetCurrentStat(StatType), class'X2Ability_PsiPPAbilitySet'.default.EnableLog, 'PsiPP_Specialist');
	}

	TargetUnit.ClearUnitValue(DeltaValueName);
}

//show a flyover on target
simulated function AddX2ActionsForVisualization(XComGameState VisualizeGameState, out VisualizationActionMetadata ActionMetadata, name EffectApplyResult)
{
	local XComGameState_Unit OldUnitState, NewUnitState;
	local X2Action_PlaySoundAndFlyOver SoundAndFlyOver;
	local int StatChanged;
	local string Msg;

	if (EffectApplyResult == 'AA_Success')
	{
		OldUnitState = XComGameState_Unit(ActionMetadata.StateObject_OldState);
		NewUnitState = XComGameState_Unit(ActionMetadata.StateObject_NewState);
		if (OldUnitState != none && NewUnitState != none)
		{
			//check new stat does not equal old stat, if they did not change StatChanged == 0
			StatChanged = NewUnitState.GetCurrentStat(StatType) - OldUnitState.GetCurrentStat(StatType);
			if (StatChanged != 0)
			{
				SoundAndFlyOver = X2Action_PlaySoundAndFlyOver(class'X2Action_PlaySoundAndFlyOver'.static.AddToVisualizationTree(ActionMetadata, VisualizeGameState.GetContext(), false, ActionMetadata.LastActionAdded));
				Msg = Repl(default.StatChangedMessage, "<StatChanged/>", StatChanged);
				SoundAndFlyOver.SetSoundAndFlyOverParameters(None, Msg, '', Colour);
			}
		}
	}
}

simulated function AddX2ActionsForVisualization_Tick(XComGameState VisualizeGameState, out VisualizationActionMetadata ActionMetadata, const int TickIndex, XComGameState_Effect EffectState)
{
	AddX2ActionsForVisualization(VisualizeGameState, ActionMetadata, 'AA_Success');
	AddX2ActionsForVisualizationSource(VisualizeGameState, ActionMetadata, 'AA_Success');
}

defaultproperties
{
	Colour = eColor_Purple;
	PercentStatLoss = 1.0;
	StatType = eStat_Dodge;
	StatLossDeltaValueName = PsiPP_StatLossDelta;
}
