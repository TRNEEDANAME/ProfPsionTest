class X2Effect_PsiPP_NeuralNetwork_Buff extends X2Effect_Persistent config(PsiPPTemplateSkills);

var() int NetworkedIndex;
var() int PsiPP_ProfTier1_PsiOffenseBuff;
var() int PsiPP_ProfTier3_PsiOffenseBuff;
var name ConnectedPsiBonusUnitValueName;

simulated private function RecalculateCasterConnectedPsiBonus(const out EffectAppliedData ApplyEffectParameters, XComGameState NewGameState)
{
	local XComGameStateHistory History;
	local XComGameState_Unit SourceUnit;
	local StateObjectReference CasterRef;
	local array<StateObjectReference> NetworkedEnemyRefs;
	local UnitValue ExistingBonusValue;
	local int NumNetworkedUnits;
	local int PerUnitBonus;
	local int DesiredConnectedBonus;
	local int DeltaBonus;

	History = `XCOMHISTORY;
	SourceUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	if (SourceUnit == none)
	{
		SourceUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	}
	if (SourceUnit == none)
	{
		SourceUnit = XComGameState_Unit(History.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
		if (SourceUnit != none)
		{
			SourceUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', SourceUnit.ObjectID));
		}
	}

	if (SourceUnit == none)
	{
		return;
	}

	CasterRef = ApplyEffectParameters.SourceStateObjectRef;
	class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(CasterRef, NetworkedEnemyRefs);
	NumNetworkedUnits = NetworkedEnemyRefs.Length;
	NetworkedIndex = NumNetworkedUnits;

	if (SourceUnit.HasSoldierAbility('PsiPP_ProficiencyTier3'))
	{
		PerUnitBonus = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_PsiBuff_T3;
	}
	else
	{
		PerUnitBonus = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_PsiBuff;
	}

	DesiredConnectedBonus = NumNetworkedUnits * PerUnitBonus;

	SourceUnit.GetUnitValue(default.ConnectedPsiBonusUnitValueName, ExistingBonusValue);
	DeltaBonus = DesiredConnectedBonus - int(ExistingBonusValue.fValue);

	if (DeltaBonus != 0)
	{
		SourceUnit.ModifyCurrentStat(eStat_PsiOffense, DeltaBonus);
	}

	SourceUnit.SetUnitFloatValue(default.ConnectedPsiBonusUnitValueName, DesiredConnectedBonus, eCleanup_BeginTactical);

	if (SourceUnit.HasSoldierAbility('PsiPP_ProficiencyTier3'))
	{
		PsiPP_ProfTier3_PsiOffenseBuff = DesiredConnectedBonus;
		PsiPP_ProfTier1_PsiOffenseBuff = 0;
	}
	else
	{
		PsiPP_ProfTier1_PsiOffenseBuff = DesiredConnectedBonus;
		PsiPP_ProfTier3_PsiOffenseBuff = 0;
	}

	`XEVENTMGR.TriggerEvent(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_PsiBuff_TriggerEventName, SourceUnit, SourceUnit, NewGameState);
}

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	RecalculateCasterConnectedPsiBonus(ApplyEffectParameters, NewGameState);
}

simulated function OnEffectRemoved(const out EffectAppliedData ApplyEffectParameters, XComGameState NewGameState, bool bCleansed, XComGameState_Effect RemovedEffectState)
{
	RecalculateCasterConnectedPsiBonus(ApplyEffectParameters, NewGameState);
}

DefaultProperties
{
	DuplicateResponse = eDupe_Ignore
	bDisplayInSpecialDamageMessageUI = true
	EffectName = "NeuralNetwork"
	ConnectedPsiBonusUnitValueName = "PsiPP_ConnectedPsiBonus"
}
