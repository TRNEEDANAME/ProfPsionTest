class X2Effect_PsiPP_NeuralNetwork_Buff extends X2Effect_Persistent config(PsiPPTemplateSkills);

var() int NetworkedIndex;
var() int PsiPP_ProfTier1_PsiOffenseBuff;
var() int PsiPP_ProfTier3_PsiOffenseBuff;
var name ConnectedPsiBonusUnitValueName;

static function int GetNetworkedUnitCountForRef(StateObjectReference CasterRef)
{
	local array<StateObjectReference> NetworkedEnemyRefs;

	class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(CasterRef, NetworkedEnemyRefs);
	return NetworkedEnemyRefs.Length;
}

static function int GetNetworkedUnitCountForUnit(XComGameState_Unit SourceUnit)
{
	if (SourceUnit == none)
	{
		return 0;
	}

	return GetNetworkedUnitCountForRef(SourceUnit.GetReference());
}

static function int GetPerUnitPsiBonusForUnit(XComGameState_Unit SourceUnit)
{
	if (SourceUnit != none && SourceUnit.HasSoldierAbility('PsiPP_ProficiencyTier3'))
	{
		return class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_PsiBuff_T3;
	}

	return class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_PsiBuff;
}

static function int GetConnectedPsiBonusForUnit(XComGameState_Unit SourceUnit)
{
	return GetNetworkedUnitCountForUnit(SourceUnit) * GetPerUnitPsiBonusForUnit(SourceUnit);
}

simulated private function RecalculateCasterConnectedPsiBonus(const out EffectAppliedData ApplyEffectParameters, XComGameState NewGameState)
{
	local XComGameStateHistory History;
	local XComGameState_Unit SourceUnit;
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

	NumNetworkedUnits = GetNetworkedUnitCountForRef(ApplyEffectParameters.SourceStateObjectRef);
	NetworkedIndex = NumNetworkedUnits;
	PerUnitBonus = GetPerUnitPsiBonusForUnit(SourceUnit);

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
}

function RegisterForEvents(XComGameState_Effect EffectGameState)
{
	local Object ListenerObj;
	local X2EventManager EventMgr;

	ListenerObj = EffectGameState;
	EventMgr = `XEVENTMGR;

	EventMgr.RegisterForEvent(ListenerObj, class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_PsiBuff_TriggerEventName, RefreshNeuralNetworkPsiBonus, ELD_OnStateSubmitted,,,, EffectGameState);
}

static function EventListenerReturn RefreshNeuralNetworkPsiBonus(Object EventData, Object EventSource, XComGameState NewGameState, Name EventID, Object CallbackData)
{
	local XComGameState_Effect EffectState;
	local X2Effect_PsiPP_NeuralNetwork_Buff BuffEffect;

	EffectState = XComGameState_Effect(CallbackData);
	if (EffectState == none || EffectState.bRemoved)
	{
		return ELR_NoInterrupt;
	}

	BuffEffect = X2Effect_PsiPP_NeuralNetwork_Buff(EffectState.GetX2Effect());
	if (BuffEffect == none)
	{
		return ELR_NoInterrupt;
	}

	BuffEffect.RecalculateCasterConnectedPsiBonus(EffectState.ApplyEffectParameters, NewGameState);
	return ELR_NoInterrupt;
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
