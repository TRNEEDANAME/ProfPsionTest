//---------------------------------------------------------------------------------------
//  FILE:   XComDownloadableContentInfo_ProfPsionTest.uc
//
//	Use the X2DownloadableContentInfo class to specify unique mod behavior when the
//  player creates a new campaign or loads a saved game.
//
//---------------------------------------------------------------------------------------
//  Copyright (c) 2016 Firaxis Games, Inc. All rights reserved.
//---------------------------------------------------------------------------------------

class X2DownloadableContentInfo_ProfPsionTest extends X2DownloadableContentInfo;


var localized string bConsumeAllPoints_True;
var localized string bConsumeAllPoints_False;

var localized string bBypassSustain_True;
var localized string bBypassSustain_False;

var localized string bUnitHasAbility_ProfT3_True;
var localized string bUnitHasAbility_ProfT3_False;

var localized string bUnitHasAbility_ProfT2_True;
var localized string bUnitHasAbility_ProfT2_False;
var localized string bUnitHasAbility_ProfT2_Prefix;
var localized string bUnitHasAbility_ProfT2_Suffix;

var localized string bUnitHasAbility_HiveMind_True;
var localized string bUnitHasAbility_HiveMind_False;

var localized string bPreventTargetToTeleport_True;
var localized string bPreventTargetToTeleport_False;

var config(Game) string ExpandedFontColour;
var config(Game) int PsiPP_HiveMind_AimBuff;
var config(Game) int PsiPP_HiveMind_CritBuff;
var config(Game) int PsiPP_HiveMind_DamageIncrease;

/// <summary>
/// This method is run if the player loads a saved game that was created prior to this DLC / Mod being installed, and allows the
/// DLC / Mod to perform custom processing in response. This will only be called once the first time a player loads a save that was
/// create without the content installed. Subsequent saves will record that the content was installed.
/// </summary>
static event OnLoadedSavedGame()
{}

/// <summary>
/// Called when the player starts a new campaign while this DLC / Mod is installed
/// </summary>
static event InstallNewCampaign(XComGameState StartState)
{}

