//---------------------------------------------------------------------------------------
//  FILE:    X2Ability_PsiPPAbilitySet
//  AUTHOR:  TRNEEDANAME
//  NOTE: The main ability creation file. It's a bit too big
//---------------------------------------------------------------------------------------

class X2Ability_PsiPPAbilitySet extends X2Ability config(PsiPPSkills);

// log
var config bool EnableLog;

// Enable cinematic camera
var config bool EnableCinematicCamera;

//! Squaddie : Soul Burn, Void Call, MindMerge

//? Neural Network
var config int PsiPP_NeuralNetworkTier1_PsiBuff;
var config int PsiPP_NeuralNetwork_WillReduction;

var config int PsiPP_NeuralNetworkTier2_DamageBuffAmountUnits;
var config int PsiPP_NeuralNetworkTier2_PsiBuff;
var config array<name> PsiPP_ProficiencyTier2_IncludedAbilities;

var config int PsiPP_NeuralNetworkTier3_CooldownReduction;
var config int PsiPP_NeuralNetworkTier3_AmountUnitsCooldownReduction;
var config int PsiPP_NeuralNetworkTier3_PsiBuff;
var config array<name> PsiPP_ProficiencyTier3_IncludedAbilities;

var config int PsiPP_NeuralNetworkTier2_DamageBuff;

var localized string PsiPP_NeuralNetwork_Name;
var localized string PsiPP_NeuralNetwork_Description;
var name PsiPP_NeuralNetwork_PsiBuffEffectName;
var name PsiPP_NeuralNetwork_PsiBuff_TriggerEventName;

var localized string PsiPP_ProficiencyTier1Name;
var localized string PsiPP_ProficiencyTier1Description;
var localized string PsiPP_ProficiencyTier2Name;
var localized string PsiPP_ProficiencyTier2Description;
var localized string PsiPP_ProficiencyTier3Name;
var localized string PsiPP_ProficiencyTier3Description;

//? Soul Burn
var config bool PsiPP_SoulBurn_ConsumeAllPoints;
var config int PsiPP_SoulBurn_AP_Cost;
var config int PsiPP_SoulBurn_Cooldown;

var config WeaponDamageValue PsiPP_SoulBurn_Damage_CV;
var config WeaponDamageValue PsiPP_SoulBurn_Damage_MG;
var config WeaponDamageValue PsiPP_SoulBurn_Damage_BM;
var config bool PsiPP_SoulBurn_ExcludeRobotic;

var config int PsiPP_SoulBurn_BurnDamage;
var config int PsiPP_SoulBurn_BurnDamage_Spread;

var config bool PsiPP_SoulBurn_BypassSustain;

//? Void Call
var config int PsiPP_VoidCall_AP_Cost;
var config bool PsiPP_VoidCall_ConsumeAllPoints;
var config bool PsiPP_VoidCall_ExcludeRobotic;
var config int PsiPP_VoidCall_Cooldown;
var config int PsiPP_VoidCall_Desorient_NumTurns;
var config int PsiPP_VoidCall_Stun_NumTurns;

//? Mind Merge
var localized string PsiPP_MindMerge_Name, PsiPP_MindMerge_Desc;

var config int PsiPP_MindMerge_AP_Cost;
var config bool PsiPP_MindMerge_ConsumeAllPoints;
var config int PsiPP_MindMerge_Cooldown;
var config bool PsiPP_MindMerge_ExcludeRobotic;

var config int PsiPP_MindMerge_CritBoost_CV;
var config int PsiPP_MindMerge_OffenseBoost_CV;
var config int PsiPP_MindMerge_ShieldHPBoost_CV;

var config int PsiPP_MindMerge_CritBoost_MG;
var config int PsiPP_MindMerge_OffenseBoost_MG;
var config int PsiPP_MindMerge_ShieldHPBoost_MG;

var config int PsiPP_MindMerge_CritBoost_BM;
var config int PsiPP_MindMerge_OffenseBoost_BM;
var config int PsiPP_MindMerge_ShieldHPBoost_BM;

var config int PsiPP_MindMerge_SeverConnection_AP_Cost;
var config bool PsiPP_MindMerge_SeverConnection_ConsumeAllPoints;
var config bool PsiPP_MindMerge_SeverConnection_RemoveNeuralNetwork;
var config int PsiPP_MindMerge_SeverConnection_Cooldown;
var config bool PsiPP_MindMerge_SeverConnection_DoesDamage;
var config WeaponDamageValue PsiPP_MindMerge_SeverConnection_Damage_CV;
var config WeaponDamageValue PsiPP_MindMerge_SeverConnection_Damage_MG;
var config WeaponDamageValue PsiPP_MindMerge_SeverConnection_Damage_BM;

//? Shielded Mind
var config int PsiPP_ShieldedMind_PsiOffensePerWillBonus;

//! Corporal : Immobilise, Smothering Fog, Restoration

//? Restoration
var config int PsiPP_Restoration_Cooldown;
var config int PsiPP_Restoration_AP_Cost;

var config bool PsiPP_Restoration_ConsumeAllPoints;
var config bool PsiPP_Restoration_IncludeSelf;
var config bool PsiPP_Restoration_ExcludeUnableToAct;
var config bool PsiPP_Restoration_ExcludeRobotic;

var config int PsiPP_Restoration_Range;

var config array<name> PsiPP_Restoration_EffectToHeal;
var config int PsiPP_Restoration_HealHP_Conv;
var config int PsiPP_Restoration_HealHP_Mag;
var config int PsiPP_Restoration_HealHP_Beam;

var config int PsiPP_Restoration_NumTurnOfRegen;
var config int PsiPP_Restoration_RegenPerUse_Conv;
var config int PsiPP_Restoration_RegenPerUse_Mag;
var config int PsiPP_Restoration_RegenPerUse_Beam;

//? Smothering Fog
var config int PsiPP_SmotheringFog_AP_Cost;
var config bool PsiPP_SmotheringFog_ConsumeAllPoints;
var config bool PsiPP_SmotheringFog_ExcludeRobotic;
var config int PsiPP_SmotheringFog_Cooldown;
var config int PsiPP_SmotheringFog_NumTurns;
var config float PsiPP_SmotheringFog_DodgeReduction;
var config float PsiPP_SmotheringFog_DefenseReduction;
var config int PsiPP_SmotheringFog_SightRadiusReduction;

var localized string PsiPP_SmotheringFog_Effect_Name;
var localized string PsiPP_SmotheringFog_Effect_Description;

//? Immobilise
var config int PsiPP_Immobilise_Cooldown;
var config int PsiPP_Immobilise_AP_Cost;
var config bool PsiPP_Immobilise_PreventTargetToTeleport;
var config bool PsiPP_Immobilise_ConsumeAllPoints;
var config bool PsiPP_Immobilise_BypassSustain;
var config bool PsiPP_Immobilise_ExcludeRobotic;
var config WeaponDamageValue PsiPP_Immobilise_Damage_CV;
var config WeaponDamageValue PsiPP_Immobilise_Damage_MG;
var config WeaponDamageValue PsiPP_Immobilise_Damage_BM;
var config int PsiPP_Immobilise_MobilityNerf_Conv;
var config int PsiPP_Immobilise_MobilityNerf_Mag;
var config int PsiPP_Immobilise_MobilityNerf_Beam;
var name PsiPP_Immobilise_EffectName;
var config array<name> PsiPP_Immobilise_ExcludeType;

//! Sergeant : Overheat, Neural Inhibition, Mind Over Matter

//? Mind Over Matter
var config int PsiPP_MindOverMatter_DamageReduction;
var config int PsiPP_MindOverMatter_RegenAmountPerTurn;
var config int PsiPP_MindOverMatter_MaxRegenAmount;
var config array<name> PsiPP_MindOverMatter_AbilitiesToIgnoreForDamageReduction;
var config array<name> PsiPP_MindOverMatter_DamageTypesToIgnoreForDamageReduction;
var localized string PsiPP_MindOverMatter_Name;
var localized string PsiPP_MindOverMatter_Desc;

//! Lieutenant : Disconnect, Draw Power, Come Back To Me

//? Disconnect
var config int PsiPP_Disconnect_AP_Cost;
var config bool PsiPP_Disconnect_ConsumeAllPoints;
var config int PsiPP_Disconnect_Cooldown;
var config bool PsiPP_Disconnect_BypassSustain;
var config bool PsiPP_DisconnectAoE_BypassSustain;
var config float PsiPP_Disconnect_AoERadius;
var config bool PsiPP_Disconnect_ExcludeRobotic;
var config WeaponDamageValue PsiPP_Disconnect_Damage_CV;
var config WeaponDamageValue PsiPP_Disconnect_Damage_MG;
var config WeaponDamageValue PsiPP_Disconnect_Damage_BM;

var privatewrite name PsiPP_Disconnect_EventName;
var privatewrite name PsiPP_Disconnect_OverkillDamage_EventName;

//? Draw Power
var config int PsiPP_DrawPower_AP_Cost;
var config bool PsiPP_DrawPower_ConsumeAllPoints;
var config int PsiPP_DrawPower_Cooldown;
var config int PsiPP_DrawPower_AimNerf;
var config bool PsiPP_DrawPower_ExcludeRobotic;

//? Come Back To Me
var config int PsiPP_ComeBackToMe_AP_Cost;
var config bool PsiPP_ComeBackToMe_ConsumeAllPoints;
var config int PsiPP_ComeBackToMe_Cooldown;

//! Captain : Turn Undead, Mind Control, Stasis

//? Turn Undead
var config int PsiPP_TurnUndead_AP_Cost;
var config bool PsiPP_TurnUndead_ConsumeAllPoints;
var config int PsiPP_TurnUndead_Cooldown;
var config bool PsiPP_TurnUndead_BypassSustain;
var config array<name> PsiPP_TurnUndead_ExcludeType;
var config WeaponDamageValue PsiPP_TurnUndead_Attack_Damage_CV;
var config WeaponDamageValue PsiPP_TurnUndead_Attack_Damage_MG;
var config WeaponDamageValue PsiPP_TurnUndead_Attack_Damage_BM;
var config bool PsiPP_TurnUndead_Attack_ExcludeRobotic;
var config bool PsiPP_TurnUndead_Corpse_ExcludeRobotic;

//? Mind Control
var config int PsiPP_MindControl_AP_Cost;
var config bool PsiPP_MindControl_ConsumeAllPoints;
var config int PsiPP_MindControl_Cooldown;
var config bool PsiPP_MindControl_ExcludeRobotic;
var config int PsiPP_MindControl_AmountMoveActionPointsGranted;
var config int PsiPP_MindControlFailedDebuff_Dodge; // 20
var config int PsiPP_MindControlFailedDebuff_Will; // 20
var config int PsiPP_MindControlFailedDebuff_Offense; // 10

var localized string PsiPP_MindControlFailedDebuff_Name;
var localized string PsiPP_MindControlFailedDebuff_Description;

//? Stasis
var config bool PsiPP_Stasis_ConsumeAllPoints;
var config int PsiPP_Stasis_AP_Cost;
var config int PsiPP_Stasis_Cooldown;
var config int PsiPP_Stasis_Duration;
var config bool PsiPP_Stasis_ExcludeRobotic;

//! Major : Soulscorch, Mass Hysteria, Hive Mind

//? Hive Mind
var config int PsiPP_HiveMind_AimBuff;
var config int PsiPP_HiveMind_CritChanceBuff;
var config int PsiPP_HiveMind_DamageIncrease;
var config int PsiPP_HiveMind_AmountUnitDamageIncrease;


//? Soul Scorch
var config float PsiPP_SoulScorch_Radius;

//? Mass Hysteria
var config float PsiPP_MassHysteria_Radius;

//! Colonel : Power of Many, Embrace Void, Greater Mind Merge

//? Power of Many
var config int PsiPP_PowerOfMany_AP_Cost;
var config bool PsiPP_PowerOfMany_ConsumeAllPoints;
var config int PsiPP_PowerOfMany_Cooldown;
var config bool PsiPP_PowerOfMany_ExcludeRobotic;
var config int PsiPP_PowerOfMany_NumOfCharge;
var config bool PsiPP_PowerOfMany_BypassSustain;
var config WeaponDamageValue PsiPP_PowerOfMany_Damage;

//? Embrace Void
var config int PsiPP_EmbraceVoid_Cooldown;
var config int PsiPP_EmbraceVoid_AP_Cost;
var config bool PsiPP_EmbraceVoid_ConsumeAllPoints;
var config int PsiPP_EmbraceVoid_MaxRefundsPerTurn;
var config int PsiPP_EmbraceVoid_NumOfCharge;
var config array<name> PsiPP_EmbraceVoid_IncludedAbilities;

//? Greater Mind Merge
var config int PsiPP_GreaterMindMerge_AP_Cost;
var config bool PsiPP_GreaterMindMerge_ConsumeAllPoints;
var config int PsiPP_GreaterMindMerge_NumOfCharge;
var config int PsiPP_GreaterMindMerge_NumOfTargetsRequired;
var config int PsiPP_GreaterMindMerge_Cooldown;
var config bool PsiPP_GreaterMindMerge_ExcludeRobotic;

var int PsiPP_GreaterMindMerge_MindMergeDuration_CV;
var int PsiPP_GreaterMindMerge_MindMergeDuration_MG;
var int PsiPP_GreaterMindMerge_MindMergeDuration_BM;
var int PsiPP_GreaterMindMerge_MindMergeDuration_HiveMind;

var privatewrite name EventName;
var privatewrite name PsiPP_TurnUndead_AttackName;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Templates;

	//! Tree name : Body, Mind, Soul

	// Prof ability
	Templates.AddItem(TR_PsiPP_ProfAbility()); //Perk included : SoulBurn, Shilded Mind
	Templates.AddItem(TR_PsiPP_ProficiencyTier2());
	Templates.AddItem(TR_PsiPP_ProficiencyTier3());
	Templates.AddItem(TR_PsiPP_ShieldedMind());

	// Squaddie : Soul Burn, Void Call, MindMerge
	Templates.AddItem(TR_PsiPP_Soulburn());
	Templates.AddItem(TR_PsiPP_VoidCall());
	Templates.AddItem(TR_PsiPP_MindMerge());

	Templates.AddItem(TR_PsiPP_MindMerge_Death());
	Templates.AddItem(TR_PsiPP_MindMerge_SeverConnection_Passive());
	Templates.AddItem(TR_PsiPP_MindMerge_SeverConnection());

	// Corporal : Immobilise, Smothering Fog, Restoration
	Templates.AddItem(TR_PsiPP_Immobilise());
	Templates.AddItem(TR_PsiPP_SmotheringFog());
	Templates.AddItem(TR_PsiPP_Restoration());

	// Sergeant : Overheat, Neural Inhibition, Mind Over Matter
	Templates.AddItem(TR_PsiPP_OverHeat());
	Templates.AddItem(TR_PsiPP_NeuralInhibition());
	Templates.AddItem(TR_PsiPP_MindOverMatter());

	// Lieutenant : Disconnect, Draw Power, Come Back To Me
	Templates.AddItem(TR_PsiPP_Disconnect());
	Templates.AddItem(TR_PsiPP_Disconnect_OverkillDamage());
	Templates.AddItem(TR_PsiPP_DrawPower());
	Templates.AddItem(TR_PsiPP_ComeBackToMe());

	// Captain : Turn Undead, Mind Control, Stasis
	Templates.AddItem(TR_PsiPP_ReleaseZombie());
	Templates.AddItem(TR_PsiPP_TurnUndead_Passive());
	Templates.AddItem(TR_PsiPP_TurnUndead_Attack());
	Templates.AddItem(TR_PsiPP_TurnUndead_Corpse());
	Templates.AddItem(TR_PsiPP_MindControl());
	Templates.AddItem(TR_PsiPP_Stasis());

	// Major : Soulscorch, Mass Hysteria, Hive Mind
	Templates.AddItem(TR_PsiPP_SoulScorch());
	Templates.AddItem(TR_PsiPP_MassHysteria());
	Templates.AddItem(TR_PsiPP_HiveMind());

	// Colonel : Power of Many, Embrace Void, Greater Mind Merge
	Templates.AddItem(TR_PsiPP_PowerOfMany());
	Templates.AddItem(TR_PsiPP_EmbraceVoid());
	Templates.AddItem(TR_PsiPP_GreaterMindMerge());


	return Templates;
}

//? ----------------------------------------------------
//? -------------- PROFICIENCY ABILITIES ---------------
//? ----------------------------------------------------

