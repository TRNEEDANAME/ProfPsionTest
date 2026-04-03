class X2Effect_PsiPP_NeuralInhibition extends X2Effect_Persistent;

var int NeuralInhibitionCooldownTurns;

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameStateHistory History;
	local XComGameState_Unit TargetUnit;
	local XComGameState_Ability AbilityState;
	local X2AbilityTemplate AbilityTemplate;
	local int AbilityIndex;

	super.OnEffectAdded(ApplyEffectParameters, kNewTargetState, NewGameState, NewEffectState);

	History = `XCOMHISTORY;
	TargetUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.TargetStateObjectRef.ObjectID));
	if (TargetUnit == none)
	{
		TargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(ApplyEffectParameters.TargetStateObjectRef.ObjectID));
	}
	if (TargetUnit == none)
	{
		return;
	}

	for (AbilityIndex = 0; AbilityIndex < TargetUnit.Abilities.Length; ++AbilityIndex)
	{
		AbilityState = XComGameState_Ability(History.GetGameStateForObjectID(TargetUnit.Abilities[AbilityIndex].ObjectID));
		if (AbilityState == none)
		{
			continue;
		}

		AbilityTemplate = AbilityState.GetMyTemplate();
		if (AbilityTemplate == none)
		{
			continue;
		}

		if (AbilityTemplate.AbilitySourceName == 'eAbilitySource_Psionic' && !AbilityTemplate.bIsPassive)
		{
			AbilityState = XComGameState_Ability(NewGameState.ModifyStateObject(class'XComGameState_Ability', AbilityState.ObjectID));
			AbilityState.iCooldown = Max(AbilityState.iCooldown, NeuralInhibitionCooldownTurns);
		}
	}
}

function name NeuralInhibition_ApplyChance(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState)
{
	local XComGameStateHistory History;
	local XComGameState_Unit SourceUnit;
	local XComGameState_Unit TargetUnit;
	local int SourcePsi;
	local int TargetPsi;
	local int TargetRoll;
	local int RandRoll;

	History = `XCOMHISTORY;

	SourceUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	if (SourceUnit == none)
	{
		SourceUnit = XComGameState_Unit(History.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	}

	TargetUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.TargetStateObjectRef.ObjectID));
	if (TargetUnit == none)
	{
		TargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(ApplyEffectParameters.TargetStateObjectRef.ObjectID));
	}
	if (SourceUnit == none || TargetUnit == none)
	{
		return 'AA_EffectChanceFailed';
	}

	if (!SourceUnit.HasSoldierAbility('PsiPP_NeuralInhibition'))
	{
		return 'AA_EffectChanceFailed';
	}

	SourcePsi = class'X2Effect_PsiPP_NeuralNetwork_Buff'.static.GetEffectivePsiOffenseForUnit(SourceUnit);
	TargetPsi = class'X2Effect_PsiPP_NeuralNetwork_Buff'.static.GetEffectivePsiOffenseForUnit(TargetUnit);

	TargetRoll = ((SourcePsi * 3) / 2) - TargetPsi;
	TargetRoll = Clamp(TargetRoll, 0, 100);

	RandRoll = `SYNC_RAND_STATIC(100);
	if (RandRoll < TargetRoll)
	{
		return 'AA_Success';
	}

	return 'AA_EffectChanceFailed';
}

DefaultProperties
{
	bApplyOnHit = true
	bApplyOnMiss = false
	EffectName = "PsiPP_NeuralInhibition"
	DuplicateResponse = eDupe_Ignore
	bRemoveWhenTargetDies = true
	NeuralInhibitionCooldownTurns = 1
}