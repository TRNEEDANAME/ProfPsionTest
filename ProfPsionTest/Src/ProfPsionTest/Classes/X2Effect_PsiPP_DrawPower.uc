class X2Effect_PsiPP_DrawPower extends X2Effect;

var EWidgetColor Colour;

var localized string StatChangedMessage;

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameState_Unit TargetUnit, SourceUnit;
	local XComGameState_Ability Ability;
	local int SourceUnit_Psi;
	local int TargetUnit_WillLowered, TargetUnit_AimLowered, SourceUnit_PsiRaised;
	local int NerfDivisor, NerfFlat;

	//ensure the ability exsists?
	Ability = XComGameState_Ability(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.AbilityStateObjectRef.ObjectID));
	if (Ability == none)
	{
		Ability = XComGameState_Ability(`XCOMHISTORY.GetGameStateForObjectID(ApplyEffectParameters.AbilityStateObjectRef.ObjectID));
	}

	//get the source unit
	//SourceUnit = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	SourceUnit = XComGameState_Unit( NewGameState.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	if (SourceUnit == none)
	{
		SourceUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	}

	if (SourceUnit != none  && Ability != none )
	{
		TargetUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(kNewTargetState.ObjectID));
		if (TargetUnit == none)
		{
			TargetUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', kNewTargetState.ObjectID));
		}

		if (TargetUnit != none)
		{
			NerfDivisor = Max(1, class'X2Ability_PsiPPAbilitySet'.default.PsiPP_DrawPower_WillNerfDivisor);
			NerfFlat = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_DrawPower_WillNerfFlat;

			SourceUnit_Psi = class'X2Effect_PsiPP_NeuralNetwork_Buff'.static.GetEffectivePsiOffenseForUnit(SourceUnit);
			TargetUnit_WillLowered = Min(TargetUnit.GetCurrentStat(eStat_Will), (SourceUnit_Psi / NerfDivisor) + NerfFlat);
			TargetUnit_AimLowered = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_DrawPower_AimNerf;
			SourceUnit_PsiRaised = TargetUnit_WillLowered / 2;

			TargetUnit.ModifyCurrentStat(eStat_Will, -TargetUnit_WillLowered);
			TargetUnit.ModifyCurrentStat(eStat_Offense, -TargetUnit_AimLowered);
			SourceUnit.ModifyCurrentStat(eStat_PsiOffense, SourceUnit_PsiRaised);
		}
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
			if (StatChanged_Will != 0 && StatChanged_Aim != 0)
			{
				SoundAndFlyOver = X2Action_PlaySoundAndFlyOver(class'X2Action_PlaySoundAndFlyOver'.static.AddToVisualizationTree(ActionMetadata, VisualizeGameState.GetContext(), false, ActionMetadata.LastActionAdded));
				Msg = Repl(default.StatChangedMessage, "<StatChanged/>", StatChanged_Will);
				Msg = Repl(default.StatChangedMessage, "<StatChanged/>", StatChanged_Aim);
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
