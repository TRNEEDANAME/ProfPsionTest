
class X2Effect_PsiPP_DodgeLoss extends X2Effect;

var EWidgetColor Colour;

var localized string StatChangedMessage;

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameState_Unit TargetUnit, TargetUnit_FinalDodge;
	local XComGameState_Ability Ability;
	local int TargetUnit_Dodge;
	local int TargetUnit_DodgeNull;

	//ensure the ability exsists?
	Ability = XComGameState_Ability(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.AbilityStateObjectRef.ObjectID));
	if (Ability == none)
	{
		Ability = XComGameState_Ability(`XCOMHISTORY.GetGameStateForObjectID(ApplyEffectParameters.AbilityStateObjectRef.ObjectID));
	}

		// Target has 1 Effect :
		// 1. Lower dodge to 0
		TargetUnit = XComGameState_Unit(kNewTargetState);
		TargetUnit_FinalDodge = XComGameState_Unit(kNewTargetState);
	if (TargetUnit != none  && Ability != none )
	{
		TargetUnit_Dodge = TargetUnit.GetCurrentStat(eStat_Dodge);
		TargetUnit_DodgeNull = TargetUnit_Dodge - TargetUnit_Dodge;

		TargetUnit_FinalDodge.ModifyCurrentStat(eStat_Dodge, TargetUnit_DodgeNull);
	}
}

//show a flyover on target
simulated function AddX2ActionsForVisualization(XComGameState VisualizeGameState, out VisualizationActionMetadata ActionMetadata, name EffectApplyResult)
{
	local XComGameState_Unit OldUnitState, NewUnitState;
	local X2Action_PlaySoundAndFlyOver SoundAndFlyOver;
	local int StatChanged_Dodge;
	local string Msg;

	if (EffectApplyResult == 'AA_Success')
	{
		OldUnitState = XComGameState_Unit(ActionMetadata.StateObject_OldState);
		NewUnitState = XComGameState_Unit(ActionMetadata.StateObject_NewState);
		if (OldUnitState != none && NewUnitState != none)
		{
			//check new stat does not equal old stat, if they did not change StatChanged == 0
			StatChanged_Dodge = NewUnitState.GetCurrentStat(eStat_Dodge) - OldUnitState.GetCurrentStat(eStat_Dodge);
			if (StatChanged_Dodge != 0)
			{
				SoundAndFlyOver = X2Action_PlaySoundAndFlyOver(class'X2Action_PlaySoundAndFlyOver'.static.AddToVisualizationTree(ActionMetadata, VisualizeGameState.GetContext(), false, ActionMetadata.LastActionAdded));
				Msg = Repl(default.StatChangedMessage, "<StatChanged/>", StatChanged_Dodge);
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
	Colour = eColor_Purple
}
