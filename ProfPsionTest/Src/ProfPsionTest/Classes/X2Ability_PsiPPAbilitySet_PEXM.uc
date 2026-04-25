class X2Ability_PsiPPAbilitySet_PEXM extends X2Ability config(PsiPPSkills_PEXM);

//! Squaddie : Soul Burn, Void Call, MindMerge

//? Soul Burn
var config bool PsiPP_SoulBurn_ConsumeAllPoints_PEXM;
var config int PsiPP_SoulBurn_AP_Cost_PEXM;
var config int PsiPP_SoulBurn_Cooldown_PEXM;

var config WeaponDamageValue PsiPP_SoulBurn_Damage_CV_PEXM;
var config WeaponDamageValue PsiPP_SoulBurn_Damage_MG_PEXM;
var config WeaponDamageValue PsiPP_SoulBurn_Damage_BM_PEXM;
var config bool PsiPP_SoulBurn_ExcludeRobotic_PEXM;

var config int PsiPP_SoulBurn_BurnDamage_PEXM;
var config int PsiPP_SoulBurn_BurnDamage_Spread_PEXM;

var config bool PsiPP_SoulBurn_BypassSustain_PEXM;

//? Void Call
var config int PsiPP_VoidCall_AP_Cost_PEXM;
var config bool PsiPP_VoidCall_ConsumeAllPoints_PEXM;
var config bool PsiPP_VoidCall_ExcludeRobotic_PEXM;
var config int PsiPP_VoidCall_Cooldown_PEXM;
var config int PsiPP_VoidCall_Desorient_NumTurns_PEXM;
var config int PsiPP_VoidCall_Stun_NumTurns_PEXM;

//? Mind Merge
var localized string PsiPP_MindMerge_Name_PEXM, PsiPP_MindMerge_Desc_PEXM;

var config int PsiPP_MindMerge_AP_Cost_PEXM;
var config bool PsiPP_MindMerge_ConsumeAllPoints_PEXM;
var config int PsiPP_MindMerge_Cooldown_PEXM;
var config bool PsiPP_MindMerge_ExcludeRobotic_PEXM;

var config int PsiPP_MindMerge_CritBoost_CV_PEXM;
var config int PsiPP_MindMerge_OffenseBoost_CV_PEXM;
var config int PsiPP_MindMerge_ShieldHPBoost_CV_PEXM;

var config int PsiPP_MindMerge_CritBoost_MG_PEXM;
var config int PsiPP_MindMerge_OffenseBoost_MG_PEXM;
var config int PsiPP_MindMerge_ShieldHPBoost_MG_PEXM;

var config int PsiPP_MindMerge_CritBoost_BM_PEXM;
var config int PsiPP_MindMerge_OffenseBoost_BM_PEXM;
var config int PsiPP_MindMerge_ShieldHPBoost_BM_PEXM;

var config int PsiPP_MindMerge_SeverConnection_AP_Cost_PEXM;
var config bool PsiPP_MindMerge_SeverConnection_ConsumeAllPoints_PEXM;
var config int PsiPP_MindMerge_SeverConnection_Cooldown_PEXM;
var config bool PsiPP_MindMerge_SeverConnection_DoesDamage_PEXM;
var config WeaponDamageValue PsiPP_MindMerge_SeverConnection_Damage_CV_PEXM;
var config WeaponDamageValue PsiPP_MindMerge_SeverConnection_Damage_MG_PEXM;
var config WeaponDamageValue PsiPP_MindMerge_SeverConnection_Damage_BM_PEXM;

var privatewrite name PsiPP_MindMerge_SeverConnectionName_PEXM;
var name PsiPP_MindMerge_EffectName_PEXM;

//! Corporal : Immobilise, Smothering Fog, Restoration

//? Restoration
var config int PsiPP_Restoration_Cooldown_PEXM;
var config int PsiPP_Restoration_AP_Cost_PEXM;

var config bool PsiPP_Restoration_ConsumeAllPoints_PEXM;
var config bool PsiPP_Restoration_IncludeSelf_PEXM;
var config bool PsiPP_Restoration_ExcludeUnableToAct_PEXM;
var config bool PsiPP_Restoration_ExcludeRobotic_PEXM;

var config int PsiPP_Restoration_Range_PEXM;

var config array<name> PsiPP_Restoration_EffectToHeal_PEXM;
var config int PsiPP_Restoration_HealHP_Conv_PEXM;
var config int PsiPP_Restoration_HealHP_Mag_PEXM;
var config int PsiPP_Restoration_HealHP_Beam_PEXM;

var config int PsiPP_Restoration_NumTurnOfRegen_PEXM;
var config int PsiPP_Restoration_RegenPerUse_Conv_PEXM;
var config int PsiPP_Restoration_RegenPerUse_Mag_PEXM;
var config int PsiPP_Restoration_RegenPerUse_Beam_PEXM;

//? Smothering Fog
var config int PsiPP_SmotheringFog_AP_Cost_PEXM;
var config bool PsiPP_SmotheringFog_ConsumeAllPoints_PEXM;
var config bool PsiPP_SmotheringFog_ExcludeRobotic_PEXM;
var config int PsiPP_SmotheringFog_Cooldown_PEXM;
var config int PsiPP_SmotheringFog_NumTurns_PEXM;
var config int PsiPP_SmotheringFog_SightRadiusReduction_PEXM;

//? Immobilise
var config int PsiPP_Immobilise_Cooldown_PEXM;
var config int PsiPP_Immobilise_AP_Cost_PEXM;
var config bool PsiPP_Immobilise_PreventTargetToTeleport_PEXM;
var config bool PsiPP_Immobilise_ConsumeAllPoints_PEXM;
var config bool PsiPP_Immobilise_BypassSustain_PEXM;
var config bool PsiPP_Immobilise_ExcludeRobotic_PEXM;
var config WeaponDamageValue PsiPP_Immobilise_Damage_CV_PEXM;
var config WeaponDamageValue PsiPP_Immobilise_Damage_MG_PEXM;
var config WeaponDamageValue PsiPP_Immobilise_Damage_BM_PEXM;
var config int PsiPP_Immobilise_MobilityNerf_Conv_PEXM;
var config int PsiPP_Immobilise_MobilityNerf_Mag_PEXM;
var config int PsiPP_Immobilise_MobilityNerf_Beam_PEXM;
var name PsiPP_Immobilise_EffectName_PEXM;
var config array<name> PsiPP_Immobilise_ExcludeType_PEXM;

//! Sergeant : Overheat, Neural Inhibition, Mind Over Matter

//? Mind Over Matter
var config int PsiPP_MindOverMatter_DamageReduction_PEXM;
var config int PsiPP_MindOverMatter_RegenAmountPerTurn_PEXM;
var config int PsiPP_MindOverMatter_MaxRegenAmount_PEXM;
var config array<name> PsiPP_MindOverMatter_AbilitiesToIgnoreForDamageReduction_PEXM;
var config array<name> PsiPP_MindOverMatter_DamageTypesToIgnoreForDamageReduction_PEXM;

//! Lieutenant : Come Back To Me

//? Come Back To Me
var config int PsiPP_ComeBackToMe_AP_Cost_PEXM;
var config bool PsiPP_ComeBackToMe_ConsumeAllPoints_PEXM;
var config int PsiPP_ComeBackToMe_Cooldown_PEXM;

//! Captain : Turn Undead, Mind Control, Stasis

//? Turn Undead
var config int PsiPP_TurnUndead_AP_Cost_PEXM;
var config bool PsiPP_TurnUndead_ConsumeAllPoints_PEXM;
var config int PsiPP_TurnUndead_Cooldown_PEXM;
var config bool PsiPP_TurnUndead_BypassSustain_PEXM;
var config array<name> PsiPP_TurnUndead_ExcludeType_PEXM;
var config WeaponDamageValue PsiPP_TurnUndead_Attack_Damage_CV_PEXM;
var config WeaponDamageValue PsiPP_TurnUndead_Attack_Damage_MG_PEXM;
var config WeaponDamageValue PsiPP_TurnUndead_Attack_Damage_BM_PEXM;
var config bool PsiPP_TurnUndead_Attack_ExcludeRobotic_PEXM;
var config bool PsiPP_TurnUndead_Corpse_ExcludeRobotic_PEXM;

//? Mind Control
var config int PsiPP_MindControl_AP_Cost_PEXM;
var config bool PsiPP_MindControl_ConsumeAllPoints_PEXM;
var config int PsiPP_MindControl_Cooldown_PEXM;
var config bool PsiPP_MindControl_ExcludeRobotic_PEXM;
var config int PsiPP_MindControl_AmountMoveActionPointsGranted_PEXM;

//? Stasis
var config bool PsiPP_Stasis_ConsumeAllPoints_PEXM;
var config int PsiPP_Stasis_AP_Cost_PEXM;
var config int PsiPP_Stasis_Cooldown_PEXM;
var config int PsiPP_Stasis_Duration_PEXM;

//! Major : Soulscorch, Mass Hysteria, Hive Mind

//? Soul Scorch
var config float PsiPP_SoulScorch_Radius_PEXM;

//? Mass Hysteria
var config float PsiPP_MassHysteria_Radius_PEXM;


//? Embrace Void
var config int PsiPP_EmbraceVoid_Cooldown_PEXM;
var config int PsiPP_EmbraceVoid_AP_Cost_PEXM;
var config bool PsiPP_EmbraceVoid_ConsumeAllPoints_PEXM;
var config int PsiPP_EmbraceVoid_MaxRefundsPerTurn_PEXM;
var config int PsiPP_EmbraceVoid_NumOfCharge_PEXM;
var config array<name> PsiPP_EmbraceVoid_IncludedAbilities_PEXM;

//? Greater Mind Merge
var config int PsiPP_GreaterMindMerge_AP_Cost_PEXM;
var config bool PsiPP_GreaterMindMerge_ConsumeAllPoints_PEXM;
var config int PsiPP_GreaterMindMerge_NumOfCharge_PEXM;
var config int PsiPP_GreaterMindMerge_NumOfTargetsRequired_PEXM;
var config int PsiPP_GreaterMindMerge_Cooldown_PEXM;
var config bool PsiPP_GreaterMindMerge_ExcludeRobotic_PEXM;

