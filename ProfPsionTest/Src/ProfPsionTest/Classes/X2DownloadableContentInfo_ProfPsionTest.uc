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

var localized string bPreventTargetToTeleport_True;
var localized string bPreventTargetToTeleport_False;

var config(PsiPPSkills) bool RemovePsiLab;

var privatewrite config bool bPexMActive;

static function OnPreCreateTemplates()
{
	default.bPexMActive = class'Help'.static.IsModActive('PsionicsExMachina');
	`LOG("OnPreCreateTemplates bPexMActive: " @ default.bPexMActive, true, 'Psi-Specialist');
}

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

static event OnPostTemplatesCreated()
{
	local X2AbilityTemplateManager AbilityTemplateManager;
	local X2AbilityTemplate HunkerDownTemplate;
	local name RefocusEventName;

	if (default.RemovePsiLab)
	{
		TrashTheOldPsiLab();
	}

	RefocusEventName = 'PsiPP_RefocusTriggered';
	AbilityTemplateManager = class'X2AbilityTemplateManager'.static.GetAbilityTemplateManager();
	HunkerDownTemplate = AbilityTemplateManager.FindAbilityTemplate('HunkerDown');

	if (HunkerDownTemplate != none && HunkerDownTemplate.PostActivationEvents.Find(RefocusEventName) == INDEX_NONE)
	{
		HunkerDownTemplate.PostActivationEvents.AddItem(RefocusEventName);
	}
}

// This is where the localisation is made, yes it's horrible and yes the code hurts
// I had to make it for both PEXM & the general abilities, this function is far too big, help me
static function bool AbilityTagExpandHandler_CH(string InString, out string OutString, Object ParseObj, Object StrategyParseOb, XComGameState GameState)
{
	local name TagText;
	local XComGameState_Unit SourceUnit;
	local bool bUnitHasAbility_ProfT3;
	local bool bUnitHasAbility_ProfT2;

	SourceUnit = ResolveAbilitySourceUnit(ParseObj, StrategyParseOb);
	if (SourceUnit != none)
	{
		bUnitHasAbility_ProfT3 = SourceUnit.HasSoldierAbility('PsiPP_ProficiencyTier3');
		bUnitHasAbility_ProfT2 = SourceUnit.HasSoldierAbility('PsiPP_ProficiencyTier2');
	}

	TagText = name(InString);

	if (HandleProficiencyTag(TagText, OutString, SourceUnit, bUnitHasAbility_ProfT2, bUnitHasAbility_ProfT3))
	{
		return true;
	}

	if (HandleSquaddieTag(TagText, OutString))
	{
		return true;
	}

	if (HandleCorporalTag(TagText, OutString))
	{
		return true;
	}

	if (HandleSergeantTag(TagText, OutString, SourceUnit))
	{
		return true;
	}

	if (HandleLieutenantTag(TagText, OutString, SourceUnit))
	{
		return true;
	}

	if (HandleCaptainTag(TagText, OutString, ParseObj, StrategyParseOb, GameState, SourceUnit))
	{
		return true;
	}

	if (HandleMajorTag(TagText, OutString))
	{
		return true;
	}

	if (HandleColonelTag(TagText, OutString))
	{
		return true;
	}

	if (HandleAWCTag(TagText, OutString))
	{
		return true;
	}

	if (HandleProficiencyTag_PEXM(TagText, OutString, SourceUnit, bUnitHasAbility_ProfT2, bUnitHasAbility_ProfT3))
	{
		return true;
	}

	if (HandleSquaddieTag_PEXM(TagText, OutString))
	{
		return true;
	}

	if (HandleCorporalTag_PEXM(TagText, OutString))
	{
		return true;
	}

	if (HandleSergeantTag_PEXM(TagText, OutString, SourceUnit))
	{
		return true;
	}

	if (HandleLieutenantTag_PEXM(TagText, OutString, SourceUnit))
	{
		return true;
	}

	if (HandleCaptainTag_PEXM(TagText, OutString, ParseObj, StrategyParseOb, GameState, SourceUnit))
	{
		return true;
	}

	if (HandleMajorTag_PEXM(TagText, OutString))
	{
		return true;
	}

	if (HandleColonelTag_PEXM(TagText, OutString))
	{
		return true;
	}

	if (HandleAWCTag_PEXM(TagText, OutString))
	{
		return true;
	}

	return false;
}

static private function bool HandleProficiencyTag(name TagText, out string OutString, XComGameState_Unit SourceUnit, bool bUnitHasAbility_ProfT2, bool bUnitHasAbility_ProfT3)
{
	switch (TagText)
	{
		case 'PsiPP_NeuralNetwork_NumOfUnits_ABH': OutString = string(GetNeuralNetworkUnitCount(SourceUnit)); return true;
		case 'PsiPP_NeuralNetwork_TotalPsiBuff_ABH': OutString = string(class'X2Effect_PsiPP_NeuralNetwork_Buff'.static.GetConnectedPsiBonusForUnit(SourceUnit)); return true;
		case 'PsiPP_NeuralNetwork_PerUnitPsiBuff_ABH': OutString = string(class'X2Effect_PsiPP_NeuralNetwork_Buff'.static.GetPerUnitPsiBonusForUnit(SourceUnit)); return true;
		case 'PsiPP_NeuralNetworkTier1_PsiBuff_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier1_PsiBuff); return true;
		case 'PsiPP_NeuralNetworkTier2_PsiBuff_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier2_PsiBuff); return true;
		case 'PsiPP_NeuralNetworkTier2_TotalDamage_ABH': OutString = GetNeuralNetworkTier2TotalDamageString(SourceUnit); return true;
		case 'PsiPP_NeuralNetworkTier2_DamageBuff_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier2_DamageBuff); return true;
		case 'PsiPP_NeuralNetworkTier2_Line_ABH':
			if (bUnitHasAbility_ProfT2)
			{
				OutString = class'X2Effect_PsiPP_NeuralNetwork_Buff'.default.NeuralNetworkBuffTier2Description;
				OutString = Repl(OutString, "{TIER2}", string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier2_PsiBuff), false);
				OutString = Repl(OutString, "{TIER2_DAMAGE}", string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier2_DamageBuff), false);
				OutString = Repl(OutString, "{TIER2_UNITS}", string(GetDeadNeuralNetworkUnitCount(SourceUnit)), false);
				return true;
			}
			OutString = "";
			return true;
		case 'PsiPP_NeuralNetworkTier3_PsiBuff_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier3_PsiBuff); return true;
		case 'PsiPP_NeuralNetworkTier3_Line_ABH':
			if (bUnitHasAbility_ProfT3)
			{
				OutString = class'X2Effect_PsiPP_NeuralNetwork_Buff'.default.NeuralNetworkBuffTier3Description;
				OutString = Repl(OutString, "{TIER3}", string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier3_PsiBuff), false);
				OutString = Repl(OutString, "{TIER3_COOLDOWN}", string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier3_CooldownReduction), false);
				return true;
			}
			OutString = "";
			return true;
		case 'PsiPP_ProfTier2_BonusDamage_ABH': OutString = GetProficiencyTier2BonusDamageString(SourceUnit); return true;
		case 'PsiPP_NeuralNetworkTier2_DamageBuffAmountUnits_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier2_DamageBuffAmountUnits); return true;
		case 'PsiPP_ProfTier3_HasAbility_ABH': OutString = bUnitHasAbility_ProfT3 ? default.bUnitHasAbility_ProfT3_True : default.bUnitHasAbility_ProfT3_False; return true;
		case 'PsiPP_NeuralNetworkTier3_CooldownReduction_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier3_CooldownReduction); return true;
		case 'PsiPP_NeuralNetworkTier3_AmountUnitsCooldownReduction_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier3_AmountUnitsCooldownReduction); return true;
		case 'PsiPP_ProfTier3_PsiOffenseBuff_ABH': OutString = string(class'X2Effect_PsiPP_NeuralNetwork_Buff'.static.GetConnectedPsiBonusForUnit(SourceUnit)); return true;
		case 'PsiPP_ShieldedMind_PsiAsWill_ABH': OutString = GetShieldedMindPsiAsWillString(SourceUnit); return true;
		default: return false;
	}
}

static private function bool HandleSquaddieTag(name TagText, out string OutString)
{
	switch (TagText)
	{
		case 'PsiPP_SoulBurn_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SoulBurn_AP_Cost); return true;
		case 'PsiPP_SoulBurn_Cooldown_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SoulBurn_Cooldown); return true;
		case 'PsiPP_Soulburn_Cooldown_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SoulBurn_Cooldown); return true;
		case 'PsiPP_SoulBurn_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SoulBurn_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_SoulBurn_Damage_CV_ABH': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SoulBurn_Damage_CV); return true;
		case 'PsiPP_SoulBurn_Damage_MG_ABH': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SoulBurn_Damage_MG); return true;
		case 'PsiPP_SoulBurn_Damage_BM_ABH': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SoulBurn_Damage_BM); return true;
		case 'PsiPP_SoulBurn_BypassSustain_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SoulBurn_BypassSustain ? default.bBypassSustain_True : default.bBypassSustain_False; return true;
		case 'PsiPP_VoidCall_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_VoidCall_AP_Cost); return true;
		case 'PsiPP_VoidCall_Cooldown_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_VoidCall_Cooldown); return true;
		case 'PsiPP_VoidCall_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_VoidCall_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_MindMerge_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_AP_Cost); return true;
		case 'PsiPP_MindMerge_Cooldown_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_Cooldown); return true;
		case 'PsiPP_MindMerge_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_MindMerge_OffenseBoost_CV_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_OffenseBoost_CV); return true;
		case 'PsiPP_MindMerge_CritBoost_CV_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_CritBoost_CV); return true;
		case 'PsiPP_MindMerge_ShieldHP_CV_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_ShieldHPBoost_CV); return true;
		case 'PsiPP_MindMerge_OffenseBoost_MG_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_OffenseBoost_MG); return true;
		case 'PsiPP_MindMerge_CritBoost_MG_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_CritBoost_MG); return true;
		case 'PsiPP_MindMerge_ShieldHP_MG_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_ShieldHPBoost_MG); return true;
		case 'PsiPP_MindMerge_OffenseBoost_BM_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_OffenseBoost_BM); return true;
		case 'PsiPP_MindMerge_CritBoost_BM_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_CritBoost_BM); return true;
		case 'PsiPP_MindMerge_ShieldHP_BM_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_ShieldHPBoost_BM); return true;
		case 'PsiPP_MindMerge_SeverConnection_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_SeverConnection_AP_Cost); return true;
		case 'PsiPP_MindMerge_SeverConnection_Cooldown_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_SeverConnection_Cooldown); return true;
		case 'PsiPP_MindMerge_SeverConnection_Damage_CV_ABH': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_SeverConnection_Damage_CV); return true;
		case 'PsiPP_MindMerge_SeverConnection_Damage_MG_ABH': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_SeverConnection_Damage_MG); return true;
		case 'PsiPP_MindMerge_SeverConnection_Damage_BM_ABH': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_SeverConnection_Damage_BM); return true;
		case 'PsiPP_MindMerge_SeverConnection_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindMerge_SeverConnection_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		default: return false;
	}
}

static private function bool HandleCorporalTag(name TagText, out string OutString)
{
	switch (TagText)
	{
		case 'PsiPP_Immobilise_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Immobilise_AP_Cost); return true;
		case 'PsiPP_Immobilise_Cooldown_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Immobilise_Cooldown); return true;
		case 'PsiPP_Immobilise_Damage_CV_ABH': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Immobilise_Damage_CV); return true;
		case 'PsiPP_Immobilise_Damage_MG_ABH': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Immobilise_Damage_MG); return true;
		case 'PsiPP_Immobilise_Damage_BM_ABH': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Immobilise_Damage_BM); return true;
		case 'PsiPP_Immobilise_MobilityNerf_Conv_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Immobilise_MobilityNerf_Conv); return true;
		case 'PsiPP_Immobilise_MobilityNerf_Mag_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Immobilise_MobilityNerf_Mag); return true;
		case 'PsiPP_Immobilise_MobilityNerf_Beam_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Immobilise_MobilityNerf_Beam); return true;
		case 'PsiPP_Immobilise_BypassSustain_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Immobilise_BypassSustain ? default.bBypassSustain_True : default.bBypassSustain_False; return true;
		case 'PsiPP_Immobilise_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Immobilise_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_Immobilise_PreventTargetToTeleport_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Immobilise_PreventTargetToTeleport ? default.bPreventTargetToTeleport_True : default.bPreventTargetToTeleport_False; return true;
		case 'PsiPP_SmotheringFog_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SmotheringFog_AP_Cost); return true;
		case 'PsiPP_SmotheringFog_Cooldown_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SmotheringFog_Cooldown); return true;
		case 'PsiPP_SmotheringFog_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SmotheringFog_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_Restoration_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Restoration_AP_Cost); return true;
		case 'PsiPP_Restoration_Cooldown_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Restoration_Cooldown); return true;
		case 'PsiPP_Restoration_NumTurnOfRegen_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Restoration_NumTurnOfRegen); return true;
		case 'PsiPP_Restoration_HealHP_Conv_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Restoration_HealHP_Conv); return true;
		case 'PsiPP_Restoration_HealHP_Mag_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Restoration_HealHP_Mag); return true;
		case 'PsiPP_Restoration_HealHP_Beam_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Restoration_HealHP_Beam); return true;
		case 'PsiPP_Restoration_RegenPerUse_Conv_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Restoration_RegenPerUse_Conv); return true;
		case 'PsiPP_Restoration_RegenPerUse_Mag_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Restoration_RegenPerUse_Mag); return true;
		case 'PsiPP_Restoration_RegenPerUse_Beam_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Restoration_RegenPerUse_Beam); return true;
		case 'PsiPP_Restoration_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Restoration_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		default: return false;
	}
}

static private function bool HandleSergeantTag(name TagText, out string OutString, XComGameState_Unit SourceUnit)
{
	switch (TagText)
	{
		case 'PsiPP_NeuralInhibition_Chance_ABH': OutString = GetNeuralInhibitionChanceString(SourceUnit); return true;
		case 'PsiPP_MindOverMatter_DamageReduction_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindOverMatter_DamageReduction); return true;
		case 'PsiPP_MindOverMatter_RegenAmountPerTurn_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindOverMatter_RegenAmountPerTurn); return true;
		default: return false;
	}
}

static private function bool HandleLieutenantTag(name TagText, out string OutString, XComGameState_Unit SourceUnit)
{
	switch (TagText)
	{
		case 'PsiPP_Disconnect_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Disconnect_AP_Cost); return true;
		case 'PsiPP_Disconnect_Cooldown_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Disconnect_Cooldown); return true;
		case 'PsiPP_Disconnect_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Disconnect_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_Disconnect_BypassSustain_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Disconnect_BypassSustain ? default.bBypassSustain_True : default.bBypassSustain_False; return true;
		case 'PsiPP_DisconnectAoE_BypassSustain_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_DisconnectAoE_BypassSustain ? default.bBypassSustain_True : default.bBypassSustain_False; return true;
		case 'PsiPP_Disconnect_Damage_CV_ABH': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Disconnect_Damage_CV); return true;
		case 'PsiPP_Disconnect_Damage_MG_ABH': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Disconnect_Damage_MG); return true;
		case 'PsiPP_Disconnect_Damage_BM_ABH': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Disconnect_Damage_BM); return true;
		case 'PsiPP_DrawPower_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_DrawPower_AP_Cost); return true;
		case 'PsiPP_DrawPower_Cooldown_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_DrawPower_Cooldown); return true;
		case 'PsiPP_DrawPower_AimNerf_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_DrawPower_AimNerf); return true;
		case 'PsiPP_DrawPower_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_DrawPower_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_DrawPower_WillNerfFormula_ABH': OutString = GetDrawPowerWillNerfString(SourceUnit); return true;
		case 'PsiPP_DrawPower_PsiGainFormula_ABH': OutString = GetDrawPowerPsiGainString(SourceUnit); return true;
		case 'PsiPP_ComeBackToMe_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_ComeBackToMe_AP_Cost); return true;
		case 'PsiPP_ComeBackToMe_Cooldown_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_ComeBackToMe_Cooldown); return true;
		case 'PsiPP_ComeBackToMe_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_ComeBackToMe_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		default: return false;
	}
}

static private function bool HandleCaptainTag(name TagText, out string OutString, Object ParseObj, Object StrategyParseOb, XComGameState GameState, XComGameState_Unit SourceUnit)
{
	switch (TagText)
	{
		case 'PsiPP_TurnUndead_Attack_Damage_CV_ABH': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_TurnUndead_Attack_Damage_CV); return true;
		case 'PsiPP_TurnUndead_Attack_Damage_MG_ABH': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_TurnUndead_Attack_Damage_MG); return true;
		case 'PsiPP_TurnUndead_Attack_Damage_BM_ABH': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_TurnUndead_Attack_Damage_BM); return true;
		case 'PsiPP_TurnUndead_Attack_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_TurnUndead_AP_Cost); return true;
		case 'PsiPP_TurnUndead_Attack_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_TurnUndead_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_TurnUndead_Corpse_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_TurnUndead_AP_Cost); return true;
		case 'PsiPP_TurnUndead_Corpse_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_TurnUndead_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_TurnUndead_Cooldown_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_TurnUndead_Cooldown); return true;
		case 'PsiPP_TurnUndead_BypassSustain_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_TurnUndead_BypassSustain ? default.bBypassSustain_True : default.bBypassSustain_False; return true;
		case 'PsiPP_TurnUndead_ZombieHP_ABH': OutString = GetTurnUndeadZombieHPString(); return true;
		case 'PsiPP_TurnUndead_ZombieDamage_ABH': OutString = GetTurnUndeadZombieDamageString(); return true;
		case 'PsiPP_MindControl_ChanceFormula_ABH': OutString = GetMindControlChanceString(SourceUnit, ResolveAbilityTargetUnit(ParseObj, StrategyParseOb, GameState)); return true;
		case 'PsiPP_MindControl_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindControl_AP_Cost); return true;
		case 'PsiPP_MindControl_Cooldown_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindControl_Cooldown); return true;
		case 'PsiPP_MindControl_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindControl_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_MindControl_AmountMoveActionPointsGranted_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MindControl_AmountMoveActionPointsGranted); return true;
		default: return false;
	}
}

static private function bool HandleMajorTag(name TagText, out string OutString)
{
	switch (TagText)
	{
		case 'PsiPP_SoulScorch_Radius': OutString = string(int(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SoulScorch_Radius)); return true;
		case 'PsiPP_SoulScorch_DamageReduction_ABH': OutString = "1"; return true;
		case 'PsiPP_MassHysteria_Radius_ABH': OutString = string(int(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MassHysteria_Radius)); return true;
		case 'PsiPP_HiveMind_OffenseBoost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_HiveMind_AimBuff); return true;
		case 'PsiPP_HiveMind_CritBoost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_HiveMind_CritChanceBuff); return true;
		case 'PsiPP_HiveMind_DamageIncrease_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_HiveMind_DamageIncrease); return true;
		default: return false;
	}
}

static private function bool HandleColonelTag(name TagText, out string OutString)
{
	switch (TagText)
	{
		case 'PsiPP_PowerOfMany_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_PowerOfMany_AP_Cost); return true;
		case 'PsiPP_PowerOfMany_NumOfCharge_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_PowerOfMany_NumOfCharge); return true;
		case 'PsiPP_PowerOfMany_Damage_ABH': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_PowerOfMany_Damage); return true;
		case 'PsiPP_PowerOfMany_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_PowerOfMany_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_PowerOfMany_BypassSustain_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_PowerOfMany_BypassSustain ? default.bBypassSustain_True : default.bBypassSustain_False; return true;
		case 'PsiPP_EmbraceVoid_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_EmbraceVoid_AP_Cost); return true;
		case 'PsiPP_EmbraceVoid_NumOfCharge_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_EmbraceVoid_NumOfCharge); return true;
		case 'PsiPP_GreaterMindMerge_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_GreaterMindMerge_AP_Cost); return true;
		case 'PsiPP_GreaterMindMerge_NumOfCharge_ABH': OutString = string(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_GreaterMindMerge_NumOfCharge); return true;
		case 'PsiPP_GreaterMindMerge_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_GreaterMindMerge_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		default: return false;
	}
}

static private function bool HandleAWCTag(name TagText, out string OutString)
{
	switch (TagText)
	{
		case 'PsiPP_MindBurst_Damage_ABH': OutString = GetDamageRangeString(class'X2Ability_PsiPP_AWC'.default.PsiPP_MindBurst_Damage_CV); return true;
		case 'PsiPP_MindBurst_DamageBuff_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_MindBurst_DamageBuff); return true;
		case 'PsiPP_MindBurst_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_MindBurst_AP_Cost); return true;
		case 'PsiPP_MindBurst_Cooldown_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_MindBurst_Cooldown); return true;
		case 'PsiPP_MindBurst_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPP_AWC'.default.PsiPP_MindBurst_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_KineticWave_DesorientChance': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_KineticWave_DesorientChance); return true;
		case 'PsiPP_Refocus_AimBuff_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_Refocus_AimBuff); return true;
		case 'PsiPP_Refocus_WillBuff_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_Refocus_WillBuff); return true;
		case 'PsiPP_Refocus_PsiBuff_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_Refocus_PsiBuff); return true;
		case 'PsiPP_KineticWave_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_KineticWave_AP_Cost); return true;
		case 'PsiPP_KineticWave_Cooldown_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_KineticWave_Cooldown); return true;
		case 'PsiPP_KineticWave_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPP_AWC'.default.PsiPP_KineticWave_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_Pillar_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_Pillar_AP_Cost); return true;
		case 'PsiPP_Pillar_Cooldown_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_Pillar_Cooldown); return true;
		case 'PsiPP_Pillar_NumOfTurns_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_Pillar_NumOfTurns); return true;
		case 'PsiPP_Pillar_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPP_AWC'.default.PsiPP_Pillar_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_Blink_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_Blink_AP_Cost); return true;
		case 'PsiPP_Blink_Cooldown_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_Blink_Cooldown); return true;
		case 'PsiPP_Blink_Range_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_Blink_Range); return true;
		case 'PsiPP_WitchHunter_BoltCasterPierce_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_WitchHunter_BoltCasterPierce); return true;
		case 'PsiPP_WitchHunter_BurningDamage_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_WitchHunter_BurningDamage); return true;
		case 'PsiPP_WitchHunter_BurningDuration_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_WitchHunter_BurningDuration); return true;
		case 'PsiPP_Recall_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_Recall_AP_Cost); return true;
		case 'PsiPP_Recall_Cooldown_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_Recall_Cooldown); return true;
		case 'PsiPP_Recall_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPP_AWC'.default.PsiPP_Recall_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_Fuse_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_Fuse_AP_Cost); return true;
		case 'PsiPP_Fuse_Cooldown_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_Fuse_Cooldown); return true;
		case 'PsiPP_Fuse_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPP_AWC'.default.PsiPP_Fuse_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_ControlledOutburst_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_ControlledOutburst_AP_Cost); return true;
		case 'PsiPP_ControlledOutburst_Cooldown_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_ControlledOutburst_Cooldown); return true;
		case 'PsiPP_ControlledOutburst_Turn_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_ControlledOutburst_Turn); return true;
		case 'PsiPP_ControlledOutburst_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPP_AWC'.default.PsiPP_ControlledOutburst_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_Phoenix_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_Phoenix_AP_Cost); return true;
		case 'PsiPP_Phoenix_Cooldown_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_Phoenix_Cooldown); return true;
		case 'PsiPP_Phoenix_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPP_AWC'.default.PsiPP_Phoenix_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_HuntersMark_AP_Cost_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_HuntersMark_AP_Cost); return true;
		case 'PsiPP_HuntersMark_Cooldown_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_HuntersMark_Cooldown); return true;
		case 'PsiPP_HuntersMark_ConsumeAllPoints_ABH': OutString = class'X2Ability_PsiPP_AWC'.default.PsiPP_HuntersMark_ConsumeAllPoints ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_HuntersMark_CritBonus_CV_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_HuntersMark_CritBonus_CV); return true;
		case 'PsiPP_HuntersMark_CritBonus_MG_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_HuntersMark_CritBonus_MG); return true;
		case 'PsiPP_HuntersMark_CritBonus_BM_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_HuntersMark_CritBonus_BM); return true;
		case 'PsiPP_MeltArmour_Damage_CV_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_MeltArmour_Damage_CV.Shred); return true;
		case 'PsiPP_MeltArmour_Damage_MG_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_MeltArmour_Damage_MG.Shred); return true;
		case 'PsiPP_MeltArmour_Damage_BM_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_MeltArmour_Damage_BM.Shred); return true;
		case 'PsiPP_MeltArmour_AcidDamage_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_MeltArmour_AcidDamage); return true;
		case 'PsiPP_MeltArmour_AcidDuration_ABH': OutString = string(class'X2Ability_PsiPP_AWC'.default.PsiPP_MeltArmour_AcidDuration); return true;
		default: return false;
	}
}

static private function bool HandleProficiencyTag_PEXM(name TagText, out string OutString, XComGameState_Unit SourceUnit, bool bUnitHasAbility_ProfT2, bool bUnitHasAbility_ProfT3)
{
	switch (TagText)
	{
		case 'PsiPP_ShieldedMind_PsiAsWill_ABH_PEXM': OutString = GetShieldedMindPsiAsWillString(SourceUnit); return true;
		default: return false;
	}
}

static private function bool HandleSquaddieTag_PEXM(name TagText, out string OutString)
{
	switch (TagText)
	{
		case 'PsiPP_SoulBurn_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_SoulBurn_AP_Cost_PEXM); return true;
		case 'PsiPP_SoulBurn_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_SoulBurn_Cooldown_PEXM); return true;
		case 'PsiPP_Soulburn_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_SoulBurn_Cooldown_PEXM); return true;
		case 'PsiPP_SoulBurn_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_SoulBurn_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_SoulBurn_Damage_CV_ABH_PEXM': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_SoulBurn_Damage_CV_PEXM); return true;
		case 'PsiPP_SoulBurn_Damage_MG_ABH_PEXM': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_SoulBurn_Damage_MG_PEXM); return true;
		case 'PsiPP_SoulBurn_Damage_BM_ABH_PEXM': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_SoulBurn_Damage_BM_PEXM); return true;
		case 'PsiPP_SoulBurn_BypassSustain_ABH_PEXM': OutString = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_SoulBurn_BypassSustain_PEXM ? default.bBypassSustain_True : default.bBypassSustain_False; return true;
		case 'PsiPP_VoidCall_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_VoidCall_AP_Cost_PEXM); return true;
		case 'PsiPP_VoidCall_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_VoidCall_Cooldown_PEXM); return true;
		case 'PsiPP_VoidCall_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_VoidCall_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_MindMerge_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_AP_Cost_PEXM); return true;
		case 'PsiPP_MindMerge_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_Cooldown_PEXM); return true;
		case 'PsiPP_MindMerge_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_MindMerge_OffenseBoost_CV_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_OffenseBoost_CV_PEXM); return true;
		case 'PsiPP_MindMerge_CritBoost_CV_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_CritBoost_CV_PEXM); return true;
		case 'PsiPP_MindMerge_ShieldHP_CV_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_ShieldHPBoost_CV_PEXM); return true;
		case 'PsiPP_MindMerge_OffenseBoost_MG_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_OffenseBoost_MG_PEXM); return true;
		case 'PsiPP_MindMerge_CritBoost_MG_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_CritBoost_MG_PEXM); return true;
		case 'PsiPP_MindMerge_ShieldHP_MG_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_ShieldHPBoost_MG_PEXM); return true;
		case 'PsiPP_MindMerge_OffenseBoost_BM_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_OffenseBoost_BM_PEXM); return true;
		case 'PsiPP_MindMerge_CritBoost_BM_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_CritBoost_BM_PEXM); return true;
		case 'PsiPP_MindMerge_ShieldHP_BM_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_ShieldHPBoost_BM_PEXM); return true;
		case 'PsiPP_MindMerge_SeverConnection_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_SeverConnection_AP_Cost_PEXM); return true;
		case 'PsiPP_MindMerge_SeverConnection_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_SeverConnection_Cooldown_PEXM); return true;
		case 'PsiPP_MindMerge_SeverConnection_Damage_CV_ABH_PEXM': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_SeverConnection_Damage_CV_PEXM); return true;
		case 'PsiPP_MindMerge_SeverConnection_Damage_MG_ABH_PEXM': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_SeverConnection_Damage_MG_PEXM); return true;
		case 'PsiPP_MindMerge_SeverConnection_Damage_BM_ABH_PEXM': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_SeverConnection_Damage_BM_PEXM); return true;
		case 'PsiPP_MindMerge_SeverConnection_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindMerge_SeverConnection_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		default: return false;
	}
}

static private function bool HandleCorporalTag_PEXM(name TagText, out string OutString)
{
	switch (TagText)
	{
		case 'PsiPP_Immobilise_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Immobilise_AP_Cost_PEXM); return true;
		case 'PsiPP_Immobilise_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Immobilise_Cooldown_PEXM); return true;
		case 'PsiPP_Immobilise_Damage_CV_ABH_PEXM': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Immobilise_Damage_CV_PEXM); return true;
		case 'PsiPP_Immobilise_Damage_MG_ABH_PEXM': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Immobilise_Damage_MG_PEXM); return true;
		case 'PsiPP_Immobilise_Damage_BM_ABH_PEXM': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Immobilise_Damage_BM_PEXM); return true;
		case 'PsiPP_Immobilise_MobilityNerf_Conv_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Immobilise_MobilityNerf_Conv_PEXM); return true;
		case 'PsiPP_Immobilise_MobilityNerf_Mag_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Immobilise_MobilityNerf_Mag_PEXM); return true;
		case 'PsiPP_Immobilise_MobilityNerf_Beam_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Immobilise_MobilityNerf_Beam_PEXM); return true;
		case 'PsiPP_Immobilise_BypassSustain_ABH_PEXM': OutString = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Immobilise_BypassSustain_PEXM ? default.bBypassSustain_True : default.bBypassSustain_False; return true;
		case 'PsiPP_Immobilise_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Immobilise_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_Immobilise_PreventTargetToTeleport_ABH_PEXM': OutString = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Immobilise_PreventTargetToTeleport_PEXM ? default.bPreventTargetToTeleport_True : default.bPreventTargetToTeleport_False; return true;
		case 'PsiPP_SmotheringFog_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_SmotheringFog_AP_Cost_PEXM); return true;
		case 'PsiPP_SmotheringFog_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_SmotheringFog_Cooldown_PEXM); return true;
		case 'PsiPP_SmotheringFog_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_SmotheringFog_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_Restoration_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Restoration_AP_Cost_PEXM); return true;
		case 'PsiPP_Restoration_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Restoration_Cooldown_PEXM); return true;
		case 'PsiPP_Restoration_NumTurnOfRegen_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Restoration_NumTurnOfRegen_PEXM); return true;
		case 'PsiPP_Restoration_HealHP_Conv_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Restoration_HealHP_Conv_PEXM); return true;
		case 'PsiPP_Restoration_HealHP_Mag_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Restoration_HealHP_Mag_PEXM); return true;
		case 'PsiPP_Restoration_HealHP_Beam_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Restoration_HealHP_Beam_PEXM); return true;
		case 'PsiPP_Restoration_RegenPerUse_Conv_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Restoration_RegenPerUse_Conv_PEXM); return true;
		case 'PsiPP_Restoration_RegenPerUse_Mag_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Restoration_RegenPerUse_Mag_PEXM); return true;
		case 'PsiPP_Restoration_RegenPerUse_Beam_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Restoration_RegenPerUse_Beam_PEXM); return true;
		case 'PsiPP_Restoration_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Restoration_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		default: return false;
	}
}

static private function bool HandleSergeantTag_PEXM(name TagText, out string OutString, XComGameState_Unit SourceUnit)
{
	switch (TagText)
	{
		case 'PsiPP_NeuralInhibition_Chance_ABH_PEXM': OutString = GetNeuralInhibitionChanceString(SourceUnit); return true;
		case 'PsiPP_MindOverMatter_DamageReduction_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindOverMatter_DamageReduction_PEXM); return true;
		case 'PsiPP_MindOverMatter_RegenAmountPerTurn_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindOverMatter_RegenAmountPerTurn_PEXM); return true;
		default: return false;
	}
}

static private function bool HandleLieutenantTag_PEXM(name TagText, out string OutString, XComGameState_Unit SourceUnit)
{
	switch (TagText)
	{
		case 'PsiPP_ComeBackToMe_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_ComeBackToMe_AP_Cost_PEXM); return true;
		case 'PsiPP_ComeBackToMe_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_ComeBackToMe_Cooldown_PEXM); return true;
		case 'PsiPP_ComeBackToMe_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_ComeBackToMe_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		default: return false;
	}
}

static private function bool HandleCaptainTag_PEXM(name TagText, out string OutString, Object ParseObj, Object StrategyParseOb, XComGameState GameState, XComGameState_Unit SourceUnit)
{
	switch (TagText)
	{
		case 'PsiPP_TurnUndead_Attack_Damage_CV_ABH_PEXM': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_TurnUndead_Attack_Damage_CV_PEXM); return true;
		case 'PsiPP_TurnUndead_Attack_Damage_MG_ABH_PEXM': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_TurnUndead_Attack_Damage_MG_PEXM); return true;
		case 'PsiPP_TurnUndead_Attack_Damage_BM_ABH_PEXM': OutString = GetDamageRangeString(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_TurnUndead_Attack_Damage_BM_PEXM); return true;
		case 'PsiPP_TurnUndead_Attack_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_TurnUndead_AP_Cost_PEXM); return true;
		case 'PsiPP_TurnUndead_Attack_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_TurnUndead_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_TurnUndead_Corpse_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_TurnUndead_AP_Cost_PEXM); return true;
		case 'PsiPP_TurnUndead_Corpse_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_TurnUndead_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_TurnUndead_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_TurnUndead_Cooldown_PEXM); return true;
		case 'PsiPP_TurnUndead_BypassSustain_ABH_PEXM': OutString = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_TurnUndead_BypassSustain_PEXM ? default.bBypassSustain_True : default.bBypassSustain_False; return true;
		case 'PsiPP_TurnUndead_ZombieHP_ABH_PEXM': OutString = GetTurnUndeadZombieHPString(); return true;
		case 'PsiPP_TurnUndead_ZombieDamage_ABH_PEXM': OutString = GetTurnUndeadZombieDamageString(); return true;
		case 'PsiPP_MindControl_ChanceFormula_ABH_PEXM': OutString = GetMindControlChanceString(SourceUnit, ResolveAbilityTargetUnit(ParseObj, StrategyParseOb, GameState)); return true;
		case 'PsiPP_MindControl_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindControl_AP_Cost_PEXM); return true;
		case 'PsiPP_MindControl_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindControl_Cooldown_PEXM); return true;
		case 'PsiPP_MindControl_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindControl_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_MindControl_AmountMoveActionPointsGranted_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MindControl_AmountMoveActionPointsGranted_PEXM); return true;
		case 'PsiPP_Stasis_TurnForEffect_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Stasis_Duration_PEXM); return true;
		case 'PsiPP_Stasis_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Stasis_AP_Cost_PEXM); return true;
		case 'PsiPP_Stasis_AP_Cost_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Stasis_AP_Cost_PEXM); return true;
		case 'PsiPP_Stasis_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Stasis_Cooldown_PEXM); return true;
		case 'PsiPP_Stasis_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_Stasis_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		default: return false;
	}
}

static private function bool HandleMajorTag_PEXM(name TagText, out string OutString)
{
	switch (TagText)
	{
		case 'PsiPP_SoulScorch_Radius_PEXM': OutString = string(int(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_SoulScorch_Radius_PEXM)); return true;
		case 'PsiPP_SoulScorch_DamageReduction_ABH_PEXM': OutString = "1"; return true;
		case 'PsiPP_MassHysteria_Radius_ABH_PEXM': OutString = string(int(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MassHysteria_Radius_PEXM)); return true;
		default: return false;
	}
}

static private function bool HandleColonelTag_PEXM(name TagText, out string OutString)
{
	switch (TagText)
	{
		case 'PsiPP_EmbraceVoid_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_EmbraceVoid_AP_Cost_PEXM); return true;
		case 'PsiPP_EmbraceVoid_NumOfCharge_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_EmbraceVoid_NumOfCharge_PEXM); return true;
		case 'PsiPP_GreaterMindMerge_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_GreaterMindMerge_AP_Cost_PEXM); return true;
		case 'PsiPP_GreaterMindMerge_NumOfCharge_ABH_PEXM': OutString = string(class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_GreaterMindMerge_NumOfCharge_PEXM); return true;
		case 'PsiPP_GreaterMindMerge_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_GreaterMindMerge_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		default: return false;
	}
}

static private function bool HandleAWCTag_PEXM(name TagText, out string OutString)
{
	switch (TagText)
	{
		case 'PsiPP_MindBurst_Damage_ABH_PEXM': OutString = GetDamageRangeString(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_MindBurst_Damage_CV_PEXM); return true;
		case 'PsiPP_MindBurst_DamageBuff_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_MindBurst_DamageBuff_PEXM); return true;
		case 'PsiPP_MindBurst_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_MindBurst_AP_Cost_PEXM); return true;
		case 'PsiPP_MindBurst_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_MindBurst_Cooldown_PEXM); return true;
		case 'PsiPP_MindBurst_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_MindBurst_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_KineticWave_DesorientChance_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_KineticWave_DesorientChance_PEXM); return true;
		case 'PsiPP_Refocus_AimBuff_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Refocus_AimBuff_PEXM); return true;
		case 'PsiPP_Refocus_WillBuff_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Refocus_WillBuff_PEXM); return true;
		case 'PsiPP_Refocus_PsiBuff_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Refocus_PsiBuff_PEXM); return true;
		case 'PsiPP_KineticWave_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_KineticWave_AP_Cost_PEXM); return true;
		case 'PsiPP_KineticWave_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_KineticWave_Cooldown_PEXM); return true;
		case 'PsiPP_KineticWave_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_KineticWave_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_Pillar_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Pillar_AP_Cost_PEXM); return true;
		case 'PsiPP_Pillar_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Pillar_Cooldown_PEXM); return true;
		case 'PsiPP_Pillar_NumOfTurns_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Pillar_NumOfTurns_PEXM); return true;
		case 'PsiPP_Pillar_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Pillar_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_Blink_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Blink_AP_Cost_PEXM); return true;
		case 'PsiPP_Blink_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Blink_Cooldown_PEXM); return true;
		case 'PsiPP_Blink_Range_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Blink_Range_PEXM); return true;
		case 'PsiPP_WitchHunter_BoltCasterPierce_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_WitchHunter_BoltCasterPierce_PEXM); return true;
		case 'PsiPP_WitchHunter_BurningDamage_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_WitchHunter_BurningDamage_PEXM); return true;
		case 'PsiPP_WitchHunter_BurningDuration_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_WitchHunter_BurningDuration_PEXM); return true;
		case 'PsiPP_Recall_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Recall_AP_Cost_PEXM); return true;
		case 'PsiPP_Recall_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Recall_Cooldown_PEXM); return true;
		case 'PsiPP_Recall_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Recall_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_Fuse_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Fuse_AP_Cost_PEXM); return true;
		case 'PsiPP_Fuse_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Fuse_Cooldown_PEXM); return true;
		case 'PsiPP_Fuse_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Fuse_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_ControlledOutburst_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_ControlledOutburst_AP_Cost_PEXM); return true;
		case 'PsiPP_ControlledOutburst_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_ControlledOutburst_Cooldown_PEXM); return true;
		case 'PsiPP_ControlledOutburst_Turn_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_ControlledOutburst_Turn_PEXM); return true;
		case 'PsiPP_ControlledOutburst_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_ControlledOutburst_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_Phoenix_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Phoenix_AP_Cost_PEXM); return true;
		case 'PsiPP_Phoenix_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Phoenix_Cooldown_PEXM); return true;
		case 'PsiPP_Phoenix_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_Phoenix_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_HuntersMark_AP_Cost_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_HuntersMark_AP_Cost_PEXM); return true;
		case 'PsiPP_HuntersMark_Cooldown_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_HuntersMark_Cooldown_PEXM); return true;
		case 'PsiPP_HuntersMark_ConsumeAllPoints_ABH_PEXM': OutString = class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_HuntersMark_ConsumeAllPoints_PEXM ? default.bConsumeAllPoints_True : default.bConsumeAllPoints_False; return true;
		case 'PsiPP_HuntersMark_CritBonus_CV_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_HuntersMark_CritBonus_CV_PEXM); return true;
		case 'PsiPP_HuntersMark_CritBonus_MG_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_HuntersMark_CritBonus_MG_PEXM); return true;
		case 'PsiPP_HuntersMark_CritBonus_BM_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_HuntersMark_CritBonus_BM_PEXM); return true;
		case 'PsiPP_MeltArmour_Damage_CV_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_MeltArmour_Damage_CV_PEXM.Shred); return true;
		case 'PsiPP_MeltArmour_Damage_MG_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_MeltArmour_Damage_MG_PEXM.Shred); return true;
		case 'PsiPP_MeltArmour_Damage_BM_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_MeltArmour_Damage_BM_PEXM.Shred); return true;
		case 'PsiPP_MeltArmour_AcidDamage_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_MeltArmour_AcidDamage_PEXM); return true;
		case 'PsiPP_MeltArmour_AcidDuration_ABH_PEXM': OutString = string(class'X2Ability_PsiPP_AWC_PEXM'.default.PsiPP_MeltArmour_AcidDuration_PEXM); return true;
		default: return false;
	}
}

////////////////////////////////////////////////////////////////////////
//	FUNCTION TO TRASH THE ORIGINAL PSILAB, MAY ALSO BE DONE IN OTHER MODS
//	NAMELY ADVENT AVENGERS PSIONICS FROM START
////////////////////////////////////////////////////////////////////////

static function TrashTheOldPsiLab()
{
    local X2StrategyElementTemplateManager  AllStratElements;

    AllStratElements = class'X2StrategyElementTemplateManager'.static.GetStrategyElementTemplateManager();

    AllStratElements.AddStrategyElementTemplate(CreateFakeTemplateNamed('PsiChamber'), true);
    AllStratElements.AddStrategyElementTemplate(CreateFakeTemplateNamed('PsiChamber_Diff_0'), true);
    AllStratElements.AddStrategyElementTemplate(CreateFakeTemplateNamed('PsiChamber_Diff_1'), true);
    AllStratElements.AddStrategyElementTemplate(CreateFakeTemplateNamed('PsiChamber_Diff_2'), true);
    AllStratElements.AddStrategyElementTemplate(CreateFakeTemplateNamed('PsiChamber_Diff_3'), true);
}

static function X2GameplayMutatorTemplate CreateFakeTemplateNamed(name FakeName)
{
    local X2GameplayMutatorTemplate FakeTemplate;

    `CREATE_X2TEMPLATE(class'X2GameplayMutatorTemplate', FakeTemplate, FakeName);
    FakeTemplate.Category = "None";
    
	return FakeTemplate;
}