static function bool AbilityTagExpandHandler_CH(string InString, out string OutString, Object ParseObj, Object StrategyParseOb, XComGameState GameState)
{
	local name TagText;
	local XComGameState_Unit SourceUnit;
	local bool bUnitHasAbility_ProfT3;
	local bool bUnitHasAbility_ProfT2;
	local bool bUnitHasAbility_HiveMind;
	local string ColoredAim;
	local string ColoredCrit;
	local string ColoredDamage;

	SourceUnit = ResolveAbilitySourceUnit(ParseObj, StrategyParseOb);
	if (SourceUnit != none)
	{
		bUnitHasAbility_ProfT3 = SourceUnit.HasSoldierAbility('PsiPP_ProficiencyTier3');
		bUnitHasAbility_ProfT2 = SourceUnit.HasSoldierAbility('PsiPP_ProficiencyTier2');
		bUnitHasAbility_HiveMind = SourceUnit.HasSoldierAbility('PsiPP_HiveMind');
	}

	TagText = name(InString);

	switch (TagText)
	{
		//! SOUL BURN
		case 'PsiPP_SoulBurn_AP_Cost_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_SoulBurn_AP_Cost); return true;
		case 'PsiPP_SoulBurn_Cooldown_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_SoulBurn_Cooldown); return true;
		case 'PsiPP_SoulBurn_Damage_CV_ABH': OutString = GetDamageRangeString(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_SoulBurn_Damage_CV); return true;
		case 'PsiPP_SoulBurn_Damage_MG_ABH': OutString = GetDamageRangeString(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_SoulBurn_Damage_MG); return true;
		case 'PsiPP_SoulBurn_Damage_BM_ABH': OutString = GetDamageRangeString(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_SoulBurn_Damage_BM); return true;

		//! MIND MERGE
		case 'PsiPP_MindMerge_AP_Cost_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_AP_Cost); return true;
		case 'PsiPP_MindMerge_Cooldown_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_Cooldown); return true;

		case 'PsiPP_MindMerge_OffenseBoost_CV_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_OffenseBoost_CV); return true;
		case 'PsiPP_MindMerge_CritBoost_CV_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_CritBoost_CV); return true;
		case 'PsiPP_MindMerge_ShieldHP_CV_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_ShieldHPBoost_CV); return true;

		case 'PsiPP_MindMerge_OffenseBoost_MG_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_OffenseBoost_MG); return true;
		case 'PsiPP_MindMerge_CritBoost_MG_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_CritBoost_MG); return true;
		case 'PsiPP_MindMerge_ShieldHP_MG_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_ShieldHPBoost_MG); return true;

		case 'PsiPP_MindMerge_OffenseBoost_BM_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_OffenseBoost_BM); return true;
		case 'PsiPP_MindMerge_CritBoost_BM_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_CritBoost_BM); return true;
		case 'PsiPP_MindMerge_ShieldHP_BM_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_ShieldHPBoost_BM); return true;

		case 'PsiPP_MindMerge_SeverConnection_AP_Cost_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_SeverConnection_AP_Cost); return true;
		case 'PsiPP_MindMerge_SeverConnection_Cooldown_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_SeverConnection_Cooldown); return true;
		case 'PsiPP_MindMerge_SeverConnection_Damage_CV_ABH': OutString = GetDamageRangeString(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_SeverConnection_Damage_CV); return true;
		case 'PsiPP_MindMerge_SeverConnection_Damage_MG_ABH': OutString = GetDamageRangeString(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_SeverConnection_Damage_MG); return true;
		case 'PsiPP_MindMerge_SeverConnection_Damage_BM_ABH': OutString = GetDamageRangeString(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_SeverConnection_Damage_BM); return true;

		//! VOID CALL
		case 'PsiPP_VoidCall_AP_Cost_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_VoidCall_AP_Cost); return true;
		case 'PsiPP_VoidCall_Cooldown_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_VoidCall_Cooldown); return true;

		//! IMMOBILISE
		case 'PsiPP_Immobilise_AP_Cost_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Immobilise_AP_Cost); return true;
		case 'PsiPP_Immobilise_Cooldown_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Immobilise_Cooldown); return true;
		case 'PsiPP_Immobilise_Damage_CV_ABH': OutString = GetDamageRangeString(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Immobilise_Damage_CV); return true;
		case 'PsiPP_Immobilise_Damage_MG_ABH': OutString = GetDamageRangeString(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Immobilise_Damage_MG); return true;
		case 'PsiPP_Immobilise_Damage_BM_ABH': OutString = GetDamageRangeString(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Immobilise_Damage_BM); return true;
		case 'PsiPP_Immobilise_MobilityNerf_Conv_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Immobilise_MobilityNerf_Conv); return true;
		case 'PsiPP_Immobilise_MobilityNerf_Mag_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Immobilise_MobilityNerf_Mag); return true;
		case 'PsiPP_Immobilise_MobilityNerf_Beam_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Immobilise_MobilityNerf_Beam); return true;
		case 'PsiPP_Immobilise_ConsumeAllPoints_ABH':
			OutString = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Immobilise_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False;
			return true;
		case 'PsiPP_Immobilise_PreventTargetToTeleport_ABH':
			OutString = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Immobilise_PreventTargetToTeleport ? default.bPreventTargetToTeleport_True : default.bPreventTargetToTeleport_False;
			return true;

		//! SMOTHERING FOG
		case 'PsiPP_SmotheringFog_AP_Cost_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_SmotheringFog_AP_Cost); return true;
		case 'PsiPP_SmotheringFog_Cooldown_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_SmotheringFog_Cooldown); return true;
		case 'PsiPP_SmotheringFog_ConsumeAllPoints_ABH':
			OutString = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_SmotheringFog_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False;
			return true;

		//! RESTORATION
		case 'PsiPP_Restoration_AP_Cost_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Restoration_AP_Cost); return true;
		case 'PsiPP_Restoration_Cooldown_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Restoration_Cooldown); return true;
		case 'PsiPP_Restoration_NumTurnOfRegen_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Restoration_NumTurnOfRegen); return true;
		case 'PsiPP_Restoration_HealHP_Conv_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Restoration_HealHP_Conv); return true;
		case 'PsiPP_Restoration_HealHP_Mag_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Restoration_HealHP_Mag); return true;
		case 'PsiPP_Restoration_HealHP_Beam_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Restoration_HealHP_Beam); return true;
		case 'PsiPP_Restoration_RegenPerUse_Conv_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Restoration_RegenPerUse_Conv); return true;
		case 'PsiPP_Restoration_RegenPerUse_Mag_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Restoration_RegenPerUse_Mag); return true;
		case 'PsiPP_Restoration_RegenPerUse_Beam_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Restoration_RegenPerUse_Beam); return true;
		case 'PsiPP_Restoration_Network_Prof2_Heal_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Restoration_HealPerUse_Empower); return true;
		case 'PsiPP_Restoration_ConsumeAllPoints_ABH':
			OutString = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Restoration_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False;
			return true;

		//! NEURAL NETWORK
		case 'PsiPP_NeuralNetworkTier1_PsiBuff_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_PsiBuff); return true;
		case 'PsiPP_NeuralNetworkTier2_PsiBuff_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier2_PsiBuff); return true;
		case 'PsiPP_NeuralNetwork_DamageBuff_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_DamageBuff); return true;
		case 'PsiPP_NeuralNetworkTier3_PsiBuff_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier3_PsiBuff); return true;


		//! MIND OVER MATTER
		case 'PsiPP_MindOverMatter_DamageReduction_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindOverMatter_DamageReduction); return true;
		case 'PsiPP_MindOverMatter_RegenAmountPerTurn_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindOverMatter_RegenAmountPerTurn); return true;

		//! DISCONNECT
		case 'PsiPP_Disconnect_AP_Cost_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Disconnect_AP_Cost); return true;
		case 'PsiPP_Disconnect_Cooldown_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Disconnect_Cooldown); return true;
		case 'PsiPP_Disconnect_Damage_CV_ABH': OutString = GetDamageRangeString(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Disconnect_Damage_CV); return true;
		case 'PsiPP_Disconnect_Damage_MG_ABH': OutString = GetDamageRangeString(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Disconnect_Damage_MG); return true;
		case 'PsiPP_Disconnect_Damage_BM_ABH': OutString = GetDamageRangeString(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Disconnect_Damage_BM); return true;
		case 'PsiPP_Disconnect_AoERadius_ABH': OutString = string(int(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Disconnect_AoERadius)); return true;
		case 'PsiPP_Disconnect_ConsumeAllPoints_ABH':
			OutString = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Disconnect_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False;
			return true;
		case 'PsiPP_Disconnect_BypassSustain_ABH':
			OutString = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Disconnect_BypassSustain ? default.bBypassSustain_True : default.bBypassSustain_False;
			return true;
		case 'PsiPP_DisconnectAoE_BypassSustain_ABH':
			OutString = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_DisconnectAoE_BypassSustain ? default.bBypassSustain_True : default.bBypassSustain_False;
			return true;

		//! DRAW POWER
		case 'PsiPP_DrawPower_AP_Cost_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_DrawPower_AP_Cost); return true;
		case 'PsiPP_DrawPower_Cooldown_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_DrawPower_Cooldown); return true;
		case 'PsiPP_DrawPower_AimNerf_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_DrawPower_AimNerf); return true;
		case 'PsiPP_DrawPower_ConsumeAllPoints_ABH':
			OutString = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_DrawPower_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False;
			return true;
		case 'PsiPP_DrawPower_WillNerfFormula_ABH':
			OutString = GetDrawPowerWillNerfString(SourceUnit);
			return true;
		case 'PsiPP_DrawPower_PsiGainFormula_ABH':
			OutString = GetDrawPowerPsiGainString(SourceUnit);
			return true;
		
		// TIER 3
		case 'PsiPP_ProfTier3_HasAbility_ABH':
			OutString = bUnitHasAbility_ProfT3 ? default.bUnitHasAbility_ProfT3_True : default.bUnitHasAbility_ProfT3_False;
			return true;

		case 'PsiPP_ProfTier3_CooldownReduction_ABH': OutString = string(class'X2Effect_PsiPP_ProficiencyTier3'.default.PsiPP_ProfTier3_CooldownReduction); return true;
		case 'PsiPP_ProfTier3_PsiOffenseBuff_ABH': OutString = string(class'X2Effect_PsiPP_NeuralNetwork_Buff'.default.PsiPP_ProfTier3_PsiOffenseBuff); return true;

		// PROF T2
		case 'PsiPP_ProfT2_HasAbility_ABH':
			if (bUnitHasAbility_ProfT2)
			{
				OutString = default.bUnitHasAbility_ProfT2_Prefix @ "<font color='" $ default.ExpandedFontColour $ "'> <Ability:PsiPP_Restoration_Network_Prof2_Heal_ABH/>" $ default.bUnitHasAbility_ProfT2_Suffix;
				return true;
			}
			OutString = default.bUnitHasAbility_ProfT2_False;
			return true;

		case 'PsiPP_HiveMind_HasAbility_ABH':
			if (bUnitHasAbility_HiveMind)
			{
				ColoredAim = "<font color='" $ default.ExpandedFontColour $ "'>" $ string(default.PsiPP_HiveMind_AimBuff) $ "</font>";
				ColoredCrit = "<font color='" $ default.ExpandedFontColour $ "'>" $ string(default.PsiPP_HiveMind_CritBuff) $ "</font>";
				ColoredDamage = "<font color='" $ default.ExpandedFontColour $ "'>" $ string(default.PsiPP_HiveMind_DamageIncrease) $ "</font>";

				OutString = default.bUnitHasAbility_HiveMind_True;
				OutString = Repl(OutString, "{AIM}", ColoredAim, false);
				OutString = Repl(OutString, "{CRIT}", ColoredCrit, false);
				OutString = Repl(OutString, "{DMG}", ColoredDamage, false);
			}
			else
			{
				OutString = default.bUnitHasAbility_HiveMind_False;
			}
			return true;

		case 'PsiPP_ProfTier2_BonusDamage_ABH': OutString = string(class'X2Effect_PsiPP_ProficiencyTier2'.default.PsiPP_ProfTier2_BonusDamage); return true;

		case 'PsiPP_ProfTier1_PsiOffenseBuff_ABH': OutString = string(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_PsiBuff); return true;
		case 'PsiPP_NeuralNetwork_NumOfUnits_ABH': OutString = string(GetNeuralNetworkUnitCount(SourceUnit)); return true;
		case 'PsiPP_NeuralNetwork_TotalPsiBuff_ABH':
			if (bUnitHasAbility_ProfT3)
			{
				OutString = string(GetNeuralNetworkUnitCount(SourceUnit) * class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_PsiBuff_T3);
			}
			else
			{
				OutString = string(GetNeuralNetworkUnitCount(SourceUnit) * class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_PsiBuff);
			}
			return true;

		case 'PsiPP_MindMerge_SeverConnection_ConsumeAllPoints_ABH':
			OutString = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_SeverConnection_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False;
			return true;

		case 'PsiPP_MindMerge_ConsumeAllPoints_ABH':
			OutString = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_MindMerge_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False;
			return true;

		case 'PsiPP_VoidCall_ConsumeAllPoints_ABH':
			OutString = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_VoidCall_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False;
			return true;

		case 'PsiPP_SoulBurn_BypassSustain_ABH':
			OutString = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_SoulBurn_BypassSustain ? default.bBypassSustain_True : default.bBypassSustain_False;
			return true;

		default:
	}
}