static function X2AbilityTemplate TR_PsiPP_ProfAbility() //Rename as above
{
	local X2AbilityTemplate										Template;
	local X2Condition_WOTC_APA_TargetRankRequirement			RankCondition1, RankCondition1Display, RankCondition2, RankCondition2AndUp, RankCondition3;
	local X2Effect_WOTC_APA_AddAbilitiesToTarget				AbilityEffect1, AbilityEffect2, AbilityEffect3;
	local X2Effect_PsiPP_ProficiencyTier2                       DamageModifier;
	local X2Effect_PsiPP_ProficiencyTier3                       AbilityCooldownDecrease;
	local X2Effect_PsiPP_NeuralNetwork_Buff						NeuralNetworkEffect;
	local X2Effect_Persistent                                  TierDisplayEffect1, TierDisplayEffect2, TierDisplayEffect3;
	local X2Effect_RemoveEffects                                RemoveTierDisplayEffects;

    `CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_ProfAbility'); //Start of your template, rename as above

	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.IconImage = "img:///UILibrary_MZChimeraIcons.Ability_NeuralNetwork"; //Image of your ability
	Template.eAbilityIconBehaviorHUD = EAbilityIconBehavior_NeverShow; //When to show the icon on the HUD, change as needed
	Template.Hostility = eHostility_Neutral;
	Template.AbilityTargetStyle = default.SelfTarget;
	Template.AbilityTriggers.AddItem(default.UnitPostBeginPlayTrigger);
	Template.bCrossClassEligible = false;

	// Establish Rank conditions for each Proficiency Level effect:
	RankCondition1 = new class 'X2Condition_WOTC_APA_TargetRankRequirement';
	RankCondition1.iMinRank = -1;	// No minimum rank for level 1 bonuses
	RankCondition1.iMaxRank = -1;	// Max rank is 1 below minimum rank for level 2 bonuses

	RankCondition1Display = new class 'X2Condition_WOTC_APA_TargetRankRequirement';
	RankCondition1Display.iMinRank = -1;
	RankCondition1Display.iMaxRank = 2;

	RankCondition2 = new class 'X2Condition_WOTC_APA_TargetRankRequirement';
	RankCondition2.iMinRank = 3;
	RankCondition2.iMaxRank = 5;
	RankCondition2.ExcludeProject = 'TR_PsiProficiencyClassUnlock2';
	RankCondition2.GiveProject = 'TR_PsiProficiencyClassUnlock1'; //Change this and above to ___Unlocks1 and ___Unlocks2 respectively

	RankCondition2AndUp = new class 'X2Condition_WOTC_APA_TargetRankRequirement';
	RankCondition2AndUp.iMinRank = 3;
	RankCondition2AndUp.iMaxRank = -1;
	RankCondition2AndUp.GiveProject = 'TR_PsiProficiencyClassUnlock1'; //Change to ___Unlocks1

	RankCondition3 = new class 'X2Condition_WOTC_APA_TargetRankRequirement';
	RankCondition3.iMinRank = 6;
	RankCondition3.iMaxRank = -1;	// No max rank for level 3 bonuses
	RankCondition3.GiveProject = 'TR_PsiProficiencyClassUnlock2'; //Change to ___Unlocks2

	AbilityEffect1 = new class'X2Effect_WOTC_APA_AddAbilitiesToTarget';
	AbilityEffect1.AddAbilities.AddItem('PsiPP_Soulburn');
	//AbilityEffect1.AddAbilities.AddItem('PsiPP_NeuralNetwork');
	AbilityEffect1.AddAbilities.AddItem('PsiPP_ShieldedMind');
	AbilityEffect1.ApplyToWeaponSlot = eInvSlot_SecondaryWeapon; //This is an example of how above works.
	AbilityEffect1.TargetConditions.AddItem(RankCondition1); //Tier 1 ability
	Template.AddTargetEffect(AbilityEffect1);

	NeuralNetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork_Buff';
	NeuralNetworkEffect.BuildPersistentEffect(1, true, false);
	NeuralNetworkEffect.TargetConditions.AddItem(RankCondition1); //Tier 2 and up ability, since it provide a buff to the Neural Network effect
	Template.AddShooterEffect(NeuralNetworkEffect);

	RemoveTierDisplayEffects = new class'X2Effect_RemoveEffects';
	RemoveTierDisplayEffects.EffectNamesToRemove.AddItem('PsiPP_Proficiency_Display_T1');
	RemoveTierDisplayEffects.EffectNamesToRemove.AddItem('PsiPP_Proficiency_Display_T2');
	RemoveTierDisplayEffects.EffectNamesToRemove.AddItem('PsiPP_Proficiency_Display_T3');
	Template.AddTargetEffect(RemoveTierDisplayEffects);

	TierDisplayEffect1 = new class'X2Effect_Persistent';
	TierDisplayEffect1.BuildPersistentEffect(1, true, false, false, eGameRule_PlayerTurnBegin);
	TierDisplayEffect1.SetDisplayInfo(ePerkBuff_Passive, default.PsiPP_ProficiencyTier1Name, default.PsiPP_ProficiencyTier1Description, Template.IconImage, true, , Template.AbilitySourceName);
	TierDisplayEffect1.TargetConditions.AddItem(RankCondition1Display); //Tier 1 display effect
	TierDisplayEffect1.EffectName = 'PsiPP_Proficiency_Display_T1';
	TierDisplayEffect1.DuplicateResponse = eDupe_Refresh;
	Template.AddTargetEffect(TierDisplayEffect1);

	AbilityEffect2 = new class'X2Effect_WOTC_APA_AddAbilitiesToTarget';
	AbilityEffect2.AddAbilities.AddItem('PsiPP_ProficiencyTier2');
	AbilityEffect2.TargetConditions.AddItem(RankCondition2AndUp); //Tier 2 ability
	Template.AddTargetEffect(AbilityEffect2);

	DamageModifier = new class'X2Effect_PsiPP_ProficiencyTier2';
	DamageModifier.DamageMod = default.PsiPP_NeuralNetworkTier2_DamageBuff;
	DamageModifier.TargetConditions.AddItem(RankCondition2AndUp); //Tier 2+ ability
	Template.AddShooterEffect(DamageModifier);

	TierDisplayEffect2 = new class'X2Effect_Persistent';
	TierDisplayEffect2.BuildPersistentEffect(1, true, false, false, eGameRule_PlayerTurnBegin);
	TierDisplayEffect2.SetDisplayInfo(ePerkBuff_Passive, default.PsiPP_ProficiencyTier2Name, default.PsiPP_ProficiencyTier2Description, Template.IconImage, true,, Template.AbilitySourceName);
	TierDisplayEffect2.TargetConditions.AddItem(RankCondition2); //Tier 2 display effect
	TierDisplayEffect2.EffectName = 'PsiPP_Proficiency_Display_T2';
	TierDisplayEffect2.DuplicateResponse = eDupe_Refresh;
	Template.AddTargetEffect(TierDisplayEffect2);

	AbilityCooldownDecrease = new class'X2Effect_PsiPP_ProficiencyTier3';
	AbilityCooldownDecrease.BuildPersistentEffect(3, false, true, false, eGameRule_PlayerTurnBegin);
	AbilityCooldownDecrease.TargetConditions.AddItem(RankCondition3); //Tier 3 ability
	Template.AddShooterEffect(AbilityCooldownDecrease);

	TierDisplayEffect3 = new class'X2Effect_Persistent';
	TierDisplayEffect3.BuildPersistentEffect(1, true, false, false, eGameRule_PlayerTurnBegin);
	TierDisplayEffect3.SetDisplayInfo(ePerkBuff_Passive, default.PsiPP_ProficiencyTier3Name, default.PsiPP_ProficiencyTier3Description, Template.IconImage, true,, Template.AbilitySourceName);
	TierDisplayEffect3.TargetConditions.AddItem(RankCondition3); //Tier 3 display effect
	TierDisplayEffect3.EffectName = 'PsiPP_Proficiency_Display_T3';
	TierDisplayEffect3.DuplicateResponse = eDupe_Refresh;
	Template.AddTargetEffect(TierDisplayEffect3);

	AbilityEffect3 = new class'X2Effect_WOTC_APA_AddAbilitiesToTarget';
	AbilityEffect3.AddAbilities.AddItem('PsiPP_ProficiencyTier3');
	AbilityEffect3.TargetConditions.AddItem(RankCondition3); //Tier 3 ability
	Template.AddTargetEffect(AbilityEffect3);

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	return Template;
}

// ABILITY NAME : PsiPP_NeuralNetwork
// ABILITY DESC : NONE
// AP COST : NONE (PASSIVE)
// END TURN : NONE (PASSIVE)
// COOLDOWN : NONE (PASSIVE)
// CHARGES : NONE (PASSIVE)
// DAMAGE : NONE (PASSIVE)
// VAR : NONE (PASSIVE)
// NOTE : NONE
static function X2AbilityTemplate TR_PsiPP_NeuralNetwork()
{
	local X2AbilityTemplate                         Template;
	local X2Effect_PsiPP_NeuralNetwork_Buff			NeuralNetworkEffect;

	Template = PurePassive('PsiPP_NeuralNetwork',"img:///UILibrary_PerkIcons.UIPerk_standard",false,'eAbilitySource_Psionic',false);
	Template.bIsPassive = true;
	Template.bDisplayInUITooltip = false;
	Template.bDisplayInUITacticalText = false;
	NeuralNetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork_Buff';
	NeuralNetworkEffect.BuildPersistentEffect(1, true, false, false);
	Template.AddShooterEffect(NeuralNetworkEffect);

	return Template;
}

static function X2AbilityTemplate TR_PsiPP_ProficiencyTier2()
{
	local X2AbilityTemplate                         Template;
	local X2Effect_PsiPP_NeuralNetwork_Buff			NeuralNetworkEffect;

	Template = PurePassive('PsiPP_ProficiencyTier2',"img:///UILibrary_PerkIcons.UIPerk_standard",false,'eAbilitySource_Psionic',false);
	Template.eAbilityIconBehaviorHUD = EAbilityIconBehavior_NeverShow;
	Template.bIsPassive = true;
	Template.bDisplayInUITooltip = false;
	Template.bDisplayInUITacticalText = false;

	NeuralNetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork_Buff';
	NeuralNetworkEffect.BuildPersistentEffect(1, true, false, false);
	Template.AddShooterEffect(NeuralNetworkEffect);

	return Template;
}

static function X2AbilityTemplate TR_PsiPP_ProficiencyTier3()
{
	local X2AbilityTemplate                         Template;
	local X2Effect_PsiPP_NeuralNetwork_Buff			NeuralNetworkEffect;

	Template = PurePassive('PsiPP_ProficiencyTier3',"img:///UILibrary_PerkIcons.UIPerk_standard",false,'eAbilitySource_Psionic',false);
	Template.eAbilityIconBehaviorHUD = EAbilityIconBehavior_NeverShow;
	Template.bIsPassive = true;
	Template.bDisplayInUITooltip = false;
	Template.bDisplayInUITacticalText = false;

	NeuralNetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork_Buff';
	NeuralNetworkEffect.BuildPersistentEffect(1, true, false, false);
	Template.AddShooterEffect(NeuralNetworkEffect);

	return Template;
}

static function X2AbilityTemplate TR_PsiPP_ShieldedMind()
{
	local X2AbilityTemplate                         Template;
	local X2Effect_PsiPP_ShieldedMind_Buff			ShieldedMindEffect;
	local X2Effect_AdditionalAnimSets 				AnimSetEffect;


	Template = PurePassive('PsiPP_ShieldedMind', "img:///UILibrary_MZChimeraIcons.Ability_PsionicSuplex",,'eAbilitySource_Psionic');
	Template.bDontDisplayInAbilitySummary = false;
	ShieldedMindEffect = new class'X2Effect_PsiPP_ShieldedMind_Buff';
	//ShieldedMindEffect.BuildPersistentEffect(1, true, false, false);
	//ShieldedMindEffect.SetDisplayInfo(ePerkBuff_Passive, Template.LocFriendlyName, Template.LocLongDescription, Template.IconImage, true,, Template.AbilitySourceName);
	Template.AddShooterEffect(ShieldedMindEffect);
	
	AnimSetEffect = new class'X2Effect_AdditionalAnimSets';
	AnimSetEffect.AddAnimSetWithPath("PsiPPAnims.ProficiencyAnims");
	AnimSetEffect.AddAnimSetWithPath("PsiPP_Teleport.ProficiencyAnims_Teleport");
	AnimSetEffect.AddAnimSetWithPath("Templar_Pillar_ANIM.Anims.AS_Pillar");
	AnimSetEffect.AddAnimSetWithPath("Templar_Exchange_ANIM.AS_Exchange");
	AnimSetEffect.BuildPersistentEffect(1, true, false, false);
	AnimSetEffect.EffectName = 'PsiPP_AdditionalAnimSets';
	Template.AddTargetEffect(AnimSetEffect);

	Template.AbilityTriggers.AddItem(default.UnitPostBeginPlayTrigger);

	return Template;
}

//? ----------------------------------------------------
//? --------------- SQUADDIE ABILITIES -----------------
//? ----------------------------------------------------

// ABILITY NAME : PsiPP_Soulburn
// ABILITY DESC : Deal a small amount of damage to an enemy and set them on fire
// AP COST : PsiPP_SoulBurn_AP_Cost = 1
// END TURN : PsiPP_SoulBurn_ConsumeAllPoints = false
// COOLDOWN : PsiPP_SoulBurn_Cooldown = 4
// CHARGES : NONE
// DAMAGE : 2-3 / 4-5 / 6-7
// VAR : PsiPP_SoulBurn_ConsumeAllPoints, PsiPP_SoulBurn_AP_Cost, PsiPP_SoulBurn_Cooldown, PsiPP_SoulBurn_BurnDamage, PsiPP_SoulBurn_BurnDamage_Spread
// NOTE : Set on fire the unit, with SoulScorch, bounce to 2 units, with OverHeat, the weapon is disabled
static function X2AbilityTemplate TR_PsiPP_Soulburn()
{
	local X2AbilityTemplate                 Template;
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2Condition_UnitProperty          TargetProperty;
	local X2AbilityCooldown                 Cooldown;
	local X2Effect_PsiPP_NeuralNetwork		NetworkEffect;
	local X2Effect_Burning					BurningEffect;
	local X2Condition_UnitEffects           ExcludeEffectsCondition;
	local X2Condition_AbilityProperty       OverHeatCondition;
	local X2Condition_UnitType 		   		UnitTypeCondition;
	local X2Effect_DisableWeapon            DisableWeapon;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Soulburn');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_SQUADDIE_PRIORITY;
	Template.DisplayTargetHitChance = false;

	Template.IconImage = "img:///UILibrary_XPACK_Common.PerkIcons.UIPerk_mindscorch";
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_SoulBurn_AP_Cost;
	if (default.PsiPP_SoulBurn_AP_Cost <= 0) {
		ActionPointCost.bFreeCost = true;
	}
	ActionPointCost.bConsumeAllPoints = default.PsiPP_SoulBurn_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_SoulBurn_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	TargetProperty = new class'X2Condition_UnitProperty';
	TargetProperty.ExcludeRobotic = default.PsiPP_SoulBurn_ExcludeRobotic;
	TargetProperty.FailOnNonUnits = true;
	TargetProperty.TreatMindControlledSquadmateAsHostile = true;
	Template.AbilityTargetConditions.AddItem(TargetProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	AddPsiAmpTieredDamageEffects(
		Template,
		default.PsiPP_SoulBurn_Damage_CV,
		default.PsiPP_SoulBurn_Damage_MG,
		default.PsiPP_SoulBurn_Damage_BM,
		false,
		true,
		false,
		default.PsiPP_SoulBurn_BypassSustain);

	BurningEffect = class'X2StatusEffects'.static.CreateBurningStatusEffect(default.PsiPP_SoulBurn_BurnDamage, default.PsiPP_SoulBurn_BurnDamage_Spread);
	BurningEffect.bRemoveWhenSourceDies = false;
	Template.AddTargetEffect(BurningEffect);

	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.Hostility = eHostility_Offensive;

	Template.ActivationSpeech = 'Mindblast';

	Template.PostActivationEvents.AddItem(default.EventName);

	//Applies NeuralNetwork Effect and reduce Will of target
	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
	NetworkEffect.SetDisplayInfo(ePerkBuff_Penalty, default.PsiPP_NeuralNetwork_Name, default.PsiPP_NeuralNetwork_Description, "img:///UILibrary_MZChimeraIcons.Ability_NeuralNetwork", true, , Template.AbilitySourceName);
	NetworkEffect.BuildPersistentEffect(1, true, true, false);
	NetworkEffect.AddPersistentStatChange(eStat_Will, -default.PsiPP_NeuralNetwork_WillReduction);
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	ExcludeEffectsCondition = new class'X2Condition_UnitEffects';
	ExcludeEffectsCondition.AddExcludeEffect(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName, 'AA_DuplicateEffectIgnored');
	NetworkEffect.TargetConditions.AddItem( ExcludeEffectsCondition );
	Template.AddTargetEffect(NetworkEffect);

	//* Extra effects
	DisableWeapon = new class'X2Effect_DisableWeapon';
	DisableWeapon.TargetConditions.AddItem(default.LivingTargetUnitOnlyProperty);
	Template.AddTargetEffect(DisableWeapon);

	OverHeatCondition = new class'X2Condition_AbilityProperty';
	OverHeatCondition.OwnerHasSoldierAbilities.AddItem('PsiPP_OverHeat');
	DisableWeapon.TargetConditions.AddItem(OverHeatCondition);

	UnitTypeCondition = new class'X2Condition_UnitType';
	UnitTypeCondition.ExcludeTypes.AddItem('TheLost');
	Template.AbilityTargetConditions.AddItem(UnitTypeCondition);

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_ProjectileMedium';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}

	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";

	return Template;
}

// ABILITY NAME : PsiPP_VoidCall
// ABILITY DESC : Disorient an enemy, with a chance to Stun or Panic them
// AP COST : PsiPP_VoidCall_AP_Cost = 1
// END TURN : PsiPP_VoidCall_ConsumeAllPoints = false
// COOLDOWN : PsiPP_VoidCall_Cooldown = 4
// CHARGES : FALSE
// DAMAGE : NONE
// VAR : PsiPP_VoidCall_AP_Cost, PsiPP_VoidCall_ConsumeAllPoints, PsiPP_VoidCall_Cooldown
// NOTE : with PsiPP_MassHysteria, the ability become an AoE attack, Range of 25, Radius of 5
static function X2AbilityTemplate TR_PsiPP_VoidCall()
{
	local X2AbilityTemplate                  Template;
	local X2AbilityCost_ActionPoints         ActionPointCost;
	local X2AbilityToHitCalc_PsiPP_VoidCall StatContest;
	local X2Condition_UnitProperty           UnitPropertyCondition;
	local X2AbilityCooldown                  Cooldown;
	local X2Effect_PersistentStatChange      DisorientedEffect;
	local X2Effect_Panicked                  PanicEffect;
	local X2Effect_Stunned                   StunEffect;
	local X2Effect_PsiPP_NeuralInhibition	 NeuralInhibitionEffect;
	local X2Effect_PsiPP_NeuralNetwork       NetworkEffect;
	local X2Condition_UnitEffects     	     ExcludeEffectsCondition;
	local X2Condition_UnitType 		   		 UnitTypeCondition;
	
	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_VoidCall');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_SQUADDIE_PRIORITY;

	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_sectoid_mindspin";

	// Action Cost
	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_VoidCall_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_VoidCall_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_VoidCall_Cooldown;
	Template.AbilityCooldown = Cooldown;

	StatContest = new class'X2AbilityToHitCalc_PsiPP_VoidCall';
	Template.AbilityToHitCalc = StatContest;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	// Exclusion rules
	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeFriendlyToSource = true;
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_VoidCall_ExcludeRobotic;
	UnitPropertyCondition.FailOnNonUnits = true;

	UnitTypeCondition = new class'X2Condition_UnitType';
	UnitTypeCondition.ExcludeTypes.AddItem('TheLost');
	Template.AbilityTargetConditions.AddItem(UnitTypeCondition);

	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.DisplayTargetHitChance = true;

	Template.AbilityTargetConditions.AddItem(UnitPropertyCondition);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	// disorient effect
	DisorientedEffect = class'X2StatusEffects'.static.CreateDisorientedStatusEffect();
	DisorientedEffect.iNumTurns = default.PsiPP_VoidCall_Desorient_NumTurns;
	DisorientedEffect.DamageTypes.AddItem('Psi');
	Template.AddTargetEffect(DisorientedEffect);

	//  Stunned effect
	StunEffect = class'X2StatusEffects'.static.CreateStunnedStatusEffect(2, default.PsiPP_VoidCall_Stun_NumTurns);
	StunEffect.bRemoveWhenSourceDies = false;
	StunEffect.ApplyChanceFn = TR_PsiPP_VoidCall_StunChance;
	Template.AddTargetEffect(StunEffect);

	PanicEffect = class'X2StatusEffects'.static.CreatePanickedStatusEffect();
	PanicEffect.ApplyChanceFn = TR_PsiPP_VoidCall_PanicChance;
	Template.AddTargetEffect(PanicEffect);

	NeuralInhibitionEffect = new class'X2Effect_PsiPP_NeuralInhibition';
	NeuralInhibitionEffect.BuildPersistentEffect(1, false, false, false, eGameRule_PlayerTurnEnd);
	NeuralInhibitionEffect.ApplyChanceFn = NeuralInhibitionEffect.NeuralInhibition_ApplyChance;
	NeuralInhibitionEffect.NeuralInhibitionCooldownTurns = 2;
	Template.AddTargetEffect(NeuralInhibitionEffect);

	// Fire anim
	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_ProjectileMedium';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}

	Template.ActivationSpeech = 'Insanity';

	// This action is considered 'hostile' and can be interrupted!
	Template.Hostility = eHostility_Offensive;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;

	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";

	// Extra effects
	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
	NetworkEffect.SetDisplayInfo(ePerkBuff_Penalty, default.PsiPP_NeuralNetwork_Name, default.PsiPP_NeuralNetwork_Description, "img:///UILibrary_MZChimeraIcons.Ability_NeuralNetwork", true, , Template.AbilitySourceName);
	NetworkEffect.BuildPersistentEffect(1, true, false, true);
	NetworkEffect.AddPersistentStatChange(eStat_Will, -default.PsiPP_NeuralNetwork_WillReduction);
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	ExcludeEffectsCondition = new class'X2Condition_UnitEffects';
	ExcludeEffectsCondition.AddExcludeEffect(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName, 'AA_DuplicateEffectIgnored');
	NetworkEffect.TargetConditions.AddItem( ExcludeEffectsCondition );
	Template.AddTargetEffect(NetworkEffect);

	return Template;
}

function name TR_PsiPP_VoidCall_StunChance(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState)
{
	//  this mimics the panic hit roll without actually BEING the panic hit roll
	local XComGameState_Unit TargetUnit;
	local XComGameState_Unit SourceUnit;
	local int AttackVal, DefendVal, TargetRoll, RandRoll;

	TargetUnit = XComGameState_Unit(kNewTargetState);
	if( TargetUnit != none )
	{
		SourceUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
		if( SourceUnit == none )
		{
			return 'AA_EffectChanceFailed';
		}
		AttackVal = SourceUnit.GetCurrentStat(eStat_PsiOffense);
		DefendVal = TargetUnit.GetCurrentStat(eStat_Will);
		DefendVal = DefendVal / 2;
		TargetRoll = AttackVal - DefendVal;
		TargetRoll = Clamp(TargetRoll, 0, 100);
		RandRoll = `SYNC_RAND_STATIC(100);
		if( RandRoll < TargetRoll )
			return 'AA_Success';
	}

	return 'AA_EffectChanceFailed';
}

