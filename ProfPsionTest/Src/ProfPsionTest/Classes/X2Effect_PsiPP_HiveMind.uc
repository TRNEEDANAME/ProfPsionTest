class X2Effect_PsiPP_HiveMind extends X2Effect_PersistentStatChange;

var() int PsiPP_HiveMind_DamageIncrease_Effect;
var name HiveMindAimBonusValueName;
var name HiveMindCritBonusValueName;
var name HiveMindDamageBonusValueName;

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameStateHistory History;
	local XComGameState_Unit TargetUnit;
	local StateObjectReference CasterRef;
	local array<StateObjectReference> NetworkedRefs;
	local int NetworkSize;
	local int AimBonus;
	local int CritBonus;
	local int DamageBonus;

	History = `XCOMHISTORY;
	TargetUnit = XComGameState_Unit(kNewTargetState);
	if (TargetUnit == none)
	{
		TargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(ApplyEffectParameters.TargetStateObjectRef.ObjectID));
		if (TargetUnit != none)
		{
			TargetUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', TargetUnit.ObjectID));
		}
	}

	if (TargetUnit == none)
	{
		return;
	}

	CasterRef = ApplyEffectParameters.SourceStateObjectRef;
	class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(CasterRef, NetworkedRefs);
	NetworkSize = NetworkedRefs.Length + 1;

	AimBonus = NetworkSize * class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_HiveMind_AimBuff;
	CritBonus = NetworkSize * class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_HiveMind_CritChanceBuff;
	DamageBonus = (NetworkSize / 2) * class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_HiveMind_DamageIncrease;

	TargetUnit.ModifyCurrentStat(eStat_Offense, AimBonus);
	TargetUnit.ModifyCurrentStat(eStat_CritChance, CritBonus);

	TargetUnit.SetUnitFloatValue(default.HiveMindAimBonusValueName, AimBonus, eCleanup_BeginTactical);
	TargetUnit.SetUnitFloatValue(default.HiveMindCritBonusValueName, CritBonus, eCleanup_BeginTactical);
	TargetUnit.SetUnitFloatValue(default.HiveMindDamageBonusValueName, DamageBonus, eCleanup_BeginTactical);
}

simulated function OnEffectRemoved(const out EffectAppliedData ApplyEffectParameters, XComGameState NewGameState, bool bCleansed, XComGameState_Effect RemovedEffectState)
{
	local XComGameStateHistory History;
	local XComGameState_Unit TargetUnit;
	local UnitValue AimBonusValue;
	local UnitValue CritBonusValue;

	History = `XCOMHISTORY;
	TargetUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.TargetStateObjectRef.ObjectID));
	if (TargetUnit == none)
	{
		TargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(ApplyEffectParameters.TargetStateObjectRef.ObjectID));
		if (TargetUnit != none)
		{
			TargetUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', TargetUnit.ObjectID));
		}
	}

	if (TargetUnit == none)
	{
		return;
	}

	TargetUnit.GetUnitValue(default.HiveMindAimBonusValueName, AimBonusValue);
	TargetUnit.GetUnitValue(default.HiveMindCritBonusValueName, CritBonusValue);

	if (AimBonusValue.fValue != 0)
	{
		TargetUnit.ModifyCurrentStat(eStat_Offense, -int(AimBonusValue.fValue));
	}

	if (CritBonusValue.fValue != 0)
	{
		TargetUnit.ModifyCurrentStat(eStat_CritChance, -int(CritBonusValue.fValue));
	}

	TargetUnit.ClearUnitValue(default.HiveMindAimBonusValueName);
	TargetUnit.ClearUnitValue(default.HiveMindCritBonusValueName);
	TargetUnit.ClearUnitValue(default.HiveMindDamageBonusValueName);
}

function int GetAttackingDamageModifier(XComGameState_Effect EffectState, XComGameState_Unit Attacker, Damageable TargetDamageable, XComGameState_Ability AbilityState, const out EffectAppliedData AppliedData, const int CurrentDamage, optional XComGameState NewGameState)
{
	local UnitValue DamageBonusValue;

	if (Attacker == none)
	{
		return 0;
	}

	if (CurrentDamage <= 0)
	{
		return 0;
	}

	if (!class'XComGameStateContext_Ability'.static.IsHitResultHit(AppliedData.AbilityResultContext.HitResult))
	{
		return 0;
	}

	Attacker.GetUnitValue(default.HiveMindDamageBonusValueName, DamageBonusValue);
	if (DamageBonusValue.fValue <= 0)
	{
		return 0;
	}

	PsiPP_HiveMind_DamageIncrease_Effect = int(DamageBonusValue.fValue);
	return PsiPP_HiveMind_DamageIncrease_Effect;
}

defaultproperties
{
	bDisplayInSpecialDamageMessageUI = true
	HiveMindAimBonusValueName = "PsiPP_HiveMindAimBonus"
	HiveMindCritBonusValueName = "PsiPP_HiveMindCritBonus"
	HiveMindDamageBonusValueName = "PsiPP_HiveMindDamageBonus"
}
