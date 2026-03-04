class X2Effect_PsiPP_HiveMind extends X2Effect_PersistentStatChange;

var() int PsiPP_HiveMind_DamageIncrease_Effect;
var localized string HiveMindAimBonusReason;
var localized string HiveMindCritBonusReason;
var localized string HiveMindDamageBonusReason;
var name HiveMindAimBonusValueName;
var name HiveMindCritBonusValueName;
var name HiveMindDamageBonusValueName;

event string GetSpecialDamageMessageName()
{
	return default.HiveMindDamageBonusReason;
}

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
	NetworkSize = NetworkedRefs.Length;

	AimBonus = NetworkSize * class'X2Ability_PsiPPAbilitySet'.default.PsiPP_HiveMind_AimBuff;
	CritBonus = NetworkSize * class'X2Ability_PsiPPAbilitySet'.default.PsiPP_HiveMind_CritChanceBuff;
	DamageBonus = (NetworkSize / 2) * class'X2Ability_PsiPPAbilitySet'.default.PsiPP_HiveMind_DamageIncrease;

	TargetUnit.SetUnitFloatValue(default.HiveMindAimBonusValueName, AimBonus, eCleanup_BeginTactical);
	TargetUnit.SetUnitFloatValue(default.HiveMindCritBonusValueName, CritBonus, eCleanup_BeginTactical);
	TargetUnit.SetUnitFloatValue(default.HiveMindDamageBonusValueName, DamageBonus, eCleanup_BeginTactical);
}

simulated function OnEffectRemoved(const out EffectAppliedData ApplyEffectParameters, XComGameState NewGameState, bool bCleansed, XComGameState_Effect RemovedEffectState)
{
	local XComGameStateHistory History;
	local XComGameState_Unit TargetUnit;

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

	TargetUnit.ClearUnitValue(default.HiveMindAimBonusValueName);
	TargetUnit.ClearUnitValue(default.HiveMindCritBonusValueName);
	TargetUnit.ClearUnitValue(default.HiveMindDamageBonusValueName);
}

function GetToHitModifiers(XComGameState_Effect EffectState, XComGameState_Unit Attacker, XComGameState_Unit Target, XComGameState_Ability AbilityState, class<X2AbilityToHitCalc> ToHitType, bool bMelee, bool bFlanking, bool bIndirectFire, out array<ShotModifierInfo> ShotModifiers)
{
	local StateObjectReference CasterRef;
	local array<StateObjectReference> NetworkedRefs;
	local int NetworkSize;
	local int AimBonus;
	local int CritBonus;
	local ShotModifierInfo AimModifier;
	local ShotModifierInfo CritModifier;

	if (Attacker == none || EffectState == none)
	{
		return;
	}

	CasterRef = EffectState.ApplyEffectParameters.SourceStateObjectRef;
	class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(CasterRef, NetworkedRefs);
	NetworkSize = NetworkedRefs.Length + 1;

	AimBonus = NetworkSize * class'X2Ability_PsiPPAbilitySet'.default.PsiPP_HiveMind_AimBuff;
	CritBonus = NetworkSize * class'X2Ability_PsiPPAbilitySet'.default.PsiPP_HiveMind_CritChanceBuff;

	if (AimBonus > 0)
	{
		AimModifier.ModType = eHit_Success;
		AimModifier.Value = AimBonus;
		AimModifier.Reason = default.HiveMindAimBonusReason;
		ShotModifiers.AddItem(AimModifier);
	}

	if (CritBonus > 0)
	{
		CritModifier.ModType = eHit_Crit;
		CritModifier.Value = CritBonus;
		CritModifier.Reason = default.HiveMindCritBonusReason;
		ShotModifiers.AddItem(CritModifier);
	}
}

function int GetAttackingDamageModifier(XComGameState_Effect EffectState, XComGameState_Unit Attacker, Damageable TargetDamageable, XComGameState_Ability AbilityState, const out EffectAppliedData AppliedData, const int CurrentDamage, optional XComGameState NewGameState)
{
	local StateObjectReference CasterRef;
	local array<StateObjectReference> NetworkedRefs;
	local int NetworkSize;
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

	if (EffectState != none)
	{
		CasterRef = EffectState.ApplyEffectParameters.SourceStateObjectRef;
		class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(CasterRef, NetworkedRefs);
		NetworkSize = NetworkedRefs.Length + 1;
		PsiPP_HiveMind_DamageIncrease_Effect = (NetworkSize / 2) * class'X2Ability_PsiPPAbilitySet'.default.PsiPP_HiveMind_DamageIncrease;

		if (PsiPP_HiveMind_DamageIncrease_Effect > 0)
		{
			return PsiPP_HiveMind_DamageIncrease_Effect;
		}
	}

	Attacker.GetUnitValue(default.HiveMindDamageBonusValueName, DamageBonusValue);
	if (DamageBonusValue.fValue <= 0)
	{
		return 0;
	}

	PsiPP_HiveMind_DamageIncrease_Effect = int(DamageBonusValue.fValue);
	return PsiPP_HiveMind_DamageIncrease_Effect;
}

function float GetPostDefaultAttackingDamageModifier_CH(
	XComGameState_Effect EffectState,
	XComGameState_Unit SourceUnit,
	Damageable Target,
	XComGameState_Ability AbilityState,
	const out EffectAppliedData ApplyEffectParameters,
	float CurrentDamage,
	X2Effect_ApplyWeaponDamage WeaponDamageEffect,
	XComGameState NewGameState)
{
	local StateObjectReference CasterRef;
	local array<StateObjectReference> NetworkedRefs;
	local int NetworkSize;
	local UnitValue DamageBonusValue;

	if (SourceUnit == none)
	{
		return 0.0;
	}

	if (EffectState != none)
	{
		CasterRef = EffectState.ApplyEffectParameters.SourceStateObjectRef;
		class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(CasterRef, NetworkedRefs);
		NetworkSize = NetworkedRefs.Length + 1;
		PsiPP_HiveMind_DamageIncrease_Effect = (NetworkSize / 2) * class'X2Ability_PsiPPAbilitySet'.default.PsiPP_HiveMind_DamageIncrease;

		if (PsiPP_HiveMind_DamageIncrease_Effect > 0)
		{
			return float(PsiPP_HiveMind_DamageIncrease_Effect);
		}
	}

	SourceUnit.GetUnitValue(default.HiveMindDamageBonusValueName, DamageBonusValue);
	if (DamageBonusValue.fValue <= 0)
	{
		return 0.0;
	}

	PsiPP_HiveMind_DamageIncrease_Effect = int(DamageBonusValue.fValue);
	return float(PsiPP_HiveMind_DamageIncrease_Effect);
}

defaultproperties
{
	bDisplayInSpecialDamageMessageUI = true
	HiveMindAimBonusValueName = "PsiPP_HiveMindAimBonus"
	HiveMindCritBonusValueName = "PsiPP_HiveMindCritBonus"
	HiveMindDamageBonusValueName = "PsiPP_HiveMindDamageBonus"
}