var privatewrite name EventName;
var privatewrite name PsiPP_TurnUndead_AttackName_PEXM;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Templates;

	//! Tree name : Body, Mind, Soul

	Templates.AddItem(TR_PsiPP_ShieldedMind_PEXM());

	// Squaddie : Soul Burn, Void Call, MindMerge
	Templates.AddItem(TR_PsiPP_Soulburn_PEXM());
	Templates.AddItem(TR_PsiPP_VoidCall_PEXM());
	Templates.AddItem(TR_PsiPP_MindMerge_PEXM());

	Templates.AddItem(TR_PsiPP_MindMerge_Death_PEXM());
	Templates.AddItem(TR_PsiPP_MindMerge_SeverConnection_Passive_PEXM());
	Templates.AddItem(TR_PsiPP_MindMerge_SeverConnection_PEXM());

	// Corporal : Immobilise, Smothering Fog, Restoration
	Templates.AddItem(TR_PsiPP_Immobilise_PEXM());
	Templates.AddItem(TR_PsiPP_SmotheringFog_PEXM());
	Templates.AddItem(TR_PsiPP_Restoration_PEXM());

	// Sergeant : Overheat, Neural Inhibition, Mind Over Matter
	Templates.AddItem(TR_PsiPP_OverHeat_PEXM());
	Templates.AddItem(TR_PsiPP_NeuralInhibition_PEXM());
	Templates.AddItem(TR_PsiPP_MindOverMatter_PEXM());

	Templates.AddItem(TR_PsiPP_ComeBackToMe_PEXM());

	// Captain : Turn Undead, Mind Control, Stasis
	Templates.AddItem(TR_PsiPP_ReleaseZombie_PEXM());
	Templates.AddItem(TR_PsiPP_TurnUndead_Passive_PEXM());
	Templates.AddItem(TR_PsiPP_TurnUndead_Attack_PEXM());
	Templates.AddItem(TR_PsiPP_TurnUndead_Corpse_PEXM());
	Templates.AddItem(TR_PsiPP_MindControl_PEXM());
	Templates.AddItem(TR_PsiPP_Stasis_PEXM());

	// Major : Soulscorch, Mass Hysteria, Hive Mind
	Templates.AddItem(TR_PsiPP_SoulScorch_PEXM());
	Templates.AddItem(TR_PsiPP_MassHysteria_PEXM());

	// Colonel : Power of Many, Embrace Void, Greater Mind Merge
	Templates.AddItem(TR_PsiPP_EmbraceVoid_PEXM());
	Templates.AddItem(TR_PsiPP_GreaterMindMerge_PEXM());

	return Templates;
}

//? ----------------------------------------------------
//? -------------- PROFICIENCY ABILITIES ---------------
//? ----------------------------------------------------

