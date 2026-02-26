class X2Ability_TR_PsiPPAbilitySet extends X2Ability config(PsiPPSkills); //Name after filename .uc

//! Squaddie : Soul Burn, Void Call, MindMerge

//? Neural Network T1
var localized string PsiPP_NeuralNetwork_Name;
var localized string PsiPP_NeuralNetwork_Description;
var config int PsiPP_NeuralNetwork_PsiBuff;
var name PsiPP_NeuralNetwork_PsiBuffEffectName;
var name PsiPP_NeuralNetwork_PsiBuff_TriggerEventName;
var config int PsiPP_NeuralNetwork_WillReduction;

//? Soul Burn
var config bool PsiPP_SoulBurn_ConsumeAllPoints;
var config int PsiPP_SoulBurn_AP_Cost;
var config int PsiPP_SoulBurn_Cooldown;

var config WeaponDamageValue PsiPP_SoulBurn_Damage_CV;
var config WeaponDamageValue PsiPP_SoulBurn_Damage_MG;
var config WeaponDamageValue PsiPP_SoulBurn_Damage_BM;

var config int PsiPP_SoulBurn_BurnDamage;
var config int PsiPP_SoulBurn_BurnDamage_Spread;

var config bool PsiPP_SoulBurn_BypassSustain;

//? Void Call
var config int PsiPP_VoidCall_AP_Cost;
var config bool PsiPP_VoidCall_ConsumeAllPoints;
var config int PsiPP_VoidCall_Cooldown;

var config int PsiPP_VoidCall_Desorient_NumTurns;
var config int PsiPP_VoidCall_Stun_NumTurns;

//? Mind Merge
var localized string PsiPP_MindMerge_Name, PsiPP_MindMerge_Desc;

var config int PsiPP_MindMerge_AP_Cost;
var config bool PsiPP_MindMerge_ConsumeAllPoints;
var config int PsiPP_MindMerge_Cooldown;

var config int PsiPP_MindMerge_CritBoost_CV;
var config int PsiPP_MindMerge_OffenseBoost_CV;
var config int PsiPP_MindMerge_ShieldHPBoost_CV;

var config int PsiPP_MindMerge_CritBoost_MG;
var config int PsiPP_MindMerge_OffenseBoost_MG;
var config int PsiPP_MindMerge_ShieldHPBoost_MG;

var config int PsiPP_MindMerge_CritBoost_BM;
var config int PsiPP_MindMerge_OffenseBoost_BM;
var config int PsiPP_MindMerge_ShieldHPBoost_BM;
var config int PsiPP_MindOverMatter_DamageReduction;
var config int PsiPP_MindOverMatter_RegenAmountPerTurn;

var config int PsiPP_MindMerge_SeverConnection_AP_Cost;
var config bool PsiPP_MindMerge_SeverConnection_ConsumeAllPoints;
var config int PsiPP_MindMerge_SeverConnection_Cooldown;
var config WeaponDamageValue PsiPP_MindMerge_SeverConnection_Damage_CV;
var config WeaponDamageValue PsiPP_MindMerge_SeverConnection_Damage_MG;
var config WeaponDamageValue PsiPP_MindMerge_SeverConnection_Damage_BM;

var privatewrite name PsiPP_MindMerge_SeverConnectionName;
var name PsiPP_MindMerge_EffectName;

//! Corporal : Immobilise, Smothering Fog, Restoration

//? Restoration
var config int PsiPP_Restoration_Cooldown;
var config int PsiPP_Restoration_AP_Cost;

var config bool PsiPP_Restoration_ConsumeAllPoints;
var config bool PsiPP_Restoration_ExcludeUnableToAct;

var config int PsiPP_Restoration_Range;

var config array<name> PsiPP_Restoration_EffectToHeal;
var config int PsiPP_Restoration_HealHP_Conv;
var config int PsiPP_Restoration_HealHP_Mag;
var config int PsiPP_Restoration_HealHP_Beam;
var config int PsiPP_Restoration_HealPerUse_Empower;
var config int PsiPP_Restoration_HealPerUse;

var config int PsiPP_Restoration_NumTurnOfRegen;
var config int PsiPP_Restoration_RegenPerUse_Conv;
var config int PsiPP_Restoration_RegenPerUse_Mag;
var config int PsiPP_Restoration_RegenPerUse_Beam;

//? Smothering Fog
var config int PsiPP_SmotheringFog_AP_Cost;
var config bool PsiPP_SmotheringFog_ConsumeAllPoints;
var config int PsiPP_SmotheringFog_Cooldown;
var config int PsiPP_SmotheringFog_NumTurns;
var config int PsiPP_SmotheringFog_SightRadiusReduction;

//? Immobilise
var config int PsiPP_Immobilise_Cooldown;
var config int PsiPP_Immobilise_AP_Cost;
var config bool PsiPP_Immobilise_PreventTargetToTeleport;
var config bool PsiPP_Immobilise_ConsumeAllPoints;
var config bool PsiPP_Immobilise_BypassSustain;
var config WeaponDamageValue PsiPP_Immobilise_Damage_CV;
var config WeaponDamageValue PsiPP_Immobilise_Damage_MG;
var config WeaponDamageValue PsiPP_Immobilise_Damage_BM;
var config int PsiPP_Immobilise_MobilityNerf_Conv;
var config int PsiPP_Immobilise_MobilityNerf_Mag;
var config int PsiPP_Immobilise_MobilityNerf_Beam;
var config array<name> PsiPP_Immobilise_ExcludedCharacterTemplates;
var name PsiPP_Immobilise_EffectName;

//? Disconnect
var config int PsiPP_Disconnect_AP_Cost;
var config bool PsiPP_Disconnect_ConsumeAllPoints;
var config int PsiPP_Disconnect_Cooldown;
var config bool PsiPP_Disconnect_BypassSustain;
var config bool PsiPP_DisconnectAoE_BypassSustain;
var config float PsiPP_Disconnect_AoERadius;
var config WeaponDamageValue PsiPP_Disconnect_Damage_CV;
var config WeaponDamageValue PsiPP_Disconnect_Damage_MG;
var config WeaponDamageValue PsiPP_Disconnect_Damage_BM;

//? Draw Power
var config int PsiPP_DrawPower_AP_Cost;
var config bool PsiPP_DrawPower_ConsumeAllPoints;
var config int PsiPP_DrawPower_Cooldown;
var config int PsiPP_DrawPower_AimNerf;
var config int PsiPP_DrawPower_WillNerfDivisor;
var config int PsiPP_DrawPower_WillNerfFlat;

//? Come Back To Me
var config int PsiPP_ComeBackToMe_AP_Cost;
var config bool PsiPP_ComeBackToMe_ConsumeAllPoints;
var config int PsiPP_ComeBackToMe_Cooldown;

//? Embrace The Void
var config array<name> PsiPP_EmbraceVoid_IncludedAbilities;
var config int PsiPP_EmbraceVoid_Cooldown;
var config int PsiPP_EmbraceVoid_AP_Cost;
var config bool PsiPP_EmbraceVoid_ConsumeAllPoints;
var config int PsiPP_EmbraceVoid_NumOfCharge;
var config int PsiPP_EmbraceVoid_ChargeCost;