//! ===============================================
//! ============= HELPER FUNCTIONS ================
//! ===============================================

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
			SourceUnit = XComGameState_Unit(History.GetGameStateForObjectID(EffectState.ApplyEffectParameters.SourceStateObjectRef.ObjectID));
			if (SourceUnit != none)
			{
				return SourceUnit;
			}

			AbilityState = XComGameState_Ability(History.GetGameStateForObjectID(EffectState.ApplyEffectParameters.AbilityStateObjectRef.ObjectID));
		}
	}

	if (AbilityState != none)
	{
		return XComGameState_Unit(History.GetGameStateForObjectID(AbilityState.OwnerStateObject.ObjectID));
	}

	return XComGameState_Unit(ParseObj);
}

static private function XComGameState_Unit ResolveAbilityTargetUnit(Object ParseObj, Object StrategyParseObj, XComGameState GameState)
{
	local XComGameStateHistory History;
	local XComGameState_Unit TargetUnit;
	local XComGameState_Ability AbilityState;
	local XComGameState_Effect EffectState;
	local XComGameState ParentGameState;
	local XComGameStateContext_Ability AbilityContext;

	History = `XCOMHISTORY;

	TargetUnit = XComGameState_Unit(StrategyParseObj);
	if (TargetUnit != none)
	{
		return TargetUnit;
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

	if (AbilityState == none)
	{
		return none;
	}

	if (GameState != none)
	{
		AbilityContext = XComGameStateContext_Ability(GameState.GetContext());
		if (AbilityContext != none && AbilityContext.InputContext.PrimaryTarget.ObjectID > 0)
		{
			TargetUnit = XComGameState_Unit(GameState.GetGameStateForObjectID(AbilityContext.InputContext.PrimaryTarget.ObjectID));
			if (TargetUnit == none)
			{
				TargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(AbilityContext.InputContext.PrimaryTarget.ObjectID));
			}

			if (TargetUnit != none)
			{
				return TargetUnit;
			}
		}
	}

	ParentGameState = AbilityState.GetParentGameState();
	if (ParentGameState == none)
	{
		return none;
	}

	AbilityContext = XComGameStateContext_Ability(ParentGameState.GetContext());
	if (AbilityContext == none || AbilityContext.InputContext.PrimaryTarget.ObjectID <= 0)
	{
		return none;
	}

	TargetUnit = XComGameState_Unit(ParentGameState.GetGameStateForObjectID(AbilityContext.InputContext.PrimaryTarget.ObjectID));
	if (TargetUnit == none)
	{
		TargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(AbilityContext.InputContext.PrimaryTarget.ObjectID));
	}

	return TargetUnit;
}

//! I love counting, these functions do so. They gather unit counts, total damage bonuses and such

static private function int GetNeuralNetworkUnitCount(XComGameState_Unit SourceUnit)
{
	local StateObjectReference SourceRef;
	local array<StateObjectReference> NetworkedEnemyRefs;

	if (SourceUnit == none)
	{
		return 0;
	}

	SourceRef = SourceUnit.GetReference();
	class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(SourceRef, NetworkedEnemyRefs);
	return NetworkedEnemyRefs.Length;
}

static private function string GetProficiencyTier2BonusDamageString(XComGameState_Unit SourceUnit)
{
	local int NetworkCount;
	local int PerTwoUnitsBonus;

	PerTwoUnitsBonus = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier2_DamageBuff;
	if (PerTwoUnitsBonus <= 0)
	{
		return "0";
	}

	if (SourceUnit == none)
	{
		return string(PerTwoUnitsBonus);
	}

	NetworkCount = GetNeuralNetworkUnitCount(SourceUnit);
	return string((NetworkCount / 2) * PerTwoUnitsBonus);
}

static private function int GetDeadNeuralNetworkUnitCount(XComGameState_Unit SourceUnit)
{
	local int DeadNetworkBonus;

	if (SourceUnit == none)
	{
		return 0;
	}
	DeadNetworkBonus = class'X2Effect_PsiPP_NeuralNetwork_Buff'.static.GetDeadNetworkedUnitCountForRef(SourceUnit.GetReference());

	return DeadNetworkBonus;
}

static private function string GetNeuralNetworkTier2TotalDamageString(XComGameState_Unit SourceUnit)
{
	local int NetworkCount;
	local int PerThresholdBonus;
	local int ThresholdUnits;

	PerThresholdBonus = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier2_DamageBuff;
	ThresholdUnits = Max(1, class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetworkTier2_DamageBuffAmountUnits);

	if (PerThresholdBonus <= 0 || SourceUnit == none)
	{
		return "0";
	}

	NetworkCount = GetNeuralNetworkUnitCount(SourceUnit);
	return string((NetworkCount / ThresholdUnits) * PerThresholdBonus);
}

static private function string GetDamageRangeString(WeaponDamageValue DamageValue)
{
	local int MinDamage, MaxDamage;

	MinDamage = DamageValue.Damage;
	MaxDamage = MinDamage + DamageValue.Spread;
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

static private function string GetShieldedMindPsiAsWillString(XComGameState_Unit SourceUnit)
{
	local int PsiOffense;
	local int PsiAsWill;

	if (SourceUnit == none)
	{
		return "Psi offense / 4";
	}

	PsiOffense = int(SourceUnit.GetCurrentStat(eStat_PsiOffense));
	PsiAsWill = PsiOffense / 4;

	return string(PsiAsWill);
}

static private function string GetNeuralInhibitionChanceString(XComGameState_Unit SourceUnit)
{
	local int PsiOffense;

	if (SourceUnit == none)
	{
		return "(Psi Offense * 1.5) - Target Psi";
	}

	PsiOffense = int(SourceUnit.GetCurrentStat(eStat_PsiOffense));
	return string(PsiOffense) $ " * 1.5) - Target Psi";
}

static private function string GetDrawPowerWillNerfString(XComGameState_Unit SourceUnit)
{
	local int Divisor;
	local int Flat;
	local int PsiOffense;
	local int WillNerf;

	Divisor = Max(1, 5);
	Flat = 5;

	if (SourceUnit == none)
	{
		return "(Psi Offense /" $ string(Divisor) $ ") + " $ string(Flat);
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

	Divisor = Max(1, 5);
	Flat = 5;

	if (SourceUnit == none)
	{
		return "((Psi Offense /" $ string(Divisor) $ ") + " $ string(Flat) $ ") / 2";
	}

	PsiOffense = int(SourceUnit.GetCurrentStat(eStat_PsiOffense));
	WillNerf = (PsiOffense / Divisor) + Flat;
	return string(WillNerf / 2);
}

static private function string GetMindControlChanceString(XComGameState_Unit SourceUnit, XComGameState_Unit TargetUnit)
{
	local int AttackVal_Psi;
	local int AttackVal_Will;
	local int DefendVal_Will;
	local int DefendVal_Psi;
	local int FinalAttackVal;
	local int FinalDefendVal;
	local int TargetRoll;

	AttackVal_Psi = int(SourceUnit.GetCurrentStat(eStat_PsiOffense));
	AttackVal_Will = int(SourceUnit.GetCurrentStat(eStat_Will));

	if (SourceUnit == none)
	{
		return "((Psi Offense + Will) * 2) / (Enemy Will/10) - (Enemy Psi/5)";
	}

	if (TargetUnit == none)
	{
		return "((" $ string(AttackVal_Psi) $ " + " $ string(AttackVal_Will) $ ") * 2) / (Enemy Will/10) - (Enemy Psi/5)";
	}

	FinalAttackVal = (AttackVal_Psi + AttackVal_Will) * 2;

	DefendVal_Will = int(TargetUnit.GetCurrentStat(eStat_Will));
	DefendVal_Will = DefendVal_Will / 10;
	FinalDefendVal = Max(1, DefendVal_Will);

	DefendVal_Psi = int(TargetUnit.GetCurrentStat(eStat_PsiOffense));
	DefendVal_Psi = DefendVal_Psi / 5;

	TargetRoll = (FinalAttackVal / FinalDefendVal) - DefendVal_Psi;
	TargetRoll = Clamp(TargetRoll, 0, 100);

	return string(TargetRoll) $ "%";
}

static private function string GetSoulScorchDistanceTilesString()
{
	local X2AbilityTemplate SoulScorchTemplate;
	local X2AbilityMultiTarget_Volt VoltMultiTarget;
	local float DistanceInTiles;

	SoulScorchTemplate = class'X2AbilityTemplateManager'.static.GetAbilityTemplateManager().FindAbilityTemplate('PsiPP_SoulScorch');
	if (SoulScorchTemplate == none)
	{
		return "N/A";
	}

	VoltMultiTarget = X2AbilityMultiTarget_Volt(SoulScorchTemplate.AbilityMultiTargetStyle);
	if (VoltMultiTarget == none)
	{
		return "N/A";
	}

	DistanceInTiles = Sqrt(VoltMultiTarget.DistanceBetweenTargets) / class'XComWorldData'.const.WORLD_StepSize;
	return string(int(DistanceInTiles + 0.5f));
}

static private function string GetTurnUndeadZombieHPString()
{
	local X2CharacterTemplateManager CharacterTemplateManager;
	local X2CharacterTemplate ZombieTemplateCV;
	local X2CharacterTemplate ZombieTemplateMG;
	local X2CharacterTemplate ZombieTemplateBM;
	local int ZombieHPCV;
	local int ZombieHPMG;
	local int ZombieHPBM;

	CharacterTemplateManager = class'X2CharacterTemplateManager'.static.GetCharacterTemplateManager();
	if (CharacterTemplateManager == none)
	{
		return "N/A";
	}

	ZombieTemplateCV = CharacterTemplateManager.FindCharacterTemplate('PsiPP_PsiZombie_M1');
	ZombieTemplateMG = CharacterTemplateManager.FindCharacterTemplate('PsiPP_PsiZombie_M2');
	ZombieTemplateBM = CharacterTemplateManager.FindCharacterTemplate('PsiPP_PsiZombie_M3');

	if (ZombieTemplateCV == none || ZombieTemplateMG == none || ZombieTemplateBM == none)
	{
		return "N/A";
	}

	ZombieHPCV = int(ZombieTemplateCV.CharacterBaseStats[eStat_HP]);
	ZombieHPMG = int(ZombieTemplateMG.CharacterBaseStats[eStat_HP]);
	ZombieHPBM = int(ZombieTemplateBM.CharacterBaseStats[eStat_HP]);

	return string(ZombieHPCV) $ "/" $ string(ZombieHPMG) $ "/" $ string(ZombieHPBM);
}

static private function string GetTurnUndeadZombieDamageString()
{
	local string DamageCV;
	local string DamageMG;
	local string DamageBM;

	DamageCV = GetDamageRangeString(class'X2Item_PsiPP_ZombieWeapons'.default.PsiPP_ZombieMeleeAttack_Damage_CV);
	DamageMG = GetDamageRangeString(class'X2Item_PsiPP_ZombieWeapons'.default.PsiPP_ZombieMeleeAttack_Damage_MG);
	DamageBM = GetDamageRangeString(class'X2Item_PsiPP_ZombieWeapons'.default.PsiPP_ZombieMeleeAttack_Damage_BM);

	return DamageCV $ "/" $ DamageMG $ "/" $ DamageBM;
}