static function X2AbilityTemplate TR_PsiPP_ShieldedMind_PEXM()
{
	local X2AbilityTemplate                         Template;
	local X2Effect_PsiPP_ShieldedMind_Buff			ShieldedMindEffect;

	Template = PurePassive('PsiPP_ShieldedMind_PEXM', "img:///UILibrary_MZChimeraIcons.Ability_PsionicSuplex",,'eAbilitySource_Psionic');
	Template.bDontDisplayInAbilitySummary = false;
	ShieldedMindEffect = new class'X2Effect_PsiPP_ShieldedMind_Buff';
	Template.AddShooterEffect(ShieldedMindEffect);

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
static function X2AbilityTemplate TR_PsiPP_Soulburn_PEXM()
{
	local X2AbilityTemplate                 Template;
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2Condition_UnitProperty          TargetProperty;
	local X2AbilityCooldown                 Cooldown;
	local X2Effect_Burning					BurningEffect;
	local X2Condition_AbilityProperty       OverHeatCondition;
	local X2Condition_UnitType 		   		UnitTypeCondition;
	local X2Effect_DisableWeapon            DisableWeapon;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Soulburn_PEXM');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_SQUADDIE_PRIORITY;
	Template.DisplayTargetHitChance = false;

	Template.IconImage = "img:///UILibrary_XPACK_Common.PerkIcons.UIPerk_mindscorch";
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_SoulBurn_AP_Cost_PEXM;
	if (default.PsiPP_SoulBurn_AP_Cost_PEXM <= 0) {
		ActionPointCost.bFreeCost = true;
	}
	ActionPointCost.bConsumeAllPoints = default.PsiPP_SoulBurn_ConsumeAllPoints_PEXM;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_SoulBurn_Cooldown_PEXM;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	TargetProperty = new class'X2Condition_UnitProperty';
	TargetProperty.ExcludeRobotic = default.PsiPP_SoulBurn_ExcludeRobotic_PEXM;
	TargetProperty.FailOnNonUnits = true;
	TargetProperty.TreatMindControlledSquadmateAsHostile = true;
	Template.AbilityTargetConditions.AddItem(TargetProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	AddPsiAmpTieredDamageEffects(
		Template,
		default.PsiPP_SoulBurn_Damage_CV_PEXM,
		default.PsiPP_SoulBurn_Damage_MG_PEXM,
		default.PsiPP_SoulBurn_Damage_BM_PEXM,
		false,
		true,
		false,
		default.PsiPP_SoulBurn_BypassSustain_PEXM);

	BurningEffect = class'X2StatusEffects'.static.CreateBurningStatusEffect(default.PsiPP_SoulBurn_BurnDamage_PEXM, default.PsiPP_SoulBurn_BurnDamage_Spread_PEXM);
	BurningEffect.bRemoveWhenSourceDies = false;
	Template.AddTargetEffect(BurningEffect);

	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.Hostility = eHostility_Offensive;

	Template.ActivationSpeech = 'Mindblast';

	Template.PostActivationEvents.AddItem(default.EventName);

	//* Extra effects
	DisableWeapon = new class'X2Effect_DisableWeapon';
	DisableWeapon.TargetConditions.AddItem(default.LivingTargetUnitOnlyProperty);
	Template.AddTargetEffect(DisableWeapon);

	OverHeatCondition = new class'X2Condition_AbilityProperty';
	OverHeatCondition.OwnerHasSoldierAbilities.AddItem('PsiPP_OverHeat_PEXM');
	OverHeatCondition.OwnerHasSoldierAbilities.AddItem('PsiPP_OverHeat');
	DisableWeapon.TargetConditions.AddItem(OverHeatCondition);

	UnitTypeCondition = new class'X2Condition_UnitType';
	UnitTypeCondition.ExcludeTypes.AddItem('TheLost');
	Template.AbilityTargetConditions.AddItem(UnitTypeCondition);
	Template.AbilityMultiTargetConditions.AddItem(UnitTypeCondition);

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_MindControl';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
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
static function X2AbilityTemplate TR_PsiPP_VoidCall_PEXM()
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
    local X2Condition_UnitType 		   		 UnitTypeCondition;
	
	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_VoidCall_PEXM');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_SQUADDIE_PRIORITY;

	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_sectoid_mindspin";

	// Action Cost
	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_VoidCall_AP_Cost_PEXM;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_VoidCall_ConsumeAllPoints_PEXM;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_VoidCall_Cooldown_PEXM;
	Template.AbilityCooldown = Cooldown;

	StatContest = new class'X2AbilityToHitCalc_PsiPP_VoidCall';
	Template.AbilityToHitCalc = StatContest;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	// Exclusion rules
	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeFriendlyToSource = true;
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_VoidCall_ExcludeRobotic_PEXM;
	UnitPropertyCondition.FailOnNonUnits = true;

	UnitTypeCondition = new class'X2Condition_UnitType';
	UnitTypeCondition.ExcludeTypes.AddItem('TheLost');
	Template.AbilityTargetConditions.AddItem(UnitTypeCondition);
	Template.AbilityMultiTargetConditions.AddItem(UnitTypeCondition);

	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.DisplayTargetHitChance = true;

	Template.AbilityTargetConditions.AddItem(UnitPropertyCondition);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	// Desorient effect
	DisorientedEffect = class'X2StatusEffects'.static.CreateDisorientedStatusEffect();
	DisorientedEffect.iNumTurns = default.PsiPP_VoidCall_Desorient_NumTurns_PEXM;
	DisorientedEffect.DamageTypes.AddItem('Psi');
	Template.AddTargetEffect(DisorientedEffect);

	//  Stunned effect
	StunEffect = class'X2StatusEffects'.static.CreateStunnedStatusEffect(2, default.PsiPP_VoidCall_Stun_NumTurns_PEXM);
	StunEffect.bRemoveWhenSourceDies = false;
	StunEffect.ApplyChanceFn = TR_PsiPP_VoidCall_StunChance_PEXM;
	Template.AddTargetEffect(StunEffect);

	PanicEffect = class'X2StatusEffects'.static.CreatePanickedStatusEffect();
	PanicEffect.ApplyChanceFn = TR_PsiPP_VoidCall_PanicChance_PEXM;
	Template.AddTargetEffect(PanicEffect);

	NeuralInhibitionEffect = new class'X2Effect_PsiPP_NeuralInhibition';
	NeuralInhibitionEffect.BuildPersistentEffect(1, false, false, false, eGameRule_PlayerTurnEnd);
	NeuralInhibitionEffect.ApplyChanceFn = NeuralInhibitionEffect.NeuralInhibition_ApplyChance;
	NeuralInhibitionEffect.NeuralInhibitionCooldownTurns = 2;
	Template.AddTargetEffect(NeuralInhibitionEffect);

	// Fire anim
	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_ProjectileLow';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}

	Template.ActivationSpeech = 'Insanity';

	// This action is considered 'hostile' and can be interrupted!
	Template.Hostility = eHostility_Offensive;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;

	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";

	return Template;
}

function name TR_PsiPP_VoidCall_StunChance_PEXM(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState)
{
	//  this mimics the panic hit roll without actually BEING the panic hit roll
	local XComGameState_Unit TargetUnit;
	local int AttackVal, DefendVal, TargetRoll, RandRoll;

	TargetUnit = XComGameState_Unit(kNewTargetState);
	if( TargetUnit != none )
	{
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

function name TR_PsiPP_VoidCall_PanicChance_PEXM(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState)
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
static function X2DataTemplate TR_PsiPP_MindMerge_PEXM()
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
	local X2Effect_Persistent 				TetherEffect;
	local X2Condition_PsiPP_WeaponTech      WeaponTechCondition_CV;
	local X2Condition_PsiPP_WeaponTech      WeaponTechCondition_MG;
	local X2Condition_PsiPP_WeaponTech      WeaponTechCondition_BM;
	local X2Effect_PsiPP_MindOverMatter 	PsiPP_MindOverMatter;
	local X2Condition_AbilityProperty     	MindOverMatterCondition;
	local X2Condition_UnitEffects			ExcludeEffects;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_MindMerge_PEXM');
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_mindmerge";
	Template.Hostility = eHostility_Offensive;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_SQUADDIE_PRIORITY;

	Template.AdditionalAbilities.AddItem('PsiPP_MindMerge_Death_PEXM');
	Template.AdditionalAbilities.AddItem('PsiPP_MindMerge_SeverConnection_Passive_PEXM');
	Template.AdditionalAbilities.AddItem('PsiPP_MindMerge_SeverConnection_PEXM');

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_MindMerge_AP_Cost_PEXM;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_MindMerge_ConsumeAllPoints_PEXM;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_MindMerge_Cooldown_PEXM;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	// Shooter Conditions
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	ApplyingEffectsCondition = new class'X2Condition_UnitEffectsApplying';
	ApplyingEffectsCondition.AddExcludeEffect(default.PsiPP_MindMerge_EffectName_PEXM, 'AA_AbilityUnavailable');
	ApplyingEffectsCondition.AddExcludeEffect(class'X2Effect_MindControl'.default.EffectName, 'AA_UnitIsMindControlling');
	Template.AbilityShooterConditions.AddItem(ApplyingEffectsCondition);

	ExcludeEffects = new class'X2Condition_UnitEffects';
	ExcludeEffects.AddExcludeEffect(default.PsiPP_MindMerge_EffectName_PEXM, 'AA_AbilityUnavailable');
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
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_MindMerge_ExcludeRobotic_PEXM;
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
	MindMergeEffect_CV.EffectName = default.PsiPP_MindMerge_EffectName_PEXM;
	MindMergeEffect_CV.DuplicateResponse = eDupe_Ignore;
	MindMergeEffect_CV.BuildPersistentEffect(1, true, false, true);
	MindMergeEffect_CV.bRemoveWhenTargetDies = true;
	MindMergeEffect_CV.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_MindMerge_Name_PEXM, default.PsiPP_MindMerge_Desc_PEXM, Template.IconImage);
	MindMergeEffect_CV.AddPersistentStatChange(eStat_CritChance, default.PsiPP_MindMerge_CritBoost_CV_PEXM);
	MindMergeEffect_CV.AddPersistentStatChange(eStat_Offense, default.PsiPP_MindMerge_OffenseBoost_CV_PEXM);
	MindMergeEffect_CV.AddPersistentStatChange(eStat_ShieldHP, default.PsiPP_MindMerge_ShieldHPBoost_CV_PEXM);
	MindMergeEffect_CV.TargetConditions.AddItem(WeaponTechCondition_CV);
	Template.AddTargetEffect(MindMergeEffect_CV);

	MindMergeEffect_MG = new class'X2Effect_PersistentStatChange';
	MindMergeEffect_MG.EffectName = default.PsiPP_MindMerge_EffectName_PEXM;
	MindMergeEffect_MG.DuplicateResponse = eDupe_Ignore;
	MindMergeEffect_MG.BuildPersistentEffect(1, true, false, true);
	MindMergeEffect_MG.bRemoveWhenTargetDies = true;
	MindMergeEffect_MG.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_MindMerge_Name_PEXM, default.PsiPP_MindMerge_Desc_PEXM, Template.IconImage);
	MindMergeEffect_MG.AddPersistentStatChange(eStat_CritChance, default.PsiPP_MindMerge_CritBoost_MG_PEXM);
	MindMergeEffect_MG.AddPersistentStatChange(eStat_Offense, default.PsiPP_MindMerge_OffenseBoost_MG_PEXM);
	MindMergeEffect_MG.AddPersistentStatChange(eStat_ShieldHP, default.PsiPP_MindMerge_ShieldHPBoost_MG_PEXM);
	MindMergeEffect_MG.TargetConditions.AddItem(WeaponTechCondition_MG);
	Template.AddTargetEffect(MindMergeEffect_MG);

	MindMergeEffect_BM = new class'X2Effect_PersistentStatChange';
	MindMergeEffect_BM.EffectName = default.PsiPP_MindMerge_EffectName_PEXM;
	MindMergeEffect_BM.DuplicateResponse = eDupe_Ignore;
	MindMergeEffect_BM.BuildPersistentEffect(1, true, false, true);
	MindMergeEffect_BM.bRemoveWhenTargetDies = true;
	MindMergeEffect_BM.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_MindMerge_Name_PEXM, default.PsiPP_MindMerge_Desc_PEXM, Template.IconImage);
	MindMergeEffect_BM.AddPersistentStatChange(eStat_CritChance, default.PsiPP_MindMerge_CritBoost_BM_PEXM);
	MindMergeEffect_BM.AddPersistentStatChange(eStat_Offense, default.PsiPP_MindMerge_OffenseBoost_BM_PEXM);
	MindMergeEffect_BM.AddPersistentStatChange(eStat_ShieldHP, default.PsiPP_MindMerge_ShieldHPBoost_BM_PEXM);
	MindMergeEffect_BM.TargetConditions.AddItem(WeaponTechCondition_BM);
	Template.AddTargetEffect(MindMergeEffect_BM);

	TetherEffect = new class'X2Effect_Persistent';
	TetherEffect.EffectName = 'TR_PsiPP_MindMergeEffectName_PEXM';
	TetherEffect.DuplicateResponse = eDupe_Ignore;
	TetherEffect.BuildPersistentEffect(1, true, true, true);
	TetherEffect.bRemoveWhenTargetDies = true;
	Template.AddTargetEffect(TetherEffect);

	// Extra effects
	PsiPP_MindOverMatter = new class'X2Effect_PsiPP_MindOverMatter';
	PsiPP_MindOverMatter.PsiPP_MindOverMatter_DamageReduction_Effect = default.PsiPP_MindOverMatter_DamageReduction_PEXM;
	PsiPP_MindOverMatter.PsiPP_MindOverMatter_RegenAmount = default.PsiPP_MindOverMatter_RegenAmountPerTurn_PEXM;
	PsiPP_MindOverMatter.AbilitiesToIgnoreForDamageReduction = default.PsiPP_MindOverMatter_AbilitiesToIgnoreForDamageReduction_PEXM;
	PsiPP_MindOverMatter.DamageTypesToIgnoreForDamageReduction = default.PsiPP_MindOverMatter_DamageTypesToIgnoreForDamageReduction_PEXM;
	PsiPP_MindOverMatter.HealthRegeneratedName = 'PsiPP_MindOverMatter_ShieldRegen';
	PsiPP_MindOverMatter.PsiPP_MindOverMatter_MaxRegenAmount = default.PsiPP_MindOverMatter_MaxRegenAmount_PEXM; // regen over time
	PsiPP_MindOverMatter.BuildPersistentEffect(1, true, true, false, eGameRule_PlayerTurnBegin);
	PsiPP_MindOverMatter.SetDisplayInfo(ePerkBuff_Bonus, Template.LocFriendlyName, Template.LocLongDescription, Template.IconImage,,,Template.AbilitySourceName);
	MindOverMatterCondition = new class'X2Condition_AbilityProperty';
	MindOverMatterCondition.OwnerHasSoldierAbilities.AddItem('PsiPP_MindOverMatter_PEXM');
	MindOverMatterCondition.OwnerHasSoldierAbilities.AddItem('PsiPP_MindOverMatter');
	PsiPP_MindOverMatter.TargetConditions.AddItem(MindOverMatterCondition);
	Template.AddTargetEffect(PsiPP_MindOverMatter);

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_MindControl';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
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
static function X2DataTemplate TR_PsiPP_MindMerge_Death_PEXM()
{
	local X2AbilityTemplate                           Template;
	local X2AbilityTrigger_EventListener              DeathEventListener, UnconsciousEventListener;
	local X2Condition_UnitEffectsWithAbilitySource    TargetEffectCondition;
	local X2Effect_RemoveEffects                      RemoveEffects;
	local X2Effect_Persistent                         UnconsciousEffect;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_MindMerge_Death_PEXM');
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
	TargetEffectCondition.AddRequireEffect(default.PsiPP_MindMerge_EffectName_PEXM, 'AA_UnitIsImmune');
	Template.AbilityMultiTargetConditions.AddItem(TargetEffectCondition);

	// If source unit dies / goes KO, linked units get severed and knocked unconscious
	UnconsciousEffect = class'X2StatusEffects'.static.CreateUnconsciousStatusEffect();
	UnconsciousEffect.bRemoveWhenSourceDies = false;
	Template.AddMultiTargetEffect(UnconsciousEffect);

	RemoveEffects = new class'X2Effect_RemoveEffects';
	RemoveEffects.EffectNamesToRemove.AddItem(default.PsiPP_MindMerge_EffectName_PEXM);
	RemoveEffects.EffectNamesToRemove.AddItem(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName);
	RemoveEffects.EffectNamesToRemove.AddItem('PsiPP_HiveMindEffect');
	Template.AddMultiTargetEffect(RemoveEffects);

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.MergeVisualizationFn = TR_PsiPP_MindMerge_Death_MergeVisualization_PEXM;

	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "HolyWarrior_Death";
	}

	Template.bSkipFireAction = true;
	Template.FrameAbilityCameraType = eCameraFraming_Never;

	return Template;
}

