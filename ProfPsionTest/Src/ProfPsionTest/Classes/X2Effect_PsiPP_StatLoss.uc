
class X2Effect_PsiPP_StatLoss extends X2Effect;

var EWidgetColor Colour;
var localized string StatChangedMessage;
var float PercentStatLoss;
var ECharStatType StatType;

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameState_Unit TargetUnit, TargetUnit_FinalStat;
	local XComGameState_Ability Ability;
	local int TargetUnit_Stat;

	//ensure the ability exsists
	Ability = XComGameState_Ability(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.AbilityStateObjectRef.ObjectID));
	if (Ability == none)
	{
		Ability = XComGameState_Ability(`XCOMHISTORY.GetGameStateForObjectID(ApplyEffectParameters.AbilityStateObjectRef.ObjectID));
	}

	TargetUnit = XComGameState_Unit(kNewTargetState);
	TargetUnit_FinalStat = XComGameState_Unit(kNewTargetState);
	if (TargetUnit != none  && Ability != none )
	{
		TargetUnit_Stat = TargetUnit.GetCurrentStat(StatType);
		TargetUnit_FinalStat.ModifyCurrentStat(StatType, TargetUnit_Stat - int(TargetUnit_Stat * PercentStatLoss));
	}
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
}
