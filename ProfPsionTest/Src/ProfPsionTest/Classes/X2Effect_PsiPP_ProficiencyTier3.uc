class X2Effect_PsiPP_ProficiencyTier3 extends X2Effect_Persistent;

static function bool PsiPP_IsEligibleCooldownAbility(XComGameState_Ability AbilityState)
{
	local X2AbilityTemplate AbilityTemplate;
	local array<name> EligibleAbilityNames;
	local name AbilityTemplateName;
	local int AbilityIndex;

	if (AbilityState == none)
	{
		return false;
	}

	AbilityTemplate = AbilityState.GetMyTemplate();
	if (AbilityTemplate == none)
	{
		return false;
	}

	AbilityTemplateName = AbilityTemplate.DataName;
	EligibleAbilityNames = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_ProficiencyTier3_IncludedAbilities;

	for (AbilityIndex = 0; AbilityIndex < EligibleAbilityNames.Length; ++AbilityIndex)
	{
		if (EligibleAbilityNames[AbilityIndex] == AbilityTemplateName)
		{
			return true;
		}
	}

	return false;
}

simulated function bool OnEffectTicked(const out EffectAppliedData ApplyEffectParameters, XComGameState_Effect kNewEffectState, XComGameState NewGameState, bool FirstApplication, XComGameState_Player Player)
{
	local XComGameState_Unit SourceUnit;

	SourceUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	if (SourceUnit == none)
	{
		SourceUnit = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	}
	if (SourceUnit == none)
	{
		return super.OnEffectTicked(ApplyEffectParameters, kNewEffectState, NewGameState, FirstApplication, Player);
	}

	ApplyCooldownReduction(SourceUnit.ObjectID, NewGameState);

	return super.OnEffectTicked(ApplyEffectParameters, kNewEffectState, NewGameState, FirstApplication, Player);
}

static function ApplyCooldownReduction(int SourceUnitObjectID, XComGameState NewGameState)
{
	local XComGameStateHistory History;
	local XComGameState_Unit UnitState;
	local XComGameState_Ability AbilityState;
	local int i;
	local StateObjectReference				CasterRef;
	local array<StateObjectReference>		NetworkedEnemyRefs;
	local int								NetworkedIndex;
	local int                               CooldownReduction;

	History = `XCOMHISTORY;
	UnitState = XComGameState_Unit(NewGameState.GetGameStateForObjectID(SourceUnitObjectID));
	if (UnitState == none)
	{
		UnitState = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', SourceUnitObjectID));
	}

	if (UnitState == none)
	{
		return;
	}

	CasterRef.ObjectID = SourceUnitObjectID;

	class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(CasterRef, NetworkedEnemyRefs);

	NetworkedIndex = NetworkedEnemyRefs.Length;
	`assert(NetworkedIndex != INDEX_NONE);

	if (NetworkedIndex <= 0)
	{
		return;
	}

	`log("ProfTier3 -- Number of networked units: " $ NetworkedIndex, class'X2Ability_PsiPPAbilitySet'.default.EnableLog, 'PsiPP_PsiSpecialist');
	CooldownReduction = (NetworkedIndex / class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier3_AmountUnitsCooldownReduction) * Max(1, class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier3_CooldownReduction);
	`log("ProfTier3 -- Cooldown reduction calculated: " $ CooldownReduction, class'X2Ability_PsiPPAbilitySet'.default.EnableLog, 'PsiPP_PsiSpecialist');
	if (CooldownReduction <= 0)
	{
		return;
	}

	// Iterate through the abilities and reduce cooldowns if the ability has one
	for (i = 0; i < UnitState.Abilities.Length; ++i)
	{
		AbilityState = XComGameState_Ability(History.GetGameStateForObjectID(UnitState.Abilities[i].ObjectID));
		if (AbilityState != none && AbilityState.iCooldown > 0 && PsiPP_IsEligibleCooldownAbility(AbilityState))
		{
			// Reduce the cooldown by an additional turn for every three Networked units
			AbilityState = XComGameState_Ability(NewGameState.ModifyStateObject(AbilityState.Class, AbilityState.ObjectID));
			AbilityState.iCooldown = Max(0, AbilityState.iCooldown - CooldownReduction);
		}
	}
}