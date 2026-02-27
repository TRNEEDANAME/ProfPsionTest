class X2Effect_PsiPP_OverKill_AoE extends X2Effect_Persistent config(PsiPPSkills);

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameState_Unit AoETargetUnit;
	local XComGameState_Unit DeadUnit;
	local XComGameState_Unit CandidateUnit;
	local XComGameStateHistory History;
	local XComGameStateContext_Ability AbilityContext;
	local UnitValue OverKillValue;
	local int OverKillDamage;
	local int TargetCurrentHP;
	local int TargetProjectedHP;
	local XComGameState_Unit MutableTargetUnit;

	History = `XCOMHISTORY;
	AoETargetUnit = XComGameState_Unit(kNewTargetState);
	if (AoETargetUnit == none || AoETargetUnit.IsDead() || AoETargetUnit.bRemovedFromPlay)
	{
		return;
	}

	`LOG("[DisconnectOverkillAoE] Evaluating target" @ AoETargetUnit.ObjectID);

	AbilityContext = XComGameStateContext_Ability(NewGameState.GetContext());
	if (AbilityContext != none && AbilityContext.InputContext.PrimaryTarget.ObjectID > 0)
	{
		CandidateUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(AbilityContext.InputContext.PrimaryTarget.ObjectID));
		if (CandidateUnit == none)
		{
			CandidateUnit = XComGameState_Unit(History.GetGameStateForObjectID(AbilityContext.InputContext.PrimaryTarget.ObjectID));
		}

		if (CandidateUnit != none && CandidateUnit.IsDead())
		{
			DeadUnit = CandidateUnit;
			`LOG("[DisconnectOverkillAoE] Dead unit from PrimaryTarget:" @ DeadUnit.ObjectID);
		}
	}

	if (DeadUnit == none && AbilityContext != none && AbilityContext.InputContext.SourceObject.ObjectID > 0)
	{
		CandidateUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(AbilityContext.InputContext.SourceObject.ObjectID));
		if (CandidateUnit == none)
		{
			CandidateUnit = XComGameState_Unit(History.GetGameStateForObjectID(AbilityContext.InputContext.SourceObject.ObjectID));
		}

		if (CandidateUnit != none && CandidateUnit.IsDead())
		{
			DeadUnit = CandidateUnit;
			`LOG("[DisconnectOverkillAoE] Dead unit from SourceObject:" @ DeadUnit.ObjectID);
		}
	}

	if (DeadUnit == none)
	{
		CandidateUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
		if (CandidateUnit == none)
		{
			CandidateUnit = XComGameState_Unit(History.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
		}

		if (CandidateUnit != none && CandidateUnit.IsDead())
		{
			DeadUnit = CandidateUnit;
			`LOG("[DisconnectOverkillAoE] Dead unit from SourceStateObjectRef:" @ DeadUnit.ObjectID);
		}
	}

	if (DeadUnit == none)
	{
		`LOG("[DisconnectOverkillAoE] No dead unit resolved for overkill lookup.");
		return;
	}

	DeadUnit.GetUnitValue('OverKillDamage', OverKillValue);
	OverKillDamage = int(OverKillValue.fValue);
	TargetCurrentHP = int(AoETargetUnit.GetCurrentStat(eStat_HP));
	TargetProjectedHP = TargetCurrentHP - OverKillDamage;
	`LOG("[DisconnectOverkillAoE] DeadUnit:" @ DeadUnit.ObjectID @ "AoETarget:" @ AoETargetUnit.ObjectID @ "CurrentHP:" @ TargetCurrentHP @ "OverKillDamageRaw:" @ OverKillValue.fValue @ "OverKillDamageInt:" @ OverKillDamage @ "ProjectedHP:" @ TargetProjectedHP);
	if (OverKillDamage <= 0)
	{
		`LOG("[DisconnectOverkillAoE] Skipping target because overkill damage <= 0.");
		return;
	}

	MutableTargetUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', AoETargetUnit.ObjectID));
	if (MutableTargetUnit == none)
	{
		`LOG("[DisconnectOverkillAoE] Failed to get mutable target state for unit" @ AoETargetUnit.ObjectID);
		return;
	}

	MutableTargetUnit.ModifyCurrentStat(eStat_HP, -OverKillDamage);
	`LOG("[DisconnectOverkillAoE] Applied" @ OverKillDamage @ "damage to unit" @ AoETargetUnit.ObjectID @ "ResultingHP:" @ int(MutableTargetUnit.GetCurrentStat(eStat_HP)));

	super.OnEffectAdded(ApplyEffectParameters, kNewTargetState, NewGameState, NewEffectState);
}