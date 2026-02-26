class X2Effect_PsiPP_DrawPower extends X2Effect;

var EWidgetColor Colour;

var localized string StatChangedMessage;

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameState_Unit TargetUnit, SourceUnit;
	local XComGameState_Ability Ability;
	local int TargetUnit_Will;
	local int SourceUnit_Psi;
	local int TargetUnit_WillLowered;
	local int TargetUnit_AimLowered;
	local int SourceUnit_PsiRaised;
	local int WillNerfDivisor;
	local int RequestedWillLoss;
	local int ActualWillLoss;

	//ensure the ability exsists?
	Ability = XComGameState_Ability(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.AbilityStateObjectRef.ObjectID));
	if (Ability == none)
	{
		Ability = XComGameState_Ability(`XCOMHISTORY.GetGameStateForObjectID(ApplyEffectParameters.AbilityStateObjectRef.ObjectID));
	}

	//get the source unit
	SourceUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	if (SourceUnit == none)
	{
		SourceUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	}

		// Target has 2 effects:
		// 1. Lower Will by : (Psion's Psi / Divisor) + Flat
		// 2. Lower Aim by configured amount
		TargetUnit = XComGameState_Unit(kNewTargetState);
	if (TargetUnit != none && SourceUnit != none && Ability != none)
	{
		WillNerfDivisor = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_DrawPower_WillNerfDivisor;
		if (WillNerfDivisor <= 0)
		{
			WillNerfDivisor = 1;
		}

		SourceUnit_Psi = SourceUnit.GetCurrentStat(eStat_PsiOffense);
		RequestedWillLoss = (SourceUnit_Psi / WillNerfDivisor) + class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_DrawPower_WillNerfFlat;

		TargetUnit_Will = TargetUnit.GetCurrentStat(eStat_Will);
		ActualWillLoss = Min(TargetUnit_Will, RequestedWillLoss);
		TargetUnit_WillLowered = -ActualWillLoss;
		TargetUnit_AimLowered = -class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_DrawPower_AimNerf;

		TargetUnit.ModifyCurrentStat(eStat_Will, TargetUnit_WillLowered);
		TargetUnit.ModifyCurrentStat(eStat_Offense, TargetUnit_AimLowered);
	}

	if (SourceUnit != none  && Ability != none )
	{
		// Source has 1 Effect :
		// 1. Increase Psi by half the Will loss
		SourceUnit_PsiRaised = ActualWillLoss / 2;

		SourceUnit.ModifyCurrentStat(eStat_PsiOffense, SourceUnit_PsiRaised);
	}
}

//show a flyover on target
simulated function AddX2ActionsForVisualization(XComGameState VisualizeGameState, out VisualizationActionMetadata ActionMetadata, name EffectApplyResult)
{
	local XComGameState_Unit OldUnitState, NewUnitState;
	local X2Action_PlaySoundAndFlyOver SoundAndFlyOver;
	local int StatChanged_Will, StatChanged_Aim;
	local string Msg;

	if (EffectApplyResult == 'AA_Success')
	{
		OldUnitState = XComGameState_Unit(ActionMetadata.StateObject_OldState);
		NewUnitState = XComGameState_Unit(ActionMetadata.StateObject_NewState);
		if (OldUnitState != none && NewUnitState != none)
		{
			//check new stat does not equal old stat, if they did not change StatChanged == 0
			StatChanged_Will = NewUnitState.GetCurrentStat(eStat_Will) - OldUnitState.GetCurrentStat(eStat_Will);
			StatChanged_Aim = NewUnitState.GetCurrentStat(eStat_Offense) - OldUnitState.GetCurrentStat(eStat_Offense);
			if (StatChanged_Will != 0 || StatChanged_Aim != 0)
			{
				SoundAndFlyOver = X2Action_PlaySoundAndFlyOver(class'X2Action_PlaySoundAndFlyOver'.static.AddToVisualizationTree(ActionMetadata, VisualizeGameState.GetContext(), false, ActionMetadata.LastActionAdded));
				Msg = string(StatChanged_Will)$" Will, "$string(StatChanged_Aim)$" Aim";
				SoundAndFlyOver.SetSoundAndFlyOverParameters(None, Msg, '', Colour);
			}
		}
	}
}

//show a flyover on source
simulated function AddX2ActionsForVisualizationSource(XComGameState VisualizeGameState, out VisualizationActionMetadata ActionMetadata, name EffectApplyResult)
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
			StatChanged = NewUnitState.GetCurrentStat(eStat_PsiOffense) - OldUnitState.GetCurrentStat(eStat_PsiOffense);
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
	Colour = eColor_Purple
}