function name TR_PsiPP_VoidCall_PanicChance(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState)
{
	//  this mimics the panic hit roll without actually BEING the panic hit roll
	local XComGameState_Unit TargetUnit;
	local name ImmuneName;
	local XComGameState_Unit SourceUnit;
	local int AttackVal, DefendVal, TargetRoll, RandRoll;

	TargetUnit = XComGameState_Unit(kNewTargetState);
	if( TargetUnit != none )
	{
		foreach class'X2AbilityToHitCalc_PanicCheck'.default.PanicImmunityAbilities(ImmuneName)
		{
			if( TargetUnit.FindAbility(ImmuneName).ObjectID != 0 )
			{
				return 'AA_UnitIsImmune';
			}
		}

		// Maths: use SourceUnit's Psi and target's Will
		SourceUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
		if( SourceUnit == none )
		{
			return 'AA_EffectChanceFailed';
		}
		AttackVal = SourceUnit.GetCurrentStat(eStat_PsiOffense);
		DefendVal = TargetUnit.GetCurrentStat(eStat_Will);
		TargetRoll = AttackVal - DefendVal;
		TargetRoll = Clamp(TargetRoll, 0, 100);
		RandRoll = `SYNC_RAND_STATIC(100);
		if( RandRoll < TargetRoll )
			return 'AA_Success';
	}

	return 'AA_EffectChanceFailed';
}

// ABILITY NAME : PsiPP_MindMerge
// ABILITY DESC : Target gain bonus mobility aim, and shield HP
// AP COST : PsiPP_MindMerge_AP_Cost = 1
// END TURN : PsiPP_MindMerge_ConsumeAllPoints = false
// COOLDOWN : PsiPP_MindMerge_AP_Cooldown = 4
// CHARGES : NONE
// DAMAGE : NONE
// VAR : PsiPP_MindMerge_AP_Cost, PsiPP_MindMerge_ConsumeAllPoints, PsiPP_MindMerge_AP_Cooldown, 'PsiPP_MindMergeEffect_Tether', PsiPP_MindMerge_Name, PsiPP_MindMerge_Desc, CritBoostChange, AimChange, ShieldHPChange
// NOTE : This ability trigger the real Mind merge that change with tech tier
static function X2DataTemplate TR_PsiPP_MindMerge()
{
	local X2AbilityTemplate                 Template;
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2AbilityCooldown                 Cooldown;
	local X2Condition_UnitProperty          UnitPropertyCondition;
	local X2Effect_PersistentStatChange     MindMergeEffect_CV;
	local X2Effect_PersistentStatChange     MindMergeEffect_MG;
	local X2Effect_PersistentStatChange     MindMergeEffect_BM;
	local X2Condition_UnitType              UnitTypeCondition;
	local X2Condition_UnitEffectsApplying 	ApplyingEffectsCondition;
	local X2Condition_PsiPP_WeaponTech      WeaponTechCondition_CV;
	local X2Condition_PsiPP_WeaponTech      WeaponTechCondition_MG;
	local X2Condition_PsiPP_WeaponTech      WeaponTechCondition_BM;
	local X2Effect_PsiPP_HiveMind			HiveMindEffect;
	local X2Condition_AbilityProperty		HiveMindCondition;
	local X2Effect_PsiPP_NeuralNetwork      NetworkEffect;
	local X2Effect_PsiPP_MindOverMatter 	PsiPP_MindOverMatter;
	local X2Condition_AbilityProperty     	MindOverMatterCondition;
	local X2Condition_UnitEffects			ExcludeEffects;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_MindMerge');
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_mindmerge";
	Template.Hostility = eHostility_Offensive;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_SQUADDIE_PRIORITY;

	Template.AdditionalAbilities.AddItem('PsiPP_MindMerge_Death');
	Template.AdditionalAbilities.AddItem('PsiPP_MindMerge_SeverConnection_Passive');
	Template.AdditionalAbilities.AddItem('PsiPP_MindMerge_SeverConnection');

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_MindMerge_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_MindMerge_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_MindMerge_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	// Shooter Conditions
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	ApplyingEffectsCondition = new class'X2Condition_UnitEffectsApplying';
	ApplyingEffectsCondition.AddExcludeEffect('PsiPP_MindMergeEffect_Tether', 'AA_AbilityUnavailable');
	ApplyingEffectsCondition.AddExcludeEffect(class'X2Effect_MindControl'.default.EffectName, 'AA_UnitIsMindControlling');
	Template.AbilityShooterConditions.AddItem(ApplyingEffectsCondition);

	ExcludeEffects = new class'X2Condition_UnitEffects';
	ExcludeEffects.AddExcludeEffect('PsiPP_MindMergeEffect_Tether', 'AA_AbilityUnavailable');
	Template.AbilityTargetConditions.AddItem(ExcludeEffects);

	// Target Conditions
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	UnitTypeCondition = new class'X2Condition_UnitType';
	UnitTypeCondition.ExcludeTypes.AddItem('TheLost');
	Template.AbilityTargetConditions.AddItem(UnitTypeCondition);

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeHostileToSource = true;
	UnitPropertyCondition.ExcludeFriendlyToSource = false;
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_MindMerge_ExcludeRobotic;
	UnitPropertyCondition.FailOnNonUnits = true;
	UnitPropertyCondition.ExcludeCivilian = true;
	UnitPropertyCondition.ExcludeStunned = true;
	Template.AbilityTargetConditions.AddItem(UnitPropertyCondition);

	WeaponTechCondition_CV = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_CV.WeaponTech = 'conventional';

	WeaponTechCondition_MG = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_MG.WeaponTech = 'magnetic';

	WeaponTechCondition_BM = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_BM.WeaponTech = 'beam';

	MindMergeEffect_CV = new class'X2Effect_PersistentStatChange';
	MindMergeEffect_CV.EffectName = 'PsiPP_MindMergeEffect_Tether';
	MindMergeEffect_CV.DuplicateResponse = eDupe_Refresh;
	MindMergeEffect_CV.BuildPersistentEffect(1, true, false, true);
	MindMergeEffect_CV.bRemoveWhenTargetDies = true;
	MindMergeEffect_CV.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_MindMerge_Name, default.PsiPP_MindMerge_Desc, Template.IconImage);
	MindMergeEffect_CV.AddPersistentStatChange(eStat_CritChance, default.PsiPP_MindMerge_CritBoost_CV);
	MindMergeEffect_CV.AddPersistentStatChange(eStat_Offense, default.PsiPP_MindMerge_OffenseBoost_CV);
	MindMergeEffect_CV.AddPersistentStatChange(eStat_ShieldHP, default.PsiPP_MindMerge_ShieldHPBoost_CV);
	MindMergeEffect_CV.TargetConditions.AddItem(WeaponTechCondition_CV);
	Template.AddTargetEffect(MindMergeEffect_CV);

	MindMergeEffect_MG = new class'X2Effect_PersistentStatChange';
	MindMergeEffect_MG.EffectName = 'PsiPP_MindMergeEffect_Tether';
	MindMergeEffect_MG.DuplicateResponse = eDupe_Refresh;
	MindMergeEffect_MG.BuildPersistentEffect(1, true, false, true);
	MindMergeEffect_MG.bRemoveWhenTargetDies = true;
	MindMergeEffect_MG.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_MindMerge_Name, default.PsiPP_MindMerge_Desc, Template.IconImage);
	MindMergeEffect_MG.AddPersistentStatChange(eStat_CritChance, default.PsiPP_MindMerge_CritBoost_MG);
	MindMergeEffect_MG.AddPersistentStatChange(eStat_Offense, default.PsiPP_MindMerge_OffenseBoost_MG);
	MindMergeEffect_MG.AddPersistentStatChange(eStat_ShieldHP, default.PsiPP_MindMerge_ShieldHPBoost_MG);
	MindMergeEffect_MG.TargetConditions.AddItem(WeaponTechCondition_MG);
	Template.AddTargetEffect(MindMergeEffect_MG);

	MindMergeEffect_BM = new class'X2Effect_PersistentStatChange';
	MindMergeEffect_BM.EffectName = 'PsiPP_MindMergeEffect_Tether';
	MindMergeEffect_BM.DuplicateResponse = eDupe_Refresh;
	MindMergeEffect_BM.BuildPersistentEffect(1, true, false, true);
	MindMergeEffect_BM.bRemoveWhenTargetDies = true;
	MindMergeEffect_BM.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_MindMerge_Name, default.PsiPP_MindMerge_Desc, Template.IconImage);
	MindMergeEffect_BM.AddPersistentStatChange(eStat_CritChance, default.PsiPP_MindMerge_CritBoost_BM);
	MindMergeEffect_BM.AddPersistentStatChange(eStat_Offense, default.PsiPP_MindMerge_OffenseBoost_BM);
	MindMergeEffect_BM.AddPersistentStatChange(eStat_ShieldHP, default.PsiPP_MindMerge_ShieldHPBoost_BM);
	MindMergeEffect_BM.TargetConditions.AddItem(WeaponTechCondition_BM);
	Template.AddTargetEffect(MindMergeEffect_BM);

	// Add network
	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
	NetworkEffect.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_NeuralNetwork_Name, default.PsiPP_NeuralNetwork_Description, "img:///UILibrary_MZChimeraIcons.Ability_NeuralNetwork", true, , Template.AbilitySourceName);
	NetworkEffect.BuildPersistentEffect(1, true, false, true);
	NetworkEffect.AddPersistentStatChange(eStat_Will, -default.PsiPP_NeuralNetwork_WillReduction);
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	Template.AddTargetEffect(NetworkEffect);

	HiveMindEffect = new class'X2Effect_PsiPP_HiveMind';
	HiveMindEffect.EffectName = 'PsiPP_HiveMindEffect';
	HiveMindEffect.BuildPersistentEffect(1, true, false, true);
	HiveMindEffect.DuplicateResponse = eDupe_Ignore;
	HiveMindEffect.HiveMindAimBonusValueName = 'Hive Mind Aim Bonus';
	HiveMindEffect.HiveMindCritBonusValueName = 'Hive Mind Crit Bonus';
	HiveMindEffect.HiveMindDamageBonusValueName = 'Hive Mind Damage Bonus';
	
	HiveMindCondition = new class'X2Condition_AbilityProperty';
	HiveMindCondition.OwnerHasSoldierAbilities.AddItem('PsiPP_HiveMind');
	HiveMindEffect.TargetConditions.AddItem(HiveMindCondition);
	Template.AddTargetEffect(HiveMindEffect);

	// Extra effects
	PsiPP_MindOverMatter = new class'X2Effect_PsiPP_MindOverMatter';
	PsiPP_MindOverMatter.PsiPP_MindOverMatter_DamageReduction_Effect = default.PsiPP_MindOverMatter_DamageReduction;
	PsiPP_MindOverMatter.PsiPP_MindOverMatter_RegenAmount = default.PsiPP_MindOverMatter_RegenAmountPerTurn;
	PsiPP_MindOverMatter.AbilitiesToIgnoreForDamageReduction = default.PsiPP_MindOverMatter_AbilitiesToIgnoreForDamageReduction;
	PsiPP_MindOverMatter.DamageTypesToIgnoreForDamageReduction = default.PsiPP_MindOverMatter_DamageTypesToIgnoreForDamageReduction;
	PsiPP_MindOverMatter.HealthRegeneratedName = 'PsiPP_MindOverMatter_ShieldRegen';
	PsiPP_MindOverMatter.PsiPP_MindOverMatter_MaxRegenAmount = default.PsiPP_MindOverMatter_MaxRegenAmount; // regen over time
	PsiPP_MindOverMatter.BuildPersistentEffect(1, true, true, false, eGameRule_PlayerTurnBegin);
	PsiPP_MindOverMatter.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_MindOverMatter_Name, default.PsiPP_MindOverMatter_Desc, "img:///UILibrary_PerkIcons.UIPerk_mentalfortress",,,Template.AbilitySourceName);
	MindOverMatterCondition = new class'X2Condition_AbilityProperty';
	MindOverMatterCondition.OwnerHasSoldierAbilities.AddItem('PsiPP_MindOverMatter');
	PsiPP_MindOverMatter.TargetConditions.AddItem(MindOverMatterCondition);
	Template.AddTargetEffect(PsiPP_MindOverMatter);

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_MindControl';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}

	return Template;
}

// ABILITY NAME : PsiPP_MindMerge_Death
// ABILITY DESC : NONE
// AP COST : NONE
// END TURN : NONE
// COOLDOWN : NONE
// CHARGES : NONE
// DAMAGE : NONE
// VAR : NONE
// NOTE : Fires when the unit with Mind Merge dies
static function X2DataTemplate TR_PsiPP_MindMerge_Death()
{
	local X2AbilityTemplate                           Template;
	local X2AbilityTrigger_EventListener              DeathEventListener, UnconsciousEventListener;
	local X2Condition_UnitEffectsWithAbilitySource    TargetEffectCondition;
	local X2Effect_RemoveEffects                      RemoveEffects;
	local X2Effect_Persistent                         UnconsciousEffect;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_MindMerge_Death');
	Template.bDontDisplayInAbilitySummary = true;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = EAbilityIconBehavior_NeverShow;
	Template.Hostility = eHostility_Neutral;

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SelfTarget;

	// This ability fires when the unit dies
	DeathEventListener = new class'X2AbilityTrigger_EventListener';
	DeathEventListener.ListenerData.Deferral = ELD_OnStateSubmitted;
	DeathEventListener.ListenerData.EventID = 'UnitDied';
	DeathEventListener.ListenerData.Filter = eFilter_Unit;
	DeathEventListener.ListenerData.EventFn = class'XComGameState_Ability'.static.AbilityTriggerEventListener_SelfWithAdditionalTargets;
	Template.AbilityTriggers.AddItem(DeathEventListener);

	// This ability fires when the unit goes unconscious
	UnconsciousEventListener = new class'X2AbilityTrigger_EventListener';
	UnconsciousEventListener.ListenerData.Deferral = ELD_OnStateSubmitted;
	UnconsciousEventListener.ListenerData.EventID = 'UnitUnconscious';
	UnconsciousEventListener.ListenerData.Filter = eFilter_Unit;
	UnconsciousEventListener.ListenerData.EventFn = class'XComGameState_Ability'.static.AbilityTriggerEventListener_SelfWithAdditionalTargets;
	Template.AbilityTriggers.AddItem(UnconsciousEventListener);

	Template.AbilityMultiTargetStyle = new class'X2AbilityMultiTarget_AllUnits';

	TargetEffectCondition = new class'X2Condition_UnitEffectsWithAbilitySource';
	TargetEffectCondition.AddRequireEffect('PsiPP_MindMergeEffect_Tether', 'AA_UnitIsImmune');
	Template.AbilityMultiTargetConditions.AddItem(TargetEffectCondition);

	// If source unit dies / goes KO, linked units get severed and knocked unconscious
	UnconsciousEffect = class'X2StatusEffects'.static.CreateUnconsciousStatusEffect();
	UnconsciousEffect.bRemoveWhenSourceDies = false;
	Template.AddMultiTargetEffect(UnconsciousEffect);

	RemoveEffects = new class'X2Effect_RemoveEffects';
	RemoveEffects.EffectNamesToRemove.AddItem('PsiPP_MindMergeEffect_Tether');
	RemoveEffects.EffectNamesToRemove.AddItem(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName);
	RemoveEffects.EffectNamesToRemove.AddItem('PsiPP_HiveMindEffect');
	Template.AddMultiTargetEffect(RemoveEffects);

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.MergeVisualizationFn = TR_PsiPP_MindMerge_Death_MergeVisualization;

	if (default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "HolyWarrior_Death";
	}

	Template.bSkipFireAction = true;
	Template.FrameAbilityCameraType = eCameraFraming_Never;

	return Template;
}

function TR_PsiPP_MindMerge_Death_MergeVisualization(X2Action BuildTree, out X2Action VisualizationTree)
{
	local X2Action_Death PriestDeathAction;
	local X2Action BuildTreeStartNode, BuildTreeEndNode;
	local XComGameStateVisualizationMgr LocalVisualizationMgr;
	local XComGameStateContext_Ability AbilityContext;

	LocalVisualizationMgr = `XCOMVISUALIZATIONMGR;

	AbilityContext = XComGameStateContext_Ability(BuildTree.StateChangeContext);

	PriestDeathAction = X2Action_Death(LocalVisualizationMgr.GetNodeOfType(VisualizationTree, class'X2Action_Death', , AbilityContext.InputContext.SourceObject.ObjectID));
	BuildTreeStartNode = LocalVisualizationMgr.GetNodeOfType(BuildTree, class'X2Action_MarkerTreeInsertBegin');
	BuildTreeEndNode = LocalVisualizationMgr.GetNodeOfType(BuildTree, class'X2Action_MarkerTreeInsertEnd');
	LocalVisualizationMgr.InsertSubtree(BuildTreeStartNode, BuildTreeEndNode, PriestDeathAction);
}

// ABILITY NAME : PsiPP_MindMerge_SeverConnection_Passive
// ABILITY DESC : NONE
// AP COST : NONE
// END TURN : NONE
// COOLDOWN : NONE
// CHARGES : NONE
// DAMAGE : NONE
// VAR : NONE
// NOTE : Fires when the unit evacs
static function X2DataTemplate TR_PsiPP_MindMerge_SeverConnection_Passive()
{
	local X2AbilityTemplate Template;
	local X2AbilityTrigger_EventListener EventListener;
	local X2Condition_UnitEffectsWithAbilitySource TargetEffectCondition;
	local X2Effect_RemoveEffects RemoveEffects;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_MindMerge_SeverConnection_Passive');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_SQUADDIE_PRIORITY;

	Template.bDontDisplayInAbilitySummary = true;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
	Template.Hostility = eHostility_Neutral;

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SelfTarget;

	//	Trigger if the source is removed from play (e.g. evacs)
	EventListener = new class'X2AbilityTrigger_EventListener';
	EventListener.ListenerData.Deferral = ELD_OnStateSubmitted;
	EventListener.ListenerData.EventID = 'UnitRemovedFromPlay';
	EventListener.ListenerData.Filter = eFilter_Unit;
	EventListener.ListenerData.EventFn = class'XComGameState_Ability'.static.AbilityTriggerEventListener_SelfIgnoreCache;
	EventListener.ListenerData.Priority = 75;	// We need this to happen before the unit is actually removed from play
	Template.AbilityTriggers.AddItem(EventListener);

	Template.AbilityMultiTargetStyle = new class'X2AbilityMultiTarget_AllUnits';

	TargetEffectCondition = new class'X2Condition_UnitEffectsWithAbilitySource';
	TargetEffectCondition.AddRequireEffect('PsiPP_MindMergeEffect_Tether', 'AA_UnitIsImmune');
	Template.AbilityMultiTargetConditions.AddItem(TargetEffectCondition);

	RemoveEffects = new class'X2Effect_RemoveEffects';
	RemoveEffects.EffectNamesToRemove.AddItem('PsiPP_MindMergeEffect_Tether');
	RemoveEffects.EffectNamesToRemove.AddItem(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName);
	RemoveEffects.EffectNamesToRemove.AddItem('PsiPP_HiveMindEffect');
	Template.AddMultiTargetEffect(RemoveEffects);

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;

	Template.bSkipFireAction = true;
	Template.FrameAbilityCameraType = eCameraFraming_Never;

	return Template;
}

// ABILITY NAME : PsiPP_MindMerge_SeverConnection
// ABILITY DESC : Sever the connection between the psion and unit, removing the buffs and dealing damage based on tech tier
// AP COST : PsiPP_MindMerge_SeverConnection_AP_Cost = 1
// END TURN : PsiPP_MindMerge_SeverConnection_ConsumeAllPoints = false
// COOLDOWN : PsiPP_MindMerge_SeverConnection_Cooldown = 1
// CHARGES : NONE
// DAMAGE : PsiPP_MindMerge_SeverConnection_Damage_CV, PsiPP_MindMerge_SeverConnection_Damage_MG, PsiPP_MindMerge_SeverConnection_Damage_BM
// VAR : PsiPP_MindMerge_SeverConnection_AP_Cost, PsiPP_MindMerge_SeverConnection_ConsumeAllPoints, PsiPP_MindMerge_SeverConnection_Cooldown, PsiPP_MindMerge_SeverConnection_Damage_CV, PsiPP_MindMerge_SeverConnection_Damage_MG, PsiPP_MindMerge_SeverConnection_Damage_BM
// NOTE : NONE
static function X2DataTemplate TR_PsiPP_MindMerge_SeverConnection()
{
	local X2AbilityTemplate Template;
	local X2Condition_UnitEffectsWithAbilitySource 	TargetEffectCondition;
	local X2Effect_RemoveEffects 					RemoveEffects;
	local X2AbilityCost_ActionPoints        		ActionPointCost;
	local X2AbilityCooldown                			Cooldown;
	local X2Condition_UnitProperty					UnitPropertyCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_MindMerge_SeverConnection');
	Template.bDontDisplayInAbilitySummary = true;
	Template.DisplayTargetHitChance = false;
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_mindmerge";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_ShowIfAvailable;
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_SQUADDIE_PRIORITY;
	Template.Hostility = eHostility_Neutral;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_MindMerge_SeverConnection_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_MindMerge_SeverConnection_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_MindMerge_SeverConnection_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);

	TargetEffectCondition = new class'X2Condition_UnitEffectsWithAbilitySource';
	TargetEffectCondition.AddRequireEffect('PsiPP_MindMergeEffect_Tether', 'AA_MissingRequiredEffect');
	Template.AbilityTargetConditions.AddItem(TargetEffectCondition);

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeHostileToSource = true;
	UnitPropertyCondition.ExcludeFriendlyToSource = false;
	UnitPropertyCondition.ExcludeRobotic = true;
	UnitPropertyCondition.FailOnNonUnits = true;
	UnitPropertyCondition.ExcludeCivilian = true;
	Template.AbilityTargetConditions.AddItem(UnitPropertyCondition);
	
	RemoveEffects = new class'X2Effect_RemoveEffects';
	RemoveEffects.EffectNamesToRemove.AddItem('PsiPP_MindMergeEffect_Tether');
	if (default.PsiPP_MindMerge_SeverConnection_RemoveNeuralNetwork) {
		RemoveEffects.EffectNamesToRemove.AddItem(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName);
	}
	RemoveEffects.EffectNamesToRemove.AddItem('PsiPP_HiveMindEffect');
	RemoveEffects.EffectNamesToRemove.AddItem('PsiPP_MindOverMatter_ShieldRegen');
	RemoveEffects.EffectNamesToRemove.AddItem('PsiPP_MindOverMatterRegen');
	Template.AddTargetEffect(RemoveEffects);

	if (default.PsiPP_MindMerge_SeverConnection_DoesDamage) {
		AddPsiAmpTieredDamageEffects(
			Template,
			default.PsiPP_MindMerge_SeverConnection_Damage_CV,
			default.PsiPP_MindMerge_SeverConnection_Damage_MG,
			default.PsiPP_MindMerge_SeverConnection_Damage_BM,
			false,
			true,
			true);
	}

	Template.bShowActivation = true;
	Template.CustomFireAnim = 'PsiPP_MindControl';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}

	//Template.bSkipFireAction = true;
	Template.DamagePreviewFn = TR_PsiPP_MindMerge_SeverConnection_DamagePreview;
	Template.FrameAbilityCameraType = eCameraFraming_Never;

	return Template;
}


function bool TR_PsiPP_MindMerge_SeverConnection_DamagePreview(XComGameState_Ability AbilityState, StateObjectReference TargetRef, out WeaponDamageValue MinDamagePreview, out WeaponDamageValue MaxDamagePreview, out int AllowsShield)
{
	local XComGameStateHistory History;
	local XComGameState_Unit UnitState;
	local XComGameState_Item SecondaryWeaponState;
	local X2WeaponTemplate WeaponTemplate;
	local WeaponDamageValue TierDamage;

	History = `XCOMHISTORY;
	UnitState = XComGameState_Unit(History.GetGameStateForObjectID(AbilityState.OwnerStateObject.ObjectID));
	if (UnitState == none)
	{
		return false;
	}

	SecondaryWeaponState = UnitState.GetItemInSlot(eInvSlot_SecondaryWeapon);
	if (SecondaryWeaponState == none)
	{
		return false;
	}

	WeaponTemplate = X2WeaponTemplate(SecondaryWeaponState.GetMyTemplate());
	if (WeaponTemplate == none)
	{
		return false;
	}

	if (WeaponTemplate.WeaponTech == 'beam')
	{
		TierDamage = default.PsiPP_MindMerge_SeverConnection_Damage_BM;
	}
	else if (WeaponTemplate.WeaponTech == 'magnetic')
	{
		TierDamage = default.PsiPP_MindMerge_SeverConnection_Damage_MG;
	}
	else
	{
		TierDamage = default.PsiPP_MindMerge_SeverConnection_Damage_CV;
	}

	MinDamagePreview = TierDamage;
	MinDamagePreview.Spread = 0;

	MaxDamagePreview = TierDamage;
	if (TierDamage.Spread > 0)
	{
		MaxDamagePreview.Damage = TierDamage.Damage + TierDamage.Spread;
	}
	MaxDamagePreview.Spread = 0;

	AllowsShield = 0;
	return true;
}

//? ----------------------------------------------------
//? ---------------- CORPORAL ABILITIES ----------------
//? ----------------------------------------------------


// ABILITY NAME : PsiPP_Immobilise
// ABILITY DESC : Deal light damage to an enemy and reduce it’s mobility as well as prevent Chosen with the Plan Walker ability and Avatars to teleport upon taking damage
// AP COST : PsiPP_Immobilise_AP_Cost = 1
// END TURN : PsiPP_Immobilise_ConsumeAllPoints = true
// COOLDOWN : PsiPP_Immobilise_Cooldown = 5
// CHARGES : NONE
// DAMAGE : 2/3/4
// VAR : PsiPP_Immobilise_Cooldown, PsiPP_Immobilise_AP_Cost, PsiPP_Immobilise_ConsumeAllPoints, PsiPP_Immobilise_MobilityNerf_Conv, PsiPP_Immobilise_MobilityNerf_Mag, PsiPP_Immobilise_MobilityNerf_Beam, PsiPP_Immobilise_PreventTargetToTeleport
// NOTE : Prevent Chosen with PlaneWalker / Avatar to teleport upon taking damage
static function X2DataTemplate TR_PsiPP_Immobilise()
{
	local X2AbilityTemplate                 Template;
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2AbilityCooldown                 Cooldown;
	local X2Condition_UnitProperty          UnitPropertyCondition;
	local X2Effect_PsiPP_Immobilise         ImmobiliseEffect;
	local X2Condition_UnitType              UnitTypeCondition;
	local X2Condition_UnitEffectsApplying 	ApplyingEffectsCondition;
	local X2Effect_PsiPP_NeuralNetwork      NetworkEffect;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Immobilise');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CORPORAL_PRIORITY;
	Template.IconImage = "img:///UILibrary_MZChimeraIcons.Ability_BindRelease";
	Template.Hostility = eHostility_Offensive;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_Immobilise_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_Immobilise_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_Immobilise_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	UnitTypeCondition = new class'X2Condition_UnitType';
	UnitTypeCondition.ExcludeTypes.AddItem('TheLost');
	UnitTypeCondition.ExcludeTypes = default.PsiPP_Immobilise_ExcludeType;
	Template.AbilityShooterConditions.AddItem(UnitTypeCondition);

	// Shooter Conditions
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	ApplyingEffectsCondition = new class'X2Condition_UnitEffectsApplying';
	ApplyingEffectsCondition.AddExcludeEffect(default.PsiPP_Immobilise_EffectName, 'AA_AbilityUnavailable');
	ApplyingEffectsCondition.AddExcludeEffect(class'X2Effect_MindControl'.default.EffectName, 'AA_UnitIsMindControlling');
	Template.AbilityShooterConditions.AddItem(ApplyingEffectsCondition);

	// Target Conditions
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	// Prevent teleport
	Template.bPreventsTargetTeleport = default.PsiPP_Immobilise_PreventTargetToTeleport;

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeHostileToSource = false;
	UnitPropertyCondition.ExcludeFriendlyToSource = true;
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_Immobilise_ExcludeRobotic;
	UnitPropertyCondition.FailOnNonUnits = true;
	UnitPropertyCondition.ExcludeCivilian = true;
	UnitPropertyCondition.ExcludeStunned = true;
	Template.AbilityTargetConditions.AddItem(UnitPropertyCondition);

	ImmobiliseEffect = new class'X2Effect_PsiPP_Immobilise';
	ImmobiliseEffect.EffectName = default.PsiPP_Immobilise_EffectName;
	//ImmobiliseEffect.DuplicateResponse = eDupe_Ignore;
	ImmobiliseEffect.BuildPersistentEffect(1, true, false, true);
	ImmobiliseEffect.bRemoveWhenTargetDies = true;
	ImmobiliseEffect.SetDisplayInfo(ePerkBuff_Penalty, Template.LocFriendlyName, Template.GetMyLongDescription(), Template.IconImage);
	ImmobiliseEffect.ConventionalAmount = -default.PsiPP_Immobilise_MobilityNerf_Conv;
	ImmobiliseEffect.MagneticAmount = -default.PsiPP_Immobilise_MobilityNerf_Mag;
	ImmobiliseEffect.BeamAmount = -default.PsiPP_Immobilise_MobilityNerf_Beam;
	Template.AddTargetEffect(ImmobiliseEffect);

	AddPsiAmpTieredDamageEffects(
		Template,
		default.PsiPP_Immobilise_Damage_CV,
		default.PsiPP_Immobilise_Damage_MG,
		default.PsiPP_Immobilise_Damage_BM,
		false,
		true,
		true,
		default.PsiPP_Immobilise_BypassSustain);


	// Add network
	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
	NetworkEffect.SetDisplayInfo(ePerkBuff_Penalty, default.PsiPP_NeuralNetwork_Name, default.PsiPP_NeuralNetwork_Description, "img:///UILibrary_MZChimeraIcons.Ability_NeuralNetwork", true, , Template.AbilitySourceName);
	NetworkEffect.BuildPersistentEffect(1, true, false, true);
	NetworkEffect.AddPersistentStatChange(eStat_Will, -default.PsiPP_NeuralNetwork_WillReduction);
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	Template.AddTargetEffect(NetworkEffect);

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_ProjectileMedium';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}
	return Template;
}

// ABILITY NAME : PsiPP_SmotheringFog
// ABILITY DESC : Attempt to Blind an enemy and reduce it’s reflexes
// AP COST : PsiPP_SmotheringFog_AP_Cost = 2
// END TURN : PsiPP_SmotheringFog_ConsumeAllPoints = false
// COOLDOWN : PsiPP_SmotheringFog_Cooldown = 4
// CHARGES : NONE
// DAMAGE : NONE
// VAR : PsiPP_SmotheringFog_AP_Cost, PsiPP_SmotheringFog_ConsumeAllPoints, PsiPP_SmotheringFog_Cooldown, PsiPP_SmotheringFog_NumTurns, PsiPP_SmotheringFog_SightRadiusReduction
// NOTE : NONE
static function X2AbilityTemplate TR_PsiPP_SmotheringFog()
{
	local X2AbilityTemplate                 		Template;
	local X2AbilityCost_ActionPoints        		ActionPointCost;
	local X2Condition_UnitProperty          		TargetProperty;
	local X2AbilityCooldown                 		Cooldown;
	local X2Effect_Blind							BlindEffect;
	local X2Effect_PsiPP_NeuralNetwork				NetworkEffect;
	local X2AbilityToHitCalc_StatCheck_UnitVsUnit 	StatContest;
	local X2Effect_PsiPP_StatLoss	        		DodgeLoss, DefenseLoss;
	local X2Condition_UnitType              		UnitTypeCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_SmotheringFog');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CORPORAL_PRIORITY;

	Template.IconImage = "img:///UILibrary_MZChimeraIcons.Grenade_Smoke";
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_SmotheringFog_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_SmotheringFog_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_SmotheringFog_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;

	StatContest = new class'X2AbilityToHitCalc_StatCheck_UnitVsUnit';
	StatContest.AttackerStat = eStat_PsiOffense;
	StatContest.DefenderStat = eStat_Defense;
	Template.AbilityToHitCalc = StatContest;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	TargetProperty = new class'X2Condition_UnitProperty';
	TargetProperty.ExcludeRobotic = default.PsiPP_SmotheringFog_ExcludeRobotic;
	TargetProperty.FailOnNonUnits = true;
	TargetProperty.ExcludeCivilian = true;
	TargetProperty.TreatMindControlledSquadmateAsHostile = true;
	Template.AbilityTargetConditions.AddItem(TargetProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	UnitTypeCondition = new class'X2Condition_UnitType';
	UnitTypeCondition.ExcludeTypes.AddItem('TheLost');
	Template.AbilityTargetConditions.AddItem(UnitTypeCondition);
	Template.AbilityMultiTargetConditions.AddItem(UnitTypeCondition);

	BlindEffect = class'X2Effect_Blind'.static.CreateBlindEffect(default.PsiPP_SmotheringFog_NumTurns, default.PsiPP_SmotheringFog_SightRadiusReduction);
	BlindEffect.bRemoveWhenSourceDies = false;
	Template.AddTargetEffect(BlindEffect);

	DodgeLoss = new class'X2Effect_PsiPP_StatLoss';
	DodgeLoss.Colour = eColor_Purple;
	DodgeLoss.PercentStatLoss = default.PsiPP_SmotheringFog_DodgeReduction;
	DodgeLoss.BuildPersistentEffect(default.PsiPP_SmotheringFog_NumTurns, false, true, false, eGameRule_PlayerTurnBegin);
	DodgeLoss.bRemoveWhenSourceDies = false;
	Template.AddTargetEffect(DodgeLoss);

	DefenseLoss = new class'X2Effect_PsiPP_StatLoss';
	DefenseLoss.Colour = eColor_Purple;
	DefenseLoss.StatType = eStat_Defense;
	DefenseLoss.PercentStatLoss = default.PsiPP_SmotheringFog_DefenseReduction;
	DefenseLoss.SetDisplayInfo(ePerkBuff_Penalty, default.PsiPP_SmotheringFog_Effect_Name, default.PsiPP_SmotheringFog_Effect_Description, "img:///UILibrary_MZChimeraIcons.Grenade_Smoke", true, , Template.AbilitySourceName);
	DefenseLoss.BuildPersistentEffect(default.PsiPP_SmotheringFog_NumTurns, false, true, false, eGameRule_PlayerTurnBegin);
	DefenseLoss.bRemoveWhenSourceDies = false;
	Template.AddTargetEffect(DefenseLoss);

	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.Hostility = eHostility_Offensive;

	Template.ActivationSpeech = 'Insanity';

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_ProjectileMedium';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}
	Template.PostActivationEvents.AddItem(default.EventName);

	// Add Network effect
	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
	NetworkEffect.SetDisplayInfo(ePerkBuff_Penalty, default.PsiPP_NeuralNetwork_Name, default.PsiPP_NeuralNetwork_Description, "img:///UILibrary_MZChimeraIcons.Ability_NeuralNetwork", true, , Template.AbilitySourceName);
	NetworkEffect.BuildPersistentEffect(1, true, false, true);
	NetworkEffect.AddPersistentStatChange(eStat_Will, -default.PsiPP_NeuralNetwork_WillReduction);
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	Template.AddTargetEffect(NetworkEffect);

	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";

	return Template;
}

// ABILITY NAME : PsiPP_Restoration
// ABILITY DESC : Heal an ally and apply a temporary regeneration effect
// AP COST : PsiPP_Restoration_AP_Cost = 1
// END TURN : PsiPP_Restoration_ConsumeAllPoints = false
// COOLDOWN : PsiPP_Restoration_Cooldown = 4
// CHARGES : NONE
// DAMAGE : NONE
// VAR : PsiPP_Restoration_Cooldown, PsiPP_Restoration_AP_Cost, PsiPP_Restoration_ConsumeAllPoints, PsiPP_Restoration_ExcludeUnableToAct, PsiPP_Restoration_Range, PsiPP_Restoration_HealHP_Conv, PsiPP_Restoration_HealHP_Mag, PsiPP_Restoration_HealHP_Beam, , PsiPP_Restoration_HealPerUse, PsiPP_Restoration_NumTurnOfRegen, PsiPP_Restoration_RegenPerUse_Conv, PsiPP_Restoration_RegenPerUse_Mag, PsiPP_Restoration_RegenPerUse_Beam
// NOTE : Initial heal and regen scale with Psi Amp tech tier
static function X2AbilityTemplate TR_PsiPP_Restoration()
{
	local X2AbilityTemplate						Template;
	local X2Condition_UnitProperty				UnitProperty;
	local X2AbilityTarget_Single				SingleTarget;
	local X2Effect_RemoveEffectsByDamageType	RemoveEffects;
	local X2Effect_PsiPP_Restoration			HealEffect_CV;
	local X2Effect_PsiPP_Restoration			HealEffect_MG;
	local X2Effect_PsiPP_Restoration			HealEffect_BM;
	local X2Effect_Regeneration                 RegenerationEffect_CV;
	local X2Effect_Regeneration                 RegenerationEffect_MG;
	local X2Effect_Regeneration                 RegenerationEffect_BM;
	local X2Condition_PsiPP_WeaponTech          WeaponTechCondition_CV;
	local X2Condition_PsiPP_WeaponTech          WeaponTechCondition_MG;
	local X2Condition_PsiPP_WeaponTech          WeaponTechCondition_BM;
	local X2AbilityCooldown                     Cooldown;
	local X2AbilityCost_ActionPoints            ActionPointCost;
	local X2Effect_PsiPP_NeuralNetwork          NetworkEffect;
	local name                                  HealType;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Restoration');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.MEDIKIT_HEAL_PRIORITY;

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_Restoration_Cooldown;
	Template.AbilityCooldown = Cooldown;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_Restoration_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_Restoration_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	//	Icon Setup
	Template.IconImage = "img:///UILibrary_XPACK_Common.PerkIcons.str_soulstealer";
	Template.bDontDisplayInAbilitySummary = false;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.Hostility = eHostility_Defensive;

	//	Targeting and Triggering
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.AbilityToHitCalc = default.DeadEye;

	SingleTarget = new class'X2AbilityTarget_Single';
	SingleTarget.OnlyIncludeTargetsInsideWeaponRange = false;
	SingleTarget.bIncludeSelf = default.PsiPP_Restoration_IncludeSelf;
	SingleTarget.bShowAOE = true;
	Template.AbilityTargetStyle = SingleTarget;
	Template.bLimitTargetIcons = false;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	UnitProperty = new class'X2Condition_UnitProperty';
	UnitProperty.ExcludeHostileToSource = true;
	UnitProperty.ExcludeFriendlyToSource = false;
	UnitProperty.RequireSquadmates = false;
	UnitProperty.FailOnNonUnits = true;
	UnitProperty.ExcludeDead = true;
	UnitProperty.ExcludeRobotic = default.PsiPP_Restoration_ExcludeRobotic;
	UnitProperty.ExcludeFullHealth = true;
	UnitProperty.ExcludeUnableToAct = default.PsiPP_Restoration_ExcludeUnableToAct;
	UnitProperty.TreatMindControlledSquadmateAsHostile = true;
	UnitProperty.RequireWithinRange = true;
	UnitProperty.WithinRange = `TILESTOUNITS(default.PsiPP_Restoration_Range);
	Template.AbilityTargetConditions.AddItem(UnitProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	// Add Network effect
	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
	NetworkEffect.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_NeuralNetwork_Name, default.PsiPP_NeuralNetwork_Description, "img:///UILibrary_MZChimeraIcons.Ability_NeuralNetwork", true, , Template.AbilitySourceName);
	NetworkEffect.BuildPersistentEffect(1, true, false, true);
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	Template.AddTargetEffect(NetworkEffect);

	//	Remove all effect in PsiPP_Restoration_EffectToHeal
	RemoveEffects = new class'X2Effect_RemoveEffectsByDamageType';
	foreach default.PsiPP_Restoration_EffectToHeal(HealType)
	{
		RemoveEffects.DamageTypesToRemove.AddItem(HealType);
	}
	Template.AddTargetEffect(RemoveEffects);

	WeaponTechCondition_CV = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_CV.WeaponTech = 'conventional';

	WeaponTechCondition_MG = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_MG.WeaponTech = 'magnetic';

	WeaponTechCondition_BM = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_BM.WeaponTech = 'beam';

	// Tech check for healing (CV/MG/BM). With Proficiency Tier2, bonus heal uses the same
	// neural-network scaling config as the Tier2 damage bonus.
	HealEffect_CV = new class'X2Effect_PsiPP_Restoration';
	HealEffect_CV.PerUseHP = default.PsiPP_Restoration_HealHP_Conv;
	HealEffect_CV.TargetConditions.AddItem(WeaponTechCondition_CV);
	Template.AddTargetEffect(HealEffect_CV);

	HealEffect_MG = new class'X2Effect_PsiPP_Restoration';
	HealEffect_MG.PerUseHP = default.PsiPP_Restoration_HealHP_Mag;
	HealEffect_MG.TargetConditions.AddItem(WeaponTechCondition_MG);
	Template.AddTargetEffect(HealEffect_MG);

	HealEffect_BM = new class'X2Effect_PsiPP_Restoration';
	HealEffect_BM.PerUseHP = default.PsiPP_Restoration_HealHP_Beam;
	HealEffect_BM.TargetConditions.AddItem(WeaponTechCondition_BM);
	Template.AddTargetEffect(HealEffect_BM);

	// Build the regeneration effect, change with tech 2/2/3.
	RegenerationEffect_CV = new class'X2Effect_Regeneration';
	RegenerationEffect_CV.BuildPersistentEffect(default.PsiPP_Restoration_NumTurnOfRegen, false, true, false, eGameRule_PlayerTurnBegin);
	RegenerationEffect_CV.SetDisplayInfo(ePerkBuff_Bonus, Template.LocFriendlyName, Template.GetMyLongDescription(), Template.IconImage,,,Template.AbilitySourceName);
	RegenerationEffect_CV.HealAmount = default.PsiPP_Restoration_RegenPerUse_Conv;
	RegenerationEffect_CV.TargetConditions.AddItem(WeaponTechCondition_CV);
	Template.AddTargetEffect(RegenerationEffect_CV);

	RegenerationEffect_MG = new class'X2Effect_Regeneration';
	RegenerationEffect_MG.BuildPersistentEffect(default.PsiPP_Restoration_NumTurnOfRegen, false, true, false, eGameRule_PlayerTurnBegin);
	RegenerationEffect_MG.SetDisplayInfo(ePerkBuff_Bonus, Template.LocFriendlyName, Template.GetMyLongDescription(), Template.IconImage,,,Template.AbilitySourceName);
	RegenerationEffect_MG.HealAmount = default.PsiPP_Restoration_RegenPerUse_Mag;
	RegenerationEffect_MG.TargetConditions.AddItem(WeaponTechCondition_MG);
	Template.AddTargetEffect(RegenerationEffect_MG);

	RegenerationEffect_BM = new class'X2Effect_Regeneration';
	RegenerationEffect_BM.BuildPersistentEffect(default.PsiPP_Restoration_NumTurnOfRegen, false, true, false, eGameRule_PlayerTurnBegin);
	RegenerationEffect_BM.SetDisplayInfo(ePerkBuff_Bonus, Template.LocFriendlyName, Template.GetMyLongDescription(), Template.IconImage,,,Template.AbilitySourceName);
	RegenerationEffect_BM.HealAmount = default.PsiPP_Restoration_RegenPerUse_Beam;
	RegenerationEffect_BM.TargetConditions.AddItem(WeaponTechCondition_BM);
	Template.AddTargetEffect(RegenerationEffect_BM);

	Template.bLimitTargetIcons = true;
	Template.ActivationSpeech = 'HealingAlly';
	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_SelfCast';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}
	return Template;
}

