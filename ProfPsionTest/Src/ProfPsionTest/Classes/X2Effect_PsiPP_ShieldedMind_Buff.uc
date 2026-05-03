class X2Effect_PsiPP_ShieldedMind_Buff extends X2Effect_Persistent;

var name ShieldedMindWillBonusValueName;
var string ShieldedMindWillBonusFlyoverText;

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameState_Unit TargetUnit;
	local UnitValue ExistingBonusValue;
	local int PsiOffense;
	local int DesiredBonus;
	local int DeltaBonus;

	TargetUnit = XComGameState_Unit(kNewTargetState);
	if (TargetUnit == none)
	{
		return;
	}

	PsiOffense = class'X2Effect_PsiPP_NeuralNetwork_Buff'.static.GetEffectivePsiOffenseForUnit(TargetUnit);
	DesiredBonus = PsiOffense / class'X2Ability_PsiPPAbilitySet'.default.PsiPP_ShieldedMind_PsiOffensePerWillBonus;
	if (DesiredBonus < 0)
	{
		DesiredBonus = 0;
	}

	TargetUnit.GetUnitValue(default.ShieldedMindWillBonusValueName, ExistingBonusValue);
	DeltaBonus = DesiredBonus - int(ExistingBonusValue.fValue);

	if (DeltaBonus != 0)
	{
		TargetUnit.ModifyCurrentStat(eStat_Will, DeltaBonus);
	}

	TargetUnit.SetUnitFloatValue(default.ShieldedMindWillBonusValueName, DesiredBonus, eCleanup_BeginTactical);
}

simulated function OnEffectRemoved(const out EffectAppliedData ApplyEffectParameters, XComGameState NewGameState, bool bCleansed, XComGameState_Effect RemovedEffectState)
{
	local XComGameState_Unit TargetUnit;
	local UnitValue ExistingBonusValue;

	TargetUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.TargetStateObjectRef.ObjectID));
	if (TargetUnit == none)
	{
		TargetUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', ApplyEffectParameters.TargetStateObjectRef.ObjectID));
	}

	if (TargetUnit == none)
	{
		return;
	}

	TargetUnit.GetUnitValue(default.ShieldedMindWillBonusValueName, ExistingBonusValue);
	if (ExistingBonusValue.fValue > 0)
	{
		TargetUnit.ModifyCurrentStat(eStat_Will, -int(ExistingBonusValue.fValue));
	}

	TargetUnit.SetUnitFloatValue(default.ShieldedMindWillBonusValueName, 0, eCleanup_BeginTactical);
}

simulated function AddX2ActionsForVisualization(XComGameState VisualizeGameState, out VisualizationActionMetadata ActionMetadata, const name EffectApplyResult)
{
	local XComGameState_Unit OldUnit;
	local XComGameState_Unit NewUnit;
	local X2Action_PlayAnimation PlayAnim;
	local X2Action_PlaySoundAndFlyOver SoundAndFlyOver;
	local int WillBonusGained;
	local string FlyoverText;

	OldUnit = XComGameState_Unit(ActionMetadata.StateObject_OldState);
	NewUnit = XComGameState_Unit(ActionMetadata.StateObject_NewState);

	if (OldUnit == none || NewUnit == none)
	{
		return;
	}

	WillBonusGained = NewUnit.GetCurrentStat(eStat_Will) - OldUnit.GetCurrentStat(eStat_Will);
	if (WillBonusGained <= 0)
	{
		return;
	}

	PlayAnim = X2Action_PlayAnimation(class'X2Action_PlayAnimation'.static.AddToVisualizationTree(ActionMetadata, VisualizeGameState.GetContext(), false, ActionMetadata.LastActionAdded));
	PlayAnim.Params.AnimName = 'HL_GainingFocus';

	SoundAndFlyOver = X2Action_PlaySoundAndFlyOver(class'X2Action_PlaySoundAndFlyOver'.static.AddToVisualizationTree(ActionMetadata, VisualizeGameState.GetContext(), false, PlayAnim));
	FlyoverText = Repl(default.ShieldedMindWillBonusFlyoverText, "<Amount/>", string(WillBonusGained));
	SoundAndFlyOver.SetSoundAndFlyOverParameters(None, FlyoverText, '', eColor_Good);
}

simulated function AddX2ActionsForVisualization_Tick(XComGameState VisualizeGameState, out VisualizationActionMetadata ActionMetadata, const int TickIndex, XComGameState_Effect EffectState)
{
	AddX2ActionsForVisualization(VisualizeGameState, ActionMetadata, 'AA_Success');
}

DefaultProperties
{
	DuplicateResponse = eDupe_Ignore
	EffectName = "PsiPP_ShieldedMind_Buff"
	ShieldedMindWillBonusValueName = "PsiPP_ShieldedMindWillBonus"
	ShieldedMindWillBonusFlyoverText = "+<Amount/> Will"
}

