class X2Effect_PsiPP_NeuralNetwork_Buff extends X2Effect_Persistent config(PsiPPTemplateSkills);

var() int NetworkedIndex;
var() int PsiPP_NeuralNetworkTier1_PsiBuff;
var name ConnectedPsiBonusUnitValueName;
var localized string NeuralNetworkBuffDynamicDescription;
var localized string NeuralNetworkBuffTier2Description;
var localized string NeuralNetworkBuffTier3Description;

simulated private function UpdateDynamicDisplayInfo(XComGameState_Unit SourceUnit, int NumNetworkedUnits, int PerUnitBonus, int TotalPsiBonus, int Tier2Bonus, int Tier3Bonus)
{
	local string DescriptionText;
	local string TierText;

	DescriptionText = default.NeuralNetworkBuffDynamicDescription;
	DescriptionText = Repl(DescriptionText, "{COUNT}", string(NumNetworkedUnits), false);
	DescriptionText = Repl(DescriptionText, "{PER_UNIT}", string(PerUnitBonus), false);
	DescriptionText = Repl(DescriptionText, "{TOTAL}", string(TotalPsiBonus), false);

<<<<<<< HEAD
	if (SourceUnit.HasSoldierAbility('PsiPP_ProficiencyTier2'))
=======
	if (UnitHasEffectClass(SourceUnit, class'X2Effect_PsiPP_ProficiencyTier2'))
>>>>>>> 169a90e299da05690534e886e8c175d7390b4f54
	{
		TierText = default.NeuralNetworkBuffTier2Description;
		TierText = Repl(TierText, "{TIER2}", string(Tier2Bonus), false);
		DescriptionText $= "<br/>" $ TierText;
	}

<<<<<<< HEAD
	if (SourceUnit.HasSoldierAbility('PsiPP_ProficiencyTier3'))
=======
	if (UnitHasEffectClass(SourceUnit, class'X2Effect_PsiPP_ProficiencyTier3'))
>>>>>>> 169a90e299da05690534e886e8c175d7390b4f54
	{
		TierText = default.NeuralNetworkBuffTier3Description;
		TierText = Repl(TierText, "{TIER3}", string(Tier3Bonus), false);
		DescriptionText $= "<br/>" $ TierText;
	}

	SetDisplayInfo(
		ePerkBuff_Passive,
		class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_Name,
		DescriptionText,
		"img:///UILibrary_MZChimeraIcons.Ability_NeuralNetwork",
		true,
		,
		'eAbilitySource_Psionic');
}
<<<<<<< HEAD
=======