//? ----------------------------------------------------
//? ---------------- SERGEANT ABILITIES ----------------
//? ----------------------------------------------------

// ABILITY NAME : PsiPP_OverHeat
// ABILITY DESC : Units that are targeted by Soul Burn have their weapon disabled
// AP COST : NONE (PASSIVE)
// END TURN : NONE (PASSIVE)
// COOLDOWN : NONE (PASSIVE)
// CHARGES : NONE (PASSIVE)
// DAMAGE : NONE (PASSIVE)
// VAR : NONE (PASSIVE)
// NOTE : NONE (PASSIVE)
static function X2AbilityTemplate TR_PsiPP_OverHeat()
{
	local X2AbilityTemplate				Template;

	Template = PurePassive('PsiPP_OverHeat', "img:///UILibrary_XPACK_Common.PerkIcons.str_revenge",,'eAbilitySource_Psionic');

	return Template;
}

// ABILITY NAME : PsiPP_NeuralInhibition
// ABILITY DESC : Void Call can disable psionic enemies
// AP COST : NONE (PASSIVE)
// END TURN : NONE (PASSIVE)
// COOLDOWN : NONE (PASSIVE)
// CHARGES : NONE (PASSIVE)
// DAMAGE : NONE (PASSIVE)
// VAR : NONE (PASSIVE)
// NOTE : NONE (PASSIVE)
static function X2AbilityTemplate TR_PsiPP_NeuralInhibition()
{
	local X2AbilityTemplate				Template;

	Template = PurePassive('PsiPP_NeuralInhibition', "img:///UILibrary_PerkIcons.UIPerk_neuralfeedback",,'eAbilitySource_Psionic');

	return Template;
}

// ABILITY NAME : PsiPP_MindOverMatter
// ABILITY DESC : The Shield granted by Mind Merge is stronger and regenerates
// AP COST : NONE (PASSIVE)
// END TURN : NONE (PASSIVE)
// COOLDOWN : NONE (PASSIVE)
// CHARGES : NONE (PASSIVE)
// DAMAGE : NONE (PASSIVE)
// VAR : NONE (PASSIVE)
// NOTE : Depends on tech state (CV, MG, BM)
static function X2AbilityTemplate TR_PsiPP_MindOverMatter()
{
	local X2AbilityTemplate				Template;

	Template = PurePassive('PsiPP_MindOverMatter', "img:///UILibrary_PerkIcons.UIPerk_mentalfortress",,'eAbilitySource_Psionic');

	return Template;
}

//? ----------------------------------------------------
//? --------------- LIEUTENANT ABILITIES ---------------
//? ----------------------------------------------------

// ABILITY NAME : PsiPP_Disconnect
// ABILITY DESC : Violently sever the connection between the Psion and a Networked enemy
// AP COST : PsiPP_Disconnect_AP_Cost = 2
// END TURN : PsiPP_Disconnect_ConsumeAllPoints = false
// COOLDOWN : PsiPP_Disconnect_Cooldown = 5
// CHARGES : NONE 
// DAMAGE : Scales with tech tier, any overkill damage is dealt in an AoE around the target
// VAR : PsiPP_Disconnect_AP_Cost, PsiPP_Disconnect_ConsumeAllPoints, PsiPP_Disconnect_Cooldown, PsiPP_Disconnect_BypassSustain
// NOTE : Require unit to be networked, after attack, source is stunned, extra ability : PsiPP_Disconnect_OverkillDamage
static function X2AbilityTemplate TR_PsiPP_Disconnect()
{
	local X2AbilityTemplate             			Template;
	local X2AbilityCost_ActionPoints    			ActionPointCost;
	local X2Effect_RemoveEffects                    RemoveEffects;
	local X2Condition_UnitEffectsWithAbilitySource  EffectCondition;
	local X2Condition_UnitProperty                  UnitPropertyCondition;
	local X2AbilityMultiTarget_Radius               RadiusMultiTarget;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Disconnect');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_LIEUTENANT_PRIORITY;

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_psibomb";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.Hostility = eHostility_Offensive;
	Template.bLimitTargetIcons = true;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_Disconnect_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_Disconnect_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeFriendlyToSource = true;
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_Disconnect_ExcludeRobotic;
	UnitPropertyCondition.FailOnNonUnits = true;
	Template.AbilityTargetConditions.AddItem(UnitPropertyCondition);

	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	RadiusMultiTarget = new class'X2AbilityMultiTarget_Radius';
	RadiusMultiTarget.fTargetRadius = default.PsiPP_Disconnect_AoERadius * class'XComWorldData'.const.WORLD_StepSize;
	RadiusMultiTarget.bIgnoreBlockingCover = true;
	RadiusMultiTarget.bExcludeSelfAsTargetIfWithinRadius = false;
	Template.AbilityMultiTargetStyle = RadiusMultiTarget;
	Template.AbilityToHitCalc = default.DeadEye;
	Template.bFriendlyFireWarning = true;

	EffectCondition = new class'X2Condition_UnitEffectsWithAbilitySource';
	EffectCondition.AddRequireEffect(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName, 'AA_MissingRequiredEffect');
	Template.AbilityTargetConditions.AddItem(EffectCondition);
	
	Template.PostActivationEvents.AddItem(default.PsiPP_Disconnect_EventName);
	Template.PostActivationEvents.AddItem(default.PsiPP_Disconnect_OverkillDamage_EventName);
	Template.AdditionalAbilities.AddItem('PsiPP_Disconnect_OverkillDamage');

	// Helper function to add the 3 tech tier damage effects with the same properties
	AddPsiAmpTieredDamageEffects(
		Template,
		default.PsiPP_Disconnect_Damage_CV,
		default.PsiPP_Disconnect_Damage_MG,
		default.PsiPP_Disconnect_Damage_BM,
		false,
		true,
		true,
		default.PsiPP_Disconnect_BypassSustain);

	RemoveEffects = new class'X2Effect_RemoveEffects';
	RemoveEffects.EffectNamesToRemove.AddItem(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName);
	Template.AddTargetEffect(RemoveEffects);

	Template.bShowActivation = true;
	Template.CustomFireAnim = 'PsiPP_ProjectileMedium';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.TargetingMethod = class'X2TargetingMethod_PsiPP_Overkill';
	if (default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}
	Template.DamagePreviewFn = PsiPP_Disconnect_DamagePreview;

//BEGIN AUTOGENERATED CODE: Template Overrides 'Fuse'
	Template.bShowActivation = true;
	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";

	return Template;
}

function bool PsiPP_Disconnect_DamagePreview(XComGameState_Ability AbilityState, StateObjectReference TargetRef, out WeaponDamageValue MinDamagePreview, out WeaponDamageValue MaxDamagePreview, out int AllowsShield)
{
	local XComGameStateHistory History;
	local XComGameState_Unit UnitState;
	local XComGameState_Item SecondaryWeaponState;
	local X2WeaponTemplate WeaponTemplate;
	local WeaponDamageValue TierDamage;

	History = `XCOMHISTORY;
	UnitState = XComGameState_Unit(History.GetGameStateForObjectID(AbilityState.OwnerStateObject.ObjectID));
	if (UnitState == none)
	{
		return false;
	}

	SecondaryWeaponState = UnitState.GetItemInSlot(eInvSlot_SecondaryWeapon);
	if (SecondaryWeaponState == none)
	{
		return false;
	}

	WeaponTemplate = X2WeaponTemplate(SecondaryWeaponState.GetMyTemplate());
	if (WeaponTemplate == none)
	{
		return false;
	}

	if (WeaponTemplate.WeaponTech == 'beam')
	{
		TierDamage = default.PsiPP_Disconnect_Damage_BM;
		`LOG("Disconnect Damage Preview: Beam weapon detected, using BM damage values.", default.EnableLog, 'PsiPP_PsiSpecialist');
	}
	else if (WeaponTemplate.WeaponTech == 'magnetic')
	{
		TierDamage = default.PsiPP_Disconnect_Damage_MG;
		`LOG("Disconnect Damage Preview: Magnetic weapon detected, using MG damage values.", default.EnableLog, 'PsiPP_PsiSpecialist');
	}
	else
	{
		TierDamage = default.PsiPP_Disconnect_Damage_CV;
		`LOG("Disconnect Damage Preview: Conventional weapon detected, using CV damage values.", default.EnableLog, 'PsiPP_PsiSpecialist');
	}

	MinDamagePreview = TierDamage;
	MinDamagePreview.Spread = 0;

	MaxDamagePreview = TierDamage;
	if (TierDamage.Spread > 0)
	{
		MaxDamagePreview.Damage = TierDamage.Damage + TierDamage.Spread;
		`LOG("Disconnect Damage Preview: Spread detected, MaxDamagePreview set to " @ MaxDamagePreview.Damage, default.EnableLog, 'PsiPP_PsiSpecialist');
	}
	MaxDamagePreview.Spread = 0;
	
	// Apply Tier2 proficiency bonus using the current UnitState which already has network information
	`LOG("Disconnect Damage Preview: Checking for Proficiency Tier 2 on unit " @ UnitState.GetFullName(), default.EnableLog, 'PsiPP_PsiSpecialist');
	if (UnitState.HasSoldierAbility('PsiPP_ProficiencyTier2'))
	{
		`LOG("Disconnect Damage Preview: Unit has PsiPP_ProficiencyTier2", default.EnableLog, 'PsiPP_PsiSpecialist');
		if (class'X2Effect_PsiPP_ProficiencyTier2'.static.PsiPP_IsEligibleDamageAbility(AbilityState))
		{
			`LOG("Disconnect Damage Preview: Disconnect is eligible for Tier2 bonus", default.EnableLog, 'PsiPP_PsiSpecialist');
			TierDamage.Damage = class'X2Effect_PsiPP_ProficiencyTier2'.static.GetNetworkDamageBonus(UnitState, default.PsiPP_NeuralNetworkTier2_DamageBuff);
			`LOG("Disconnect Damage Preview: Network damage bonus is " @ TierDamage.Damage, default.EnableLog, 'PsiPP_PsiSpecialist');
			if (TierDamage.Damage > 0)
			{
				MinDamagePreview.Damage += TierDamage.Damage;
				MaxDamagePreview.Damage += TierDamage.Damage;
				`LOG("Disconnect Damage Preview: Tier2 bonus added: " @ TierDamage.Damage, default.EnableLog, 'PsiPP_PsiSpecialist');
			}
		}
		else
		{
			`LOG("Disconnect Damage Preview: Disconnect is NOT eligible - check config", default.EnableLog, 'PsiPP_PsiSpecialist');
		}
	}
	else
	{
		`LOG("Disconnect Damage Preview: Unit does NOT have PsiPP_ProficiencyTier2", default.EnableLog, 'PsiPP_PsiSpecialist');
	}

	AllowsShield = 0;
	return true;
}

// ABILITY NAME : PsiPP_Disconnect_OverkillDamage
// ABILITY DESC : Any overkill damage from Disconnect is detonated in an AoE around the target, damaging all units in range
// AP COST : NONE (Triggered ability, no cost)
// END TURN : NONE (Triggered ability, no end turn)
// COOLDOWN : NONE (Triggered ability, no cooldown)
// CHARGES : NONE (Triggered ability, no charges)
// DAMAGE : Overkill damage from Disconnect
// VAR : NONE (Triggered ability, no variables)
// NOTE : Additional Ability
static function X2AbilityTemplate TR_PsiPP_Disconnect_OverkillDamage()
{
	local X2AbilityTemplate                 			Template;
	local X2EventListener_PsiPP_Disconnect_Overkill     EventListener;
	local X2Effect_PsiPP_OverKill_AoE       			OverKillDamageEffect;
	local X2Condition_UnitProperty					PrimaryTargetCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Disconnect_OverkillDamage');
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_psibomb";

	Template.bDontDisplayInAbilitySummary = true;
	Template.AbilitySourceName = 'eAbilitySource_Standard';
	Template.eAbilityIconBehaviorHUD = EAbilityIconBehavior_NeverShow;
	Template.Hostility = eHostility_Neutral;

	EventListener = new class'X2EventListener_PsiPP_Disconnect_Overkill';
	EventListener.ListenerData.Deferral = ELD_OnStateSubmitted;
	EventListener.ListenerData.EventID = default.PsiPP_Disconnect_OverkillDamage_EventName;
	EventListener.ListenerData.Priority = 40;
	EventListener.ListenerData.Filter = eFilter_None;
	EventListener.ListenerData.EventFn = static.PsiPP_Disconnect_Overkill_EL;
	Template.AbilityTriggers.AddItem(EventListener);

	EventListener = new class'X2EventListener_PsiPP_Disconnect_Overkill';
	EventListener.ListenerData.Deferral = ELD_OnStateSubmitted;
	EventListener.ListenerData.EventID = 'KillMail';
	EventListener.ListenerData.Priority = 40;
	EventListener.ListenerData.Filter = eFilter_Unit;
	EventListener.ListenerData.EventFn = static.PsiPP_Disconnect_Overkill_EL;
	Template.AbilityTriggers.AddItem(EventListener);

	// Triggered per-target by listener after it computes AoE candidates.
	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityToHitCalc = default.DeadEye;

	PrimaryTargetCondition = new class'X2Condition_UnitProperty';
	PrimaryTargetCondition.ExcludeDead = true;
	PrimaryTargetCondition.ExcludeFriendlyToSource = false;
	PrimaryTargetCondition.ExcludeHostileToSource = false;
	PrimaryTargetCondition.FailOnNonUnits = true;
	Template.AbilityTargetConditions.AddItem(PrimaryTargetCondition);

	OverKillDamageEffect = new class'X2Effect_PsiPP_OverKill_AoE';
	Template.AddTargetEffect(OverKillDamageEffect);

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.FrameAbilityCameraType = eCameraFraming_Never;
	Template.bSkipFireAction = true;
	Template.bSkipPerkActivationActions = true;
	Template.bSkipPerkActivationActionsSync = true;

	Template.bShowActivation = false;

//BEGIN AUTOGENERATED CODE: Template Overrides 'Soulfire'
	Template.bFrameEvenWhenUnitIsHidden = true;
//END AUTOGENERATED CODE: Template Overrides 'Soulfire'

	return Template;
}