static private function XComGameState_Unit ResolveAbilitySourceUnit(Object ParseObj, Object StrategyParseObj)
{
	local XComGameStateHistory History;
	local XComGameState_Unit SourceUnit;
	local XComGameState_Ability AbilityState;
	local XComGameState_Effect EffectState;

	History = `XCOMHISTORY;

	SourceUnit = XComGameState_Unit(StrategyParseObj);
	if (SourceUnit != none)
	{
		return SourceUnit;
	}

	AbilityState = XComGameState_Ability(ParseObj);
	if (AbilityState == none)
	{
		EffectState = XComGameState_Effect(ParseObj);
		if (EffectState != none)
		{
			AbilityState = XComGameState_Ability(History.GetGameStateForObjectID(EffectState.ApplyEffectParameters.AbilityStateObjectRef.ObjectID));
		}
	}

	if (AbilityState != none)
	{
		return XComGameState_Unit(History.GetGameStateForObjectID(AbilityState.OwnerStateObject.ObjectID));
	}

	return XComGameState_Unit(ParseObj);
}

static private function int GetNeuralNetworkUnitCount(XComGameState_Unit SourceUnit)
{
	local StateObjectReference SourceRef;
	local array<StateObjectReference> NetworkedEnemyRefs;

	SourceRef = SourceUnit.GetReference();
	class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(SourceRef, NetworkedEnemyRefs);
	return NetworkedEnemyRefs.Length;
}

static private function string GetDamageRangeString(WeaponDamageValue DamageValue)
{
	local int MinDamage, MaxDamage;

	MinDamage = DamageValue.Damage;
	MaxDamage = DamageValue.Damage + DamageValue.Spread;
	if (MaxDamage < MinDamage)
	{
		MaxDamage = MinDamage;
	}

	if (MinDamage == MaxDamage)
	{
		return string(MinDamage);
	}

	return string(MinDamage) $ "-" $ string(MaxDamage);
}

static private function string GetDrawPowerWillNerfString(XComGameState_Unit SourceUnit)
{
	local int Divisor;
	local int Flat;
	local int PsiOffense;
	local int WillNerf;

	Divisor = Max(1, class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_DrawPower_WillNerfDivisor);
	Flat = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_DrawPower_WillNerfFlat;

	if (SourceUnit == none)
	{
		return "(Psi/" $ string(Divisor) $ ") + " $ string(Flat);
	}

	PsiOffense = int(SourceUnit.GetCurrentStat(eStat_PsiOffense));
	WillNerf = (PsiOffense / Divisor) + Flat;
	return string(WillNerf);
}

static private function string GetDrawPowerPsiGainString(XComGameState_Unit SourceUnit)
{
	local int Divisor;
	local int Flat;
	local int PsiOffense;
	local int WillNerf;

	Divisor = Max(1, class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_DrawPower_WillNerfDivisor);
	Flat = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_DrawPower_WillNerfFlat;

	if (SourceUnit == none)
	{
		return "((Psi/" $ string(Divisor) $ ") + " $ string(Flat) $ ")/2";
	}

	PsiOffense = int(SourceUnit.GetCurrentStat(eStat_PsiOffense));
	WillNerf = (PsiOffense / Divisor) + Flat;
	return string(WillNerf / 2);
}