function TR_PsiPP_MindMerge_Death_MergeVisualization_PEXM(X2Action BuildTree, out X2Action VisualizationTree)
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
static function X2DataTemplate TR_PsiPP_MindMerge_SeverConnection_Passive_PEXM()
{
	local X2AbilityTemplate Template;
	local X2AbilityTrigger_EventListener EventListener;
	local X2Condition_UnitEffectsWithAbilitySource TargetEffectCondition;
	local X2Effect_RemoveEffects RemoveEffects;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_MindMerge_SeverConnection_Passive_PEXM');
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
	TargetEffectCondition.AddRequireEffect(default.PsiPP_MindMerge_EffectName_PEXM, 'AA_UnitIsImmune');
	Template.AbilityMultiTargetConditions.AddItem(TargetEffectCondition);

	RemoveEffects = new class'X2Effect_RemoveEffects';
	RemoveEffects.EffectNamesToRemove.AddItem(default.PsiPP_MindMerge_EffectName_PEXM);
	RemoveEffects.EffectNamesToRemove.AddItem(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName);
	RemoveEffects.EffectNamesToRemove.AddItem('PsiPP_HiveMindEffect');
	Template.AddTargetEffect(RemoveEffects);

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
static function X2DataTemplate TR_PsiPP_MindMerge_SeverConnection_PEXM()
{
	local X2AbilityTemplate Template;
	local X2Condition_UnitEffectsWithAbilitySource 	TargetEffectCondition;
	local X2Condition_UnitEffectsApplying 			ApplyingEffectsCondition;
	local X2Effect_RemoveEffects 					RemoveEffects;
	local X2AbilityCost_ActionPoints        		ActionPointCost;
	local X2AbilityCooldown                			Cooldown;

	`CREATE_X2ABILITY_TEMPLATE(Template, default.PsiPP_MindMerge_SeverConnectionName_PEXM);
	Template.bDontDisplayInAbilitySummary = true;
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_mindmerge";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_ShowIfAvailable;
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_SQUADDIE_PRIORITY;
	Template.Hostility = eHostility_Neutral;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_MindMerge_SeverConnection_AP_Cost_PEXM;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_MindMerge_SeverConnection_ConsumeAllPoints_PEXM;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_MindMerge_SeverConnection_Cooldown_PEXM;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);

	ApplyingEffectsCondition = new class'X2Condition_UnitEffectsApplying';
	ApplyingEffectsCondition.AddRequireEffect(default.PsiPP_MindMerge_EffectName_PEXM, 'AA_MissingRequiredEffect');
	Template.AbilityShooterConditions.AddItem(ApplyingEffectsCondition);

	Template.AbilityMultiTargetStyle = new class'X2AbilityMultiTarget_AllUnits';

	TargetEffectCondition = new class'X2Condition_UnitEffectsWithAbilitySource';
	TargetEffectCondition.AddRequireEffect(default.PsiPP_MindMerge_EffectName_PEXM, 'AA_UnitIsImmune');
	Template.AbilityMultiTargetConditions.AddItem(TargetEffectCondition);

	RemoveEffects = new class'X2Effect_RemoveEffects';
	RemoveEffects.EffectNamesToRemove.AddItem(default.PsiPP_MindMerge_EffectName_PEXM);
	RemoveEffects.EffectNamesToRemove.AddItem(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName);
	RemoveEffects.EffectNamesToRemove.AddItem('PsiPP_HiveMindEffect');
	Template.AddTargetEffect(RemoveEffects);


	if (default.PsiPP_MindMerge_SeverConnection_DoesDamage_PEXM) {
		AddPsiAmpTieredDamageEffects(
			Template,
			default.PsiPP_MindMerge_SeverConnection_Damage_CV_PEXM,
			default.PsiPP_MindMerge_SeverConnection_Damage_MG_PEXM,
			default.PsiPP_MindMerge_SeverConnection_Damage_BM_PEXM,
			true,
			true,
			true);
	}

	Template.bShowActivation = true;
	Template.CustomFireAnim = 'PsiPP_MindControl';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}

	//Template.bSkipFireAction = true;
	Template.DamagePreviewFn = TR_PsiPP_MindMerge_SeverConnection_DamagePreview_PEXM;
	Template.FrameAbilityCameraType = eCameraFraming_Never;

	return Template;
}

function bool TR_PsiPP_MindMerge_SeverConnection_DamagePreview_PEXM(XComGameState_Ability AbilityState, StateObjectReference TargetRef, out WeaponDamageValue MinDamagePreview, out WeaponDamageValue MaxDamagePreview, out int AllowsShield)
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
		TierDamage = default.PsiPP_MindMerge_SeverConnection_Damage_BM_PEXM;
	}
	else if (WeaponTemplate.WeaponTech == 'magnetic')
	{
		TierDamage = default.PsiPP_MindMerge_SeverConnection_Damage_MG_PEXM;
	}
	else
	{
		TierDamage = default.PsiPP_MindMerge_SeverConnection_Damage_CV_PEXM;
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
static function X2DataTemplate TR_PsiPP_Immobilise_PEXM()
{
	local X2AbilityTemplate                 Template;
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2AbilityCooldown                 Cooldown;
	local X2Condition_UnitProperty          UnitPropertyCondition;
	local X2Effect_PsiPP_Immobilise         ImmobiliseEffect;
	local X2Condition_UnitType              UnitTypeCondition;
	local X2Condition_UnitEffectsApplying 	ApplyingEffectsCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Immobilise_PEXM');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CORPORAL_PRIORITY;
	Template.IconImage = "img:///UILibrary_MZChimeraIcons.Ability_BindRelease";
	Template.Hostility = eHostility_Offensive;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_Immobilise_AP_Cost_PEXM;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_Immobilise_ConsumeAllPoints_PEXM;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_Immobilise_Cooldown_PEXM;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	UnitTypeCondition = new class'X2Condition_UnitType';
	UnitTypeCondition.ExcludeTypes.AddItem('TheLost');
	UnitTypeCondition.ExcludeTypes = default.PsiPP_Immobilise_ExcludeType_PEXM;
	Template.AbilityShooterConditions.AddItem(UnitTypeCondition);

	// Shooter Conditions
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	ApplyingEffectsCondition = new class'X2Condition_UnitEffectsApplying';
	ApplyingEffectsCondition.AddExcludeEffect(default.PsiPP_Immobilise_EffectName_PEXM, 'AA_AbilityUnavailable');
	ApplyingEffectsCondition.AddExcludeEffect(class'X2Effect_MindControl'.default.EffectName, 'AA_UnitIsMindControlling');
	Template.AbilityShooterConditions.AddItem(ApplyingEffectsCondition);

	// Target Conditions
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	// Prevent teleport
	Template.bPreventsTargetTeleport = default.PsiPP_Immobilise_PreventTargetToTeleport_PEXM;

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeHostileToSource = false;
	UnitPropertyCondition.ExcludeFriendlyToSource = true;
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_Immobilise_ExcludeRobotic_PEXM;
	UnitPropertyCondition.FailOnNonUnits = true;
	UnitPropertyCondition.ExcludeCivilian = true;
	UnitPropertyCondition.ExcludeStunned = true;
	Template.AbilityTargetConditions.AddItem(UnitPropertyCondition);

	ImmobiliseEffect = new class'X2Effect_PsiPP_Immobilise';
	ImmobiliseEffect.EffectName = default.PsiPP_Immobilise_EffectName_PEXM;
	//ImmobiliseEffect.DuplicateResponse = eDupe_Ignore;
	ImmobiliseEffect.BuildPersistentEffect(1, true, false, true);
	ImmobiliseEffect.bRemoveWhenTargetDies = true;
	ImmobiliseEffect.SetDisplayInfo(ePerkBuff_Penalty, Template.LocFriendlyName, Template.GetMyLongDescription(), Template.IconImage);
	ImmobiliseEffect.ConventionalAmount = -default.PsiPP_Immobilise_MobilityNerf_Conv_PEXM;
	ImmobiliseEffect.MagneticAmount = -default.PsiPP_Immobilise_MobilityNerf_Mag_PEXM;
	ImmobiliseEffect.BeamAmount = -default.PsiPP_Immobilise_MobilityNerf_Beam_PEXM;
	Template.AddTargetEffect(ImmobiliseEffect);

	AddPsiAmpTieredDamageEffects(
		Template,
		default.PsiPP_Immobilise_Damage_CV_PEXM,
		default.PsiPP_Immobilise_Damage_MG_PEXM,
		default.PsiPP_Immobilise_Damage_BM_PEXM,
		false,
		true,
		true,
		default.PsiPP_Immobilise_BypassSustain_PEXM);

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_ProjectileMedium';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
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
static function X2AbilityTemplate TR_PsiPP_SmotheringFog_PEXM()
{
	local X2AbilityTemplate                 		Template;
	local X2AbilityCost_ActionPoints        		ActionPointCost;
	local X2Condition_UnitProperty          		TargetProperty;
	local X2AbilityCooldown                 		Cooldown;
	local X2Effect_Blind							BlindEffect;
	local X2AbilityToHitCalc_StatCheck_UnitVsUnit 	StatContest;
	local X2Effect_PsiPP_DodgeLoss	        		DodgeLoss;
	local X2Condition_UnitType              		UnitTypeCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_SmotheringFog_PEXM');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CORPORAL_PRIORITY;

	Template.IconImage = "img:///UILibrary_MZChimeraIcons.Grenade_Smoke";
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_SmotheringFog_AP_Cost_PEXM;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_SmotheringFog_ConsumeAllPoints_PEXM;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_SmotheringFog_Cooldown_PEXM;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;

	StatContest = new class'X2AbilityToHitCalc_StatCheck_UnitVsUnit';
	StatContest.AttackerStat = eStat_PsiOffense;
	StatContest.DefenderStat = eStat_Defense;
	Template.AbilityToHitCalc = StatContest;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	TargetProperty = new class'X2Condition_UnitProperty';
	TargetProperty.ExcludeRobotic = default.PsiPP_SmotheringFog_ExcludeRobotic_PEXM;
	TargetProperty.FailOnNonUnits = true;
	TargetProperty.ExcludeCivilian = true;
	TargetProperty.TreatMindControlledSquadmateAsHostile = true;
	Template.AbilityTargetConditions.AddItem(TargetProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	UnitTypeCondition = new class'X2Condition_UnitType';
	UnitTypeCondition.ExcludeTypes.AddItem('TheLost');
	Template.AbilityTargetConditions.AddItem(UnitTypeCondition);
	Template.AbilityMultiTargetConditions.AddItem(UnitTypeCondition);

	BlindEffect = class'X2Effect_Blind'.static.CreateBlindEffect(default.PsiPP_SmotheringFog_NumTurns_PEXM, default.PsiPP_SmotheringFog_SightRadiusReduction_PEXM);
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
	Template.CustomFireAnim = 'PsiPP_MindControl';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}
	Template.PostActivationEvents.AddItem(default.EventName);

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
static function X2AbilityTemplate TR_PsiPP_Restoration_PEXM()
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
	local name                                  HealType;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Restoration_PEXM');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.MEDIKIT_HEAL_PRIORITY;

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_Restoration_Cooldown_PEXM;
	Template.AbilityCooldown = Cooldown;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_Restoration_AP_Cost_PEXM;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_Restoration_ConsumeAllPoints_PEXM;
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
	SingleTarget.bIncludeSelf = default.PsiPP_Restoration_IncludeSelf_PEXM;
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
	UnitProperty.ExcludeRobotic = default.PsiPP_Restoration_ExcludeRobotic_PEXM;
	UnitProperty.ExcludeFullHealth = true;
	UnitProperty.ExcludeUnableToAct = default.PsiPP_Restoration_ExcludeUnableToAct_PEXM;
	UnitProperty.TreatMindControlledSquadmateAsHostile = true;
	UnitProperty.RequireWithinRange = true;
	UnitProperty.WithinRange = `TILESTOUNITS(default.PsiPP_Restoration_Range_PEXM);
	Template.AbilityTargetConditions.AddItem(UnitProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	//	Remove all effect in PsiPP_Restoration_EffectToHeal
	RemoveEffects = new class'X2Effect_RemoveEffectsByDamageType';
	foreach default.PsiPP_Restoration_EffectToHeal_PEXM(HealType)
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
	// scaling config as the Tier2 damage bonus.
	HealEffect_CV = new class'X2Effect_PsiPP_Restoration';
	HealEffect_CV.PerUseHP = default.PsiPP_Restoration_HealHP_Conv_PEXM;
	HealEffect_CV.TargetConditions.AddItem(WeaponTechCondition_CV);
	Template.AddTargetEffect(HealEffect_CV);

	HealEffect_MG = new class'X2Effect_PsiPP_Restoration';
	HealEffect_MG.PerUseHP = default.PsiPP_Restoration_HealHP_Mag_PEXM;
	HealEffect_MG.TargetConditions.AddItem(WeaponTechCondition_MG);
	Template.AddTargetEffect(HealEffect_MG);

	HealEffect_BM = new class'X2Effect_PsiPP_Restoration';
	HealEffect_BM.PerUseHP = default.PsiPP_Restoration_HealHP_Beam_PEXM;
	HealEffect_BM.TargetConditions.AddItem(WeaponTechCondition_BM);
	Template.AddTargetEffect(HealEffect_BM);

	// Build the regeneration effect, change with tech 2/2/3.
	RegenerationEffect_CV = new class'X2Effect_Regeneration';
	RegenerationEffect_CV.BuildPersistentEffect(default.PsiPP_Restoration_NumTurnOfRegen_PEXM, false, true, false, eGameRule_PlayerTurnBegin);
	RegenerationEffect_CV.SetDisplayInfo(ePerkBuff_Bonus, Template.LocFriendlyName, Template.GetMyLongDescription(), Template.IconImage,,,Template.AbilitySourceName);
	RegenerationEffect_CV.HealAmount = default.PsiPP_Restoration_RegenPerUse_Conv_PEXM;
	RegenerationEffect_CV.TargetConditions.AddItem(WeaponTechCondition_CV);
	Template.AddTargetEffect(RegenerationEffect_CV);

	RegenerationEffect_MG = new class'X2Effect_Regeneration';
	RegenerationEffect_MG.BuildPersistentEffect(default.PsiPP_Restoration_NumTurnOfRegen_PEXM, false, true, false, eGameRule_PlayerTurnBegin);
	RegenerationEffect_MG.SetDisplayInfo(ePerkBuff_Bonus, Template.LocFriendlyName, Template.GetMyLongDescription(), Template.IconImage,,,Template.AbilitySourceName);
	RegenerationEffect_MG.HealAmount = default.PsiPP_Restoration_RegenPerUse_Mag_PEXM;
	RegenerationEffect_MG.TargetConditions.AddItem(WeaponTechCondition_MG);
	Template.AddTargetEffect(RegenerationEffect_MG);

	RegenerationEffect_BM = new class'X2Effect_Regeneration';
	RegenerationEffect_BM.BuildPersistentEffect(default.PsiPP_Restoration_NumTurnOfRegen_PEXM, false, true, false, eGameRule_PlayerTurnBegin);
	RegenerationEffect_BM.SetDisplayInfo(ePerkBuff_Bonus, Template.LocFriendlyName, Template.GetMyLongDescription(), Template.IconImage,,,Template.AbilitySourceName);
	RegenerationEffect_BM.HealAmount = default.PsiPP_Restoration_RegenPerUse_Beam_PEXM;
	RegenerationEffect_BM.TargetConditions.AddItem(WeaponTechCondition_BM);
	Template.AddTargetEffect(RegenerationEffect_BM);

	Template.bLimitTargetIcons = true;
	Template.ActivationSpeech = 'HealingAlly';
	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_MindControl';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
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
static function X2AbilityTemplate TR_PsiPP_OverHeat_PEXM()
{
	local X2AbilityTemplate				Template;

	Template = PurePassive('PsiPP_OverHeat', "img:///UILibrary_XPACK_Common.PerkIcons.str_revenge",,'eAbilitySource_Psionic');
    Template.PrerequisiteAbilities.AddItem('PsiPP_SoulBurn_PEXM');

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
static function X2AbilityTemplate TR_PsiPP_NeuralInhibition_PEXM()
{
	local X2AbilityTemplate				Template;

	Template = PurePassive('PsiPP_NeuralInhibition', "img:///UILibrary_PerkIcons.UIPerk_neuralfeedback",,'eAbilitySource_Psionic');
    Template.PrerequisiteAbilities.AddItem('PsiPP_VoidCall_PEXM');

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
static function X2AbilityTemplate TR_PsiPP_MindOverMatter_PEXM()
{
	local X2AbilityTemplate				Template;

	Template = PurePassive('PsiPP_MindOverMatter', "img:///UILibrary_PerkIcons.UIPerk_mentalfortress",,'eAbilitySource_Psionic');
    Template.PrerequisiteAbilities.AddItem('PsiPP_MindMerge_PEXM');

	return Template;
}

//? ----------------------------------------------------
//? --------------- LIEUTENANT ABILITIES ---------------
//? ----------------------------------------------------

// ABILITY NAME : PsiPP_ComeBackToMe
// ABILITY DESC : Clean any effects from an ally and remove mind control from an enemy, but the psion will be stunned at the end of the turn
// AP COST : PsiPP_ComeBackToMe_AP_Cost = 1
// END TURN : PsiPP_ComeBackToMe_ConsumeAllPoints = false
// COOLDOWN : PsiPP_ComeBackToMe_Cooldown = 4
// CHARGES : NONE
// DAMAGE : NONE
// VAR : PsiPP_ComeBackToMe_AP_Cost, PsiPP_ComeBackToMe_ConsumeAllPoints, PsiPP_ComeBackToMe_Cooldown, PsiPP_ComeBackToMe_StunDuration
// NOTE : NONE
static function X2AbilityTemplate TR_PsiPP_ComeBackToMe_PEXM()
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

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_ComeBackToMe_PEXM');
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
	ActionPointCost.iNumPoints = default.PsiPP_ComeBackToMe_AP_Cost_PEXM;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_ComeBackToMe_ConsumeAllPoints_PEXM;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_ComeBackToMe_Cooldown_PEXM;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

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
    if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}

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
static function X2AbilityTemplate TR_PsiPP_TurnUndead_Passive_PEXM()
{
	local X2AbilityTemplate                     Template;

	Template = PurePassive('PsiPP_TurnUndead_Passive_PEXM', "img:///UILibrary_PerkIcons.UIPerk_sectoid_psireanimate",,'eAbilitySource_Psionic');

	Template.AdditionalAbilities.AddItem('PsiPP_TurnUndead_Attack_PEXM');
	Template.AdditionalAbilities.AddItem('PsiPP_TurnUndead_Corpse_PEXM');


	return Template;
}

// ABILITY NAME : PsiPP_TurnUndead_Attack
// ABILITY DESC : Attack a humanoid unit; if the unit dies, raise it as a zombie
// AP COST : PsiPP_TurnUndead_AP_Cost = 1
// END TURN : PsiPP_TurnUndead_ConsumeAllPoints = false
// COOLDOWN : PsiPP_TurnUndead_Cooldown = 4
// CHARGES : NONE
// DAMAGE : NONE
// VAR : PsiPP_TurnUndead_AP_Cost, PsiPP_TurnUndead_ConsumeAllPoints, PsiPP_TurnUndead_Cooldown, PsiPP_TurnUndead_StunDuration
// NOTE : Copied from World War Lost (MergeVisualizationFn and the general layout to make it work)
static function X2DataTemplate TR_PsiPP_TurnUndead_Attack_PEXM()
{
    local X2AbilityTemplate                 Template;
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2Condition_UnitProperty 			TargetPropertyCondition;
	local X2Effect_PsiPP_TurnUndead 		SpawnPsiZombieEffect;
	local X2Condition_UnitValue 			UnitValue;
	local X2AbilityCooldown					Cooldown;
	local X2Effect_PsiPP_SharedCooldown		SharedCooldown;


	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_TurnUndead_Attack_PEXM');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CAPTAIN_PRIORITY;

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.MergeVisualizationFn = TurnUndead_MergeVisualization;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;
//BEGIN AUTOGENERATED CODE: Template Overrides 'LostAttack'
	Template.bFrameEvenWhenUnitIsHidden = true;
//END AUTOGENERATED CODE: Template Overrides 'LostAttack'

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_sectoid_psireanimate";

	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.Hostility = eHostility_Offensive;

	// Cost of the ability
	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_TurnUndead_AP_Cost_PEXM;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_TurnUndead_ConsumeAllPoints_PEXM;
	Template.AbilityCosts.AddItem(ActionPointCost);

	// Cooldown on the ability
	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_TurnUndead_Cooldown_PEXM;
	Template.AbilityCooldown = Cooldown;

	SharedCooldown = new class'X2Effect_PsiPP_SharedCooldown';
	SharedCooldown.AbilitiesToSet.AddItem('PsiPP_TurnUndead_Attack');
	SharedCooldown.SetCooldownTo = default.PsiPP_TurnUndead_Cooldown_PEXM / 2;
	Template.AddShooterEffect(SharedCooldown);

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SimpleSingleTarget;

	// Shooter Conditions
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);

	// Target Conditions
	Template.AbilityTargetConditions.AddItem(default.LivingHostileTargetProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);


	// Damage Effect
	AddPsiAmpTieredDamageEffects(
	Template,
	default.PsiPP_TurnUndead_Attack_Damage_CV_PEXM,
	default.PsiPP_TurnUndead_Attack_Damage_MG_PEXM,
	default.PsiPP_TurnUndead_Attack_Damage_BM_PEXM,
	false,
	true,
	true);

	// DO NOT CHANGE THE ORDER OF THE DAMAGE AND THIS EFFECT
	// Apply this effect to the target if it died
	SpawnPsiZombieEffect = new class'X2Effect_PsiPP_TurnUndead';
	SpawnPsiZombieEffect.BuildPersistentEffect(1);
	SpawnPsiZombieEffect.DamageTypes.AddItem('psi');

	// The unit must be organic, dead, and not an alien
	TargetPropertyCondition = new class'X2Condition_UnitProperty';
	TargetPropertyCondition.ExcludeDead = false;
	TargetPropertyCondition.ExcludeAlive = true;
	TargetPropertyCondition.ExcludeRobotic = default.PsiPP_TurnUndead_Attack_ExcludeRobotic_PEXM;
	TargetPropertyCondition.ExcludeOrganic = false;
	TargetPropertyCondition.ExcludeAlien = true;
	TargetPropertyCondition.ExcludeCivilian = false;
	TargetPropertyCondition.ExcludeCosmetic = true;
	TargetPropertyCondition.ExcludeFriendlyToSource = true;
	TargetPropertyCondition.ExcludeHostileToSource = false;
	TargetPropertyCondition.FailOnNonUnits = true;
	SpawnPsiZombieEffect.TargetConditions.AddItem(TargetPropertyCondition);
	Template.AbilityTargetConditions.AddItem(TargetPropertyCondition);

	// This effect is only valid if the target has not yet been turned into a zombie
	UnitValue = new class'X2Condition_UnitValue';
	UnitValue.AddCheckValue(class'X2Effect_PsiPP_TurnUndead'.default.TurnedZombieName, 1, eCheck_LessThan);
	SpawnPsiZombieEffect.TargetConditions.AddItem(UnitValue);

	Template.AddTargetEffect(SpawnPsiZombieEffect);
	// DO NOT CHANGE THE ORDER OF THE DAMAGE AND THIS EFFECT
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;
	Template.BuildVisualizationFn = TurnUndead_BuildVisualization;

	Template.CustomFireAnim = 'PsiPP_ProjectileLow';
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}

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
// ABILITY DESC : Reanimate a dead humanoid unit as a zombie under your control
// AP COST : PsiPP_TurnUndead_AP_Cost = 1
// END TURN : PsiPP_TurnUndead_ConsumeAllPoints = false
// COOLDOWN : PsiPP_TurnUndead_Cooldown = 6
// CHARGES : NONE
// DAMAGE : NONE
// VAR : PsiPP_TurnUndead_AP_Cost, PsiPP_TurnUndead_ConsumeAllPoints, PsiPP_TurnUndead_Cooldown
// NOTE : USED ON A CORPSE (SECTOID LIKE), cooldown is shared with the attack version of turn undead, but it is halved
static function X2AbilityTemplate TR_PsiPP_TurnUndead_Corpse_PEXM()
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
	local X2Effect_PsiPP_SharedCooldown	 SharedCooldown;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_TurnUndead_Corpse_PEXM');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CAPTAIN_PRIORITY;
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_sectoid_psireanimate";

	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.Hostility = eHostility_Offensive;

	// Cost of the ability
	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_TurnUndead_AP_Cost_PEXM;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_TurnUndead_ConsumeAllPoints_PEXM;
	Template.AbilityCosts.AddItem(ActionPointCost);

	// Cooldown on the ability
	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_TurnUndead_Cooldown_PEXM;
	Template.AbilityCooldown = Cooldown;

	SharedCooldown = new class'X2Effect_PsiPP_SharedCooldown';
	SharedCooldown.AbilitiesToSet.AddItem('PsiPP_TurnUndead_Attack');
	SharedCooldown.SetCooldownTo = default.PsiPP_TurnUndead_Cooldown_PEXM / 2;
	Template.AddShooterEffect(SharedCooldown);

	Template.AbilityTargetStyle = new class'X2AbilityTarget_Single';
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);// Prevent ability from being available when dead
	Template.AddShooterEffectExclusions();

	// Units of these types may not be turned into a zombie
	UnitTypeCondition = new class'X2Condition_UnitType';
	UnitTypeCondition.ExcludeTypes.AddItem('TheLost');
	UnitTypeCondition.ExcludeTypes = default.PsiPP_TurnUndead_ExcludeType_PEXM;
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
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_TurnUndead_Corpse_ExcludeRobotic_PEXM;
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

	Template.bSkipPerkActivationActions = true;
	Template.bSkipPerkActivationActionsSync = false;
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;
	Template.BuildVisualizationFn = TurnUndeadCorpse_BuildVisualization;
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Sectoid_PsiReanimation";
	}
	Template.CustomFireAnim = 'PsiPP_ProjectileLow';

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

static function X2AbilityTemplate TR_PsiPP_ReleaseZombie_PEXM()
{
	local X2AbilityTemplate				Template;
	local X2AbilityCost_ActionPoints    ActionPointCost;
	local X2Effect_RemoveEffects		PerkEffect;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_ReleaseZombie_PEXM');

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

static function X2AbilityTemplate TR_PsiPP_MindControl_PEXM()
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
	local X2Condition_UnitType				   UnitTypeCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_MindControl_PEXM');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CAPTAIN_PRIORITY;

	Template.IconImage = "img:///UILibrary_MZChimeraIcons.Ability_Compel";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.Hostility = eHostility_Offensive;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_MindControl_AP_Cost_PEXM;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_MindControl_ConsumeAllPoints_PEXM;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_MindControl_Cooldown_PEXM;
	Cooldown.bDoNotApplyOnHit = false;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	StatContest = new class'X2AbilityToHitCalc_PsiPP_MindControl';
	Template.AbilityToHitCalc = StatContest;

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeFriendlyToSource = true;
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_MindControl_ExcludeRobotic_PEXM;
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
	// Applies its follow-up effects regardless of the control outcome.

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
	MoveActionPointEffect.AmountOfMovePointsGranted = default.PsiPP_MindControl_AmountMoveActionPointsGranted_PEXM;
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
	MindControlFailedDebuffEffect.SetDisplayInfo(ePerkBuff_Penalty, Template.LocFriendlyName, Template.LocLongDescription, Template.IconImage,,, Template.AbilitySourceName);
	MindControlFailedDebuffEffect.AddPersistentStatChange(eStat_Dodge, -20);
	MindControlFailedDebuffEffect.AddPersistentStatChange(eStat_Will, -20);
	MindControlFailedDebuffEffect.AddPersistentStatChange(eStat_Offense, -10);
	MindControlFailedDebuffEffect.TargetConditions.AddItem(MindControlFailedCondition);
	Template.AddTargetEffect(MindControlFailedDebuffEffect);

	StunRecoverEffect = class'X2StatusEffects'.static.CreateStunRecoverEffect();
	Template.AddTargetEffect(StunRecoverEffect);

	Template.AddTargetEffect(class'X2StatusEffects'.static.CreateMindControlRemoveEffects());

	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.DisplayTargetHitChance = true;

	Template.ActivationSpeech = 'Domination';
	Template.SourceMissSpeech = 'SoldierFailsControl';

	Template.CustomFireAnim = 'PsiPP_MindControl';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}
//BEGIN AUTOGENERATED CODE: Template Overrides 'Domination'
	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";
//END AUTOGENERATED CODE: Template Overrides 'Domination'

	return Template;
}