static protected function EventListenerReturn PsiPP_Disconnect_Overkill_EL(Object EventData, Object EventSource, XComGameState GameState, Name EventID, Object CallbackData)
{
	local XComGameState_Unit DeadUnit;
    local XComGameState_Unit ResolvedDeadUnit;
	local XComGameState_Unit SourceUnit;
	local XComGameState_Unit MutableSourceUnit;
	local XComGameState_Unit AoECandidateUnit;
	local XComGameState_Unit MutableAoECandidateUnit;
    local UnitValue OverKillValue;
	local int OverKillDamage;
	local int TileDistance;
	local int CandidateCount;
	local int CandidateCurrentHP;
	local int CandidateProjectedHP;
	local float AoERadiusTiles;
	local bool bAppliedAoEDamage;
    local XComGameState_Ability SourceAbilityState;
    local XComGameStateContext_Ability AbilityContext;
    local XComGameStateHistory History;
	local name KillingAbilityTemplateName;
	local XComGameState_Ability AbilityState;
	local StateObjectReference OverkillAbilityRef;
	local array<StateObjectReference> AoETargetRefs;
	local StateObjectReference AoETargetRef;
	local int AoETargetIndex;
	local XComGameState NewGameState;
	local bool bTriggerSucceeded;
	local int DamageResultIndex;
	local XComGameStateContext_Ability DamageAbilityContext;
	local name SourceAbilityTemplateName;
	local int CurrentOverKillDamage;

    `LOG("DisconnectOverkill : Event:" @ EventID, default.EnableLog, 'PsiPP_PsiSpecialist');
	if (EventID == default.PsiPP_Disconnect_OverkillDamage_EventName)
	{
		`LOG("DisconnectOverkill : Disconnect was activated; waiting for KillMail to resolve overkill detonation.", default.EnableLog, 'PsiPP_PsiSpecialist');
		return ELR_NoInterrupt;
	}

	SourceAbilityState = none;

    if (GameState.GetContext().InterruptionStatus == eInterruptionStatus_Interrupt)
    {
        `LOG("DisconnectOverkill : Ignored due to interruption status.", default.EnableLog, 'PsiPP_PsiSpecialist');
        return ELR_NoInterrupt;
    }

	if (EventID == 'KillMail')
	{
		DeadUnit = XComGameState_Unit(EventSource);
		if (DeadUnit != none)
		{
			`LOG("DisconnectOverkill : KillMail EventSource unit candidate:" @ DeadUnit.ObjectID @ DeadUnit.GetMyTemplateName() @ "IsDead:" @ DeadUnit.IsDead(), default.EnableLog, 'PsiPP_PsiSpecialist');
		}

		if (DeadUnit == none || !DeadUnit.IsDead())
		{
			ResolvedDeadUnit = XComGameState_Unit(EventData);
			if (ResolvedDeadUnit != none)
			{
				`LOG("DisconnectOverkill : KillMail EventData unit candidate:" @ ResolvedDeadUnit.ObjectID @ ResolvedDeadUnit.GetMyTemplateName() @ "IsDead:" @ ResolvedDeadUnit.IsDead(), default.EnableLog, 'PsiPP_PsiSpecialist');
				DeadUnit = ResolvedDeadUnit;
			}
		}
	}

	if (DeadUnit == none)
	{
		DeadUnit = XComGameState_Unit(EventData);
	}

	if (DeadUnit != none)
	{
		ResolvedDeadUnit = XComGameState_Unit(GameState.GetGameStateForObjectID(DeadUnit.ObjectID));
		if (ResolvedDeadUnit == none)
		{
			History = `XCOMHISTORY;
			ResolvedDeadUnit = XComGameState_Unit(History.GetGameStateForObjectID(DeadUnit.ObjectID));
		}

		if (ResolvedDeadUnit != none)
		{
			DeadUnit = ResolvedDeadUnit;
		}
	}

	if (DeadUnit == none || !DeadUnit.IsDead())
    {
		`LOG("DisconnectOverkill : Ignored because dead unit could not be resolved from KillMail EventSource/EventData.", default.EnableLog, 'PsiPP_PsiSpecialist');
        return ELR_NoInterrupt;
    }

	if (History == none)
	{
		History = `XCOMHISTORY;
	}

	AbilityContext = XComGameStateContext_Ability(GameState.GetContext());
	if (AbilityContext != none)
	{
		SourceAbilityState = XComGameState_Ability(GameState.GetGameStateForObjectID(AbilityContext.InputContext.AbilityRef.ObjectID));
		if (SourceAbilityState == none)
		{
			SourceAbilityState = XComGameState_Ability(History.GetGameStateForObjectID(AbilityContext.InputContext.AbilityRef.ObjectID));
		}
	}

	if (SourceAbilityState == none)
	{
		for (DamageResultIndex = DeadUnit.DamageResults.Length - 1; DamageResultIndex >= 0; --DamageResultIndex)
		{
			DamageAbilityContext = XComGameStateContext_Ability(DeadUnit.DamageResults[DamageResultIndex].Context);
			if (DamageAbilityContext == none)
			{
				continue;
			}

			if (DamageAbilityContext.InputContext.AbilityTemplateName != 'PsiPP_Disconnect')
			{
				continue;
			}

			SourceAbilityState = XComGameState_Ability(GameState.GetGameStateForObjectID(DamageAbilityContext.InputContext.AbilityRef.ObjectID));
			if (SourceAbilityState == none)
			{
				SourceAbilityState = XComGameState_Ability(History.GetGameStateForObjectID(DamageAbilityContext.InputContext.AbilityRef.ObjectID));
			}

			if (SourceAbilityState != none)
			{
				break;
			}
		}
	}

	SourceAbilityTemplateName = 'None';
	if (SourceAbilityState != none)
	{
		SourceAbilityTemplateName = SourceAbilityState.GetMyTemplateName();
	}
	else if (AbilityContext != none)
	{
		SourceAbilityTemplateName = AbilityContext.InputContext.AbilityTemplateName;
	}

	KillingAbilityTemplateName = SourceAbilityTemplateName;
	`LOG("DisconnectOverkill : Killing ability template:" @ KillingAbilityTemplateName, default.EnableLog, 'PsiPP_PsiSpecialist');
	if (KillingAbilityTemplateName != 'PsiPP_Disconnect')
	{
		`LOG("DisconnectOverkill : Ignored because kill was not caused by PsiPP_Disconnect.", default.EnableLog, 'PsiPP_PsiSpecialist');
		return ELR_NoInterrupt;
	}

	if (SourceAbilityState == none)
	{
		`LOG("DisconnectOverkill : Ignored because killing ability could not be resolved from ability context.", default.EnableLog, 'PsiPP_PsiSpecialist');
		return ELR_NoInterrupt;
	}

    DeadUnit.GetUnitValue('OverKillDamage', OverKillValue);
	OverKillDamage = int(OverKillValue.fValue);
	`LOG("DisconnectOverkill : DeadUnit:" @ DeadUnit.ObjectID @ "OverKillDamageRaw:" @ OverKillValue.fValue @ "OverKillDamageInt:" @ OverKillDamage @ "AoERadiusTiles:" @ default.PsiPP_Disconnect_AoERadius, default.EnableLog, 'PsiPP_PsiSpecialist');
	if (OverKillDamage <= 0)
    {
        `LOG("DisconnectOverkill : Ignored because OverKillDamage <= 0.", default.EnableLog, 'PsiPP_PsiSpecialist');
        return ELR_NoInterrupt;
    }

	AoERadiusTiles = default.PsiPP_Disconnect_AoERadius;
	CandidateCount = 0;
	bAppliedAoEDamage = false;
	foreach History.IterateByClassType(class'XComGameState_Unit', AoECandidateUnit)
	{
		if (AoECandidateUnit == none || AoECandidateUnit.IsDead() || AoECandidateUnit.bRemovedFromPlay)
		{
			continue;
		}

		TileDistance = class'Help'.static.GetTileDistanceBetweenTiles(DeadUnit.TileLocation, AoECandidateUnit.TileLocation);
		if (TileDistance > int(AoERadiusTiles))
		{
			continue;
		}

		MutableAoECandidateUnit = AoECandidateUnit;
		CandidateCurrentHP = int(MutableAoECandidateUnit.GetCurrentStat(eStat_HP));
		CandidateProjectedHP = CandidateCurrentHP - OverKillDamage;
		CandidateCount++;

		if (CandidateProjectedHP <= 0)
		{
			bAppliedAoEDamage = true;
		}

		`LOG("DisconnectOverkill : AoE unit" @ CandidateCount @ "UnitID:" @ MutableAoECandidateUnit.ObjectID @ "Template:" @ MutableAoECandidateUnit.GetMyTemplateName() @ "TileDistance:" @ TileDistance @ "CurrentHP:" @ CandidateCurrentHP @ "ProjectedHP:" @ CandidateProjectedHP, default.EnableLog, 'PsiPP_PsiSpecialist');
		AoETargetRefs.AddItem(MutableAoECandidateUnit.GetReference());
	}

	`LOG("DisconnectOverkill : AoE scan complete. UnitsInRadius:" @ CandidateCount @ "RadiusTiles:" @ AoERadiusTiles @ "AnyProjectedKills:" @ bAppliedAoEDamage, default.EnableLog, 'PsiPP_PsiSpecialist');

	AbilityState = XComGameState_Ability(CallbackData);
	if (AbilityState == none || AbilityState.GetMyTemplateName() != 'PsiPP_Disconnect_OverkillDamage')
	{
		if (History == none)
		{
			History = `XCOMHISTORY;
		}

		SourceUnit = XComGameState_Unit(GameState.GetGameStateForObjectID(SourceAbilityState.OwnerStateObject.ObjectID));
		if (SourceUnit == none)
		{
			SourceUnit = XComGameState_Unit(History.GetGameStateForObjectID(SourceAbilityState.OwnerStateObject.ObjectID));
		}

		if (SourceUnit != none)
		{
			OverkillAbilityRef = SourceUnit.FindAbility('PsiPP_Disconnect_OverkillDamage');
			if (OverkillAbilityRef.ObjectID != 0)
			{
				AbilityState = XComGameState_Ability(History.GetGameStateForObjectID(OverkillAbilityRef.ObjectID));
			}
		}
	}

	if (AbilityState == none)
	{
		`LOG("DisconnectOverkill : Ignored because overkill ability state could not be resolved.", default.EnableLog, 'PsiPP_PsiSpecialist');
		return ELR_NoInterrupt;
	}

	if (SourceUnit == none)
	{
		SourceUnit = XComGameState_Unit(GameState.GetGameStateForObjectID(SourceAbilityState.OwnerStateObject.ObjectID));
		if (SourceUnit == none)
		{
			if (History == none)
			{
				History = `XCOMHISTORY;
			}
			SourceUnit = XComGameState_Unit(History.GetGameStateForObjectID(SourceAbilityState.OwnerStateObject.ObjectID));
		}
	}

	if (SourceUnit == none)
	{
		`LOG("DisconnectOverkill : Ignored because source unit could not be resolved for pending damage setup.", default.EnableLog, 'PsiPP_PsiSpecialist');
		return ELR_NoInterrupt;
	}

	if (AoETargetRefs.Length == 0)
	{
		`LOG("DisconnectOverkill : No valid living AoE targets found; skipping overkill trigger.", default.EnableLog, 'PsiPP_PsiSpecialist');
		return ELR_NoInterrupt;
	}

	`LOG("DisconnectOverkill : Triggering overkill ability state:" @ AbilityState.ObjectID @ "Template:" @ AbilityState.GetMyTemplateName() @ "AoETargetCount:" @ AoETargetRefs.Length, default.EnableLog, 'PsiPP_PsiSpecialist');
	CurrentOverKillDamage = OverKillDamage;
	for (AoETargetIndex = 0; AoETargetIndex < AoETargetRefs.Length && CurrentOverKillDamage >= 1; ++AoETargetIndex)
	{
		NewGameState = class'XComGameStateContext_ChangeContainer'.static.CreateChangeState("PsiPP_Disconnect_OverkillPendingDamage");
		MutableSourceUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', SourceUnit.ObjectID));
		MutableSourceUnit.SetUnitFloatValue('PsiPP_Disconnect_OverKillDamagePending', CurrentOverKillDamage, eCleanup_BeginTurn);
		`TACTICALRULES.SubmitGameState(NewGameState);

		AoETargetRef = AoETargetRefs[AoETargetIndex];
		bTriggerSucceeded = AbilityState.AbilityTriggerAgainstSingleTarget(AoETargetRef, false);
		`LOG("DisconnectOverkill : Trigger target index:" @ AoETargetIndex @ "TargetObjectID:" @ AoETargetRef.ObjectID @ "PendingDamage:" @ CurrentOverKillDamage @ "AbilityTriggerAgainstSingleTarget result:" @ bTriggerSucceeded, default.EnableLog, 'PsiPP_PsiSpecialist');
	}

	NewGameState = class'XComGameStateContext_ChangeContainer'.static.CreateChangeState("PsiPP_Disconnect_ClearOverkillPendingDamage");
	MutableSourceUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', SourceUnit.ObjectID));
	MutableSourceUnit.SetUnitFloatValue('PsiPP_Disconnect_OverKillDamagePending', 0.0f, eCleanup_BeginTurn);
	`TACTICALRULES.SubmitGameState(NewGameState);

	return ELR_NoInterrupt;
}

// ABILITY NAME : PsiPP_DrawPower
// ABILITY DESC : Drain a Networked unit’s Willpower
// AP COST : PsiPP_DrawPower_AP_Cost = 1
// END TURN : PsiPP_DrawPower_ConsumeAllPoints = false
// COOLDOWN : PsiPP_DrawPower_Cooldown = 3
// CHARGES : NONE
// DAMAGE : NONE
// VAR : PsiPP_DrawPower_AP_Cost, PsiPP_DrawPower_ConsumeAllPoints, PsiPP_DrawPower_Cooldown, PsiPP_DrawPower_WillpowerToDraw
// NOTE : Requires unit to be networked
static function X2AbilityTemplate TR_PsiPP_DrawPower()
{
	local X2AbilityTemplate                 			Template;
	local X2AbilityCost_ActionPoints        			ActionPointCost;
    local X2AbilityCooldown		            			Cooldown;
	local X2Condition_UnitProperty          			TargetProperty;
	local X2Effect_PsiPP_DrawPower	        			DrawPower;
	local X2Condition_UnitEffectsWithAbilitySource      EffectCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_DrawPower');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_LIEUTENANT_PRIORITY;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_DrawPower_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_DrawPower_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_DrawPower_Cooldown;
	Template.AbilityCooldown = Cooldown;
	//setup
	Template.IconImage = "img:///UILibrary_MZChimeraIcons.Ability_MindMerge";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.Hostility = eHostility_Neutral;

	Template.bDisplayInUITacticalText = true;
	Template.bDontDisplayInAbilitySummary = true;
	Template.bDisplayInUITooltip = true;

	//Retain concealment when activating syphon
	Template.ConcealmentRule = eConceal_Always;

    //Targeting & Triggers
	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	// Require the unit to be networked
	EffectCondition = new class'X2Condition_UnitEffectsWithAbilitySource';
	EffectCondition.AddRequireEffect(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName, 'AA_MissingRequiredEffect');
	Template.AbilityTargetConditions.AddItem(EffectCondition);

	//not dead, robotic, not unit, any team
	TargetProperty = new class'X2Condition_UnitProperty';
	TargetProperty.ExcludeDead = true;
	TargetProperty.ExcludeRobotic = default.PsiPP_DrawPower_ExcludeRobotic;
	TargetProperty.FailOnNonUnits = true;
	TargetProperty.ExcludeLargeUnits = true;
	TargetProperty.ExcludeFriendlyToSource = false;
	TargetProperty.ExcludeHostileToSource = false;
	TargetProperty.TreatMindControlledSquadmateAsHostile = true;
	Template.AbilityTargetConditions.AddItem(TargetProperty);

	//only show valid targets
	Template.bLimitTargetIcons = true;

	//effects, syphon effect now does both target and source
	DrawPower = new class'X2Effect_PsiPP_DrawPower';
	DrawPower.Colour = eColor_Purple;
	Template.AddTargetEffect(DrawPower);

    //Visualisation, build and stuff
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}

	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";
	Template.ActivationSpeech = 'Mindblast';
	Template.bShowActivation = true;
	Template.CustomFireAnim = 'PsiPP_ProjectileMedium';
	Template.bCrossClassEligible = false;
	Template.bFrameEvenWhenUnitIsHidden = true;

	return Template;
}

// ABILITY NAME : PsiPP_ComeBackToMe
// ABILITY DESC : Clean any effects from an ally and remove mind control from an enemy, but the psion will be stunned at the end of the turn
// AP COST : PsiPP_ComeBackToMe_AP_Cost = 1
// END TURN : PsiPP_ComeBackToMe_ConsumeAllPoints = false
// COOLDOWN : PsiPP_ComeBackToMe_Cooldown = 4
// CHARGES : NONE
// DAMAGE : NONE
// VAR : PsiPP_ComeBackToMe_AP_Cost, PsiPP_ComeBackToMe_ConsumeAllPoints, PsiPP_ComeBackToMe_Cooldown, PsiPP_ComeBackToMe_StunDuration
// NOTE : NONE
static function X2AbilityTemplate TR_PsiPP_ComeBackToMe()
{
	local X2AbilityTemplate								Template;
	local X2AbilityCooldown								Cooldown;
	local X2AbilityCost_ActionPoints					ActionPointCost;
	local X2Effect_RemoveEffects                		MentalEffectRemovalEffect;
	local X2Effect_RemoveEffects                		MindControlRemovalEffect;
	local X2Condition_UnitProperty              		EnemyCondition;
	local X2Condition_UnitProperty              		FriendCondition;
	local X2Condition_PsiPP_ComeBackToMe				SolaceCondition;
	local X2Effect_StunRecover							StunRecoverEffect;
	local X2Condition_UnitEffectsWithAbilitySource      EffectCondition;
	local X2EventListener_PsiPP_Events 					StunAfterEnd;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_ComeBackToMe');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_LIEUTENANT_PRIORITY;

	Template.IconImage = "img:///UILibrary_XPACK_Common.PerkIcons.UIPerk_holywarrior";
    Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.Hostility = eHostility_Neutral;
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.bCrossClassEligible = false;
	Template.bDisplayInUITooltip = true;
	Template.bDisplayInUITacticalText = true;
	Template.DisplayTargetHitChance = false;
	Template.bLimitTargetIcons = true;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_ComeBackToMe_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_ComeBackToMe_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_ComeBackToMe_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	StunAfterEnd = new class'X2EventListener_PsiPP_Events';
	StunAfterEnd.ListenerData.Deferral = ELD_OnStateSubmitted;
	StunAfterEnd.ListenerData.EventID = 'PlayerTurnEnded';
	StunAfterEnd.ListenerData.Filter = eFilter_Player;
	StunAfterEnd.ListenerData.EventFn = class'X2EventListener_PsiPP_Events'.static.PsiPP_ComeBackToMeEL;
	Template.AbilityTriggers.AddItem(StunAfterEnd);

	EffectCondition = new class'X2Condition_UnitEffectsWithAbilitySource';
	EffectCondition.AddExcludeEffect(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName, 'AA_DuplicateEffectIgnored');
	Template.AbilityTargetConditions.AddItem(EffectCondition);

	SolaceCondition = new class'X2Condition_PsiPP_ComeBackToMe';
	Template.AbilityTargetConditions.AddItem(SolaceCondition);

	//Naming confusion: CreateMindControlRemoveEffects removes everything _except_ mind control, and is used when mind-controlling an enemy.
	//We want to remove all those other status effects on friendly units; we want to remove mind-control itself from enemy units.
	//(Enemy units with mind-control will be back on our team once it's removed.)

	StunRecoverEffect = class'X2StatusEffects'.static.CreateStunRecoverEffect();
    Template.AddTargetEffect(StunRecoverEffect);

	MentalEffectRemovalEffect = class'X2StatusEffects'.static.CreateMindControlRemoveEffects();
	FriendCondition = new class'X2Condition_UnitProperty';
	FriendCondition.ExcludeFriendlyToSource = false;
	FriendCondition.ExcludeHostileToSource = true;
	MentalEffectRemovalEffect.TargetConditions.AddItem(FriendCondition);
	Template.AddTargetEffect(MentalEffectRemovalEffect);

	MindControlRemovalEffect = new class'X2Effect_RemoveEffects';
	MindControlRemovalEffect.EffectNamesToRemove.AddItem(class'X2Effect_MindControl'.default.EffectName);
	EnemyCondition = new class'X2Condition_UnitProperty';
	EnemyCondition.ExcludeFriendlyToSource = false;
	EnemyCondition.ExcludeHostileToSource = true;
	MindControlRemovalEffect.TargetConditions.AddItem(EnemyCondition);
	Template.AddTargetEffect(MindControlRemovalEffect);

    Template.ActivationSpeech = 'Inspire';
    Template.bShowActivation = true;
    Template.CustomFireAnim = 'PsiPP_ProjectileMedium';
    Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
    Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
    if (default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}

	Template.ChosenActivationIncreasePerUse = class'X2AbilityTemplateManager'.default.NonAggressiveChosenActivationIncreasePerUse;

	return Template;
}

//? ----------------------------------------------------
//? --------------- CAPTAIN ABILITIES ------------------
//? ----------------------------------------------------

// ABILITY NAME : PsiPP_TurnUndead_Passive
// ABILITY DESC : NONE
// AP COST : NONE
// END TURN : NONE
// COOLDOWN : NONE
// CHARGES : NONE
// DAMAGE : NONE
// VAR : NONE
// NOTE : Add both the attack and corpse raise abilities
static function X2AbilityTemplate TR_PsiPP_TurnUndead_Passive()
{
	local X2AbilityTemplate                     Template;

	Template = PurePassive('PsiPP_TurnUndead_Passive', "img:///UILibrary_PerkIcons.UIPerk_sectoid_psireanimate",,'eAbilitySource_Psionic');

	Template.AdditionalAbilities.AddItem('PsiPP_TurnUndead_Attack');
	Template.AdditionalAbilities.AddItem('PsiPP_TurnUndead_Corpse');


	return Template;
}

// ABILITY NAME : PsiPP_TurnUndead_Attack
// ABILITY DESC : Attack a humanoid unit, if the unit dies, raise as a zombie, network the target regardless
// AP COST : PsiPP_TurnUndead_AP_Cost = 1
// END TURN : PsiPP_TurnUndead_ConsumeAllPoints = false
// COOLDOWN : PsiPP_TurnUndead_Cooldown = 4
// CHARGES : NONE
// DAMAGE : NONE
// VAR : PsiPP_TurnUndead_AP_Cost, PsiPP_TurnUndead_ConsumeAllPoints, PsiPP_TurnUndead_Cooldown, PsiPP_TurnUndead_StunDuration
// NOTE : Copied from World War Lost (MergeVisualizationFn and the general layout to make it work)
static function X2DataTemplate TR_PsiPP_TurnUndead_Attack()
{
    local X2AbilityTemplate                 Template;
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2Condition_UnitProperty 			TargetPropertyCondition, TargetProperty;
	local X2Effect_PsiPP_TurnUndead 		SpawnLostZombieEffect;
	local X2Condition_UnitValue 			UnitValue;
	local X2AbilityCooldown					Cooldown;
	local X2Effect_PsiPP_SharedCooldown		SharedCooldown;
	local X2Effect_PsiPP_NeuralNetwork		NetworkEffect;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_TurnUndead_Attack');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CAPTAIN_PRIORITY;

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.MergeVisualizationFn = TurnUndead_MergeVisualization;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;
	Template.bFrameEvenWhenUnitIsHidden = true;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = 1;
	ActionPointCost.bConsumeAllPoints = true;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_sectoid_psireanimate";

	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.Hostility = eHostility_Offensive;

	// Cost of the ability
	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_TurnUndead_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_TurnUndead_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	// Cooldown on the ability
	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_TurnUndead_Cooldown;
	Template.AbilityCooldown = Cooldown;

	SharedCooldown = new class'X2Effect_PsiPP_SharedCooldown';
	SharedCooldown.AbilitiesToSet.AddItem('PsiPP_TurnUndead_Attack');
	SharedCooldown.SetCooldownTo = default.PsiPP_TurnUndead_Cooldown / 2;
	Template.AddShooterEffect(SharedCooldown);

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SimpleSingleTarget;

	// Shooter Conditions
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);

	// Target Conditions
	Template.AbilityTargetConditions.AddItem(default.LivingHostileTargetProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	//Template.AddShooterEffectExclusions();
	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
	NetworkEffect.SetDisplayInfo(ePerkBuff_Penalty, class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_Name, class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_Description, Template.IconImage, true,, Template.AbilitySourceName);
	NetworkEffect.BuildPersistentEffect(1, true, true, false);
	NetworkEffect.AddPersistentStatChange(eStat_Will, -class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_WillReduction);
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	Template.AddTargetEffect(NetworkEffect);

	// Damage Effect
	AddPsiAmpTieredDamageEffects(
	Template,
	default.PsiPP_TurnUndead_Attack_Damage_CV,
	default.PsiPP_TurnUndead_Attack_Damage_MG,
	default.PsiPP_TurnUndead_Attack_Damage_BM,
	false,
	true,
	true,
	default.PsiPP_TurnUndead_BypassSustain);

	// DO NOT CHANGE THE ORDER OF THE DAMAGE AND THIS EFFECT
	// Apply this effect to the target if it died
	SpawnLostZombieEffect = new class'X2Effect_PsiPP_TurnUndead';
	SpawnLostZombieEffect.BuildPersistentEffect(1);
	SpawnLostZombieEffect.DamageTypes.AddItem('psi');

	TargetProperty = new class'X2Condition_UnitProperty';
	TargetProperty.ExcludeDead = true;
	TargetProperty.ExcludeAdvent = false;
	TargetProperty.ExcludeRobotic = default.PsiPP_TurnUndead_Attack_ExcludeRobotic;
	TargetProperty.TreatMindControlledSquadmateAsHostile = true;
	Template.AbilityTargetConditions.AddItem(TargetProperty);


	// The unit must be organic, dead, and not an alien
	TargetPropertyCondition = new class'X2Condition_UnitProperty';
	TargetPropertyCondition.ExcludeDead = false;
	TargetPropertyCondition.ExcludeAlive = true;
	TargetPropertyCondition.ExcludeRobotic = true;
	TargetPropertyCondition.ExcludeOrganic = false;
	TargetPropertyCondition.ExcludeAlien = true;
	TargetPropertyCondition.ExcludeCivilian = false;
	TargetPropertyCondition.ExcludeCosmetic = true;
	TargetPropertyCondition.ExcludeFriendlyToSource = true;
	TargetPropertyCondition.ExcludeHostileToSource = false;
	TargetPropertyCondition.FailOnNonUnits = true;
	SpawnLostZombieEffect.TargetConditions.AddItem(TargetPropertyCondition);

	// This effect is only valid if the target has not yet been turned into a zombie
	UnitValue = new class'X2Condition_UnitValue';
	UnitValue.AddCheckValue(class'X2Effect_PsiPP_TurnUndead'.default.TurnedZombieName, 1, eCheck_LessThan);
	SpawnLostZombieEffect.TargetConditions.AddItem(UnitValue);

	Template.AddTargetEffect(SpawnLostZombieEffect);
	// DO NOT CHANGE THE ORDER OF THE DAMAGE AND THIS EFFECT
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;
	Template.BuildVisualizationFn = TurnUndead_BuildVisualization;

	if (default.EnableCinematicCamera) {
		Template.CustomFireAnim = 'PsiPP_SelfCast';
	}
	Template.CinescriptCameraType = "Psionic_FireAtUnit";

	return Template;
}