var config int PsiPP_NeuralNetworkTier2_PsiBuff;
var config int PsiPP_NeuralNetworkTier3_PsiBuff;
var config int PsiPP_ProfTier2_PsiBuffOnKill;
var config int PsiPP_NeuralNetwork_PsiBuff_T3;
var config int PsiPP_NeuralNetwork_DamageBuff;
var privatewrite name EventName;
var privatewrite name PsiPP_TurnUndead_AttackName;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Templates;

	//! Tree name : Body, Mind, Soul

	// Prof ability
	Templates.AddItem(TR_PsiPP_ProfAbility()); //Perk included : Neural network, SoulBurn
	Templates.AddItem(TR_PsiPP_ProficiencyTier2());
	Templates.AddItem(TR_PsiPP_ProficiencyTier3());
	Templates.AddItem(TR_PsiPP_NeuralNetwork());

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



	return Templates;
}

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
	DamageEffect_CV.DamageTag = Template.DataName;
	DamageEffect_CV.bBypassShields = bBypassShields;
	DamageEffect_CV.bIgnoreArmor = bIgnoreArmor;
	DamageEffect_CV.bBypassSustainEffects = bBypassSustain;
	DamageEffect_CV.TargetConditions.AddItem(WeaponTechCondition_CV);

	DamageEffect_MG = new class'X2Effect_ApplyWeaponDamage';
	DamageEffect_MG.bIgnoreBaseDamage = true;
	DamageEffect_MG.EffectDamageValue = DamageMG;
	DamageEffect_MG.DamageTag = Template.DataName;
	DamageEffect_MG.bBypassShields = bBypassShields;
	DamageEffect_MG.bIgnoreArmor = bIgnoreArmor;
	DamageEffect_MG.bBypassSustainEffects = bBypassSustain;
	DamageEffect_MG.TargetConditions.AddItem(WeaponTechCondition_MG);

	DamageEffect_BM = new class'X2Effect_ApplyWeaponDamage';
	DamageEffect_BM.bIgnoreBaseDamage = true;
	DamageEffect_BM.EffectDamageValue = DamageBM;
	DamageEffect_BM.DamageTag = Template.DataName;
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

//? ----------------------------------------------------
//? -------------- PROFICIENCY ABILITIES ---------------
//? ----------------------------------------------------