static function X2AbilityTemplate TR_PsiPP_Stasis_PEXM()
{
	local X2AbilityTemplate 				Template;
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2Effect_Stasis                   StasisEffect;
	local X2AbilityCooldown                 Cooldown;
	local X2Effect_RemoveEffects            RemoveEffects;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Stasis_PEXM');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CAPTAIN_PRIORITY;

	Template.Hostility = eHostility_Offensive;
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_stasis";
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_Stasis_AP_Cost_PEXM;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_Stasis_ConsumeAllPoints_PEXM;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_Stasis_Cooldown_PEXM;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	Template.AbilityTargetConditions.AddItem(new class'X2Condition_StasisTarget');
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	RemoveEffects = new class'X2Effect_RemoveEffects';
	RemoveEffects.EffectNamesToRemove.AddItem(class'X2Ability_Viper'.default.BindSustainedEffectName);
	Template.AddTargetEffect(RemoveEffects);

	StasisEffect = new class'X2Effect_Stasis';
	StasisEffect.BuildPersistentEffect(default.PsiPP_Stasis_Duration_PEXM, false, false, false, eGameRule_PlayerTurnBegin);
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
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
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
static function X2AbilityTemplate TR_PsiPP_SoulScorch_PEXM()
{
	local X2AbilityTemplate							Template;
	local X2Effect_ApplyWeaponDamage				WeaponDamageEffect;
	local X2Condition_UnitImmunities				UnitImmunityCondition;
	local X2AbilityMultiTarget_Radius				RadiusMultiTarget;
	local X2AbilityCost_ActionPoints        		ActionPointCost;
	local X2AbilityCooldown							Cooldown;
	local X2Condition_UnitProperty					UnitPropertyCondition;
	local X2Condition_UnitType						UnitTypeCondition;
	local X2Effect_DisableWeapon					DisableWeapon;
	local X2Effect_Burning							BurningEffect;
	local WeaponDamageValue                  		SoulScorchDamageCV;
	local WeaponDamageValue                  		SoulScorchDamageMG;
	local WeaponDamageValue                  		SoulScorchDamageBM;
	local X2Condition_AbilityProperty				OverHeatCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_SoulScorch_PEXM');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_SQUADDIE_PRIORITY;

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_sectoid_mindspin";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.Hostility = eHostility_Offensive;
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;

    Template.PrerequisiteAbilities.AddItem('PsiPP_Soulburn_PEXM');
	Template.OverrideAbilities.AddItem('PsiPP_Soulburn_PEXM');
    Template.bFriendlyFireWarning = false;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_Soulburn_AP_Cost_PEXM;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_Soulburn_ConsumeAllPoints_PEXM;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_Soulburn_Cooldown_PEXM;
	Template.AbilityCooldown = Cooldown;

	WeaponDamageEffect = new class'X2Effect_ApplyWeaponDamage';
	WeaponDamageEffect.bIgnoreBaseDamage = true;
	WeaponDamageEffect.DamageTag = 'MZCinderBlast';
	Template.AddTargetEffect(WeaponDamageEffect);

	UnitImmunityCondition = new class'X2Condition_UnitImmunities';
	UnitImmunityCondition.AddExcludeDamageType('Fire');
	UnitImmunityCondition.bOnlyOnCharacterTemplate=false;
	Template.AbilityTargetConditions.AddItem(UnitImmunityCondition);

	Template.AbilityMultiTargetConditions.AddItem( default.LivingTargetUnitOnlyProperty );

	RadiusMultiTarget = new class'X2AbilityMultiTarget_Radius';
	RadiusMultiTarget.fTargetRadius = default.PsiPP_SoulScorch_Radius_PEXM;
	RadiusMultiTarget.bIgnoreBlockingCover = true;
	Template.AbilityMultiTargetStyle = RadiusMultiTarget;

	Template.AbilityToHitCalc = default.DeadEye;

	SoulScorchDamageCV = default.PsiPP_SoulBurn_Damage_CV_PEXM;
	SoulScorchDamageMG = default.PsiPP_SoulBurn_Damage_MG_PEXM;
	SoulScorchDamageBM = default.PsiPP_SoulBurn_Damage_BM_PEXM;

	AddPsiAmpTieredDamageEffects(
		Template,
		SoulScorchDamageCV,
		SoulScorchDamageMG,
		SoulScorchDamageBM,
		false,
		true,
		true,
		default.PsiPP_SoulBurn_BypassSustain_PEXM);

	AddPsiAmpTieredSoulScorchFalloffDamageEffects(
		Template,
		SoulScorchDamageCV,
		SoulScorchDamageMG,
		SoulScorchDamageBM,
		true,
		true,
		true,
		default.PsiPP_SoulBurn_BypassSustain_PEXM);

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
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_SoulBurn_ExcludeRobotic_PEXM;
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

	BurningEffect = class'X2StatusEffects'.static.CreateBurningStatusEffect(default.PsiPP_SoulBurn_BurnDamage_PEXM, default.PsiPP_SoulBurn_BurnDamage_Spread_PEXM);
	BurningEffect.bRemoveWhenSourceDies = false;
	Template.AddTargetEffect(BurningEffect);
	Template.AddMultiTargetEffect(BurningEffect);

	DisableWeapon = new class'X2Effect_DisableWeapon';
	DisableWeapon.TargetConditions.AddItem(default.LivingTargetUnitOnlyProperty);
	Template.AddTargetEffect(DisableWeapon);
	Template.AddMultiTargetEffect(DisableWeapon);

	OverHeatCondition = new class'X2Condition_AbilityProperty';
	OverHeatCondition.OwnerHasSoldierAbilities.AddItem('PsiPP_OverHeat_PEXM');
	OverHeatCondition.OwnerHasSoldierAbilities.AddItem('PsiPP_OverHeat');
	DisableWeapon.TargetConditions.AddItem(OverHeatCondition);

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_MindControl';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;
	Template.TargetingMethod = class'X2TargetingMethod_PsiPP_MassHysteria';
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}
	//Template.DamagePreviewFn = PsiPP_SoulScorch_DamagePreview;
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
		TierDamage = default.PsiPP_SoulBurn_Damage_BM_PEXM;
	}
	else if (WeaponTemplate.WeaponTech == 'magnetic')
	{
		TierDamage = default.PsiPP_SoulBurn_Damage_MG_PEXM;
	}
	else
	{
		TierDamage = default.PsiPP_SoulBurn_Damage_CV_PEXM;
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

// ABILITY NAME : PsiPP_MassHysteria
// ABILITY DESC : Void Call is now an area of effect attack
// AP COST : NONE (PASSIVE)
// END TURN : NONE (PASSIVE)
// COOLDOWN : NONE (PASSIVE)
// CHARGES : NONE (PASSIVE)
// DAMAGE : NONE (PASSIVE)
// VAR : NONE (PASSIVE)
// NOTE : NONE (PASSIVE)
static function X2AbilityTemplate TR_PsiPP_MassHysteria_PEXM()
{
	local X2AbilityTemplate                  Template;
	local X2AbilityCost_ActionPoints         ActionPointCost;
	local X2AbilityToHitCalc_PsiPP_VoidCall  StatContest;
	local X2AbilityCooldown                  Cooldown;
	local X2Condition_UnitProperty           UnitPropertyCondition;
	local X2Condition_UnitImmunities	     UnitImmunityCondition;
	local X2AbilityMultiTarget_Radius        RadiusMultiTarget;
	local X2Effect_PersistentStatChange      DisorientedEffect;
	local X2Effect_Stunned                   StunEffect;
	local X2Effect_Panicked                  PanicEffect;
	local X2Effect_PsiPP_NeuralInhibition    NeuralInhibitionEffect;
	local X2Condition_UnitType				 UnitTypeCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_MassHysteria_PEXM');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_SQUADDIE_PRIORITY;

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_sectoid_mindspin";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.Hostility = eHostility_Offensive;
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.bFriendlyFireWarning = false;

	Template.OverrideAbilities.AddItem('PsiPP_VoidCall_PEXM');
    Template.PrerequisiteAbilities.AddItem('PsiPP_VoidCall_PEXM');

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_VoidCall_AP_Cost_PEXM;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_VoidCall_ConsumeAllPoints_PEXM;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_VoidCall_Cooldown_PEXM;
	Template.AbilityCooldown = Cooldown;

	StatContest = new class'X2AbilityToHitCalc_PsiPP_VoidCall';
	Template.AbilityToHitCalc = StatContest;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeFriendlyToSource = true;
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_VoidCall_ExcludeRobotic_PEXM;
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

	RadiusMultiTarget = new class'X2AbilityMultiTarget_Radius';
	RadiusMultiTarget.fTargetRadius = default.PsiPP_MassHysteria_Radius_PEXM;
	RadiusMultiTarget.bIgnoreBlockingCover = true;
	Template.AbilityMultiTargetStyle = RadiusMultiTarget;

	DisorientedEffect = class'X2StatusEffects'.static.CreateDisorientedStatusEffect();
	DisorientedEffect.iNumTurns = default.PsiPP_VoidCall_Desorient_NumTurns_PEXM;
	DisorientedEffect.DamageTypes.AddItem('Psi');
	Template.AddTargetEffect(DisorientedEffect);
	Template.AddMultiTargetEffect(DisorientedEffect);

	StunEffect = class'X2StatusEffects'.static.CreateStunnedStatusEffect(2, default.PsiPP_VoidCall_Stun_NumTurns_PEXM);
	StunEffect.bRemoveWhenSourceDies = false;
	StunEffect.ApplyChanceFn = TR_PsiPP_VoidCall_StunChance_PEXM;
	Template.AddTargetEffect(StunEffect);
	Template.AddMultiTargetEffect(StunEffect);

	PanicEffect = class'X2StatusEffects'.static.CreatePanickedStatusEffect();
	PanicEffect.ApplyChanceFn = TR_PsiPP_VoidCall_PanicChance_PEXM;
	Template.AddTargetEffect(PanicEffect);
	Template.AddMultiTargetEffect(PanicEffect);

	NeuralInhibitionEffect = new class'X2Effect_PsiPP_NeuralInhibition';
	NeuralInhibitionEffect.BuildPersistentEffect(1, false, false, false, eGameRule_PlayerTurnEnd);
	NeuralInhibitionEffect.ApplyChanceFn = NeuralInhibitionEffect.NeuralInhibition_ApplyChance;
	NeuralInhibitionEffect.NeuralInhibitionCooldownTurns = 2;
	Template.AddTargetEffect(NeuralInhibitionEffect);
	Template.AddMultiTargetEffect(NeuralInhibitionEffect);

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_ProjectileLow';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}
	Template.TargetingMethod = class'X2TargetingMethod_PsiPP_MassHysteria';
	Template.ActivationSpeech = 'Insanity';
	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";

	return Template;
}

//? ----------------------------------------------------
//? -------------- COLONEL ABILITIES -------------------
//? ----------------------------------------------------

// ABILITY NAME : PsiPP_EmbraceVoid
// ABILITY DESC : Reset psi cooldowns, next psi free, psi abilities not turn-ending this turn, then stun at next player turn
static function X2AbilityTemplate TR_PsiPP_EmbraceVoid_PEXM()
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

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_EmbraceVoid_PEXM');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_COLONEL_PRIORITY;

	Template.IconImage = "img:///UILibrary_MZChimeraIcons.Ability_Levitation";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.Hostility = eHostility_Neutral;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_EmbraceVoid_AP_Cost_PEXM;
	if (default.PsiPP_EmbraceVoid_AP_Cost_PEXM <= 0) {
		ActionPointCost.bFreeCost = true;
	}
	ActionPointCost.bConsumeAllPoints = default.PsiPP_EmbraceVoid_ConsumeAllPoints_PEXM;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_EmbraceVoid_Cooldown_PEXM;
	Template.AbilityCooldown = Cooldown;

	Charges = new class'X2AbilityCharges';
	Charges.InitialCharges = default.PsiPP_EmbraceVoid_NumOfCharge_PEXM;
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
	NextPsiFreeEffect.MaxRefundsPerTurn = default.PsiPP_EmbraceVoid_MaxRefundsPerTurn_PEXM; //refund 1 action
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
	NoTurnEndingEffect.IncludedAbilityNames = default.PsiPP_EmbraceVoid_IncludedAbilities_PEXM;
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
// ABILITY DESC : Mind Merge benefits to all allies for 1 turn; stuns self at next turn begin
static function X2AbilityTemplate TR_PsiPP_GreaterMindMerge_PEXM()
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
	local X2Effect_PsiPP_MindOverMatter 				PsiPP_MindOverMatter;
	local X2Condition_AbilityProperty      				MindOverMatterCondition;
	local X2Effect_PsiPP_SetUnitValue       			SetPendingBeginTurnStun;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_GreaterMindMerge_PEXM');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_COLONEL_PRIORITY;

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_mindmerge2";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.Hostility = eHostility_Offensive;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_GreaterMindMerge_AP_Cost_PEXM;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_GreaterMindMerge_ConsumeAllPoints_PEXM;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Charges = new class'X2AbilityCharges';
	Charges.InitialCharges = default.PsiPP_GreaterMindMerge_NumOfCharge_PEXM;
	Template.AbilityCharges = Charges;

	ChargeCost = new class'X2AbilityCost_Charges';
	ChargeCost.NumCharges = 1;
	Template.AbilityCosts.AddItem(ChargeCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_GreaterMindMerge_Cooldown_PEXM;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SelfTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	MultiTargetStyle = new class'X2AbilityMultiTarget_AllUnits';
	MultiTargetStyle.NumTargetsRequired = default.PsiPP_GreaterMindMerge_NumOfTargetsRequired_PEXM;
	Template.AbilityMultiTargetStyle = MultiTargetStyle;

	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeFriendlyToSource = false;
	UnitPropertyCondition.ExcludeHostileToSource = true;
	UnitPropertyCondition.ExcludeRobotic = default.PsiPP_GreaterMindMerge_ExcludeRobotic_PEXM;
	UnitPropertyCondition.ExcludeCivilian = true;
	UnitPropertyCondition.ExcludeStunned = true;
	UnitPropertyCondition.FailOnNonUnits = true;
	Template.AbilityMultiTargetConditions.AddItem(UnitPropertyCondition);

	ExcludeEffectsCondition = new class'X2Condition_UnitEffects';
	ExcludeEffectsCondition.AddExcludeEffect(class'X2Effect_MindControl'.default.EffectName, 'AA_UnitIsMindControlled');
	ExcludeEffectsCondition.AddExcludeEffect(default.PsiPP_MindMerge_EffectName_PEXM, 'AA_AbilityUnavailable');
	Template.AbilityMultiTargetConditions.AddItem(ExcludeEffectsCondition);

	WeaponTechCondition_CV = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_CV.WeaponTech = 'conventional';

	WeaponTechCondition_MG = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_MG.WeaponTech = 'magnetic';

	WeaponTechCondition_BM = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_BM.WeaponTech = 'beam';

	MindMergeEffect_CV = new class'X2Effect_PersistentStatChange';
	MindMergeEffect_CV.EffectName = default.PsiPP_MindMerge_EffectName_PEXM;
	MindMergeEffect_CV.DuplicateResponse = eDupe_Refresh;
	MindMergeEffect_CV.BuildPersistentEffect(1, true, false, true);
	MindMergeEffect_CV.bRemoveWhenTargetDies = true;
	MindMergeEffect_CV.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_MindMerge_Name_PEXM, default.PsiPP_MindMerge_Desc_PEXM, Template.IconImage);
	MindMergeEffect_CV.AddPersistentStatChange(eStat_CritChance, default.PsiPP_MindMerge_CritBoost_CV_PEXM);
	MindMergeEffect_CV.AddPersistentStatChange(eStat_Offense, default.PsiPP_MindMerge_OffenseBoost_CV_PEXM);
	MindMergeEffect_CV.AddPersistentStatChange(eStat_ShieldHP, default.PsiPP_MindMerge_ShieldHPBoost_CV_PEXM);
	MindMergeEffect_CV.TargetConditions.AddItem(WeaponTechCondition_CV);
	Template.AddMultiTargetEffect(MindMergeEffect_CV);

	MindMergeEffect_MG = new class'X2Effect_PersistentStatChange';
	MindMergeEffect_MG.EffectName = default.PsiPP_MindMerge_EffectName_PEXM;
	MindMergeEffect_MG.DuplicateResponse = eDupe_Refresh;
	MindMergeEffect_MG.BuildPersistentEffect(1, true, false, true);
	MindMergeEffect_MG.bRemoveWhenTargetDies = true;
	MindMergeEffect_MG.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_MindMerge_Name_PEXM, default.PsiPP_MindMerge_Desc_PEXM, Template.IconImage);
	MindMergeEffect_MG.AddPersistentStatChange(eStat_CritChance, default.PsiPP_MindMerge_CritBoost_MG_PEXM);
	MindMergeEffect_MG.AddPersistentStatChange(eStat_Offense, default.PsiPP_MindMerge_OffenseBoost_MG_PEXM);
	MindMergeEffect_MG.AddPersistentStatChange(eStat_ShieldHP, default.PsiPP_MindMerge_ShieldHPBoost_MG_PEXM);
	MindMergeEffect_MG.TargetConditions.AddItem(WeaponTechCondition_MG);
	Template.AddMultiTargetEffect(MindMergeEffect_MG);

	MindMergeEffect_BM = new class'X2Effect_PersistentStatChange';
	MindMergeEffect_BM.EffectName = default.PsiPP_MindMerge_EffectName_PEXM;
	MindMergeEffect_BM.DuplicateResponse = eDupe_Refresh;
	MindMergeEffect_BM.BuildPersistentEffect(1, true, false, true);
	MindMergeEffect_BM.bRemoveWhenTargetDies = true;
	MindMergeEffect_BM.SetDisplayInfo(ePerkBuff_Bonus, default.PsiPP_MindMerge_Name_PEXM, default.PsiPP_MindMerge_Desc_PEXM, Template.IconImage);
	MindMergeEffect_BM.AddPersistentStatChange(eStat_CritChance, default.PsiPP_MindMerge_CritBoost_BM_PEXM);
	MindMergeEffect_BM.AddPersistentStatChange(eStat_Offense, default.PsiPP_MindMerge_OffenseBoost_BM_PEXM);
	MindMergeEffect_BM.AddPersistentStatChange(eStat_ShieldHP, default.PsiPP_MindMerge_ShieldHPBoost_BM_PEXM);
	MindMergeEffect_BM.TargetConditions.AddItem(WeaponTechCondition_BM);
	Template.AddMultiTargetEffect(MindMergeEffect_BM);

	PsiPP_MindOverMatter = new class'X2Effect_PsiPP_MindOverMatter';
	PsiPP_MindOverMatter.PsiPP_MindOverMatter_DamageReduction_Effect = default.PsiPP_MindOverMatter_DamageReduction_PEXM;
	PsiPP_MindOverMatter.PsiPP_MindOverMatter_RegenAmount = default.PsiPP_MindOverMatter_RegenAmountPerTurn_PEXM;
	PsiPP_MindOverMatter.AbilitiesToIgnoreForDamageReduction = default.PsiPP_MindOverMatter_AbilitiesToIgnoreForDamageReduction_PEXM;
	PsiPP_MindOverMatter.DamageTypesToIgnoreForDamageReduction = default.PsiPP_MindOverMatter_DamageTypesToIgnoreForDamageReduction_PEXM;
	PsiPP_MindOverMatter.HealthRegeneratedName = 'PsiPP_MindOverMatter_ShieldRegen';
	PsiPP_MindOverMatter.PsiPP_MindOverMatter_MaxRegenAmount = default.PsiPP_MindOverMatter_MaxRegenAmount_PEXM;
	PsiPP_MindOverMatter.BuildPersistentEffect(1, true, true, false, eGameRule_PlayerTurnBegin);
	PsiPP_MindOverMatter.SetDisplayInfo(ePerkBuff_Bonus, Template.LocFriendlyName, Template.LocLongDescription, Template.IconImage,,,Template.AbilitySourceName);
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
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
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
    PsiPP_MindMerge_EffectName_PEXM="PsiPP_MindMergeEffect"
	PsiPP_Immobilise_EffectName_PEXM="PsiPP_ImmobiliseEffect"
	PsiPP_MindMerge_SeverConnectionNam_PEXM="PsiPP_MindMerge_SeverConnection"
	PsiPP_TurnUndead_AttackName_PEXM="PsiPP_TurnUndead_Attack"
}