simulated function TurnUndead_MergeVisualization(X2Action BuildTree, out X2Action VisualizationTree)
{
	local XComGameStateContext_Ability MyAbilityContext;
	local XComGameStateContext_Ability TestAbilityContext;
	local XComGameStateVisualizationMgr VisMgr;
	local X2Action_ExitCover MyExitCover;
	local X2Action_Fire MyFireAction;
	local Array<X2Action> TestActions;
	local X2Action_ExitCover DrivingExitCover;
	local X2Action_Fire DrivingFireAction;
	local int ActionIndex;
	local bool bMergedAlready;
	local XComGameState_Unit TargetGameState;
	local int DamageResultIndex;
	local X2Action_ApplyWeaponDamageToUnit DrivingApplyWeaponDamageToUnit;
	local X2Action TestMarkerAction;
	local X2Action_MarkerNamed CameraReplaceAction;

	VisMgr = `XCOMVISUALIZATIONMGR;

	MyAbilityContext = XComGameStateContext_Ability(BuildTree.StateChangeContext);
	if( MyAbilityContext.bSkipAdditionalVisualizationSteps )
	{
		// we only need one LookAt, so replace all the others with filler
		if( VisualizationTree != None )
		{
			VisMgr.GetNodesOfType(BuildTree, class'X2Action_CameraLookAt', TestActions);
			foreach TestActions(TestMarkerAction)
			{
				CameraReplaceAction = X2Action_MarkerNamed(class'X2Action_MarkerNamed'.static.CreateVisualizationAction(MyAbilityContext));
				CameraReplaceAction.SetName("LostAttackCameraLookAtReplacement");
				VisMgr.ReplaceNode(CameraReplaceAction, TestMarkerAction);
			}
		}

		MyExitCover = X2Action_ExitCover(VisMgr.GetNodeOfType(BuildTree, class'X2Action_ExitCover', , MyAbilityContext.InputContext.SourceObject.ObjectID));
		MyFireAction = X2Action_Fire(VisMgr.GetNodeOfType(BuildTree, class'X2Action_Fire', , MyAbilityContext.InputContext.SourceObject.ObjectID));
		
		// Jwats: Line up the Exit Covers
		VisMgr.GetNodesOfType(VisualizationTree, class'X2Action_ExitCover', TestActions);
		for( ActionIndex = 0; ActionIndex < TestActions.Length; ++ActionIndex )
		{
			TestAbilityContext = XComGameStateContext_Ability(TestActions[ActionIndex].StateChangeContext);
			if( TestAbilityContext != None && !TestAbilityContext.bSkipAdditionalVisualizationSteps )
			{
				DrivingExitCover = X2Action_ExitCover(TestActions[ActionIndex]);
				VisMgr.DisconnectAction(MyExitCover);
				VisMgr.ConnectAction(MyExitCover, VisualizationTree, false, None, TestActions[ActionIndex].ParentActions);
				bMergedAlready = true;
				break;
			}
		}

		// Jwats: Find the driving fire action
		VisMgr.GetNodesOfType(VisualizationTree, class'X2Action_Fire', TestActions);
		for( ActionIndex = 0; ActionIndex < TestActions.Length; ++ActionIndex )
		{
			TestAbilityContext = XComGameStateContext_Ability(TestActions[ActionIndex].StateChangeContext);
			if( TestAbilityContext != None && !TestAbilityContext.bSkipAdditionalVisualizationSteps )
			{
				DrivingFireAction = X2Action_Fire(TestActions[ActionIndex]);
				break;
			}
		}

		// Jwats: Now Make sure both fires wait for both exit covers
		TestActions.Length = 0;
		TestActions.AddItem(MyExitCover);
		TestActions.AddItem(DrivingExitCover);
		VisMgr.ConnectAction(MyFireAction, VisualizationTree, false, , TestActions);
		VisMgr.ConnectAction(DrivingFireAction, VisualizationTree, false, , TestActions);

		// bsg-blittrell: Find the driving "X2Action_ApplyWeaponDamageToUnit", and add our damage to it
		VisMgr.GetNodesOfType(VisualizationTree, class'X2Action_ApplyWeaponDamageToUnit', TestActions);
		TargetGameState = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(MyAbilityContext.InputContext.PrimaryTarget.ObjectID));
		for( ActionIndex = 0; ActionIndex < TestActions.Length; ++ActionIndex )
		{
			TestAbilityContext = XComGameStateContext_Ability(TestActions[ActionIndex].StateChangeContext);
			if( TestAbilityContext != None && !TestAbilityContext.bSkipAdditionalVisualizationSteps )
			{
				DrivingApplyWeaponDamageToUnit = X2Action_ApplyWeaponDamageToUnit(TestActions[ActionIndex]);				

				for(DamageResultIndex = 0; DamageResultIndex < TargetGameState.DamageResults.Length; ++DamageResultIndex)
				{
					if( TargetGameState.DamageResults[DamageResultIndex].Context != MyAbilityContext )
					{
						// wasn't damaged by this ability usage, so not the record we're looking for
						continue;
					}

					DrivingApplyWeaponDamageToUnit.HitResults.AddItem(MyAbilityContext.ResultContext.HitResult);
					DrivingApplyWeaponDamageToUnit.DamageResults.AddItem(TargetGameState.DamageResults[DamageResultIndex]);
				}
				break;
			}
		}
	}
	
	if ( !bMergedAlready )
	{
		MyAbilityContext.SuperMergeIntoVisualizationTree(BuildTree, VisualizationTree);
	}
}

simulated function TurnUndead_BuildVisualization(XComGameState VisualizeGameState)
{
	local XComGameStateHistory History;
	local XComGameStateContext_Ability Context;
	local StateObjectReference InteractingUnitRef;

	local VisualizationActionMetadata EmptyTrack;
	local VisualizationActionMetadata SourceTrack, ActionMetadata, ZombieTrack;
	local XComGameState_Unit SpawnedUnit, DeadUnit;
	local UnitValue SpawnedUnitValue;
	local X2Effect_PsiPP_TurnUndead TurnUndeadEffect;
	local X2Action ExitCoverAction;
	local int j;
	local name SpawnPsiZombieEffectResult;
	local X2VisualizerInterface TargetVisualizerInterface;

	History = `XCOMHISTORY;

	Context = XComGameStateContext_Ability(VisualizeGameState.GetContext());
	InteractingUnitRef = Context.InputContext.SourceObject;

	//Configure the visualization track for the shooter
	//****************************************************************************************
	SourceTrack = EmptyTrack;
	SourceTrack.StateObject_OldState = History.GetGameStateForObjectID(InteractingUnitRef.ObjectID, eReturnType_Reference, VisualizeGameState.HistoryIndex - 1);
	SourceTrack.StateObject_NewState = VisualizeGameState.GetGameStateForObjectID(InteractingUnitRef.ObjectID);
	SourceTrack.VisualizeActor = History.GetVisualizer(InteractingUnitRef.ObjectID);

	ExitCoverAction = class'X2Action_ExitCover'.static.AddToVisualizationTree(SourceTrack, Context);

	if (Context.InterruptionStatus != eInterruptionStatus_None)
	{
		//Insert markers for the subsequent interrupt to insert into
		class'X2Action'.static.AddInterruptMarkerPair(SourceTrack, Context, ExitCoverAction);
	}

	class'X2Action_Fire'.static.AddToVisualizationTree(SourceTrack, Context);
	class'X2Action_EnterCover'.static.AddToVisualizationTree(SourceTrack, Context);

	// Configure the visualization track for the Lost zombie
	//******************************************************************************************
	InteractingUnitRef = Context.InputContext.PrimaryTarget;
	ActionMetadata = EmptyTrack;
	ActionMetadata.StateObject_OldState = History.GetGameStateForObjectID(InteractingUnitRef.ObjectID, eReturnType_Reference, VisualizeGameState.HistoryIndex - 1);
	ActionMetadata.StateObject_NewState = VisualizeGameState.GetGameStateForObjectID(InteractingUnitRef.ObjectID);
	ActionMetadata.VisualizeActor = History.GetVisualizer(InteractingUnitRef.ObjectID);

	class'X2Action_WaitForAbilityEffect'.static.AddToVisualizationTree(ActionMetadata, Context, false, ActionMetadata.LastActionAdded);

	for( j = 0; j < Context.ResultContext.TargetEffectResults.Effects.Length; ++j )
	{
		TurnUndeadEffect = X2Effect_PsiPP_TurnUndead(Context.ResultContext.TargetEffectResults.Effects[j]);
		SpawnPsiZombieEffectResult = 'AA_UnknownError';

		if( TurnUndeadEffect != none )
		{
			SpawnPsiZombieEffectResult = Context.ResultContext.TargetEffectResults.ApplyResults[j];
		}
		else
		{
			// Target effect visualization
			Context.ResultContext.TargetEffectResults.Effects[j].AddX2ActionsForVisualization(VisualizeGameState, ActionMetadata, Context.ResultContext.TargetEffectResults.ApplyResults[j]);

			// Source effect visualization
			Context.ResultContext.TargetEffectResults.Effects[j].AddX2ActionsForVisualizationSource(VisualizeGameState, SourceTrack, Context.ResultContext.TargetEffectResults.ApplyResults[j]);
		}
	}

	TargetVisualizerInterface = X2VisualizerInterface(ActionMetadata.VisualizeActor);
	if( TargetVisualizerInterface != none )
	{
		//Allow the visualizer to do any custom processing based on the new game state. For example, units will create a death action when they reach 0 HP.
		TargetVisualizerInterface.BuildAbilityEffectsVisualization(VisualizeGameState, ActionMetadata);
	}

	if( SpawnPsiZombieEffectResult == 'AA_Success' )
	{
		DeadUnit = XComGameState_Unit(VisualizeGameState.GetGameStateForObjectID(InteractingUnitRef.ObjectID));
		`assert(DeadUnit != none);
		DeadUnit.GetUnitValue(class'X2Effect_SpawnUnit'.default.SpawnedUnitValueName, SpawnedUnitValue);

		ZombieTrack = EmptyTrack;
		ZombieTrack.StateObject_OldState = History.GetGameStateForObjectID(SpawnedUnitValue.fValue, eReturnType_Reference, VisualizeGameState.HistoryIndex);
		ZombieTrack.StateObject_NewState = ZombieTrack.StateObject_OldState;
		SpawnedUnit = XComGameState_Unit(ZombieTrack.StateObject_NewState);
		`assert(SpawnedUnit != none);
		ZombieTrack.VisualizeActor = History.GetVisualizer(SpawnedUnit.ObjectID);

		TurnUndeadEffect.AddSpawnVisualizationsToTracks(Context, SpawnedUnit, ZombieTrack, DeadUnit, ActionMetadata);
	}
}


// ABILITY NAME : PsiPP_TurnUndead_Corpse
// ABILITY DESC : Reanimate a dead humanoid unit as a zombie under your control, network the zombie
// AP COST : PsiPP_TurnUndead_AP_Cost = 1
// END TURN : PsiPP_TurnUndead_ConsumeAllPoints = false
// COOLDOWN : PsiPP_TurnUndead_Cooldown = 6
// CHARGES : NONE
// DAMAGE : NONE
// VAR : PsiPP_TurnUndead_AP_Cost, PsiPP_TurnUndead_ConsumeAllPoints, PsiPP_TurnUndead_Cooldown
// NOTE : USED ON A CORPSE (SECTOID LIKE), cooldown is shared with the attack version of turn undead, but it is halved
static function X2AbilityTemplate TR_PsiPP_TurnUndead_Corpse()
{
	local X2AbilityTemplate				 Template;
	local X2AbilityCost_ActionPoints	 ActionPointCost;
	local X2AbilityCooldown				 Cooldown;
	local X2Condition_UnitProperty		 UnitPropertyCondition;
	local X2Condition_Visibility		 TargetVisibilityCondition;
	local X2Effect_PsiPP_TurnUndead		 SpawnZombieEffect;
	local X2Condition_UnitValue			 UnitValue;
	local X2Condition_UnitEffects		 ExcludeEffects;
	local X2Condition_UnitType			 UnitTypeCondition;
	local X2Effect_PsiPP_NeuralNetwork	 NetworkEffect;
	local X2Effect_PsiPP_SharedCooldown	 SharedCooldown;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_TurnUndead_Corpse');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CAPTAIN_PRIORITY;
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_sectoid_psireanimate";

	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.Hostility = eHostility_Offensive;

	// Cost of the ability
	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_TurnUndead_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_TurnUndead_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	// Cooldown on the ability
	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_TurnUndead_Cooldown;
	Template.AbilityCooldown = Cooldown;

	SharedCooldown = new class'X2Effect_PsiPP_SharedCooldown';
	SharedCooldown.AbilitiesToSet.AddItem('PsiPP_TurnUndead_Attack');
	SharedCooldown.SetCooldownTo = default.PsiPP_TurnUndead_Cooldown / 2;
	Template.AddShooterEffect(SharedCooldown);

	Template.AbilityTargetStyle = new class'X2AbilityTarget_Single';
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);// Prevent ability from being available when dead
	Template.AddShooterEffectExclusions();

	// Units of these types may not be turned into a zombie
	UnitTypeCondition = new class'X2Condition_UnitType';
	UnitTypeCondition.ExcludeTypes.AddItem('TheLost');
	UnitTypeCondition.ExcludeTypes = default.PsiPP_TurnUndead_ExcludeType;
	Template.AbilityTargetConditions.AddItem(UnitTypeCondition);

	// This ability is only valid if the target has not yet been turned into a zombie
	UnitValue = new class'X2Condition_UnitValue';
	UnitValue.AddCheckValue(class'X2Effect_PsiPP_TurnUndead'.default.TurnedZombieName, 1, eCheck_LessThan);
	Template.AbilityTargetConditions.AddItem(UnitValue);

	// the target's tile must be clear of obstruction. Functionally this is the same as the
	// unburrow condition, but it can't renamed now that we've launched the game
	Template.AbilityTargetConditions.AddItem(new class'X2Condition_ValidUnburrowTile');

	ExcludeEffects = new class'X2Condition_UnitEffects';
	ExcludeEffects.AddExcludeEffect(class'X2Ability_CarryUnit'.default.CarryUnitEffectName, 'AA_UnitIsImmune');
	ExcludeEffects.AddExcludeEffect(class'X2AbilityTemplateManager'.default.BeingCarriedEffectName, 'AA_UnitIsImmune');
	Template.AbilityTargetConditions.AddItem(ExcludeEffects);

	// The unit must be organic, dead, and not an alien
	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = false;
	UnitPropertyCondition.ExcludeAlive = true;
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_TurnUndead_Corpse_ExcludeRobotic;
	UnitPropertyCondition.ExcludeOrganic = false;
	UnitPropertyCondition.ExcludeAlien = true;
	UnitPropertyCondition.ExcludeCivilian = false;
	UnitPropertyCondition.ExcludeCosmetic = true;
	UnitPropertyCondition.ExcludeFriendlyToSource = false;
	UnitPropertyCondition.ExcludeHostileToSource = false;
	UnitPropertyCondition.FailOnNonUnits = true;
	Template.AbilityTargetConditions.AddItem(UnitPropertyCondition);

	// Must be able to see the dead unit to reanimate it
	TargetVisibilityCondition = new class'X2Condition_Visibility';	
	TargetVisibilityCondition.bRequireGameplayVisible = true;
	Template.AbilityTargetConditions.AddItem(TargetVisibilityCondition);

	// Add dead eye to guarantee the reanimation occurs
	Template.AbilityToHitCalc = default.DeadEye;

	// The target will now be turned into a zombie
	SpawnZombieEffect = new class'X2Effect_PsiPP_TurnUndead';
	SpawnZombieEffect.BuildPersistentEffect(1, true);
	Template.AddTargetEffect(SpawnZombieEffect);

	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
	NetworkEffect.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_NeuralNetwork_Name, default.PsiPP_NeuralNetwork_Description, "img:///UILibrary_MZChimeraIcons.Ability_NeuralNetwork", true, , Template.AbilitySourceName);
	NetworkEffect.BuildPersistentEffect(1, true, false, true);
	//NetworkEffect.AddPersistentStatChange(eStat_Will, -default.PsiPP_NeuralNetwork_WillReduction);
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	Template.AddTargetEffect(NetworkEffect);

	Template.bSkipPerkActivationActions = true;
	Template.bSkipPerkActivationActionsSync = false;
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;
	Template.BuildVisualizationFn = TurnUndeadCorpse_BuildVisualization;
	if (default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Sectoid_PsiReanimation";
	}
	Template.CustomFireAnim = 'PsiPP_SelfCast';

//BEGIN AUTOGENERATED CODE: Template Overrides 'PsiReanimation'
	Template.bFrameEvenWhenUnitIsHidden = true;
//END AUTOGENERATED CODE: Template Overrides 'PsiReanimation'

	return Template;
}

simulated function TurnUndeadCorpse_BuildVisualization(XComGameState VisualizeGameState)
{
	local XComGameStateHistory History;
	local XComGameStateContext_Ability Context;
	local StateObjectReference InteractingUnitRef;
	local X2Action_PlayAnimation AnimationAction;

	local VisualizationActionMetadata EmptyTrack;
	local VisualizationActionMetadata ActionMetadata, ZombieTrack, DeadUnitTrack;
	local XComGameState_Unit SpawnedUnit, DeadUnit, CasterUnit;
	local UnitValue SpawnedUnitValue;
	local X2Effect_PsiPP_TurnUndead SpawnZombieEffect;
	local X2Action_TimedWait ReanimateTimedWaitAction;

	History = `XCOMHISTORY;

	Context = XComGameStateContext_Ability(VisualizeGameState.GetContext());
	InteractingUnitRef = Context.InputContext.SourceObject;

	ActionMetadata = EmptyTrack;
	ActionMetadata.StateObject_OldState = History.GetGameStateForObjectID(InteractingUnitRef.ObjectID, eReturnType_Reference, VisualizeGameState.HistoryIndex - 1);
	ActionMetadata.StateObject_NewState = VisualizeGameState.GetGameStateForObjectID(InteractingUnitRef.ObjectID);
	ActionMetadata.VisualizeActor = History.GetVisualizer(InteractingUnitRef.ObjectID);

	CasterUnit = XComGameState_Unit(ActionMetadata.StateObject_NewState);

	if( CasterUnit != none )
	{
		DeadUnitTrack.StateObject_OldState = History.GetGameStateForObjectID(Context.InputContext.PrimaryTarget.ObjectID, eReturnType_Reference, VisualizeGameState.HistoryIndex);
		DeadUnitTrack.StateObject_NewState = DeadUnitTrack.StateObject_OldState;
		DeadUnit = XComGameState_Unit(VisualizeGameState.GetGameStateForObjectID(Context.InputContext.PrimaryTarget.ObjectID));
		`assert(DeadUnit != none);
		DeadUnitTrack.VisualizeActor = History.GetVisualizer(DeadUnit.ObjectID);

		DeadUnit.GetUnitValue(class'X2Effect_SpawnUnit'.default.SpawnedUnitValueName, SpawnedUnitValue);

		ZombieTrack = EmptyTrack;
		ZombieTrack.StateObject_OldState = History.GetGameStateForObjectID(SpawnedUnitValue.fValue, eReturnType_Reference, VisualizeGameState.HistoryIndex);
		ZombieTrack.StateObject_NewState = ZombieTrack.StateObject_OldState;
		SpawnedUnit = XComGameState_Unit(ZombieTrack.StateObject_NewState);
		`assert(SpawnedUnit != none);
		ZombieTrack.VisualizeActor = History.GetVisualizer(SpawnedUnit.ObjectID);

		SpawnZombieEffect = X2Effect_PsiPP_TurnUndead(Context.ResultContext.TargetEffectResults.Effects[0]);
		if( SpawnZombieEffect == none )
		{
			`RedScreenOnce("TurnUndeadCorpse_BuildVisualization: Missing X2Effect_PsiPP_TurnUndead");
			return;
		}

		class'X2Action_ExitCover'.static.AddToVisualizationTree(ActionMetadata, Context, false, ActionMetadata.LastActionAdded);
		class'X2Action_AbilityPerkStart'.static.AddToVisualizationTree(ActionMetadata, Context, false, ActionMetadata.LastActionAdded);

		ReanimateTimedWaitAction = X2Action_TimedWait(class'X2Action_TimedWait'.static.AddToVisualizationTree(DeadUnitTrack, Context));
		ReanimateTimedWaitAction.DelayTimeSec = class'X2Ability_Sectoid'.default.SECTOID_REANIMATION_ZOMBIE_RISE_DELAY;

		SpawnZombieEffect.AddSpawnVisualizationsToTracks(Context, SpawnedUnit, ZombieTrack, DeadUnit, DeadUnitTrack);

		AnimationAction = X2Action_PlayAnimation(class'X2Action_PlayAnimation'.static.AddToVisualizationTree(ActionMetadata, Context, false, ActionMetadata.LastActionAdded));
		AnimationAction.Params.AnimName = 'HL_Psi_ReAnimate';

		class'X2Action_AbilityPerkEnd'.static.AddToVisualizationTree(ActionMetadata, Context, false, ActionMetadata.LastActionAdded);
		class'X2Action_EnterCover'.static.AddToVisualizationTree(ActionMetadata, Context, false, ActionMetadata.LastActionAdded);
	}
}

static function X2AbilityTemplate TR_PsiPP_ReleaseZombie()
{
	local X2AbilityTemplate				Template;
	local X2AbilityCost_ActionPoints    ActionPointCost;
	local X2Effect_RemoveEffects		PerkEffect;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_ReleaseZombie');

	// Icon Properties
	Template.DisplayTargetHitChance = false;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.IconImage = "img:///UILibrary_XPACK_Common.PerkIcons.UIPerk_deathshead";
	Template.ShotHUDPriority = 10000;
	Template.Hostility = eHostility_Neutral;
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	
	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = 1;
	ActionPointCost.bFreeCost = true;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Template.AbilityToHitCalc = default.DeadEye;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);

	PerkEffect = new class'X2Effect_RemoveEffects';
	PerkEffect.EffectNamesToRemove.AddItem(class'X2Ability_Sectoid'.default.SireZombieLinkName);
	Template.AddTargetEffect(PerkEffect);

	Template.AbilityTargetStyle = default.SelfTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	Template.bShowActivation = true;
	Template.bSkipFireAction = true;
		
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;

	return Template;
}