static function X2AbilityTemplate TR_PsiPP_ProfAbility() //Rename as above
{

	local X2AbilityTemplate										Template;
	local X2Condition_WOTC_APA_TargetRankRequirement			RankCondition1, RankCondition2, RankCondition2AndUp, RankCondition3;
	local X2Effect_WOTC_APA_AddAbilitiesToTarget				AbilityEffect1, AbilityEffect2, AbilityEffect4;

    `CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_ProfAbility'); //Start of your template, rename as above

	Template.AbilitySourceName = 'eAbilitySource_Perk';
	Template.IconImage = "img:///UILibrary_MZChimeraIcons.Ability_NeuralNetwork"; //Image of your ability
	Template.eAbilityIconBehaviorHUD = EAbilityIconBehavior_NeverShow; //When to show the icon on the HUD, change as needed
	Template.Hostility = eHostility_Neutral;
	Template.AbilityTargetStyle = default.SelfTarget;
	Template.AbilityTriggers.AddItem(default.UnitPostBeginPlayTrigger);
	Template.bCrossClassEligible = false;
	//Template.AbilityToHitCalc = default.DeadEye; //Not necessary

	// Establish Rank conditions for each Proficiency Level effect:
	RankCondition1 = new class 'X2Condition_WOTC_APA_TargetRankRequirement';
	RankCondition1.iMinRank = -1;	// No minimum rank for level 1 bonuses
	RankCondition1.iMaxRank = -1;	// Max rank is 1 below minimum rank for level 2 bonuses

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

// Setup effect to add subset abilities (The cool part, add abilities and changes to your proficiency perk, change the perk above the Tier _ ability markers)
// If you need to make one of you abilities apply to a specific slot, add "AbilityEffect#.ApplyToWeaponSlot = eInvSlot_TYPEHERE;" change the hashtag and TYPEHERE to the number and weapon slot required.

	AbilityEffect1 = new class'X2Effect_WOTC_APA_AddAbilitiesToTarget';
	AbilityEffect1.AddAbilities.AddItem('PsiPP_Soulburn');
	AbilityEffect1.AddAbilities.AddItem('PsiPP_NeuralNetwork');
	AbilityEffect1.ApplyToWeaponSlot = eInvSlot_SecondaryWeapon; //This is an example of how above works.
	AbilityEffect1.TargetConditions.AddItem(RankCondition1); //Tier 1 ability
	Template.AddTargetEffect(AbilityEffect1);

	AbilityEffect2 = new class'X2Effect_WOTC_APA_AddAbilitiesToTarget';
	AbilityEffect2.AddAbilities.AddItem('PsiPP_ProficiencyTier2');
	AbilityEffect2.ApplyToWeaponSlot = eInvSlot_SecondaryWeapon;
	AbilityEffect2.TargetConditions.AddItem(RankCondition2AndUp); //Tier 2 ability
	Template.AddTargetEffect(AbilityEffect2);

	AbilityEffect4 = new class'X2Effect_WOTC_APA_AddAbilitiesToTarget';
	AbilityEffect4.AddAbilities.AddItem('PsiPP_ProficiencyTier3');
	AbilityEffect4.ApplyToWeaponSlot = eInvSlot_SecondaryWeapon;
	AbilityEffect4.TargetConditions.AddItem(RankCondition3); //Tier 3 ability
	Template.AddTargetEffect(AbilityEffect4);

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	return Template;
}

// ABILITY NAME :
// ABILITY DESC :
// AP COST :
// END TURN :
// COOLDOWN :
// CHARGES :
// DAMAGE :
// VAR :
// NOTE :
static function X2AbilityTemplate TR_PsiPP_ProficiencyTier2()
{
	local X2AbilityTemplate				                        Template;
	local X2Effect_PsiPP_ProficiencyTier2                       DamageModifier;

	Template = PurePassive('PsiPP_ProficiencyTier2', "img:///UILibrary_XPACK_Common.PerkIcons.UIPerk_SoulHarvester");

	DamageModifier = new class'X2Effect_PsiPP_ProficiencyTier2';
	DamageModifier.BuildPersistentEffect(1, true, false, false);
	DamageModifier.SetDisplayInfo(ePerkBuff_Passive, Template.LocFriendlyName, Template.LocLongDescription, Template.IconImage, true,, Template.AbilitySourceName);
	DamageModifier.DamageMod = default.PsiPP_NeuralNetwork_DamageBuff;
	Template.AddTargetEffect(DamageModifier);

	return Template;
}

// ABILITY NAME :
// ABILITY DESC :
// AP COST :
// END TURN :
// COOLDOWN :
// CHARGES :
// DAMAGE :
// VAR :
// NOTE :
static function X2AbilityTemplate TR_PsiPP_ProficiencyTier3()
{
	local X2AbilityTemplate				                        Template;
	local X2Effect_PsiPP_ProficiencyTier3                       AbilityCooldownDecrease;

	Template = PurePassive('PsiPP_ProficiencyTier3', "img:///UILibrary_XPACK_Common.PerkIcons.UIPerk_SoulHarvester");

	AbilityCooldownDecrease = new class'X2Effect_PsiPP_ProficiencyTier3';
	AbilityCooldownDecrease.BuildPersistentEffect(1, true, false, false);
	AbilityCooldownDecrease.SetDisplayInfo(ePerkBuff_Passive, Template.LocFriendlyName, Template.LocLongDescription, Template.IconImage, true,, Template.AbilitySourceName);
	Template.AddTargetEffect(AbilityCooldownDecrease);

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

	Template = PurePassive('PsiPP_NeuralNetwork', "img:///UILibrary_MZChimeraIcons.Ability_NeuralNetwork");
	NeuralNetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork_Buff';
	Template.AddShooterEffect(NeuralNetworkEffect);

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
	local X2Effect_NeuralNetwork			NetworkEffect;
	local X2Effect_Burning					BurningEffect;
	local X2Condition_UnitEffects           ExcludeEffectsCondition;
	local X2Condition_AbilityProperty       OverHeatCondition, SoulScorchCondition;
	local X2Effect_DisableWeapon            DisableWeapon;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Soulburn');

	Template.IconImage = "img:///UILibrary_XPACK_Common.PerkIcons.UIPerk_mindscorch";
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_SoulBurn_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_SoulBurn_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_SoulBurn_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	TargetProperty = new class'X2Condition_UnitProperty';
	TargetProperty.ExcludeRobotic = true;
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
		true,
		default.PsiPP_SoulBurn_BypassSustain);

	BurningEffect = class'X2StatusEffects'.static.CreateBurningStatusEffect(default.PsiPP_SoulBurn_BurnDamage, default.PsiPP_SoulBurn_BurnDamage_Spread);
	BurningEffect.bRemoveWhenSourceDies = false;
	Template.AddTargetEffect(BurningEffect);

	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.DamagePreviewFn = TR_PsiPP_Disconnect_DamagePreview;
	Template.Hostility = eHostility_Offensive;

	Template.ActivationSpeech = 'Mindblast';

	Template.PostActivationEvents.AddItem(default.EventName);

	//Applies NeuralNetwork Effect and reduce Will of target
	NetworkEffect = new class'X2Effect_NeuralNetwork';
	NetworkEffect.SetDisplayInfo(ePerkBuff_Passive, default.PsiPP_NeuralNetwork_Name, default.PsiPP_NeuralNetwork_Description, Template.IconImage, true, , Template.AbilitySourceName);
	NetworkEffect.BuildPersistentEffect(1, true, true, false);
	NetworkEffect.AddPersistentStatChange(eStat_Will, -default.PsiPP_NeuralNetwork_WillReduction);
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	ExcludeEffectsCondition = new class'X2Condition_UnitEffects';
	ExcludeEffectsCondition.AddExcludeEffect(class'X2Effect_NeuralNetwork'.default.EffectName, 'AA_DuplicateEffectIgnored');
	NetworkEffect.TargetConditions.AddItem( ExcludeEffectsCondition );
	Template.AddTargetEffect(NetworkEffect);

	//* Extra effects
	DisableWeapon = new class'X2Effect_DisableWeapon';
	DisableWeapon.TargetConditions.AddItem(default.LivingTargetUnitOnlyProperty);
	Template.AddTargetEffect(DisableWeapon);

	OverHeatCondition = new class'X2Condition_AbilityProperty';
	OverHeatCondition.OwnerHasSoldierAbilities.AddItem('PsiPP_OverHeat');
	DisableWeapon.TargetConditions.AddItem(OverHeatCondition);

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'HL_Psi_MindControl';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.CinescriptCameraType = "Psionic_FireAtUnit";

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
// VAR : PsiPP_VoidCall_AP_Cost, PsiPP_VoidCall_ConsumeAllPoints, PsiPP_VoidCall_Cooldown, PsiPP_MassHysteria_AbilityRange, PsiPP_MassHysteria_AbilityRadius
// NOTE : with PsiPP_MassHysteria, the ability become an AoE attack, Range of 25, Radius of 5
static function X2AbilityTemplate TR_PsiPP_VoidCall()
{
	local X2AbilityTemplate                  Template;
	local X2AbilityCost_ActionPoints         ActionPointCost;
	local X2Condition_UnitProperty           UnitPropertyCondition;
	local X2Condition_UnitImmunities	     UnitImmunityCondition;
	local X2AbilityCooldown                  Cooldown;
	local X2Effect_PersistentStatChange      DisorientedEffect;
	local X2Effect_Panicked                  PanicEffect;
	local X2Effect_Stunned                   StunEffect;
	local X2Effect_PsiPP_NeuralInhibition	 NeuralInhibitionEffect;
	local X2Effect_NeuralNetwork             NetworkEffect;
	local X2Condition_UnitEffects     	     ExcludeEffectsCondition;
	
	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_VoidCall');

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

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	// Exclusion rules
	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeFriendlyToSource = true;
	UnitPropertyCondition.ExcludeRobotic = true;
	UnitPropertyCondition.FailOnNonUnits = true;

	Template.AbilityTargetConditions.AddItem(UnitPropertyCondition);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	// Immunity check
	UnitImmunityCondition = new class'X2Condition_UnitImmunities';
	UnitImmunityCondition.AddExcludeDamageType('Mental');
	UnitImmunityCondition.bOnlyOnCharacterTemplate = false;

	// Desorient effect
	DisorientedEffect = class'X2StatusEffects'.static.CreateDisorientedStatusEffect();
	DisorientedEffect.iNumTurns = default.PsiPP_VoidCall_Desorient_NumTurns;
	DisorientedEffect.DamageTypes.AddItem('Psi');
	Template.AddTargetEffect(DisorientedEffect);

	//  Stunned effect
	StunEffect = class'X2StatusEffects'.static.CreateStunnedStatusEffect(default.PsiPP_VoidCall_Stun_NumTurns, 100, false);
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

	Template.AbilityTargetConditions.AddItem(UnitImmunityCondition);
	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	// Fire anim
	Template.bShowActivation = false;
	Template.CustomFireAnim = 'HL_Psi_MindControl';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.CinescriptCameraType = "Psionic_FireAtUnit";

	Template.ActivationSpeech = 'Insanity';

	// This action is considered 'hostile' and can be interrupted!
	Template.Hostility = eHostility_Offensive;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;

	// concealment rules or smth...
	Template.SuperConcealmentLoss = class'X2AbilityTemplateManager'.default.SuperConcealmentStandardShotLoss;
	Template.ChosenActivationIncreasePerUse = class'X2AbilityTemplateManager'.default.StandardShotChosenActivationIncreasePerUse;
	Template.LostSpawnIncreasePerUse = class'X2AbilityTemplateManager'.default.StandardShotLostSpawnIncreasePerUse;
	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";


	// Extra effects
	

	NetworkEffect = new class'X2Effect_NeuralNetwork';
	//NetworkEffect.SetDisplayInfo(ePerkBuff_Passive, Template.LocFlyOverText, Template.GetMyLongDescription(), Template.IconImage, , , Template.AbilitySourceName);
	NetworkEffect.BuildPersistentEffect(1, true, false, true);
	NetworkEffect.AddPersistentStatChange(eStat_Will, -default.PsiPP_NeuralNetwork_WillReduction);
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	ExcludeEffectsCondition = new class'X2Condition_UnitEffects';
	ExcludeEffectsCondition.AddExcludeEffect(class'X2Effect_NeuralNetwork'.default.EffectName, 'AA_DuplicateEffectIgnored');
	NetworkEffect.TargetConditions.AddItem( ExcludeEffectsCondition );
	Template.AddTargetEffect(NetworkEffect);

	return Template;
}

function name TR_PsiPP_VoidCall_StunChance(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState)
{
	//  this mimics the panic hit roll without actually BEING the panic hit roll
	local XComGameState_Unit TargetUnit;
	local name ImmuneName;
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

		AttackVal = TargetUnit.GetCurrentStat(eStat_PsiOffense);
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

		// Maths
		AttackVal = TargetUnit.GetCurrentStat(eStat_PsiOffense);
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

// ABILITY NAME : PsiPP_MindMerge
// ABILITY DESC : Target gain bonus mobility aim, and shield HP
// AP COST : PsiPP_MindMerge_AP_Cost = 1
// END TURN : PsiPP_MindMerge_ConsumeAllPoints = false
// COOLDOWN : PsiPP_MindMerge_AP_Cooldown = 4
// CHARGES : NONE
// DAMAGE : NONE
// VAR : PsiPP_MindMerge_AP_Cost, PsiPP_MindMerge_ConsumeAllPoints, PsiPP_MindMerge_AP_Cooldown, PsiPP_MindMerge_EffectName, PsiPP_MindMerge_Name, PsiPP_MindMerge_Desc, CritBoostChange, AimChange, ShieldHPChange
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
	local X2Condition_UnitEffects           ExcludeEffectsCondition;
	local X2Condition_UnitType              UnitTypeCondition;
	local X2Condition_UnitEffectsApplying 	ApplyingEffectsCondition;
	local X2Effect_Persistent 				TetherEffect;
	local X2Condition_PsiPP_WeaponTech      WeaponTechCondition_CV;
	local X2Condition_PsiPP_WeaponTech      WeaponTechCondition_MG;
	local X2Condition_PsiPP_WeaponTech      WeaponTechCondition_BM;
	// local XComGameState_Effect 				EffectState;
	// local XComGameState_Unit                TargetUnit;
	// local int 								AttackVal, DefendVal;
	local X2Effect_PsiPP_NeuralNetwork      NetworkEffect;
	local X2Effect_PsiPP_MindOverMatter 	PsiPP_MindOverMatter;
	local X2Condition_AbilityProperty      
	MindOverMatterCondition;


	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_MindMerge');
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_mindmerge";
	Template.Hostility = eHostility_Offensive;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;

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
	Template.DamagePreviewFn = TR_PsiPP_Disconnect_DamagePreview;

	// Shooter Conditions
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	ApplyingEffectsCondition = new class'X2Condition_UnitEffectsApplying';
	ApplyingEffectsCondition.AddExcludeEffect(default.PsiPP_MindMerge_EffectName, 'AA_AbilityUnavailable');
	ApplyingEffectsCondition.AddExcludeEffect(class'X2Effect_MindControl'.default.EffectName, 'AA_UnitIsMindControlling');
	Template.AbilityShooterConditions.AddItem(ApplyingEffectsCondition);

	// Target Conditions
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	UnitTypeCondition = new class'X2Condition_UnitType';
	Template.AbilityTargetConditions.AddItem(UnitTypeCondition);

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeHostileToSource = true;
	UnitPropertyCondition.ExcludeFriendlyToSource = false;
	UnitPropertyCondition.ExcludeRobotic = true;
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
	MindMergeEffect_CV.EffectName = default.PsiPP_MindMerge_EffectName;
	MindMergeEffect_CV.DuplicateResponse = eDupe_Ignore;
	MindMergeEffect_CV.BuildPersistentEffect(1, true, false, true);
	MindMergeEffect_CV.bRemoveWhenTargetDies = true;
	MindMergeEffect_CV.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_MindMerge_Name, default.PsiPP_MindMerge_Desc, Template.IconImage);
	MindMergeEffect_CV.AddPersistentStatChange(eStat_CritChance, default.PsiPP_MindMerge_CritBoost_CV);
	MindMergeEffect_CV.AddPersistentStatChange(eStat_Offense, default.PsiPP_MindMerge_OffenseBoost_CV);
	MindMergeEffect_CV.AddPersistentStatChange(eStat_ShieldHP, default.PsiPP_MindMerge_ShieldHPBoost_CV);
	MindMergeEffect_CV.TargetConditions.AddItem(WeaponTechCondition_CV);
	Template.AddTargetEffect(MindMergeEffect_CV);

	MindMergeEffect_MG = new class'X2Effect_PersistentStatChange';
	MindMergeEffect_MG.EffectName = default.PsiPP_MindMerge_EffectName;
	MindMergeEffect_MG.DuplicateResponse = eDupe_Ignore;
	MindMergeEffect_MG.BuildPersistentEffect(1, true, false, true);
	MindMergeEffect_MG.bRemoveWhenTargetDies = true;
	MindMergeEffect_MG.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_MindMerge_Name, default.PsiPP_MindMerge_Desc, Template.IconImage);
	MindMergeEffect_MG.AddPersistentStatChange(eStat_CritChance, default.PsiPP_MindMerge_CritBoost_MG);
	MindMergeEffect_MG.AddPersistentStatChange(eStat_Offense, default.PsiPP_MindMerge_OffenseBoost_MG);
	MindMergeEffect_MG.AddPersistentStatChange(eStat_ShieldHP, default.PsiPP_MindMerge_ShieldHPBoost_MG);
	MindMergeEffect_MG.TargetConditions.AddItem(WeaponTechCondition_MG);
	Template.AddTargetEffect(MindMergeEffect_MG);

	MindMergeEffect_BM = new class'X2Effect_PersistentStatChange';
	MindMergeEffect_BM.EffectName = default.PsiPP_MindMerge_EffectName;
	MindMergeEffect_BM.DuplicateResponse = eDupe_Ignore;
	MindMergeEffect_BM.BuildPersistentEffect(1, true, false, true);
	MindMergeEffect_BM.bRemoveWhenTargetDies = true;
	MindMergeEffect_BM.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_MindMerge_Name, default.PsiPP_MindMerge_Desc, Template.IconImage);
	MindMergeEffect_BM.AddPersistentStatChange(eStat_CritChance, default.PsiPP_MindMerge_CritBoost_BM);
	MindMergeEffect_BM.AddPersistentStatChange(eStat_Offense, default.PsiPP_MindMerge_OffenseBoost_BM);
	MindMergeEffect_BM.AddPersistentStatChange(eStat_ShieldHP, default.PsiPP_MindMerge_ShieldHPBoost_BM);
	MindMergeEffect_BM.TargetConditions.AddItem(WeaponTechCondition_BM);
	Template.AddTargetEffect(MindMergeEffect_BM);

	TetherEffect = new class'X2Effect_Persistent';
	TetherEffect.EffectName = 'TR_PsiPP_MindMergeEffectName';
	TetherEffect.DuplicateResponse = eDupe_Ignore;
	TetherEffect.BuildPersistentEffect(1, true, true, true);
	TetherEffect.bRemoveWhenTargetDies = true;
	Template.AddTargetEffect(TetherEffect);

	// Add network
	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	ExcludeEffectsCondition = new class'X2Condition_UnitEffects';
	ExcludeEffectsCondition.AddExcludeEffect(default.PsiPP_MindMerge_EffectName, 'AA_DuplicateEffectIgnored');
	NetworkEffect.TargetConditions.AddItem(ExcludeEffectsCondition);
	Template.AddTargetEffect(NetworkEffect);

	// Extra effects
	PsiPP_MindOverMatter = new class'X2Effect_PsiPP_MindOverMatter';
	PsiPP_MindOverMatter.PsiPP_MindOverMatter_DamageReduction_Effect = default.PsiPP_MindOverMatter_DamageReduction;
	PsiPP_MindOverMatter.PsiPP_MindOverMatter_RegenAmount = default.PsiPP_MindOverMatter_RegenAmountPerTurn;
	PsiPP_MindOverMatter.HealthRegeneratedName = 'PsiPP_MindOverMatter_ShieldRegen';
	PsiPP_MindOverMatter.PsiPP_MindOverMatter_MaxRegenAmount = 0; // unlimited regen over time
	PsiPP_MindOverMatter.BuildPersistentEffect(1, true, true, false, eGameRule_PlayerTurnBegin);
	PsiPP_MindOverMatter.SetDisplayInfo(ePerkBuff_Passive, Template.LocFriendlyName, Template.LocLongDescription, Template.IconImage,,,Template.AbilitySourceName);
	MindOverMatterCondition = new class'X2Condition_AbilityProperty';
	MindOverMatterCondition.OwnerHasSoldierAbilities.AddItem('PsiPP_MindOverMatter');
	PsiPP_MindOverMatter.TargetConditions.AddItem(MindOverMatterCondition);
	Template.AddTargetEffect(PsiPP_MindOverMatter);

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'HL_Psi_MindControl';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.CinescriptCameraType = "Psionic_FireAtUnit";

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
	local X2AbilityTrigger_EventListener              DeathEventListener, UnconsciousEventListener, StunnedEventListener;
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

	// This ability fires when the unit goes stunned
	StunnedEventListener = new class'X2AbilityTrigger_EventListener';
	StunnedEventListener.ListenerData.Deferral = ELD_OnStateSubmitted;
	StunnedEventListener.ListenerData.EventID = class'X2AbilityTemplateManager'.default.StunnedName;
	StunnedEventListener.ListenerData.Filter = eFilter_Unit;
	StunnedEventListener.ListenerData.EventFn = class'XComGameState_Ability'.static.AbilityTriggerEventListener_SelfWithAdditionalTargets;
	Template.AbilityTriggers.AddItem(StunnedEventListener);

	Template.AbilityMultiTargetStyle = new class'X2AbilityMultiTarget_AllUnits';

	TargetEffectCondition = new class'X2Condition_UnitEffectsWithAbilitySource';
	TargetEffectCondition.AddRequireEffect(default.PsiPP_MindMerge_EffectName, 'AA_UnitIsImmune');
	Template.AbilityMultiTargetConditions.AddItem(TargetEffectCondition);

	AddPsiAmpTieredDamageEffects(
		Template,
		default.PsiPP_MindMerge_SeverConnection_Damage_CV,
		default.PsiPP_MindMerge_SeverConnection_Damage_MG,
		default.PsiPP_MindMerge_SeverConnection_Damage_BM,
		true,
		true,
		true);

	// If source unit dies / goes KO, linked units get severed and knocked unconscious
	UnconsciousEffect = class'X2StatusEffects'.static.CreateUnconsciousStatusEffect();
	UnconsciousEffect.bRemoveWhenSourceDies = false;
	Template.AddMultiTargetEffect(UnconsciousEffect);

	RemoveEffects = new class'X2Effect_RemoveEffects';
	RemoveEffects.EffectNamesToRemove.AddItem(default.PsiPP_MindMerge_EffectName);
	RemoveEffects.EffectNamesToRemove.AddItem(class'X2Effect_PsiPP_NeuralNetwork_Buff'.default.EffectName);
	Template.AddMultiTargetEffect(RemoveEffects);

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.MergeVisualizationFn = TR_PsiPP_MindMerge_Death_MergeVisualization;

	Template.CinescriptCameraType = "HolyWarrior_Death";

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
	TargetEffectCondition.AddRequireEffect(default.PsiPP_MindMerge_EffectName, 'AA_UnitIsImmune');
	Template.AbilityMultiTargetConditions.AddItem(TargetEffectCondition);

	RemoveEffects = new class'X2Effect_RemoveEffects';
	RemoveEffects.EffectNamesToRemove.AddItem(default.PsiPP_MindMerge_EffectName);
	RemoveEffects.EffectNamesToRemove.AddItem(class'X2Effect_PsiPP_NeuralNetwork_Buff'.default.EffectName);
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
	local X2Condition_UnitEffectsWithAbilitySource TargetEffectCondition;
	local X2Condition_UnitEffectsApplying ApplyingEffectsCondition;
	local X2Effect_RemoveEffects RemoveEffects;
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2AbilityCooldown                 Cooldown;

	`CREATE_X2ABILITY_TEMPLATE(Template, default.PsiPP_MindMerge_SeverConnectionName);
	Template.bDontDisplayInAbilitySummary = true;
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_mindmerge";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_ShowIfAvailable;
	Template.Hostility = eHostility_Neutral;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_MindMerge_SeverConnection_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_MindMerge_SeverConnection_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_MindMerge_SeverConnection_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SelfTarget;
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);

	ApplyingEffectsCondition = new class'X2Condition_UnitEffectsApplying';
	ApplyingEffectsCondition.AddRequireEffect(default.PsiPP_MindMerge_EffectName, 'AA_MissingRequiredEffect');
	Template.AbilityShooterConditions.AddItem(ApplyingEffectsCondition);

	Template.AbilityMultiTargetStyle = new class'X2AbilityMultiTarget_AllUnits';

	TargetEffectCondition = new class'X2Condition_UnitEffectsWithAbilitySource';
	TargetEffectCondition.AddRequireEffect(default.PsiPP_MindMerge_EffectName, 'AA_UnitIsImmune');
	Template.AbilityMultiTargetConditions.AddItem(TargetEffectCondition);

	AddPsiAmpTieredDamageEffects(
		Template,
		default.PsiPP_MindMerge_SeverConnection_Damage_CV,
		default.PsiPP_MindMerge_SeverConnection_Damage_MG,
		default.PsiPP_MindMerge_SeverConnection_Damage_BM,
		true,
		true,
		true);

	RemoveEffects = new class'X2Effect_RemoveEffects';
	RemoveEffects.EffectNamesToRemove.AddItem(default.PsiPP_MindMerge_EffectName);
	RemoveEffects.EffectNamesToRemove.AddItem(class'X2Effect_PsiPP_NeuralNetwork_Buff'.default.EffectName);
	Template.AddMultiTargetEffect(RemoveEffects);

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'HL_Psi_MindControl';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.CinescriptCameraType = "Psionic_FireAtUnit";

	Template.bSkipFireAction = true;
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