static function bool UnitHasEffectClass(XComGameState_Unit UnitState, class<X2Effect> EffectClass)
{
	local XComGameStateHistory History;
	local StateObjectReference EffectRef;
	local XComGameState_Effect EffectState;
	local X2Effect ActiveEffect;

	if (UnitState == none || EffectClass == none)
	{
		return false;
	}

	History = `XCOMHISTORY;
	foreach UnitState.AffectedByEffects(EffectRef)
	{
		EffectState = XComGameState_Effect(History.GetGameStateForObjectID(EffectRef.ObjectID));
		if (EffectState == none || EffectState.bRemoved)
		{
			continue;
		}

		ActiveEffect = EffectState.GetX2Effect();
		if (ActiveEffect != none && ActiveEffect.IsA(EffectClass.Name))
		{
			return true;
		}
	}

	return false;
}
>>>>>>> 169a90e299da05690534e886e8c175d7390b4f54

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
		return class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier3_PsiBuff;
	}

	return class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier1_PsiBuff;
}

static function int GetConnectedPsiBonusForUnit(XComGameState_Unit SourceUnit)
{
	return GetNetworkedUnitCountForUnit(SourceUnit) * GetPerUnitPsiBonusForUnit(SourceUnit);
}

static function int GetEffectivePsiOffenseForUnit(XComGameState_Unit SourceUnit)
{
	local UnitValue ConnectedBonusValue;

	if (SourceUnit == none)
	{
		return 0;
	}

	SourceUnit.GetUnitValue(default.ConnectedPsiBonusUnitValueName, ConnectedBonusValue);
	return SourceUnit.GetCurrentStat(eStat_PsiOffense) + int(ConnectedBonusValue.fValue);
}

simulated private function bool RecalculateCasterConnectedPsiBonus(const out EffectAppliedData ApplyEffectParameters, XComGameState NewGameState)
{
	local XComGameStateHistory History;
	local XComGameState_Unit SourceUnit;
	local UnitValue ExistingBonusValue;
	local int NumNetworkedUnits;
	local int PerUnitBonus;
	local int DesiredConnectedBonus;
	local int DeltaBonus;
	local int EffectivePsi;
	local array<StateObjectReference> NetworkedEnemyRefs;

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
		`log("NeuralNetworkBuff: SourceUnit not found during recalc", class'X2Ability_PsiPPAbilitySet'.default.bLog);
		return false;
	}

	NumNetworkedUnits = 0;
	class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(ApplyEffectParameters.SourceStateObjectRef, NetworkedEnemyRefs, -1, NewGameState);
	NumNetworkedUnits = NetworkedEnemyRefs.Length;
	NetworkedIndex = NumNetworkedUnits;
	PerUnitBonus = GetPerUnitPsiBonusForUnit(SourceUnit);

	DesiredConnectedBonus = NumNetworkedUnits * PerUnitBonus;
	UpdateDynamicDisplayInfo(
		SourceUnit,
		NumNetworkedUnits,
		PerUnitBonus,
		DesiredConnectedBonus,
		class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier2_PsiBuff,
		class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier3_PsiBuff);

	SourceUnit.GetUnitValue(default.ConnectedPsiBonusUnitValueName, ExistingBonusValue);
	DeltaBonus = DesiredConnectedBonus - int(ExistingBonusValue.fValue);

	`log("NeuralNetworkBuff: Unit=" $ SourceUnit.ObjectID $
		" NetworkCount=" $ NumNetworkedUnits $
		" PerUnit=" $ PerUnitBonus $
		" Existing=" $ int(ExistingBonusValue.fValue) $
		" Desired=" $ DesiredConnectedBonus $
		" Delta=" $ DeltaBonus, class'X2Ability_PsiPPAbilitySet'.default.bLog);

	if (DeltaBonus != 0)
	{
		EffectivePsi = SourceUnit.GetCurrentStat(eStat_PsiOffense) + DesiredConnectedBonus;
		`log("NeuralNetworkBuff: Unit=" $ SourceUnit.ObjectID $
			" EffectivePsi=" $ EffectivePsi, class'X2Ability_PsiPPAbilitySet'.default.bLog);
	}

	SourceUnit.SetUnitFloatValue(default.ConnectedPsiBonusUnitValueName, DesiredConnectedBonus, eCleanup_BeginTactical);
	return DeltaBonus != 0 || int(ExistingBonusValue.fValue) != DesiredConnectedBonus;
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
	local XComGameStateHistory History;
	local XComGameState ChangeState;
	local XComGameState_Effect EffectState;
	local XComGameState_Effect MutableEffectState;
	local X2Effect_PsiPP_NeuralNetwork_Buff BuffEffect;
	local XComGameState_Unit SourceUnit;
	local bool bHasChanges;

	History = `XCOMHISTORY;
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

	SourceUnit = XComGameState_Unit(EventSource);
	if (SourceUnit != none)
	{
		`log("NeuralNetworkBuff: Refresh event for unit=" $ SourceUnit.ObjectID, class'X2Ability_PsiPPAbilitySet'.default.bLog);
	}

	ChangeState = class'XComGameStateContext_ChangeContainer'.static.CreateChangeState("PsiPP_RefreshNeuralNetworkPsiBonus");
	MutableEffectState = XComGameState_Effect(ChangeState.ModifyStateObject(class'XComGameState_Effect', EffectState.ObjectID));
	if (MutableEffectState != none)
	{
		bHasChanges = BuffEffect.RecalculateCasterConnectedPsiBonus(MutableEffectState.ApplyEffectParameters, ChangeState);
	}

	if (bHasChanges)
	{
		`TACTICALRULES.SubmitGameState(ChangeState);
	}
	else
	{
		History.CleanupPendingGameState(ChangeState);
	}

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
