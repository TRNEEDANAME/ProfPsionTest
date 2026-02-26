class X2Effect_PsiPP_NeuralNetwork_Buff extends X2Effect_Persistent config(PsiPPTemplateSkills);

var() int NetworkedIndex;
var() int PsiPP_ProfTier1_PsiOffenseBuff;
var() int PsiPP_ProfTier3_PsiOffenseBuff;

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameStateHistory History;
	local XComGameState_Unit UnitState;
	local array<StateObjectReference> NetworkedEnemyRefs;
	local int NumNetworkedUnits;
	local XComGameState_Ability AbilityState;
	local StateObjectReference				CasterRef;
	local int CalculatedValue;
	local int i;

	History = `XCOMHISTORY;
	UnitState = XComGameState_Unit(kNewTargetState);
	CasterRef = ApplyEffectParameters.SourceStateObjectRef;

	class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(CasterRef, NetworkedEnemyRefs);
	NumNetworkedUnits = NetworkedEnemyRefs.Length;

	`assert(NumNetworkedUnits != INDEX_NONE);

	if (NumNetworkedUnits <= 0)
	{
		return;
	}

	if (NumNetworkedUnits >= 1)
	{
		if (UnitState.HasSoldierAbility('PsiPP_ProficiencyTier3'))
		{
			CalculatedValue = NumNetworkedUnits * class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_PsiBuff_T3;
			PsiPP_ProfTier3_PsiOffenseBuff = CalculatedValue;
		}

		else
		{
			CalculatedValue = NumNetworkedUnits * class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_PsiBuff;
			PsiPP_ProfTier1_PsiOffenseBuff = CalculatedValue;
		}
	}

	if (UnitState.HasSoldierAbility('PsiPP_OverHeat'))
	{
		// Iterate through the abilities and reduce cooldowns if the ability has one
		for (i = 0; i < UnitState.Abilities.Length; ++i)
		{
			AbilityState = XComGameState_Ability(History.GetGameStateForObjectID(UnitState.Abilities[i].ObjectID));
			if (AbilityState != None && AbilityState.iCooldown > 0 && AbilityState.GetMyTemplate().AbilitySourceName == 'eAbilitySource_Psionic')
			{
				// Reduce the cooldown by an additional turn for every three Networked units
				AbilityState = XComGameState_Ability(NewGameState.ModifyStateObject(AbilityState.Class, AbilityState.ObjectID));
				AbilityState.iCooldown -= NumNetworkedUnits / 3;
			}
		}
	}
}

DefaultProperties
{
	DuplicateResponse = eDupe_Ignore
	bDisplayInSpecialDamageMessageUI = true
	EffectName = "NeuralNetwork"
}