static function X2AbilityTemplate TR_PsiPP_MindControl()
{
	local X2AbilityTemplate                    Template;
	local X2AbilityCost_ActionPoints           ActionPointCost;
	local X2AbilityToHitCalc_PsiPP_MindControl StatContest;
	local X2Condition_UnitProperty             UnitPropertyCondition;
	local X2Effect_MindControl                 MindControlEffect;
	local X2Effect_PsiPP_GrantMoveActionPoint  MoveActionPointEffect;
	local X2Effect_PersistentStatChange        MindControlFailedDebuffEffect;
	local X2Effect_StunRecover			       StunRecoverEffect;
	local X2Condition_UnitEffects              EffectCondition;
	local X2Condition_UnitEffects              MindControlAppliedCondition;
	local X2Condition_UnitEffects              MindControlFailedCondition;
	local X2AbilityCooldown                    Cooldown;
	local X2Condition_UnitImmunities	       UnitImmunityCondition;
	local X2Effect_PsiPP_NeuralNetwork         NetworkEffect;
	local X2Condition_UnitType				   UnitTypeCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_MindControl');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CAPTAIN_PRIORITY;

	Template.IconImage = "img:///UILibrary_MZChimeraIcons.Ability_Compel";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.Hostility = eHostility_Offensive;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_MindControl_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_MindControl_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_MindControl_Cooldown;
	Cooldown.bDoNotApplyOnHit = false;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	StatContest = new class'X2AbilityToHitCalc_PsiPP_MindControl';
	Template.AbilityToHitCalc = StatContest;

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeFriendlyToSource = true;
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_MindControl_ExcludeRobotic;
	UnitPropertyCondition.FailOnNonUnits = true;
	Template.AbilityTargetConditions.AddItem(UnitPropertyCondition);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	UnitTypeCondition = new class'X2Condition_UnitType';
	UnitTypeCondition.ExcludeTypes.AddItem('TheLost');
	Template.AbilityTargetConditions.AddItem(UnitTypeCondition);

	// Chance is ((Psion's Psi + Psion's Will) *2) / (Enemy's Will/10)) - (Enemy's Psi/5).
	// If successful, the Mind Controlled unit immediately gets a Move-Only action
	// and then stays on XCOM's side for 3 turns, getting it's normal amount of actions.
	// Control is only lost if the Psion dies or is knocked Unconcious.
	// If it fails, the mental strain of resisting the Psion applies -20 Dodge, -20 Will and -10 Aim
	// for 1.5 turns (loses the debuff at the start of it's next turn).
	// Costs 1 action, ends the turn if used with 2. 6 turn cooldown.
	// Networks the enemy regardless of if it controls or not.

	EffectCondition = new class'X2Condition_UnitEffects';
	EffectCondition.AddExcludeEffect(class'X2Effect_MindControl'.default.EffectName, 'AA_UnitIsMindControlled');
	Template.AbilityTargetConditions.AddItem(EffectCondition);

	UnitImmunityCondition = new class'X2Condition_UnitImmunities';
	UnitImmunityCondition.AddExcludeDamageType('Mental');
	UnitImmunityCondition.bOnlyOnCharacterTemplate = false;
	Template.AbilityTargetConditions.AddItem(UnitImmunityCondition);

	//  mind control target
	MindControlEffect = class'X2StatusEffects'.static.CreateMindControlStatusEffect(3, false, false, 0.0f);
	MindControlEffect.bRemoveWhenSourceDies = false;
	Template.AddTargetEffect(MindControlEffect);

	MindControlAppliedCondition = new class'X2Condition_UnitEffects';
	MindControlAppliedCondition.AddRequireEffect(class'X2Effect_MindControl'.default.EffectName, 'AA_MissingRequiredEffect');

	MoveActionPointEffect = new class'X2Effect_PsiPP_GrantMoveActionPoint';
	MoveActionPointEffect.AmountOfMovePointsGranted = default.PsiPP_MindControl_AmountMoveActionPointsGranted;
	MoveActionPointEffect.TargetConditions.AddItem(MindControlAppliedCondition);
	Template.AddTargetEffect(MoveActionPointEffect);

	MindControlFailedCondition = new class'X2Condition_UnitEffects';
	MindControlFailedCondition.AddExcludeEffect(class'X2Effect_MindControl'.default.EffectName, 'AA_UnitIsMindControlled');

	MindControlFailedDebuffEffect = new class'X2Effect_PersistentStatChange';
	MindControlFailedDebuffEffect.EffectName = 'PsiPP_MindControlFailedDebuff';
	MindControlFailedDebuffEffect.DuplicateResponse = eDupe_Refresh;
	MindControlFailedDebuffEffect.BuildPersistentEffect(1, false, false, false, eGameRule_PlayerTurnBegin);
	MindControlFailedDebuffEffect.bApplyOnHit = false;
	MindControlFailedDebuffEffect.bApplyOnMiss = true;
	MindControlFailedDebuffEffect.SetDisplayInfo(ePerkBuff_Penalty, default.PsiPP_MindControlFailedDebuff_Name, default.PsiPP_MindControlFailedDebuff_Description, Template.IconImage,,, Template.AbilitySourceName);

	MindControlFailedDebuffEffect.AddPersistentStatChange(eStat_Dodge, -default.PsiPP_MindControlFailedDebuff_Dodge); // 20
	MindControlFailedDebuffEffect.AddPersistentStatChange(eStat_Will, -default.PsiPP_MindControlFailedDebuff_Will); // 20
	MindControlFailedDebuffEffect.AddPersistentStatChange(eStat_Offense, -default.PsiPP_MindControlFailedDebuff_Offense); // 10
	MindControlFailedDebuffEffect.TargetConditions.AddItem(MindControlFailedCondition);
	Template.AddTargetEffect(MindControlFailedDebuffEffect);

	StunRecoverEffect = class'X2StatusEffects'.static.CreateStunRecoverEffect();
	Template.AddTargetEffect(StunRecoverEffect);

	Template.AddTargetEffect(class'X2StatusEffects'.static.CreateMindControlRemoveEffects());

	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.DisplayTargetHitChance = true;

	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
	NetworkEffect.SetDisplayInfo(ePerkBuff_Penalty, default.PsiPP_NeuralNetwork_Name, default.PsiPP_NeuralNetwork_Description, "img:///UILibrary_MZChimeraIcons.Ability_NeuralNetwork", true, , Template.AbilitySourceName);
	NetworkEffect.BuildPersistentEffect(1, true, false, true);
	NetworkEffect.AddPersistentStatChange(eStat_Will, -default.PsiPP_NeuralNetwork_WillReduction);
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	Template.AddTargetEffect(NetworkEffect);

	Template.ActivationSpeech = 'Domination';
	Template.SourceMissSpeech = 'SoldierFailsControl';

	Template.CustomFireAnim = 'PsiPP_MindControl';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;
	if (default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}
//BEGIN AUTOGENERATED CODE: Template Overrides 'Domination'
	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";
//END AUTOGENERATED CODE: Template Overrides 'Domination'

	return Template;
}

static function X2AbilityTemplate TR_PsiPP_Stasis()
{
	local X2AbilityTemplate 				Template;
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2Effect_Stasis                   StasisEffect;
	local X2AbilityCooldown                 Cooldown;
	local X2Effect_RemoveEffects            RemoveEffects;
	local X2Condition_UnitProperty          UnitPropertyCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Stasis');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CAPTAIN_PRIORITY;

	Template.Hostility = eHostility_Offensive;
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_stasis";
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_Stasis_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_Stasis_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_Stasis_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeFriendlyToSource = false;
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_Stasis_ExcludeRobotic;
	UnitPropertyCondition.FailOnNonUnits = true;
	Template.AbilityTargetConditions.AddItem(UnitPropertyCondition);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	RemoveEffects = new class'X2Effect_RemoveEffects';
	RemoveEffects.EffectNamesToRemove.AddItem(class'X2Ability_Viper'.default.BindSustainedEffectName);
	Template.AddTargetEffect(RemoveEffects);

	StasisEffect = new class'X2Effect_Stasis';
	StasisEffect.BuildPersistentEffect(default.PsiPP_Stasis_Duration, false, false, false, eGameRule_PlayerTurnBegin);
	StasisEffect.bUseSourcePlayerState = true;
	StasisEffect.bRemoveWhenTargetDies = true;          //  probably shouldn't be possible for them to die while in stasis, but just in case
	StasisEffect.SetDisplayInfo(ePerkBuff_Penalty, Template.LocFriendlyName, Template.GetMyHelpText(), Template.IconImage);
	Template.AddTargetEffect(StasisEffect);

	Template.AbilityTargetStyle = default.SingleTargetWithSelf;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
		
	Template.bShowActivation = true;
	Template.CustomFireAnim = 'PsiPP_SelfCast';
	Template.ActivationSpeech = 'NullShield';

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = class'X2Ability_PsiOperativeAbilitySet'.static.Stasis_BuildVisualization;
	if (default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}

	return Template;
}

//? ----------------------------------------------------
//? ---------------- MAJOR ABILITIES -------------------
//? ----------------------------------------------------

// ABILITY NAME : PsiPP_SoulScorch
// ABILITY DESC : Soulburn can bounce to nearby enemies
// AP COST : NONE (PASSIVE)
// END TURN : NONE (PASSIVE)
// COOLDOWN : NONE (PASSIVE)
// CHARGES : NONE (PASSIVE)
// DAMAGE : NONE (PASSIVE)
// VAR : NONE (PASSIVE)
// NOTE : NONE (PASSIVE)
static function X2AbilityTemplate TR_PsiPP_SoulScorch()
{
	local X2AbilityTemplate							Template;
	local X2Effect_ApplyWeaponDamage				WeaponDamageEffect;
	local X2Condition_UnitImmunities				UnitImmunityCondition;
	local X2AbilityMultiTarget_TR_PsiPP_SoulScorch	RadiusMultiTarget;
	local X2AbilityCost_ActionPoints        		ActionPointCost;
	local X2AbilityCooldown							Cooldown;
	local X2Condition_UnitProperty					UnitPropertyCondition;
	local X2Condition_UnitType						UnitTypeCondition;
	local X2Effect_PsiPP_NeuralNetwork				NetworkEffect;
	local X2Effect_DisableWeapon					DisableWeapon;
	local X2Condition_UnitEffects					ExcludeEffectsCondition;
	local X2Effect_Burning							BurningEffect;
	local WeaponDamageValue                  		SoulScorchDamageCV;
	local WeaponDamageValue                  		SoulScorchDamageMG;
	local WeaponDamageValue                  		SoulScorchDamageBM;
	local X2Condition_AbilityProperty				OverHeatCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_SoulScorch');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_SQUADDIE_PRIORITY;

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_sectoid_mindspin";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.Hostility = eHostility_Offensive;
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;

	Template.OverrideAbilities.AddItem('PsiPP_Soulburn');
    Template.bFriendlyFireWarning = false;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_Soulburn_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_Soulburn_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_Soulburn_Cooldown;
	Template.AbilityCooldown = Cooldown;

	WeaponDamageEffect = new class'X2Effect_ApplyWeaponDamage';
	WeaponDamageEffect.bIgnoreBaseDamage = true;
	WeaponDamageEffect.DamageTag = 'Fire';
	Template.AddTargetEffect(WeaponDamageEffect);

	UnitImmunityCondition = new class'X2Condition_UnitImmunities';
	UnitImmunityCondition.AddExcludeDamageType('Fire');
	UnitImmunityCondition.bOnlyOnCharacterTemplate=false;
	Template.AbilityTargetConditions.AddItem(UnitImmunityCondition);

	Template.AbilityMultiTargetConditions.AddItem( default.LivingTargetUnitOnlyProperty );

	RadiusMultiTarget = new class'X2AbilityMultiTarget_TR_PsiPP_SoulScorch';
	RadiusMultiTarget.fTargetRadius = default.PsiPP_SoulScorch_Radius;
	RadiusMultiTarget.bIgnoreBlockingCover = true;
	Template.AbilityMultiTargetStyle = RadiusMultiTarget;

	Template.AbilityToHitCalc = default.DeadEye;

	SoulScorchDamageCV = default.PsiPP_SoulBurn_Damage_CV;
	SoulScorchDamageMG = default.PsiPP_SoulBurn_Damage_MG;
	SoulScorchDamageBM = default.PsiPP_SoulBurn_Damage_BM;

	AddPsiAmpTieredDamageEffects(
		Template,
		SoulScorchDamageCV,
		SoulScorchDamageMG,
		SoulScorchDamageBM,
		false,
		true,
		true,
		default.PsiPP_SoulBurn_BypassSustain);

	AddPsiAmpTieredSoulScorchFalloffDamageEffects(
		Template,
		SoulScorchDamageCV,
		SoulScorchDamageMG,
		SoulScorchDamageBM,
		true,
		true,
		true,
		default.PsiPP_SoulBurn_BypassSustain);

	Template.AbilityToHitOwnerOnMissCalc = Template.AbilityToHitCalc;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();
	
	Template.AbilityTargetConditions.AddItem(default.LivingHostileUnitOnlyProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);
	
	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.Hostility = eHostility_Offensive;

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeFriendlyToSource = true;
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_SoulBurn_ExcludeRobotic;
	UnitPropertyCondition.FailOnNonUnits = true;
	Template.AbilityTargetConditions.AddItem(UnitPropertyCondition);
	Template.AbilityMultiTargetConditions.AddItem(UnitPropertyCondition);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	UnitTypeCondition = new class'X2Condition_UnitType';
	UnitTypeCondition.ExcludeTypes.AddItem('TheLost');
	Template.AbilityTargetConditions.AddItem(UnitTypeCondition);
	Template.AbilityMultiTargetConditions.AddItem(UnitTypeCondition);

	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.DisplayTargetHitChance = true;

	BurningEffect = class'X2StatusEffects'.static.CreateBurningStatusEffect(default.PsiPP_SoulBurn_BurnDamage, default.PsiPP_SoulBurn_BurnDamage_Spread);
	BurningEffect.bRemoveWhenSourceDies = false;
	Template.AddTargetEffect(BurningEffect);
	Template.AddMultiTargetEffect(BurningEffect);

	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
	NetworkEffect.SetDisplayInfo(ePerkBuff_Penalty, default.PsiPP_NeuralNetwork_Name, default.PsiPP_NeuralNetwork_Description, "img:///UILibrary_MZChimeraIcons.Ability_NeuralNetwork", true, , Template.AbilitySourceName);
	NetworkEffect.BuildPersistentEffect(1, true, false, true);
	NetworkEffect.AddPersistentStatChange(eStat_Will, -default.PsiPP_NeuralNetwork_WillReduction);
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;

	ExcludeEffectsCondition = new class'X2Condition_UnitEffects';
	ExcludeEffectsCondition.AddExcludeEffect(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName, 'AA_DuplicateEffectIgnored');
	NetworkEffect.TargetConditions.AddItem(ExcludeEffectsCondition);
	Template.AddTargetEffect(NetworkEffect);
	Template.AddMultiTargetEffect(NetworkEffect);

	DisableWeapon = new class'X2Effect_DisableWeapon';
	DisableWeapon.TargetConditions.AddItem(default.LivingTargetUnitOnlyProperty);
	Template.AddTargetEffect(DisableWeapon);
	Template.AddMultiTargetEffect(DisableWeapon);

	OverHeatCondition = new class'X2Condition_AbilityProperty';
	OverHeatCondition.OwnerHasSoldierAbilities.AddItem('PsiPP_OverHeat');
	DisableWeapon.TargetConditions.AddItem(OverHeatCondition);

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_ProjectileHigh';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;
	if (default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}
	Template.DamagePreviewFn = PsiPP_SoulScorch_DamagePreview;
	Template.ActivationSpeech = 'Insanity';
	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";

	return Template;
}

function bool PsiPP_SoulScorch_DamagePreview(XComGameState_Ability AbilityState, StateObjectReference TargetRef, out WeaponDamageValue MinDamagePreview, out WeaponDamageValue MaxDamagePreview, out int AllowsShield)
{
	local XComGameStateHistory History;
	local XComGameState_Unit UnitState;
	local XComGameState_Item SecondaryWeaponState;
	local X2WeaponTemplate WeaponTemplate;
	local WeaponDamageValue TierDamage;

	History = `XCOMHISTORY;
	UnitState = XComGameState_Unit(History.GetGameStateForObjectID(AbilityState.OwnerStateObject.ObjectID));
	if (UnitState == none)
	{
		return false;
	}

	SecondaryWeaponState = UnitState.GetItemInSlot(eInvSlot_SecondaryWeapon);
	if (SecondaryWeaponState == none)
	{
		return false;
	}

	WeaponTemplate = X2WeaponTemplate(SecondaryWeaponState.GetMyTemplate());
	if (WeaponTemplate == none)
	{
		return false;
	}

	if (WeaponTemplate.WeaponTech == 'beam')
	{
		TierDamage = default.PsiPP_SoulBurn_Damage_BM;
	}
	else if (WeaponTemplate.WeaponTech == 'magnetic')
	{
		TierDamage = default.PsiPP_SoulBurn_Damage_MG;
	}
	else
	{
		TierDamage = default.PsiPP_SoulBurn_Damage_CV;
	}

	MinDamagePreview = TierDamage;
	MinDamagePreview.Spread = 0;

	MaxDamagePreview = TierDamage;
	if (TierDamage.Spread > 0)
	{
		MaxDamagePreview.Damage = TierDamage.Damage + TierDamage.Spread;
	}
	MaxDamagePreview.Spread = 0;
	ApplyProficiencyTier2PreviewBonus(AbilityState, MinDamagePreview, MaxDamagePreview);

	AllowsShield = 0;
	return true;
}

// ABILITY NAME : PsiPP_MassHysteria
// ABILITY DESC : Void Call is now an area of effect attack
// AP COST : NONE (PASSIVE)
// END TURN : NONE (PASSIVE)
// COOLDOWN : NONE (PASSIVE)
// CHARGES : NONE (PASSIVE)
// DAMAGE : NONE (PASSIVE)
// VAR : NONE (PASSIVE)
// NOTE : NONE (PASSIVE)
static function X2AbilityTemplate TR_PsiPP_MassHysteria()
{
	local X2AbilityTemplate                  Template;
	local X2AbilityCost_ActionPoints         ActionPointCost;
	local X2AbilityToHitCalc_PsiPP_VoidCall  StatContest;
	local X2AbilityCooldown                  Cooldown;
	local X2Condition_UnitProperty           UnitPropertyCondition;
	local X2Condition_UnitImmunities	     UnitImmunityCondition;
	local X2AbilityMultiTarget_TR_PsiPP_SoulScorch RadiusMultiTarget;
	local X2Effect_PersistentStatChange      DisorientedEffect;
	local X2Effect_Stunned                   StunEffect;
	local X2Effect_Panicked                  PanicEffect;
	local X2Effect_PsiPP_NeuralInhibition    NeuralInhibitionEffect;
	local X2Effect_PsiPP_NeuralNetwork       NetworkEffect;
	local X2Condition_UnitEffects            ExcludeEffectsCondition;
	local X2Condition_UnitType				 UnitTypeCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_MassHysteria');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_SQUADDIE_PRIORITY;

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_sectoid_mindspin";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.Hostility = eHostility_Offensive;
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.bFriendlyFireWarning = false;

	Template.OverrideAbilities.AddItem('PsiPP_VoidCall');

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_VoidCall_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_VoidCall_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_VoidCall_Cooldown;
	Template.AbilityCooldown = Cooldown;

	StatContest = new class'X2AbilityToHitCalc_PsiPP_VoidCall';
	Template.AbilityToHitCalc = StatContest;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeFriendlyToSource = true;
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_VoidCall_ExcludeRobotic;
	UnitPropertyCondition.FailOnNonUnits = true;
	Template.AbilityTargetConditions.AddItem(UnitPropertyCondition);
	Template.AbilityMultiTargetConditions.AddItem(UnitPropertyCondition);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	UnitTypeCondition = new class'X2Condition_UnitType';
	UnitTypeCondition.ExcludeTypes.AddItem('TheLost');
	Template.AbilityTargetConditions.AddItem(UnitTypeCondition);
	Template.AbilityMultiTargetConditions.AddItem(UnitTypeCondition);

	UnitImmunityCondition = new class'X2Condition_UnitImmunities';
	UnitImmunityCondition.AddExcludeDamageType('Mental');
	UnitImmunityCondition.bOnlyOnCharacterTemplate = false;
	Template.AbilityTargetConditions.AddItem(UnitImmunityCondition);
	Template.AbilityMultiTargetConditions.AddItem(UnitImmunityCondition);

	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.DisplayTargetHitChance = true;

	RadiusMultiTarget = new class'X2AbilityMultiTarget_TR_PsiPP_SoulScorch';
	RadiusMultiTarget.fTargetRadius = default.PsiPP_MassHysteria_Radius;
	RadiusMultiTarget.bIgnoreBlockingCover = true;
	Template.AbilityMultiTargetStyle = RadiusMultiTarget;

	DisorientedEffect = class'X2StatusEffects'.static.CreateDisorientedStatusEffect();
	DisorientedEffect.iNumTurns = default.PsiPP_VoidCall_Desorient_NumTurns;
	DisorientedEffect.DamageTypes.AddItem('Psi');
	Template.AddTargetEffect(DisorientedEffect);
	Template.AddMultiTargetEffect(DisorientedEffect);

	StunEffect = class'X2StatusEffects'.static.CreateStunnedStatusEffect(2, default.PsiPP_VoidCall_Stun_NumTurns);
	StunEffect.bRemoveWhenSourceDies = false;
	StunEffect.ApplyChanceFn = TR_PsiPP_VoidCall_StunChance;
	Template.AddTargetEffect(StunEffect);
	Template.AddMultiTargetEffect(StunEffect);

	PanicEffect = class'X2StatusEffects'.static.CreatePanickedStatusEffect();
	PanicEffect.ApplyChanceFn = TR_PsiPP_VoidCall_PanicChance;
	Template.AddTargetEffect(PanicEffect);
	Template.AddMultiTargetEffect(PanicEffect);

	NeuralInhibitionEffect = new class'X2Effect_PsiPP_NeuralInhibition';
	NeuralInhibitionEffect.BuildPersistentEffect(1, false, false, false, eGameRule_PlayerTurnEnd);
	NeuralInhibitionEffect.ApplyChanceFn = NeuralInhibitionEffect.NeuralInhibition_ApplyChance;
	NeuralInhibitionEffect.NeuralInhibitionCooldownTurns = 2;
	Template.AddTargetEffect(NeuralInhibitionEffect);
	Template.AddMultiTargetEffect(NeuralInhibitionEffect);

	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
	NetworkEffect.SetDisplayInfo(ePerkBuff_Penalty, default.PsiPP_NeuralNetwork_Name, default.PsiPP_NeuralNetwork_Description, "img:///UILibrary_MZChimeraIcons.Ability_NeuralNetwork", true, , Template.AbilitySourceName);
	NetworkEffect.BuildPersistentEffect(1, true, false, true);
	NetworkEffect.AddPersistentStatChange(eStat_Will, -default.PsiPP_NeuralNetwork_WillReduction);
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	ExcludeEffectsCondition = new class'X2Condition_UnitEffects';
	ExcludeEffectsCondition.AddExcludeEffect(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName, 'AA_DuplicateEffectIgnored');
	NetworkEffect.TargetConditions.AddItem(ExcludeEffectsCondition);
	Template.AddTargetEffect(NetworkEffect);
	Template.AddMultiTargetEffect(NetworkEffect);

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_ProjectileHigh';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;
	if (default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}
	Template.TargetingMethod = class'X2TargetingMethod_PsiPP_MassHysteria';
	Template.ActivationSpeech = 'Insanity';
	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";

	return Template;
}


// ABILITY NAME : PsiPP_HiveMind
// ABILITY DESC : The larger the Network, the greater the Mind Merge bonuses
// AP COST : NONE (PASSIVE)
// END TURN : NONE (PASSIVE)
// COOLDOWN : NONE (PASSIVE)
// CHARGES : NONE (PASSIVE)
// DAMAGE : NONE (PASSIVE)
// VAR : NONE (PASSIVE)
// NOTE : NONE (PASSIVE)
static function X2AbilityTemplate TR_PsiPP_HiveMind()
{
	local X2AbilityTemplate				Template;

	Template = PurePassive('PsiPP_HiveMind', "img:///UILibrary_XPACK_Common.PerkIcons.UIPerk_spectralarmy",,'eAbilitySource_Psionic');

	return Template;
}

//? ----------------------------------------------------
//? -------------- COLONEL ABILITIES -------------------
//? ----------------------------------------------------

// ABILITY NAME : PsiPP_PowerOfMany
// ABILITY DESC : Deal 4 damage + repeat cast per Networked unit, then stun self
static function X2AbilityTemplate TR_PsiPP_PowerOfMany()
{
	local X2AbilityTemplate					Template;
	local X2AbilityCost_ActionPoints		ActionPointCost;
	local X2AbilityCharges					Charges;
	local X2AbilityCost_Charges				ChargeCost;
	local X2AbilityCooldown					Cooldown;
	local X2Effect_ApplyWeaponDamage		PowerDamageEffect;
	local X2AbilityMultiTarget_PowerOfMany	BurstFireMultiTarget;
	local X2Effect_PsiPP_PowerOfManyBurst	PowerOfManyBurstEffect;
	
	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_PowerOfMany');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_COLONEL_PRIORITY;

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_gatekeeper_deathexplosion";

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_PowerOfMany_AP_Cost;
	if (default.PsiPP_PowerOfMany_AP_Cost <= 0) {
		ActionPointCost.bFreeCost = true;
	}
	ActionPointCost.bConsumeAllPoints = default.PsiPP_PowerOfMany_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Charges = new class'X2AbilityCharges';
	Charges.InitialCharges = default.PsiPP_PowerOfMany_NumOfCharge;
	Template.AbilityCharges = Charges;

	ChargeCost = new class'X2AbilityCost_Charges';
	ChargeCost.NumCharges = 1;
	Template.AbilityCosts.AddItem(ChargeCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_PowerOfMany_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	BurstFireMultiTarget = new class'X2AbilityMultiTarget_PowerOfMany';
	Template.AbilityMultiTargetStyle = BurstFireMultiTarget;

	PowerOfManyBurstEffect = new class'X2Effect_PsiPP_PowerOfManyBurst';
	PowerOfManyBurstEffect.BuildPersistentEffect(1, false, true, false, eGameRule_PlayerTurnEnd);
	PowerOfManyBurstEffect.DuplicateResponse = eDupe_Refresh;
	Template.AddShooterEffect(PowerOfManyBurstEffect);

	PowerDamageEffect = new class'X2Effect_ApplyWeaponDamage';
	PowerDamageEffect.EffectDamageValue = default.PsiPP_PowerOfMany_Damage;
	PowerDamageEffect.bBypassShields = true;
	PowerDamageEffect.bIgnoreArmor = true;
	PowerDamageEffect.bBypassSustainEffects = default.PsiPP_PowerOfMany_BypassSustain;
	Template.AddTargetEffect(PowerDamageEffect);
	Template.AddMultiTargetEffect(PowerDamageEffect);

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	Template.AbilityTargetConditions.AddItem(default.LivingHostileUnitOnlyProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	Template.AddTargetEffect(class'X2Ability_GrenadierAbilitySet'.static.HoloTargetEffect());
	Template.AssociatedPassives.AddItem('HoloTargeting');
	Template.AddTargetEffect(class'X2Ability_GrenadierAbilitySet'.static.ShredderDamageEffect());
	Template.bAllowAmmoEffects = true;
	Template.bAllowBonusWeaponEffects = true;

	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;
	Template.SuperConcealmentLoss = 0;
	Template.DamagePreviewFn = PsiPP_PowerOfMany_DamagePreview;
	Template.DefaultSourceItemSlot = eInvSlot_SecondaryWeapon;

	Template.ActivationSpeech = 'Banish';
	//Template.CustomFireAnim = 'PsiPP_ProjectileMedium';

	return Template;
}

function bool PsiPP_PowerOfMany_DamagePreview(XComGameState_Ability AbilityState, StateObjectReference TargetRef, out WeaponDamageValue MinDamagePreview, out WeaponDamageValue MaxDamagePreview, out int AllowsShield)
{
	local WeaponDamageValue BaseDamage;
	local int NumExtraShots;
	local int TotalMultiplier;
	local int Tier2PreviewBonus;
	local int TotalTier2Bonus;

	BaseDamage = default.PsiPP_PowerOfMany_Damage;
	NumExtraShots = class'X2Effect_PsiPP_PowerOfManyBurst'.static.GetNumExtraShots(AbilityState.OwnerStateObject);
	`log("PowerOfMany_DamagePreview : NumExtraShots: " $ NumExtraShots, default.EnableLog, 'PsiPP_PsiSpecialist');

	// Total multiplier = 1 primary shot + NumExtraShots
	TotalMultiplier = 1 + NumExtraShots;
	Tier2PreviewBonus = GetProficiencyTier2PreviewBonus(AbilityState);
	TotalTier2Bonus = Tier2PreviewBonus * TotalMultiplier;

	`log("PowerOfMany_DamagePreview : TotalMultiplier: " $ TotalMultiplier, default.EnableLog, 'PsiPP_PsiSpecialist');
	`log("PowerOfMany_DamagePreview : TotalTier2Bonus: " $ TotalTier2Bonus, default.EnableLog, 'PsiPP_PsiSpecialist');

	MinDamagePreview = BaseDamage;
	MinDamagePreview.Damage = (BaseDamage.Damage * TotalMultiplier) + TotalTier2Bonus;
	MinDamagePreview.Spread = 0;

	MaxDamagePreview = BaseDamage;
	if (BaseDamage.Spread > 0)
	{
		MaxDamagePreview.Damage = (BaseDamage.Damage + BaseDamage.Spread) * TotalMultiplier;
	}
	else
	{
		MaxDamagePreview.Damage = BaseDamage.Damage * TotalMultiplier;
	}
	MaxDamagePreview.Damage += TotalTier2Bonus;
	MaxDamagePreview.Spread = 0;

	AllowsShield = 0;
	return true;
}


