class X2Effect_PsiPP_NeuralNetwork_Buff extends X2Effect_Persistent config(PsiPPTemplateSkills);

var() int NetworkedIndex;
var() int PsiPP_NeuralNetworkTier1_PsiBuff;
var name ConnectedPsiBonusUnitValueName;
var localized string NeuralNetworkName;
var localized string NeuralNetworkBuffDynamicDescription;
var localized string NeuralNetworkBuffTier2Description;
var localized string NeuralNetworkBuffTier3Description;

simulated private function UpdateDynamicDisplayInfo(XComGameState_Unit SourceUnit, int NumNetworkedUnits, int PerUnitBonus, int TotalPsiBonus, int Tier2Bonus, int Tier3Bonus, int NumDeadNetworkedUnits)
{
    local string AbilityName;
	local string DescriptionText;
	local string Tier2LineText;
	local string Tier3LineText;

    AbilityName = default.NeuralNetworkName;
	DescriptionText = default.NeuralNetworkBuffDynamicDescription;
	DescriptionText = Repl(DescriptionText, "{PsiPP_UnitCount}", "<Ability:PsiPP_NeuralNetwork_NumOfUnits_ABH/>", false);
	DescriptionText = Repl(DescriptionText, "{PsiPP_PsiOffensePerUnit}", "<Ability:PsiPP_NeuralNetwork_PerUnitPsiBuff_ABH/>", false);
	DescriptionText = Repl(DescriptionText, "{PsiPP_PsiOffenseTotal}", "<Ability:PsiPP_NeuralNetwork_TotalPsiBuff_ABH/>", false);

	Tier2LineText = default.NeuralNetworkBuffTier2Description;
	Tier2LineText = Repl(Tier2LineText, "{PsiPP_Tier2_PsiOffensePerDeadUnit}", "<Ability:PsiPP_NeuralNetworkTier2_PsiBuff_ABH/>", false);
	Tier2LineText = Repl(Tier2LineText, "{PsiPP_Tier2_TotalDamage}", "<Ability:PsiPP_NeuralNetworkTier2_TotalDamage_ABH/>", false);
	Tier2LineText = Repl(Tier2LineText, "{TIER2_DAMAGE}", "<Ability:PsiPP_NeuralNetworkTier2_TotalDamage_ABH/>", false);
	Tier2LineText = Repl(Tier2LineText, "{PsiPP_Tier2_DeadUnitCount}", "<Ability:PsiPP_Tier2_DeadUnitCount_ABH/>", false);
	Tier2LineText = Repl(Tier2LineText, "{PsiPP_Tier2_PsiOffenseTotal}", "<Ability:PsiPP_Tier2_PsiOffenseTotal_ABH/>", false);

	Tier3LineText = default.NeuralNetworkBuffTier3Description;
	Tier3LineText = Repl(Tier3LineText, "{TIER3}", "<Ability:PsiPP_NeuralNetworkTier3_PsiBuff_ABH/>", false);
	Tier3LineText = Repl(Tier3LineText, "{PsiPP_Tier3_CooldownReduction}", "<Ability:PsiPP_NeuralNetworkTier3_CooldownReduction_ABH/>", false);

	DescriptionText $= "<br/>" $ Tier2LineText;
	DescriptionText $= "<br/>" $ Tier3LineText;

	SetDisplayInfo(
		ePerkBuff_Passive,
		AbilityName,
		DescriptionText,
		"img:///UILibrary_MZChimeraIcons.Ability_NeuralNetwork",
		true,
		,
		'eAbilitySource_Psionic');
}

static function int GetNetworkedUnitCountForRef(StateObjectReference CasterRef)
{
	local array<StateObjectReference> NetworkedEnemyRefs;

	class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(CasterRef, NetworkedEnemyRefs);
	return NetworkedEnemyRefs.Length;
}