function bool TR_PsiPP_Disconnect_DamagePreview(XComGameState_Ability AbilityState, StateObjectReference TargetRef, out WeaponDamageValue MinDamagePreview, out WeaponDamageValue MaxDamagePreview, out int AllowsShield)
{
	local XComGameStateHistory History;
	local XComGameState_Unit UnitState;
	local XComGameState_Item SecondaryWeaponState;
	local X2WeaponTemplate WeaponTemplate;
	local WeaponDamageValue TierDamage;
	local name AbilityName;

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

	AbilityName = AbilityState.GetMyTemplateName();
	if (AbilityName == 'PsiPP_Soulburn')
	{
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
	}
	else if (AbilityName == 'PsiPP_Disconnect')
	{
		if (WeaponTemplate.WeaponTech == 'beam')
		{
			TierDamage = default.PsiPP_Disconnect_Damage_BM;
		}
		else if (WeaponTemplate.WeaponTech == 'magnetic')
		{
			TierDamage = default.PsiPP_Disconnect_Damage_MG;
		}
		else
		{
			TierDamage = default.PsiPP_Disconnect_Damage_CV;
		}
	}
	else
	{
		return false;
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
	local X2Effect_PersistentStatChange     ImmobiliseEffect_CV;
	local X2Effect_PersistentStatChange     ImmobiliseEffect_MG;
	local X2Effect_PersistentStatChange     ImmobiliseEffect_BM;
	local X2Condition_UnitEffects           ExcludeEffectsCondition;
	local X2Condition_UnitType              UnitTypeCondition;
	local X2Condition_PsiPP_ExcludeCharacterTemplates ExcludedCharactersCondition;
	local X2Condition_UnitEffectsApplying 	ApplyingEffectsCondition;
	local X2Condition_PsiPP_WeaponTech      WeaponTechCondition_CV;
	local X2Condition_PsiPP_WeaponTech      WeaponTechCondition_MG;
	local X2Condition_PsiPP_WeaponTech      WeaponTechCondition_BM;
	local X2Effect_PsiPP_NeuralNetwork      NetworkEffect;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Immobilise');
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_mindmerge";
	Template.Hostility = eHostility_Offensive;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.bPreventsTargetTeleport = default.PsiPP_Immobilise_PreventTargetToTeleport;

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

	// Shooter Conditions
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	ApplyingEffectsCondition = new class'X2Condition_UnitEffectsApplying';
	ApplyingEffectsCondition.AddExcludeEffect(default.PsiPP_Immobilise_EffectName, 'AA_AbilityUnavailable');
	ApplyingEffectsCondition.AddExcludeEffect(class'X2Effect_MindControl'.default.EffectName, 'AA_UnitIsMindControlling');
	Template.AbilityShooterConditions.AddItem(ApplyingEffectsCondition);

	// Target Conditions
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	UnitTypeCondition = new class'X2Condition_UnitType';
	Template.AbilityTargetConditions.AddItem(UnitTypeCondition);

	ExcludedCharactersCondition = new class'X2Condition_PsiPP_ExcludeCharacterTemplates';
	ExcludedCharactersCondition.ExcludedCharacterTemplates = default.PsiPP_Immobilise_ExcludedCharacterTemplates;
	Template.AbilityTargetConditions.AddItem(ExcludedCharactersCondition);

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeHostileToSource = false;
	UnitPropertyCondition.ExcludeFriendlyToSource = true;
	UnitPropertyCondition.ExcludeRobotic = true;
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

	ImmobiliseEffect_CV = new class'X2Effect_PersistentStatChange';
	ImmobiliseEffect_CV.EffectName = default.PsiPP_Immobilise_EffectName;
	ImmobiliseEffect_CV.DuplicateResponse = eDupe_Ignore;
	ImmobiliseEffect_CV.BuildPersistentEffect(1, true, false, true);
	ImmobiliseEffect_CV.bRemoveWhenTargetDies = true;
	ImmobiliseEffect_CV.SetDisplayInfo(ePerkBuff_Penalty, Template.LocFriendlyName, Template.GetMyLongDescription(), Template.IconImage);
	ImmobiliseEffect_CV.AddPersistentStatChange(eStat_Mobility, -default.PsiPP_Immobilise_MobilityNerf_Conv);
	ImmobiliseEffect_CV.TargetConditions.AddItem(WeaponTechCondition_CV);
	Template.AddTargetEffect(ImmobiliseEffect_CV);

	ImmobiliseEffect_MG = new class'X2Effect_PersistentStatChange';
	ImmobiliseEffect_MG.EffectName = default.PsiPP_Immobilise_EffectName;
	ImmobiliseEffect_MG.DuplicateResponse = eDupe_Ignore;
	ImmobiliseEffect_MG.BuildPersistentEffect(1, true, false, true);
	ImmobiliseEffect_MG.bRemoveWhenTargetDies = true;
	ImmobiliseEffect_MG.SetDisplayInfo(ePerkBuff_Penalty, Template.LocFriendlyName, Template.GetMyLongDescription(), Template.IconImage);
	ImmobiliseEffect_MG.AddPersistentStatChange(eStat_Mobility, -default.PsiPP_Immobilise_MobilityNerf_Mag);
	ImmobiliseEffect_MG.TargetConditions.AddItem(WeaponTechCondition_MG);
	Template.AddTargetEffect(ImmobiliseEffect_MG);

	ImmobiliseEffect_BM = new class'X2Effect_PersistentStatChange';
	ImmobiliseEffect_BM.EffectName = default.PsiPP_Immobilise_EffectName;
	ImmobiliseEffect_BM.DuplicateResponse = eDupe_Ignore;
	ImmobiliseEffect_BM.BuildPersistentEffect(1, true, false, true);
	ImmobiliseEffect_BM.bRemoveWhenTargetDies = true;
	ImmobiliseEffect_BM.SetDisplayInfo(ePerkBuff_Penalty, Template.LocFriendlyName, Template.GetMyLongDescription(), Template.IconImage);
	ImmobiliseEffect_BM.AddPersistentStatChange(eStat_Mobility, -default.PsiPP_Immobilise_MobilityNerf_Beam);
	ImmobiliseEffect_BM.TargetConditions.AddItem(WeaponTechCondition_BM);
	Template.AddTargetEffect(ImmobiliseEffect_BM);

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
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	ExcludeEffectsCondition = new class'X2Condition_UnitEffects';
	ExcludeEffectsCondition.AddExcludeEffect(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName, 'AA_DuplicateEffectIgnored');
	NetworkEffect.TargetConditions.AddItem(ExcludeEffectsCondition);
	Template.AddTargetEffect(NetworkEffect);

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'HL_Psi_MindControl';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.CinescriptCameraType = "Psionic_FireAtUnit";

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
	local X2AbilityTemplate                 Template;
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2Condition_UnitProperty          TargetProperty;
	local X2AbilityCooldown                 Cooldown;
	local X2Effect_Blind					BlindEffect;
	local X2Effect_PsiPP_NeuralNetwork		NetworkEffect;
	local X2AbilityToHitCalc_StatCheck_UnitVsUnit StatContest;
	local X2Effect_PsiPP_DodgeLoss	        DodgeLoss;
	local X2Effect_Stunned                  StunnedEffect;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_SmotheringFog');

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
	TargetProperty.ExcludeRobotic = true;
	TargetProperty.FailOnNonUnits = true;
	TargetProperty.ExcludeCivilian = true;
	TargetProperty.TreatMindControlledSquadmateAsHostile = true;
	Template.AbilityTargetConditions.AddItem(TargetProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	BlindEffect = class'X2Effect_Blind'.static.CreateBlindEffect(default.PsiPP_SmotheringFog_NumTurns, default.PsiPP_SmotheringFog_SightRadiusReduction);
	BlindEffect.bRemoveWhenSourceDies = false;
	Template.AddTargetEffect(BlindEffect);

	DodgeLoss = new class'X2Effect_PsiPP_DodgeLoss';
	DodgeLoss.Colour = eColor_Purple;
	Template.AddTargetEffect(DodgeLoss);

	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.Hostility = eHostility_Offensive;

	Template.ActivationSpeech = 'Insanity';

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'HL_Psi_MindControl';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.CinescriptCameraType = "Psionic_FireAtUnit";

	Template.PostActivationEvents.AddItem(default.EventName);

	// Add Network effect
	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	Template.AddTargetEffect(NetworkEffect);

	StunnedEffect = class'X2StatusEffects'.static.CreateStunnedStatusEffect(2, 100, false);
	StunnedEffect.bRemoveWhenSourceDies = false;
	Template.AddTargetEffect(StunnedEffect);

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
// VAR : PsiPP_Restoration_Cooldown, PsiPP_Restoration_AP_Cost, PsiPP_Restoration_ConsumeAllPoints, PsiPP_Restoration_ExcludeUnableToAct, PsiPP_Restoration_Range, PsiPP_Restoration_HealHP_Conv, PsiPP_Restoration_HealHP_Mag, PsiPP_Restoration_HealHP_Beam, PsiPP_Restoration_HealPerUse_Empower, PsiPP_Restoration_HealPerUse, PsiPP_Restoration_NumTurnOfRegen, PsiPP_Restoration_RegenPerUse_Conv, PsiPP_Restoration_RegenPerUse_Mag, PsiPP_Restoration_RegenPerUse_Beam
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
	SingleTarget.bIncludeSelf = true;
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
	UnitProperty.ExcludeRobotic = true;
	UnitProperty.ExcludeFullHealth = true;
	UnitProperty.ExcludeUnableToAct = default.PsiPP_Restoration_ExcludeUnableToAct;
	UnitProperty.TreatMindControlledSquadmateAsHostile = true;
	UnitProperty.RequireWithinRange = true;
	UnitProperty.WithinRange = `TILESTOUNITS(default.PsiPP_Restoration_Range);
	Template.AbilityTargetConditions.AddItem(UnitProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	// Add Network effect
	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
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

	// Tech check for the Healing, 1/2/3. If prof lvl 2, Heal = Heal + NetworkedUnit / 2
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
	Template.CustomFireAnim = 'HL_Psi_MindControl';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.CinescriptCameraType = "Psionic_FireAtUnit";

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

	Template = PurePassive('PsiPP_OverHeat', "img:///UILibrary_XPACK_Common.PerkIcons.str_revenge");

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

	Template = PurePassive('PsiPP_NeuralInhibition', "img:///UILibrary_PerkIcons.UIPerk_neuralfeedback");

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

	Template = PurePassive('PsiPP_MindOverMatter', "img:///UILibrary_PerkIcons.UIPerk_mentalfortress");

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
// DAMAGE : Scales with tech tier, 2/3/4, any overkill damage is dealt in an AoE around the target
// VAR : PsiPP_Disconnect_AP_Cost, PsiPP_Disconnect_ConsumeAllPoints, PsiPP_Disconnect_Cooldown, PsiPP_Disconnect_BypassSustain
// NOTE : Require unit to be networked, after attack, source is stunned
static function X2AbilityTemplate TR_PsiPP_Disconnect()
{
	local X2AbilityTemplate                 			Template;
	local X2AbilityCost_ActionPoints        			ActionPointCost;
	local X2Condition_UnitProperty          			TargetProperty;
	local X2AbilityCooldown                 			Cooldown;
	local X2Effect_PsiPP_OverKill_AoE       			OverKillDamageEffect;
	local X2Condition_UnitEffectsWithAbilitySource      EffectCondition;
	local X2Effect_RemoveEffects                         RemoveEffects;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Disconnect');

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_psibomb";
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_Disconnect_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_Disconnect_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_Disconnect_Cooldown;
	Template.AbilityCooldown = Cooldown;

	AddPsiAmpTieredDamageEffects(
		Template,
		default.PsiPP_Disconnect_Damage_CV,
		default.PsiPP_Disconnect_Damage_MG,
		default.PsiPP_Disconnect_Damage_BM,
		false,
		true,
		true,
		default.PsiPP_Disconnect_BypassSustain);

	OverKillDamageEffect = new class'X2Effect_PsiPP_OverKill_AoE';
	Template.AddTargetEffect(OverKillDamageEffect);

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	TargetProperty = new class'X2Condition_UnitProperty';
	TargetProperty.ExcludeRobotic = true;
	TargetProperty.FailOnNonUnits = true;
	TargetProperty.TreatMindControlledSquadmateAsHostile = true;
	Template.AbilityTargetConditions.AddItem(TargetProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.Hostility = eHostility_Offensive;

	Template.ActivationSpeech = 'Mindblast';

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.CinescriptCameraType = "Psionic_FireAtUnit";
	Template.PostActivationEvents.AddItem(default.EventName);

	// Require Network
	EffectCondition = new class'X2Condition_UnitEffectsWithAbilitySource';
	EffectCondition.AddRequireEffect(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName, 'AA_MissingRequiredEffect');
	Template.AbilityTargetConditions.AddItem(EffectCondition);

	// Remove Network effect from surviving targets
	RemoveEffects = new class'X2Effect_RemoveEffects';
	RemoveEffects.EffectNamesToRemove.AddItem(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName);
	Template.AddTargetEffect(RemoveEffects);

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'HL_Psi_MindControl';

//BEGIN AUTOGENERATED CODE: Template Overrides 'Soulfire'
	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";
//END AUTOGENERATED CODE: Template Overrides 'Soulfire'

	return Template;
}

// ABILITY NAME :
// ABILITY DESC :
// AP COST :
// END TURN :
// COOLDOWN :
// CHARGES :
// DAMAGE :
// VAR :
// NOTE :
static function X2AbilityTemplate TR_PsiPP_Disconnect_OverkillDamage()
{
	local X2AbilityTemplate                 Template;
	local X2Effect_PsiPP_OverKill_AoE       OverKillDamageEffect;
	local X2EventListener_PsiPP_Disconnect_Overkill    EventListener;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Disconnect_OverkillDamage');

	EventListener = new class'X2EventListener_PsiPP_Disconnect_Overkill';
	EventListener.ListenerData.Deferral = ELD_OnStateSubmitted;
	EventListener.ListenerData.EventID = 'UnitDied';
	EventListener.ListenerData.Filter = eFilter_Unit;
	EventListener.ListenerData.EventFn = class'X2EventListener_PsiPP_Disconnect_Overkill'.static.PsiPP_Disconnect_Overkill_EL;
	Template.AbilityTriggers.AddItem(EventListener);

	// Targets the unit so the blast center is its dead body
	Template.AbilityTargetStyle = default.SelfTarget;
	Template.AbilityToHitCalc = default.DeadEye;

	OverKillDamageEffect = new class'X2Effect_PsiPP_OverKill_AoE';
	OverKillDamageEffect.PsiPP_Disconnect_AoERadiusTiles = 5;
	Template.AddTargetEffect(OverKillDamageEffect);

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.CinescriptCameraType = "Psionic_FireAtUnit";

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'HL_Psi_MindControl';

//BEGIN AUTOGENERATED CODE: Template Overrides 'Soulfire'
	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";
//END AUTOGENERATED CODE: Template Overrides 'Soulfire'

	return Template;
}

// ABILITY NAME :
// ABILITY DESC :
// AP COST :
// END TURN :
// COOLDOWN :
// CHARGES :
// DAMAGE :
// VAR :
// NOTE :
static function X2AbilityTemplate TR_PsiPP_DrawPower()
{
	local X2AbilityTemplate                 Template;
	local X2AbilityCost_ActionPoints        ActionPointCost;
    local X2AbilityCooldown		            Cooldown;
	local X2Condition_UnitProperty          TargetProperty;
	// local int i;
	// local XComGameState_Unit                UnitState;
	local X2Effect_PsiPP_DrawPower	        DrawPower;
	local X2Condition_UnitEffectsWithAbilitySource           EffectCondition;
	// local X2Effect_Persistent						PersistentEffect;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_DrawPower');

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_DrawPower_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_DrawPower_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_DrawPower_Cooldown;
	Cooldown.bDoNotApplyOnHit = true;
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
	EffectCondition.AddRequireEffect(class'X2Effect_NeuralNetwork'.default.EffectName, 'AA_MissingRequiredEffect');
	Template.AbilityTargetConditions.AddItem(EffectCondition);

	//not dead, robotic, not unit, any team
	TargetProperty = new class'X2Condition_UnitProperty';
	TargetProperty.ExcludeDead = true;
	TargetProperty.ExcludeRobotic = true;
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
	Template.CinescriptCameraType = "Psionic_FireAtUnit";

	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";
	Template.ActivationSpeech = 'Mindblast';
	Template.bShowActivation = true;
	Template.CustomFireAnim = 'HL_Psi_SyphonWill';
	Template.bCrossClassEligible = false;
	Template.bFrameEvenWhenUnitIsHidden = true;

	return Template;
}

// ABILITY NAME :
// ABILITY DESC :
// AP COST :
// END TURN :
// COOLDOWN :
// CHARGES :
// DAMAGE :
// VAR :
// NOTE :
static function X2AbilityTemplate TR_PsiPP_ComeBackToMe()
{
	local X2AbilityTemplate						Template;
	local X2AbilityCooldown						Cooldown;
	local X2AbilityCost_ActionPoints			ActionPointCost;
	local X2Effect_RemoveEffects                MentalEffectRemovalEffect;
	local X2Effect_RemoveEffects                MindControlRemovalEffect;
	local X2Condition_UnitProperty              EnemyCondition;
	local X2Condition_UnitProperty              FriendCondition;
	local X2Condition_PsiPP_ComeBackToMe		SolaceCondition;
	// local X2Effect_RestoreActionPoints			RestoreApEffect;
	local X2Effect_StunRecover					StunRecoverEffect;
	local X2Condition_UnitEffectsWithAbilitySource               EffectCondition;
	local X2EventListener_PsiPP_StunAfterTurnEnd StunAfterEnd;
	// local X2Effect_Persistent						PersistentEffect;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_ComeBackToMe');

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

	StunAfterEnd = new class'X2EventListener_PsiPP_StunAfterTurnEnd';
	StunAfterEnd.ListenerData.Deferral = ELD_OnStateSubmitted;
	StunAfterEnd.ListenerData.EventID = 'PlayerTurnEnded';
	StunAfterEnd.ListenerData.Filter = eFilter_Player;
	StunAfterEnd.ListenerData.EventFn = class'X2EventListener_PsiPP_StunAfterTurnEnd'.static.PsiPP_ComeBackToMeEL;
	Template.AbilityTriggers.AddItem(StunAfterEnd);

	EffectCondition = new class'X2Condition_UnitEffectsWithAbilitySource';
	EffectCondition.AddExcludeEffect(class'X2Effect_PsiPP_NeuralNetwork_Buff'.default.EffectName, 'AA_DuplicateEffectIgnored');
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
	EnemyCondition.ExcludeFriendlyToSource = true;
	EnemyCondition.ExcludeHostileToSource = false;
	MindControlRemovalEffect.TargetConditions.AddItem(EnemyCondition);
	Template.AddTargetEffect(MindControlRemovalEffect);

    Template.ActivationSpeech = 'Inspire';
    Template.bShowActivation = true;
    Template.CustomFireAnim = 'HL_Psi_MindControl';
    Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
    Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
    Template.CinescriptCameraType = "Psionic_FireAtUnit";

	Template.ChosenActivationIncreasePerUse = class'X2AbilityTemplateManager'.default.NonAggressiveChosenActivationIncreasePerUse;

	return Template;
	}

// ABILITY NAME :
// ABILITY DESC :
// AP COST :
// END TURN :
// COOLDOWN :
// CHARGES :
// DAMAGE :
// VAR :
// NOTE :
static function X2AbilityTemplate TR_PsiPP_EmbraceVoid()
{
	local X2AbilityTemplate 						Template;
	local X2Effect_PsiPP_CostRefund 				FreeActionEffect;
	local X2Condition_PsiPP_ValidAbilityName 		NameCondition;
	local X2AbilityCooldown                         Cooldown;
	local X2Effect_PsiPP_CooldownReset              CooldownReset;
	local X2Effect_PsiPP_ActionPoint                APCost_Shinanigans;
	local X2AbilityCost_ActionPoints                ActionPointCost;
	local X2AbilityCharges                          Charges;
	local X2AbilityCost_Charges                     ChargeCost;
	local X2EventListener_PsiPP_StunAfterTurnEnd 	Trigger;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_EmbraceVoid');

	//setup
	Template.IconImage = "img:///UILibrary_MZChimeraIcons.Ability_PsiDomain";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.Hostility = eHostility_Neutral;

	// Refund AP
	FreeActionEffect = new class'X2Effect_PsiPP_CostRefund';
	FreeActionEffect.EffectName = 'PsionicConduit';
	FreeActionEffect.TriggeredEvent = 'StrainMind';
	FreeActionEffect.bShowFlyOver = true;
	FreeActionEffect.CountValueName = 'StrainMindUses';
	FreeActionEffect.MaxRefundsPerTurn = 1;
	FreeActionEffect.BuildPersistentEffect(1, false, true, false, eGameRule_PlayerTurnEnd);

	// AP Cost
	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_EmbraceVoid_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_EmbraceVoid_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Charges = new class'X2AbilityCharges';
	Charges.InitialCharges = default.PsiPP_EmbraceVoid_NumOfCharge;
	Template.AbilityCharges = Charges;

	ChargeCost = new class'X2AbilityCost_Charges';
	ChargeCost.NumCharges = default.PsiPP_EmbraceVoid_ChargeCost;
	Template.AbilityCosts.AddItem(ChargeCost);

	CooldownReset = new class'X2Effect_PsiPP_CooldownReset';
	Template.AddTargetEffect(CooldownReset);

	APCost_Shinanigans = new class'X2Effect_PsiPP_ActionPoint';
	Template.AddTargetEffect(APCost_Shinanigans);

	NameCondition = new class'X2Condition_PsiPP_ValidAbilityName';
	NameCondition.IncludeAbilityNames = default.PsiPP_EmbraceVoid_IncludedAbilities;
	Template.AbilityTargetConditions.AddItem(NameCondition);
	FreeActionEffect.AbilityShooterConditions.AddItem(NameCondition);
	Template.AddTargetEffect(FreeActionEffect);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_EmbraceVoid_Cooldown;
	Cooldown.bDoNotApplyOnHit = true;
	Template.AbilityCooldown = Cooldown;

	Trigger = new class'X2EventListener_PsiPP_StunAfterTurnEnd';
	Trigger.ListenerData.Deferral = ELD_OnStateSubmitted;
	Trigger.ListenerData.EventID = 'PlayerTurnEnded';
	Trigger.ListenerData.Filter = eFilter_Player;
	Trigger.ListenerData.EventFn = class'X2EventListener_PsiPP_StunAfterTurnEnd'.static.PsiPP_EmbraceVoidEL;
	Template.AbilityTriggers.AddItem(Trigger);
	// Add the Ability cost refund effect to the template

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.bShowActivation = true;

	Template.AbilitySourceName = 'eAbilitySource_Psionic';

	return Template;
}


DefaultProperties
{
	PsiPP_NeuralNetwork_PsiBuffEffectName = "PsiPP_NeutalNetworkPsiBuffEffectName"
	PsiPP_NeuralNetwork_PsiBuff_TriggerEventName = "PsiPP_NeuralNetwork_PsiBuff_TriggerEventName"
	PsiPP_MindMerge_EffectName="PsiPP_MindMergeEffect"
	PsiPP_Immobilise_EffectName="PsiPP_ImmobiliseEffect"
	PsiPP_MindMerge_SeverConnectionName="PsiPP_MindMerge_SeverConnection"
}