// ABILITY NAME : PsiPP_EmbraceVoid
// ABILITY DESC : Reset psi cooldowns, next psi free, psi abilities not turn-ending this turn, then stun at next player turn
static function X2AbilityTemplate TR_PsiPP_EmbraceVoid()
{
	local X2AbilityTemplate                     Template;
	local X2AbilityCooldown                     Cooldown;
	local X2AbilityCost_ActionPoints            ActionPointCost;
	local X2AbilityCharges                      Charges;
	local X2AbilityCost_Charges                 ChargeCost;
	local X2Effect_PsiPP_CooldownReset          CooldownResetEffect;
	local X2Effect_PsiPP_CostRefund             NextPsiFreeEffect;
	local X2Effect_GrantActionPoints            EmergencyActionPoints;
	local X2Effect_PsiPP_NoTurnEndingForPsi     NoTurnEndingEffect;
	local X2Effect_PsiPP_SetUnitValue           SetPendingEndTurnStun;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_EmbraceVoid');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_COLONEL_PRIORITY;

	Template.IconImage = "img:///UILibrary_MZChimeraIcons.Ability_Levitation";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.Hostility = eHostility_Neutral;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_EmbraceVoid_AP_Cost;
	if (default.PsiPP_EmbraceVoid_AP_Cost <= 0) {
		ActionPointCost.bFreeCost = true;
	}
	ActionPointCost.bConsumeAllPoints = default.PsiPP_EmbraceVoid_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_EmbraceVoid_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Charges = new class'X2AbilityCharges';
	Charges.InitialCharges = default.PsiPP_EmbraceVoid_NumOfCharge;
	Template.AbilityCharges = Charges;

	ChargeCost = new class'X2AbilityCost_Charges';
	ChargeCost.NumCharges = 1;
	Template.AbilityCosts.AddItem(ChargeCost);

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SelfTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	CooldownResetEffect = new class'X2Effect_PsiPP_CooldownReset';
	CooldownResetEffect.BuildPersistentEffect(1, false, true, false, eGameRule_PlayerTurnEnd);
	Template.AddShooterEffect(CooldownResetEffect);

	NextPsiFreeEffect = new class'X2Effect_PsiPP_CostRefund';
	NextPsiFreeEffect.MaxRefundsPerTurn = default.PsiPP_EmbraceVoid_MaxRefundsPerTurn; //refund 1 action
	NextPsiFreeEffect.bFreeCost = true;
	NextPsiFreeEffect.BuildPersistentEffect(1, false, true, false, eGameRule_PlayerTurnEnd);
   	NextPsiFreeEffect.SetDisplayInfo(ePerkBuff_Bonus, Template.LocFriendlyName, Template.LocLongDescription, Template.IconImage, true, , Template.AbilitySourceName);
	Template.AddTargetEffect(NextPsiFreeEffect);

	EmergencyActionPoints = new class'X2Effect_GrantActionPoints';
	EmergencyActionPoints.NumActionPoints = 1;
	EmergencyActionPoints.PointType = class'X2CharacterTemplateManager'.default.StandardActionPoint;
	EmergencyActionPoints.bApplyOnlyWhenOut = true;
	Template.AddShooterEffect(EmergencyActionPoints);

	NoTurnEndingEffect = new class'X2Effect_PsiPP_NoTurnEndingForPsi';
	NoTurnEndingEffect.BuildPersistentEffect(1, false, true, false, eGameRule_PlayerTurnEnd);
	NoTurnEndingEffect.IncludedAbilityNames = default.PsiPP_EmbraceVoid_IncludedAbilities;
	Template.AddShooterEffect(NoTurnEndingEffect);

	SetPendingEndTurnStun = new class'X2Effect_PsiPP_SetUnitValue';
	SetPendingEndTurnStun.BuildPersistentEffect(1, false, true, false, eGameRule_PlayerTurnBegin);
	SetPendingEndTurnStun.UnitValueName = 'PsiPP_EmbraceVoid_StunPendingEndTurn';
	SetPendingEndTurnStun.NewValue = 1.0f;
	Template.AddShooterEffect(SetPendingEndTurnStun);

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_SelfCast';
	Template.AbilityConfirmSound = "Manual_Override_Activate";
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;

	return Template;
}

// ABILITY NAME : PsiPP_GreaterMindMerge
// ABILITY DESC : Mind Merge benefits to all allies for 1 turn, no networking, stun self at next turn begin
static function X2AbilityTemplate TR_PsiPP_GreaterMindMerge()
{
	local X2AbilityTemplate                 			Template;
	local X2AbilityCost_ActionPoints        			ActionPointCost;
	local X2AbilityCooldown                    			Cooldown;
	local X2AbilityCharges                  			Charges;
	local X2AbilityCost_Charges             			ChargeCost;
	local X2AbilityMultiTarget_AllUnits     			MultiTargetStyle;
	local X2Condition_UnitProperty          			UnitPropertyCondition;
	local X2Condition_UnitEffects           			ExcludeEffectsCondition;
	local X2Effect_PersistentStatChange     			MindMergeEffect_CV;
	local X2Effect_PersistentStatChange     			MindMergeEffect_MG;
	local X2Effect_PersistentStatChange     			MindMergeEffect_BM;
	local X2Condition_PsiPP_WeaponTech      			WeaponTechCondition_CV;
	local X2Condition_PsiPP_WeaponTech      			WeaponTechCondition_MG;
	local X2Condition_PsiPP_WeaponTech      			WeaponTechCondition_BM;
	local X2Effect_PsiPP_HiveMind						HiveMindEffect;
	local X2Condition_AbilityProperty					HiveMindCondition;
	local X2Effect_PsiPP_MindOverMatter 				PsiPP_MindOverMatter;
	local X2Condition_AbilityProperty      				MindOverMatterCondition;
	local X2Effect_PsiPP_SetUnitValue       			SetPendingBeginTurnStun;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_GreaterMindMerge');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_COLONEL_PRIORITY;

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_mindmerge2";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.Hostility = eHostility_Offensive;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_GreaterMindMerge_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_GreaterMindMerge_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Charges = new class'X2AbilityCharges';
	Charges.InitialCharges = default.PsiPP_GreaterMindMerge_NumOfCharge;
	Template.AbilityCharges = Charges;

	ChargeCost = new class'X2AbilityCost_Charges';
	ChargeCost.NumCharges = 1;
	Template.AbilityCosts.AddItem(ChargeCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_GreaterMindMerge_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SelfTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	MultiTargetStyle = new class'X2AbilityMultiTarget_AllUnits';
	MultiTargetStyle.NumTargetsRequired = default.PsiPP_GreaterMindMerge_NumOfTargetsRequired;
	Template.AbilityMultiTargetStyle = MultiTargetStyle;

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeFriendlyToSource = false;
	UnitPropertyCondition.ExcludeHostileToSource = true;
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_GreaterMindMerge_ExcludeRobotic;
	UnitPropertyCondition.ExcludeCivilian = true;
	UnitPropertyCondition.ExcludeStunned = true;
	UnitPropertyCondition.FailOnNonUnits = true;
	Template.AbilityMultiTargetConditions.AddItem(UnitPropertyCondition);

	ExcludeEffectsCondition = new class'X2Condition_UnitEffects';
	ExcludeEffectsCondition.AddExcludeEffect(class'X2Effect_MindControl'.default.EffectName, 'AA_UnitIsMindControlled');
	ExcludeEffectsCondition.AddExcludeEffect('PsiPP_MindMergeEffect_Tether', 'AA_AbilityUnavailable');
	Template.AbilityMultiTargetConditions.AddItem(ExcludeEffectsCondition);

	WeaponTechCondition_CV = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_CV.WeaponTech = 'conventional';

	WeaponTechCondition_MG = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_MG.WeaponTech = 'magnetic';

	WeaponTechCondition_BM = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_BM.WeaponTech = 'beam';

	MindMergeEffect_CV = new class'X2Effect_PersistentStatChange';
	MindMergeEffect_CV.EffectName = 'PsiPP_MindMergeEffect_Tether';
	MindMergeEffect_CV.DuplicateResponse = eDupe_Refresh;
	MindMergeEffect_CV.BuildPersistentEffect(default.PsiPP_GreaterMindMerge_MindMergeDuration_CV, false, false, true);
	MindMergeEffect_CV.bRemoveWhenTargetDies = true;
	MindMergeEffect_CV.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_MindMerge_Name, default.PsiPP_MindMerge_Desc, Template.IconImage);
	MindMergeEffect_CV.AddPersistentStatChange(eStat_CritChance, default.PsiPP_MindMerge_CritBoost_CV);
	MindMergeEffect_CV.AddPersistentStatChange(eStat_Offense, default.PsiPP_MindMerge_OffenseBoost_CV);
	MindMergeEffect_CV.AddPersistentStatChange(eStat_ShieldHP, default.PsiPP_MindMerge_ShieldHPBoost_CV);
	MindMergeEffect_CV.TargetConditions.AddItem(WeaponTechCondition_CV);
	Template.AddMultiTargetEffect(MindMergeEffect_CV);

	MindMergeEffect_MG = new class'X2Effect_PersistentStatChange';
	MindMergeEffect_MG.EffectName = 'PsiPP_MindMergeEffect_Tether';
	MindMergeEffect_MG.DuplicateResponse = eDupe_Refresh;
	MindMergeEffect_MG.BuildPersistentEffect(default.PsiPP_GreaterMindMerge_MindMergeDuration_MG, false, false, true);
	MindMergeEffect_MG.bRemoveWhenTargetDies = true;
	MindMergeEffect_MG.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_MindMerge_Name, default.PsiPP_MindMerge_Desc, Template.IconImage);
	MindMergeEffect_MG.AddPersistentStatChange(eStat_CritChance, default.PsiPP_MindMerge_CritBoost_MG);
	MindMergeEffect_MG.AddPersistentStatChange(eStat_Offense, default.PsiPP_MindMerge_OffenseBoost_MG);
	MindMergeEffect_MG.AddPersistentStatChange(eStat_ShieldHP, default.PsiPP_MindMerge_ShieldHPBoost_MG);
	MindMergeEffect_MG.TargetConditions.AddItem(WeaponTechCondition_MG);
	Template.AddMultiTargetEffect(MindMergeEffect_MG);

	MindMergeEffect_BM = new class'X2Effect_PersistentStatChange';
	MindMergeEffect_BM.EffectName = 'PsiPP_MindMergeEffect_Tether';
	MindMergeEffect_BM.DuplicateResponse = eDupe_Refresh;
	MindMergeEffect_BM.BuildPersistentEffect(default.PsiPP_GreaterMindMerge_MindMergeDuration_BM, false, false, true);
	MindMergeEffect_BM.bRemoveWhenTargetDies = true;
	MindMergeEffect_BM.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_MindMerge_Name, default.PsiPP_MindMerge_Desc, Template.IconImage);
	MindMergeEffect_BM.AddPersistentStatChange(eStat_CritChance, default.PsiPP_MindMerge_CritBoost_BM);
	MindMergeEffect_BM.AddPersistentStatChange(eStat_Offense, default.PsiPP_MindMerge_OffenseBoost_BM);
	MindMergeEffect_BM.AddPersistentStatChange(eStat_ShieldHP, default.PsiPP_MindMerge_ShieldHPBoost_BM);
	MindMergeEffect_BM.TargetConditions.AddItem(WeaponTechCondition_BM);
	Template.AddMultiTargetEffect(MindMergeEffect_BM);

	HiveMindEffect = new class'X2Effect_PsiPP_HiveMind';
	HiveMindEffect.EffectName = 'PsiPP_HiveMindEffect';
	HiveMindEffect.BuildPersistentEffect(default.PsiPP_GreaterMindMerge_MindMergeDuration_HiveMind, false, false, true);
	HiveMindEffect.DuplicateResponse = eDupe_Refresh;
	HiveMindCondition = new class'X2Condition_AbilityProperty';
	HiveMindCondition.OwnerHasSoldierAbilities.AddItem('PsiPP_HiveMind');
	HiveMindEffect.TargetConditions.AddItem(HiveMindCondition);
	Template.AddMultiTargetEffect(HiveMindEffect);

	PsiPP_MindOverMatter = new class'X2Effect_PsiPP_MindOverMatter';
	PsiPP_MindOverMatter.PsiPP_MindOverMatter_DamageReduction_Effect = default.PsiPP_MindOverMatter_DamageReduction;
	PsiPP_MindOverMatter.PsiPP_MindOverMatter_RegenAmount = default.PsiPP_MindOverMatter_RegenAmountPerTurn;
	PsiPP_MindOverMatter.AbilitiesToIgnoreForDamageReduction = default.PsiPP_MindOverMatter_AbilitiesToIgnoreForDamageReduction;
	PsiPP_MindOverMatter.DamageTypesToIgnoreForDamageReduction = default.PsiPP_MindOverMatter_DamageTypesToIgnoreForDamageReduction;
	PsiPP_MindOverMatter.HealthRegeneratedName = 'PsiPP_MindOverMatter_ShieldRegen';
	PsiPP_MindOverMatter.PsiPP_MindOverMatter_MaxRegenAmount = default.PsiPP_MindOverMatter_MaxRegenAmount;
	PsiPP_MindOverMatter.BuildPersistentEffect(1, true, true, false, eGameRule_PlayerTurnBegin);
	PsiPP_MindOverMatter.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_MindOverMatter_Name, default.PsiPP_MindOverMatter_Desc, "img:///UILibrary_PerkIcons.UIPerk_mentalfortress",,,Template.AbilitySourceName);
	MindOverMatterCondition = new class'X2Condition_AbilityProperty';
	MindOverMatterCondition.OwnerHasSoldierAbilities.AddItem('PsiPP_MindOverMatter');
	PsiPP_MindOverMatter.TargetConditions.AddItem(MindOverMatterCondition);
	Template.AddMultiTargetEffect(PsiPP_MindOverMatter);

	SetPendingBeginTurnStun = new class'X2Effect_PsiPP_SetUnitValue';
	SetPendingBeginTurnStun.BuildPersistentEffect(1, false, true, false, eGameRule_PlayerTurnBegin);
	SetPendingBeginTurnStun.UnitValueName = 'PsiPP_GreaterMindMerge_StunPendingBeginTurn';
	SetPendingBeginTurnStun.NewValue = 1.0f;
	Template.AddShooterEffect(SetPendingBeginTurnStun);

	Template.bShowActivation = false;
	Template.ActivationSpeech = 'Inspire';
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";
	Template.CustomFireAnim = 'PsiPP_ProjectileLow';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}

	return Template;
}


//? ----------------------------------------------------
//? ----------------- HELPER FUNCTIONS -----------------
//? ----------------------------------------------------

static function AddPsiAmpTieredDamageEffects(
	out X2AbilityTemplate Template,
	WeaponDamageValue DamageCV,
	WeaponDamageValue DamageMG,
	WeaponDamageValue DamageBM,
	optional bool bMultiTarget,
	optional bool bBypassShields,
	optional bool bIgnoreArmor,
	optional bool bBypassSustain)
{
	local X2Condition_PsiPP_WeaponTech WeaponTechCondition_CV;
	local X2Condition_PsiPP_WeaponTech WeaponTechCondition_MG;
	local X2Condition_PsiPP_WeaponTech WeaponTechCondition_BM;
	local X2Effect_ApplyWeaponDamage DamageEffect_CV;
	local X2Effect_ApplyWeaponDamage DamageEffect_MG;
	local X2Effect_ApplyWeaponDamage DamageEffect_BM;

	WeaponTechCondition_CV = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_CV.WeaponTech = 'conventional';

	WeaponTechCondition_MG = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_MG.WeaponTech = 'magnetic';

	WeaponTechCondition_BM = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_BM.WeaponTech = 'beam';

	DamageEffect_CV = new class'X2Effect_ApplyWeaponDamage';
	DamageEffect_CV.bIgnoreBaseDamage = true;
	DamageEffect_CV.EffectDamageValue = DamageCV;
	DamageEffect_CV.bBypassShields = bBypassShields;
	DamageEffect_CV.bIgnoreArmor = bIgnoreArmor;
	DamageEffect_CV.bBypassSustainEffects = bBypassSustain;
	DamageEffect_CV.TargetConditions.AddItem(WeaponTechCondition_CV);

	DamageEffect_MG = new class'X2Effect_ApplyWeaponDamage';
	DamageEffect_MG.bIgnoreBaseDamage = true;
	DamageEffect_MG.EffectDamageValue = DamageMG;
	DamageEffect_MG.bBypassShields = bBypassShields;
	DamageEffect_MG.bIgnoreArmor = bIgnoreArmor;
	DamageEffect_MG.bBypassSustainEffects = bBypassSustain;
	DamageEffect_MG.TargetConditions.AddItem(WeaponTechCondition_MG);

	DamageEffect_BM = new class'X2Effect_ApplyWeaponDamage';
	DamageEffect_BM.bIgnoreBaseDamage = true;
	DamageEffect_BM.EffectDamageValue = DamageBM;
	DamageEffect_BM.bBypassShields = bBypassShields;
	DamageEffect_BM.bIgnoreArmor = bIgnoreArmor;
	DamageEffect_BM.bBypassSustainEffects = bBypassSustain;
	DamageEffect_BM.TargetConditions.AddItem(WeaponTechCondition_BM);

	if (bMultiTarget)
	{
		Template.AddMultiTargetEffect(DamageEffect_CV);
		Template.AddMultiTargetEffect(DamageEffect_MG);
		Template.AddMultiTargetEffect(DamageEffect_BM);
	}
	else
	{
		Template.AddTargetEffect(DamageEffect_CV);
		Template.AddTargetEffect(DamageEffect_MG);
		Template.AddTargetEffect(DamageEffect_BM);
	}
}

static function int GetProficiencyTier2PreviewBonus(XComGameState_Ability AbilityState)
{
	local XComGameStateHistory History;
	local XComGameState_Unit SourceUnit;
	local int BonusDamage;

	if (AbilityState == none)
	{
		return 0;
	}

	if (!class'X2Effect_PsiPP_ProficiencyTier2'.static.PsiPP_IsEligibleDamageAbility(AbilityState))
	{
		return 0;
	}

	History = `XCOMHISTORY;
	SourceUnit = XComGameState_Unit(History.GetGameStateForObjectID(AbilityState.OwnerStateObject.ObjectID));
	if (SourceUnit == none)
	{
		return 0;
	}

	if (!SourceUnit.HasSoldierAbility('PsiPP_ProficiencyTier2'))
	{
		return 0;
	}

	BonusDamage = class'X2Effect_PsiPP_ProficiencyTier2'.static.GetNetworkDamageBonus(SourceUnit, default.PsiPP_NeuralNetworkTier2_DamageBuff);
	return BonusDamage;
}

static function ApplyProficiencyTier2PreviewBonus(XComGameState_Ability AbilityState, out WeaponDamageValue MinDamagePreview, out WeaponDamageValue MaxDamagePreview)
{
	local int PreviewBonus;

	PreviewBonus = GetProficiencyTier2PreviewBonus(AbilityState);
	if (PreviewBonus <= 0)
	{
		return;
	}

	MinDamagePreview.Damage += PreviewBonus;
	MaxDamagePreview.Damage += PreviewBonus;
}

static function AddPsiAmpTieredSoulScorchFalloffDamageEffects(
	out X2AbilityTemplate Template,
	WeaponDamageValue DamageCV,
	WeaponDamageValue DamageMG,
	WeaponDamageValue DamageBM,
	optional bool bMultiTarget,
	optional bool bBypassShields,
	optional bool bIgnoreArmor,
	optional bool bBypassSustain)
{
	local X2Condition_PsiPP_WeaponTech WeaponTechCondition_CV;
	local X2Condition_PsiPP_WeaponTech WeaponTechCondition_MG;
	local X2Condition_PsiPP_WeaponTech WeaponTechCondition_BM;
	local X2Effect_PsiPP_SoulScorchFalloffDamage DamageEffect_CV;
	local X2Effect_PsiPP_SoulScorchFalloffDamage DamageEffect_MG;
	local X2Effect_PsiPP_SoulScorchFalloffDamage DamageEffect_BM;

	WeaponTechCondition_CV = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_CV.WeaponTech = 'conventional';

	WeaponTechCondition_MG = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_MG.WeaponTech = 'magnetic';

	WeaponTechCondition_BM = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_BM.WeaponTech = 'beam';

	DamageEffect_CV = new class'X2Effect_PsiPP_SoulScorchFalloffDamage';
	DamageEffect_CV.BaseDamage = DamageCV;
	DamageEffect_CV.bBypassShields = bBypassShields;
	DamageEffect_CV.bIgnoreArmor = bIgnoreArmor;
	DamageEffect_CV.bBypassSustainEffects = bBypassSustain;
	DamageEffect_CV.TargetConditions.AddItem(WeaponTechCondition_CV);

	DamageEffect_MG = new class'X2Effect_PsiPP_SoulScorchFalloffDamage';
	DamageEffect_MG.BaseDamage = DamageMG;
	DamageEffect_MG.bBypassShields = bBypassShields;
	DamageEffect_MG.bIgnoreArmor = bIgnoreArmor;
	DamageEffect_MG.bBypassSustainEffects = bBypassSustain;
	DamageEffect_MG.TargetConditions.AddItem(WeaponTechCondition_MG);

	DamageEffect_BM = new class'X2Effect_PsiPP_SoulScorchFalloffDamage';
	DamageEffect_BM.BaseDamage = DamageBM;
	DamageEffect_BM.bBypassShields = bBypassShields;
	DamageEffect_BM.bIgnoreArmor = bIgnoreArmor;
	DamageEffect_BM.bBypassSustainEffects = bBypassSustain;
	DamageEffect_BM.TargetConditions.AddItem(WeaponTechCondition_BM);

	if (bMultiTarget)
	{
		Template.AddMultiTargetEffect(DamageEffect_CV);
		Template.AddMultiTargetEffect(DamageEffect_MG);
		Template.AddMultiTargetEffect(DamageEffect_BM);
	}
	else
	{
		Template.AddTargetEffect(DamageEffect_CV);
		Template.AddTargetEffect(DamageEffect_MG);
		Template.AddTargetEffect(DamageEffect_BM);
	}
}

DefaultProperties
{
	PsiPP_Disconnect_EventName = "PsiPP_Disconnect_EventName"
	PsiPP_Disconnect_OverkillDamage_EventName = "PsiPP_Disconnect_OverkillDamage_EventName"
	PsiPP_NeuralNetwork_PsiBuffEffectName = "PsiPP_NeuralNetworkPsiBuffEffectName"
	PsiPP_NeuralNetwork_PsiBuff_TriggerEventName = "PsiPP_NeuralNetwork_PsiBuff_TriggerEventName"
	PsiPP_Immobilise_EffectName="PsiPP_ImmobiliseEffect"
	PsiPP_TurnUndead_AttackName="PsiPP_TurnUndead_Attack"
}