static function int GetDeadNetworkedUnitCountForRef(StateObjectReference CasterRef, optional int HistoryIndex = -1, optional XComGameState PendingGameState = none)
{
	local XComGameStateHistory History;
	local StateObjectReference EffectRef, TargetObjectRef;
	local XComGameState_Unit HistoryCasterUnitState, PendingCasterUnitState, TargetUnitState;
	local XComGameState_Effect EffectState;
	local array<StateObjectReference> AppliedEffectRefs;
	local array<StateObjectReference> DeadNetworkedRefs;
	local int i;

	History = `XCOMHISTORY;

	HistoryCasterUnitState = XComGameState_Unit(History.GetGameStateForObjectID(CasterRef.ObjectID, eReturnType_Reference, HistoryIndex));
	if (PendingGameState != none)
	{
		PendingCasterUnitState = XComGameState_Unit(PendingGameState.GetGameStateForObjectID(CasterRef.ObjectID));
	}

	if (HistoryCasterUnitState == none && PendingCasterUnitState == none)
	{
		return 0;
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

		if (EffectState != none && EffectState.GetX2Effect().EffectName == class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName)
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

			if (TargetUnitState != none && TargetUnitState.IsDead())
			{
				if (DeadNetworkedRefs.Find('ObjectID', TargetObjectRef.ObjectID) == INDEX_NONE)
				{
					DeadNetworkedRefs.AddItem(TargetObjectRef);
				}
			}
		}
	}

	return DeadNetworkedRefs.Length;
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
	local int ConnectedBonus;

	if (SourceUnit == none)
	{
		return 0;
	}

	ConnectedBonus = GetNetworkedUnitCountForUnit(SourceUnit) * GetPerUnitPsiBonusForUnit(SourceUnit);

	return ConnectedBonus;
}

static function int GetDeadConnectedPsiBonusForUnit(XComGameState_Unit SourceUnit)
{
	local int DeadNetworkBonus;

	if (SourceUnit == none)
	{
		return 0;
	}

	if (SourceUnit.HasSoldierAbility('PsiPP_ProficiencyTier2') || SourceUnit.HasSoldierAbility('PsiPP_ProficiencyTier3'))
	{
		DeadNetworkBonus = GetDeadNetworkedUnitCountForRef(SourceUnit.GetReference()) * class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier2_PsiBuff;
	}

	return DeadNetworkBonus;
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
	local int NumDeadNetworkedUnits;
	local int PerUnitBonus;
	local int DesiredConnectedBonus;
	local int DeadNetworkBonus;
	local int DeltaBonus;
	local int EffectivePsi;
	local array<StateObjectReference> NetworkedEnemyRefs;
	local int InferredNetworkCount;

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
		`log("NeuralNetworkBuff: SourceUnit not found during recalc", class'X2Ability_PsiPPAbilitySet'.default.EnableLog);
		return false;
	}

	// Get existing bonus to infer last known network state
	SourceUnit.GetUnitValue(default.ConnectedPsiBonusUnitValueName, ExistingBonusValue);
	
	NumNetworkedUnits = 0;
	class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(ApplyEffectParameters.SourceStateObjectRef, NetworkedEnemyRefs, -1, NewGameState);
	NumNetworkedUnits = NetworkedEnemyRefs.Length;
	NumDeadNetworkedUnits = GetDeadNetworkedUnitCountForRef(ApplyEffectParameters.SourceStateObjectRef, -1, NewGameState);
	NetworkedIndex = NumNetworkedUnits;
	PerUnitBonus = GetPerUnitPsiBonusForUnit(SourceUnit);
	DeadNetworkBonus = 0;

	if (SourceUnit.HasSoldierAbility('PsiPP_ProficiencyTier2') || SourceUnit.HasSoldierAbility('PsiPP_ProficiencyTier3'))
	{
		DeadNetworkBonus = NumDeadNetworkedUnits * class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier2_PsiBuff;
	}

	// Validate network count against existing state to catch stale reads during event cascades
	if (PerUnitBonus > 0)
	{
		InferredNetworkCount = int(ExistingBonusValue.fValue - DeadNetworkBonus) / PerUnitBonus;
		// If gathered count drops suddenly while existing bonus is non-zero, it's likely a stale read
		// Only accept it if we're actually losing units or if this is the initial calculation
		if (NumNetworkedUnits == 0 && ExistingBonusValue.fValue > 0 && (NumDeadNetworkedUnits == 0) && InferredNetworkCount > 0)
		{
			`log("NeuralNetworkBuff: Rejecting stale network count=0 for unit=" $ SourceUnit.ObjectID $ 
				" existing=" $ int(ExistingBonusValue.fValue) $ " inferred=" $ InferredNetworkCount, 
				class'X2Ability_PsiPPAbilitySet'.default.EnableLog);
			return false;
		}
	}

	DesiredConnectedBonus = (NumNetworkedUnits * PerUnitBonus) + DeadNetworkBonus;
	UpdateDynamicDisplayInfo(
		SourceUnit,
		NumNetworkedUnits,
		PerUnitBonus,
		DesiredConnectedBonus,
		class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier2_PsiBuff,
		class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier3_PsiBuff,
		NumDeadNetworkedUnits);

	DeltaBonus = DesiredConnectedBonus - int(ExistingBonusValue.fValue);

	`log("NeuralNetworkBuff: Unit=" $ SourceUnit.ObjectID $
		" NetworkCount=" $ NumNetworkedUnits $
		" DeadNetworkCount=" $ NumDeadNetworkedUnits $
		" PerUnit=" $ PerUnitBonus $
		" DeadBonus=" $ DeadNetworkBonus $
		" Existing=" $ int(ExistingBonusValue.fValue) $
		" Desired=" $ DesiredConnectedBonus $
		" Delta=" $ DeltaBonus, class'X2Ability_PsiPPAbilitySet'.default.EnableLog);

	if (DeltaBonus > 0)
	{
		EffectivePsi = SourceUnit.GetCurrentStat(eStat_PsiOffense) + DesiredConnectedBonus;
		`log("NeuralNetworkBuff: Unit=" $ SourceUnit.ObjectID $	" EffectivePsi=" $ EffectivePsi, class'X2Ability_PsiPPAbilitySet'.default.EnableLog);
		SourceUnit.SetCurrentStat(eStat_PsiOffense, EffectivePsi );
		`log("Unit=" $ SourceUnit.ObjectID $ " PostSetEffectivePsi=" $ SourceUnit.GetCurrentStat(eStat_PsiOffense), class'X2Ability_PsiPPAbilitySet'.default.EnableLog);
	}
	else if (DeltaBonus < 0)
	{
		// Handle decrease in bonus (e.g., networkcount dropped)
		EffectivePsi = SourceUnit.GetCurrentStat(eStat_PsiOffense) + DeltaBonus;
		`log("NeuralNetworkBuff: Unit=" $ SourceUnit.ObjectID $
			" Reducing EffectivePsi=" $ EffectivePsi, class'X2Ability_PsiPPAbilitySet'.default.EnableLog);
		SourceUnit.SetCurrentStat(eStat_PsiOffense, EffectivePsi);
	}
	`log("Unit=" $ SourceUnit.ObjectID $ " Unit base psi=" $ SourceUnit.GetCurrentStat(eStat_PsiOffense) $ " Desired psi=" $ EffectivePsi, class'X2Ability_PsiPPAbilitySet'.default.EnableLog);

	// Update the unit value to track current bonus, so it only return true for actual changes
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
	local X2Effect_PsiPP_NeuralNetwork_Buff BuffEffect;
	local XComGameState_Unit SourceUnit;
	local XComGameState_Effect EffectState;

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
		`log("NeuralNetworkBuff: Refresh event for unit=" $ SourceUnit.ObjectID, class'X2Ability_PsiPPAbilitySet'.default.EnableLog);
	}

	// Use NewGameState directly to ensure consistent network state visibility
	// This prevents stale game state snapshots that cause alternating unit counts
    // The count update 4 times if we don't do so
	if (NewGameState != none)
	{
		BuffEffect.RecalculateCasterConnectedPsiBonus(EffectState.ApplyEffectParameters, NewGameState);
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
