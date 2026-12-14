class X2Ability_PsiPP_AWC extends X2Ability config(PsiPPSkills_AWC);

var config int PsiPP_Refocus_AimBuff;
var config int PsiPP_Refocus_WillBuff;
var config int PsiPP_Refocus_PsiBuff;
var localized string PsiPP_RefocusBonusDesc;

var config bool PsiPP_Recall_ConsumeAllPoints;
var config int PsiPP_Recall_AP_Cost;
var config int PsiPP_Recall_Cooldown;
var config bool PsiPP_Recall_ExcludeRoboticTargets;

var config bool PsiPP_Fuse_ConsumeAllPoints;
var config int PsiPP_Fuse_AP_Cost;
var config int PsiPP_Fuse_Cooldown;
var config bool PsiPP_Fuse_BlindAllInAoE;

var privatewrite name FuseEventName;
var privatewrite name FusePostEventName;
var privatewrite name RefocusTriggerEventName;

var config bool PsiPP_Pillar_ConsumeAllPoints;
var config int PsiPP_Pillar_AP_Cost;
var config int PsiPP_Pillar_Cooldown;
var config int PsiPP_Pillar_NumOfTurns;

var config bool PsiPP_ControlledOutburst_ConsumeAllPoints;
var config int PsiPP_ControlledOutburst_AP_Cost;
var config int PsiPP_ControlledOutburst_Cooldown;
var config int PsiPP_ControlledOutburst_Turn;
var config bool PsiPP_ControlledOutburst_ExcludeRoboticTargets;

var config bool PsiPP_Blink_ConsumeAllPoints;
var config int PsiPP_Blink_AP_Cost;
var config int PsiPP_Blink_Range;
var config int PsiPP_Blink_Cooldown;

var config int PsiPP_MindBurst_AP_Cost;
var config int PsiPP_MindBurst_Cooldown;
var config int PsiPP_MindBurst_DamageBuff;
var config WeaponDamageValue PsiPP_MindBurst_Damage_CV;
var config WeaponDamageValue PsiPP_MindBurst_Damage_MG;
var config WeaponDamageValue PsiPP_MindBurst_Damage_BM;
var config bool PsiPP_MindBurst_ConsumeAllPoints;
var config bool PsiPP_MindBurst_ExcludeRoboticTargets;

var config int PsiPP_HuntersMark_AP_Cost;
var config int PsiPP_HuntersMark_Cooldown;
var config bool PsiPP_HuntersMark_ConsumeAllPoints;
var config int PsiPP_HuntersMark_CritBonus_CV;
var config int PsiPP_HuntersMark_CritBonus_MG;
var config int PsiPP_HuntersMark_CritBonus_BM;
var config bool PsiPP_HuntersMark_ExcludeRoboticTargets;

var config int PsiPP_MeltArmour_AP_Cost;
var config int PsiPP_MeltArmour_Cooldown;
var config int PsiPP_MeltArmour_AcidDuration;
var config int PsiPP_MeltArmour_AcidDamage;
var config bool PsiPP_MeltArmour_ConsumeAllPoints;
var config WeaponDamageValue PsiPP_MeltArmour_Damage_CV;
var config WeaponDamageValue PsiPP_MeltArmour_Damage_MG;
var config WeaponDamageValue PsiPP_MeltArmour_Damage_BM;
var config bool PsiPP_MeltArmour_ExcludeRoboticTargets;
var config bool PsiPP_MeltArmour_ExcludeRoboticNetworkTargets;

var config bool PsiPP_Phoenix_ConsumeAllPoints;
var config int PsiPP_Phoenix_AP_Cost;
var config int PsiPP_Phoenix_Cooldown;
var config int PsiPP_Phoenix_NumTurnOfRegen;
var config int PsiPP_Phoenix_HealHP_Beam;
var config int PsiPP_Phoenix_HealHP_Mag;
var config int PsiPP_Phoenix_HealHP_Conv;
var config int PsiPP_Phoenix_RegenPerUse_Beam;
var config int PsiPP_Phoenix_RegenPerUse_Mag;
var config int PsiPP_Phoenix_RegenPerUse_Conv;

var config int PsiPP_WitchHunter_BoltCasterPierce;
var config int PsiPP_WitchHunter_BurningDamage;
var config int PsiPP_WitchHunter_BurningDuration;

var config bool PsiPP_KineticWave_ConsumeAllPoints;
var config int PsiPP_KineticWave_ConeWidth;
var config int PsiPP_KineticWave_ConeLength;
var config int PsiPP_KineticWave_KnockbackDistance;
var config int PsiPP_KineticWave_DesorientChance;
var config int PsiPP_KineticWave_DesorientNumTurn;
var config int PsiPP_KineticWave_AP_Cost;
var config int PsiPP_KineticWave_Cooldown;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Templates;

    Templates.AddItem(TR_PsiPP_Blink());
    Templates.AddItem(TR_PsiPP_KineticWave());
	Templates.AddItem(TR_PsiPP_Pillar());
	Templates.AddItem(TR_PsiPP_Refocus());
	Templates.AddItem(TR_PsiPP_Phoenix());
	Templates.AddItem(TR_PsiPP_WitchHunter());
	Templates.AddItem(TR_PsiPP_MindBurst());
	Templates.AddItem(TR_PsiPP_HuntersMark());
	Templates.AddItem(TR_PsiPP_MeltArmour());
	Templates.AddItem(PurePassive('PsiPP_WitchHunter_Passive', "img:///UILibrary_MZChimeraIcons.Ammo_Dragon", false, 'eAbilitySource_Psionic', true));
	Templates.AddItem(TR_PsiPP_Recall());
	Templates.AddItem(TR_PsiPP_Fuse());
	Templates.AddItem(TR_PsiPP_FusePostActivationConcealmentBreaker());
	Templates.AddItem(TR_PsiPP_ControlledOutburst());

	return Templates;
}

// ABILITY NAME : PsiPP_KineticWave
// ABILITY DESC : Project a wave of energy that knocks back enemies
// AP COST : PsiPP_KineticWave_AP_Cost = 1
// END TURN : PsiPP_KineticWave_ConsumeAllPoints = true
// COOLDOWN : PsiPP_KineticWave_Cooldown = 5
// CHARGES : NONE
// DAMAGE : NONE
// VAR : PsiPP_KineticWave_Range, PsiPP_KineticWave_Width, PsiPP_KineticWave_DesorientChance, PsiPP_KineticWave_DesorientNumTurn, PsiPP_KineticWave_AP_Cost, PsiPP_KineticWave_ConsumeAllPoints, PsiPP_KineticWave_Cooldown
// NOTE : In a line, 10 range and 3 width. Use PsiOffence vs Defense for hit calc. 50% chance to disorient
static function X2AbilityTemplate TR_PsiPP_KineticWave()
{
	local X2AbilityTemplate                 Template;	
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2AbilityTarget_Cursor            CursorTarget;
	local X2AbilityMultiTarget_Cone         ConeMultiTarget;
	local X2AbilityCooldown					Cooldown;
	local X2Effect_Knockback                KnockbackEffect;
	local X2Effect_PersistentStatChange     DisorientedEffect;
	local X2Effect_PsiPP_Immobilise			ImmobiliseEffect;
	local X2Condition_AbilityProperty		ImmobiliseCondition;
	local X2Condition_UnitType				UnitTypeCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_KineticWave');
	Template.IconImage = "img:///UILibrary_XPACK_Common.PerkIcons.UIPerk_harborwave";
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.Hostility = eHostility_Offensive;
	
	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_KineticWave_AP_Cost;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_KineticWave_Cooldown;
	Template.AbilityCooldown = Cooldown;

	CursorTarget = new class'X2AbilityTarget_Cursor';
	CursorTarget.FixedAbilityRange = 20;
	Template.AbilityTargetStyle = CursorTarget;
	
	ConeMultiTarget = new class'X2AbilityMultiTarget_Cone';
	ConeMultiTarget.bUseWeaponRadius = true;
	ConeMultiTarget.ConeEndDiameter = default.PsiPP_KineticWave_ConeWidth * class'XComWorldData'.const.WORLD_StepSize;
	ConeMultiTarget.ConeLength = default.PsiPP_KineticWave_ConeLength * class'XComWorldData'.const.WORLD_StepSize;
	Template.AbilityMultiTargetStyle = ConeMultiTarget;

	KnockbackEffect = new class'X2Effect_Knockback';
	KnockbackEffect.KnockbackDistance = default.PsiPP_KineticWave_KnockbackDistance;
   	KnockbackEffect.ApplyChanceFn = PsiPP_KineticWave_KnockbackChance;
	KnockbackEffect.OnlyOnDeath = false;
	Template.AddMultiTargetEffect(KnockbackEffect);

	// disorient effect
	DisorientedEffect = class'X2StatusEffects'.static.CreateDisorientedStatusEffect();
	DisorientedEffect.iNumTurns = default.PsiPP_KineticWave_DesorientNumTurn;
	DisorientedEffect.ApplyChanceFn = PsiPP_KineticWave_DisorientChance;
	DisorientedEffect.DamageTypes.AddItem('Psi');
	Template.AddMultiTargetEffect(DisorientedEffect);

	// If the caster has Immobilise, also apply its mobility nerf
	ImmobiliseCondition = new class'X2Condition_AbilityProperty';
	ImmobiliseCondition.OwnerHasSoldierAbilities.AddItem('PsiPP_Immobilise');

	ImmobiliseEffect = new class'X2Effect_PsiPP_Immobilise';
	ImmobiliseEffect.ConventionalAmount = -class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Immobilise_MobilityNerf_Conv;
	ImmobiliseEffect.MagneticAmount = -class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Immobilise_MobilityNerf_Mag;
	ImmobiliseEffect.BeamAmount = -class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Immobilise_MobilityNerf_Beam;
	ImmobiliseEffect.TargetConditions.AddItem(ImmobiliseCondition);
	Template.AddMultiTargetEffect(ImmobiliseEffect);

	UnitTypeCondition = new class'X2Condition_UnitType';
	UnitTypeCondition.ExcludeTypes.AddItem('TheLost');


	Template.TargetingMethod = class'X2TargetingMethod_Cone';

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);

	Template.AddShooterEffectExclusions();

	Template.AbilityTriggers.AddItem(new class'X2AbilityTrigger_PlayerInput');
	
	Template.bCheckCollision = true;
	Template.bAffectNeighboringTiles = true;
	Template.bFragileDamageOnly = true;

	Template.CustomFireAnim = 'PsiPP_ProjectileHigh';
	Template.ActionFireClass = class'X2Action_Fire_Flamethrower';

	Template.ActivationSpeech = 'Nulllance';
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Soldier_HeavyWeapons";
	}

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;

	Template.SuperConcealmentLoss = class'X2AbilityTemplateManager'.default.SuperConcealmentStandardShotLoss;
	Template.ChosenActivationIncreasePerUse = class'X2AbilityTemplateManager'.default.StandardShotChosenActivationIncreasePerUse;
	Template.bFrameEvenWhenUnitIsHidden = true;	

	return Template;	
}


function name PsiPP_KineticWave_KnockbackChance(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState)
{
	local XComGameState_Unit SourceUnit, TargetUnit;
	local int AttackVal, DefendVal, TargetRoll, RandRoll;

	`log("KineticWave : Calculating Knockback Chance for Kinetic Wave", class'X2Ability_PsiPPAbilitySet'.default.EnableLog, 'PsiPP_PsiSpecialist');
	SourceUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	TargetUnit = XComGameState_Unit(kNewTargetState);
	if( TargetUnit != none )
	{
		AttackVal = SourceUnit.GetCurrentStat(eStat_PsiOffense);
		DefendVal = TargetUnit.GetCurrentStat(eStat_Defense);
		`log("KineticWave : Target Unit found for Knockback Chance Calculation. Attack:" @ AttackVal @ "Defense:" @ DefendVal, class'X2Ability_PsiPPAbilitySet'.default.EnableLog, 'PsiPP_PsiSpecialist');
		TargetRoll = AttackVal - DefendVal;
		`log("KineticWave : Calculated Target Roll for Knockback Chance:" @ TargetRoll, class'X2Ability_PsiPPAbilitySet'.default.EnableLog, 'PsiPP_PsiSpecialist');
		TargetRoll = Clamp(TargetRoll, 0, 100);
		RandRoll = `SYNC_RAND_STATIC(100);
		if( RandRoll < TargetRoll )
		{
			`log("KineticWave : Knockback successful for target:" @ kNewTargetState.ObjectID, class'X2Ability_PsiPPAbilitySet'.default.EnableLog, 'PsiPP_PsiSpecialist');
			return 'AA_Success';
		}
		else
		{
			`log("KineticWave : Knockback failed for target:" @ kNewTargetState.ObjectID, class'X2Ability_PsiPPAbilitySet'.default.EnableLog, 'PsiPP_PsiSpecialist');
		}
	}

	return 'AA_EffectChanceFailed';
}

function name PsiPP_KineticWave_DisorientChance(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState)
{
	local int RandRoll;
	local int ChanceToApply;

	if( XComGameState_Unit(kNewTargetState) == none )
	{
		return 'AA_EffectChanceFailed';
	}

	ChanceToApply = Clamp(default.PsiPP_KineticWave_DesorientChance, 0, 100);
	RandRoll = `SYNC_RAND_STATIC(100);

	if( RandRoll < ChanceToApply )
	{
		return 'AA_Success';
	}

	return 'AA_EffectChanceFailed';
}


// ABILITY NAME : PsiPP_Pillar
// ABILITY DESC : Summon a Pillar of Psi Energy
// AP COST : PsiPP_Pillar_AP_Cost = 1
// END TURN : PsiPP_Pillar_ConsumeAllPoints = false
// COOLDOWN : PsiPP_Pillar_Cooldown = 3
// CHARGES : NONE
// DAMAGE : NONE (BUFF)
// VAR : PsiPP_Pillar_AP_Cost, PsiPP_Pillar_Cooldown, PsiPP_Pillar_NumOfTurns, PsiPP_Pillar_ConsumeAllPoints
// NOTE : Last for PsiPP_Pillar_NumOfTurns
static function X2AbilityTemplate TR_PsiPP_Pillar()
{
	local X2AbilityTemplate				Template;
	local X2AbilityTarget_Cursor		Cursor;
	local X2AbilityMultiTarget_Radius	RadiusMultiTarget;
	local X2AbilityCost_ActionPoints	ActionPointCost;
	local X2Effect_PsiPP_Pillar				PillarEffect;
	local X2AbilityCooldown				Cooldown;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Pillar');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CORPORAL_PRIORITY;

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.TargetingMethod = class'X2TargetingMethod_Pillar';

	Cursor = new class'X2AbilityTarget_Cursor';
	Cursor.bRestrictToSquadsightRange = true;
	Template.AbilityTargetStyle = Cursor;

	RadiusMultiTarget = new class'X2AbilityMultiTarget_Radius';
	RadiusMultiTarget.fTargetRadius = 0.25;
	Template.AbilityMultiTargetStyle = RadiusMultiTarget;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_Pillar_AP_Cost;
	ActionPointCost.bConsumeAllPoints=false;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_Pillar_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.CustomFireAnim = 'HL_Pillar';
	Template.ActivationSpeech = 'Pillar';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.Hostility = eHostility_Defensive;
	Template.IconImage = "img:///UILibrary_XPACK_Common.PerkIcons.UIPerk_Pillar";
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";
	Template.ConcealmentRule = eConceal_Always;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	PillarEffect = new class'X2Effect_PsiPP_Pillar';
	PillarEffect.BuildPersistentEffect(1, false, true, false, eGameRule_PlayerTurnBegin);	
	PillarEffect.DestructibleArchetype = "FX_Templar_Pillar.Pillar_Destructible";
	PillarEffect.Duration = default.PsiPP_Pillar_NumOfTurns;
	Template.AddShooterEffect(PillarEffect);

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = Pillar_BuildVisualization;
	Template.DefaultSourceItemSlot = eInvSlot_SecondaryWeapon;

	Template.SuperConcealmentLoss = 0;
	Template.ChosenActivationIncreasePerUse = 0;

	return Template;
}

function Pillar_BuildVisualization(XComGameState VisualizeGameState)
{
    local XComGameState_Destructible DestructibleState;
    local VisualizationActionMetadata BuildTrack;

    TypicalAbility_BuildVisualization(VisualizeGameState);

    foreach VisualizeGameState.IterateByClassType(class'XComGameState_Destructible', DestructibleState)
    {
        break;
    }
    `assert(DestructibleState != none);

    BuildTrack.StateObject_NewState = DestructibleState;
    BuildTrack.StateObject_OldState = DestructibleState;
    BuildTrack.VisualizeActor = `XCOMHISTORY.GetVisualizer(DestructibleState.ObjectID);

    //class'X2Action_WaitForAbilityEffect'.static.AddToVisualizationTree(BuildTrack, VisualizeGameState.GetContext());
    class'X2Action_ShowSpawnedDestructible'.static.AddToVisualizationTree(BuildTrack, VisualizeGameState.GetContext());
}


// ABILITY NAME : PsiPP_Refocus
// ABILITY DESC : Hunker Down improves stats
// AP COST : NONE (Passive)
// END TURN : YES (Hunker Down)
// COOLDOWN : NONE (Passive)
// CHARGES : NONE
// DAMAGE : NONE (Buff)
// VAR : PsiPP_Refocus_AimBuff, PsiPP_Refocus_WillBuff, PsiPP_Refocus_PsiBuff
// NOTE : NONE
static function X2AbilityTemplate TR_PsiPP_Refocus()
{
	local X2AbilityTemplate Template;
	local X2AbilityTrigger_EventListener EventListener;
	local X2Effect_PersistentStatChange StatChangeEffect;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Refocus');

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_neuraldamping";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
	Template.bDisplayInUITooltip = false;
	Template.Hostility = eHostility_Neutral;
	Template.AbilityTargetStyle = default.SelfTarget;
	Template.AbilityToHitCalc = default.DeadEye;

	EventListener = new class'X2AbilityTrigger_EventListener';
	EventListener.ListenerData.Deferral = ELD_OnStateSubmitted;
	EventListener.ListenerData.EventFn = class'XComGameState_Ability'.static.AbilityTriggerEventListener_Self;
	EventListener.ListenerData.EventID = default.RefocusTriggerEventName;
	EventListener.ListenerData.Filter = eFilter_Unit;
	Template.AbilityTriggers.AddItem(EventListener);

	StatChangeEffect = new class'X2Effect_PersistentStatChange';
	StatChangeEffect.EffectName = 'PsiPP_Refocus';
	StatChangeEffect.BuildPersistentEffect(1, false, true, false, eGameRule_PlayerTurnBegin);
	StatChangeEffect.AddPersistentStatChange(eStat_Offense, default.PsiPP_Refocus_AimBuff);
	StatChangeEffect.AddPersistentStatChange(eStat_Will, default.PsiPP_Refocus_WillBuff);
	StatChangeEffect.AddPersistentStatChange(eStat_PsiOffense, default.PsiPP_Refocus_PsiBuff);
	StatChangeEffect.SetDisplayInfo(ePerkBuff_Bonus, Template.LocFriendlyName, Template.LocLongDescription, Template.IconImage, true,, Template.AbilitySourceName);
	Template.AddTargetEffect(StatChangeEffect);

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.bSkipFireAction = true;

	//AddIconPassive(Template);

	return Template;
}

// ABILITY NAME : PsiPP_Blink
// ABILITY DESC : Teleport a short distance for free
// AP COST : PsiPP_Blink_AP_Cost = 0 (FREE ACTION)
// END TURN : PsiPP_Blink_ConsumeAllPoints = false
// COOLDOWN : PsiPP_Blink_Cooldown = 4
// CHARGES : NONE
// DAMAGE : NONE
// VAR : PsiPP_Blink_AP_Cost, PsiPP_Blink_ConsumeAllPoints, PsiPP_Blink_Cooldown, PsiPP_Blink_Range
// NOTE : Range of 6 tiles
static function X2DataTemplate TR_PsiPP_Blink()
{
	local X2AbilityTemplate Template;
	local X2AbilityCost_ActionPoints ActionPointCost;
	local X2AbilityCooldown Cooldown;
	local X2AbilityTarget_Cursor CursorTarget;
	local X2AbilityMultiTarget_Radius RadiusMultiTarget;
	local X2AbilityTrigger_PlayerInput InputTrigger;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Blink');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CORPORAL_PRIORITY;

	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = EAbilityIconBehavior_AlwaysShow;
	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_codex_teleport";

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_Blink_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_Blink_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_Blink_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.TargetingMethod = class'X2TargetingMethod_Teleport';

	InputTrigger = new class'X2AbilityTrigger_PlayerInput';
	Template.AbilityTriggers.AddItem(InputTrigger);

	Template.AbilityToHitCalc = default.DeadEye;

	CursorTarget = new class'X2AbilityTarget_Cursor';
	CursorTarget.bRestrictToSquadsightRange = true;
	CursorTarget.FixedAbilityRange = default.PsiPP_Blink_Range; // 6
	Template.AbilityTargetStyle = CursorTarget;

	RadiusMultiTarget = new class'X2AbilityMultiTarget_Radius';
	RadiusMultiTarget.fTargetRadius = 0.25; // small amount so it just grabs one tile
	Template.AbilityMultiTargetStyle = RadiusMultiTarget;

	// Shooter Conditions
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	//// Damage Effect
	Template.AbilityMultiTargetConditions.AddItem(default.LivingTargetUnitOnlyProperty);

	Template.ModifyNewContextFn = class'X2Ability_Cyberus'.static.Teleport_ModifyActivatedAbilityContext;
	Template.BuildNewGameStateFn = class'X2Ability_Cyberus'.static.Teleport_BuildGameState;
	Template.BuildVisualizationFn = PsiPP_Blink_BuildVisualization;
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Cyberus_Teleport";
	}
	Template.CustomFireAnim='PsiPP_BlinkStart';
	Template.CustomFireKillAnim='PsiPP_BlinkEnd';


//BEGIN AUTOGENERATED CODE: Template Overrides 'Teleport'
	Template.bFrameEvenWhenUnitIsHidden = true;
//END AUTOGENERATED CODE: Template Overrides 'Teleport'

	return Template;
}

simulated function PsiPP_Blink_BuildVisualization(XComGameState VisualizeGameState)
{
	local XComGameStateHistory History;
	local XComGameStateContext_Ability  AbilityContext;
	local StateObjectReference InteractingUnitRef;
	local VisualizationActionMetadata EmptyTrack, BuildTrack, ActionMetadata;
	local X2Action_MoveVisibleTeleport CasterTeleport;
	local XComGameStateVisualizationMgr VisMgr;
	//local X2Action_MoveBegin CasterMoveBegin;
	local X2Action_MoveEnd CasterMoveEnd;
	local X2AbilityTemplate AbilityTemplate;
	local X2Action_PlaySoundAndFlyOver SoundAndFlyover;
	local X2Action_MoveTurn MoveTurnAction;
	local int i, j;
	local XComGameState_WorldEffectTileData WorldDataUpdate;
	local X2VisualizerInterface TargetVisualizerInterface;

	local Array<X2Action> NodesToParentToWait;
	local int ScanAction;

	History = `XCOMHISTORY;
	VisMgr = `XCOMVISUALIZATIONMGR;

	AbilityContext = XComGameStateContext_Ability(VisualizeGameState.GetContext());
	InteractingUnitRef = AbilityContext.InputContext.SourceObject;

	AbilityTemplate = class'XComGameState_Ability'.static.GetMyTemplateManager().FindAbilityTemplate(AbilityContext.InputContext.AbilityTemplateName);

	//****************************************************************************************
	//Configure the visualization track for the source
	//****************************************************************************************
	BuildTrack = EmptyTrack;
	BuildTrack.StateObject_OldState = History.GetGameStateForObjectID(InteractingUnitRef.ObjectID, eReturnType_Reference, VisualizeGameState.HistoryIndex - 1);
	BuildTrack.StateObject_NewState = VisualizeGameState.GetGameStateForObjectID(InteractingUnitRef.ObjectID);
	BuildTrack.VisualizeActor = History.GetVisualizer(InteractingUnitRef.ObjectID);

	SoundAndFlyOver = X2Action_PlaySoundAndFlyOver(class'X2Action_PlaySoundAndFlyover'.static.AddToVisualizationTree(BuildTrack, AbilityContext));
	SoundAndFlyOver.SetSoundAndFlyOverParameters(None, AbilityTemplate.LocFlyOverText, '', eColor_Good);

	// Turn to face the target action. The target location is the center of the ability's radius, stored in the 0 index of the TargetLocations
	MoveTurnAction = X2Action_MoveTurn(class'X2Action_MoveTurn'.static.AddToVisualizationTree(BuildTrack, AbilityContext));
	MoveTurnAction.m_vFacePoint = AbilityContext.InputContext.TargetLocations[0];

	// move action
	class'X2VisualizerHelpers'.static.ParsePath(AbilityContext, BuildTrack);

	CasterTeleport = X2Action_MoveVisibleTeleport(VisMgr.GetNodeOfType(VisMgr.BuildVisTree, class'X2Action_MoveVisibleTeleport', BuildTrack.VisualizeActor));
	CasterTeleport.ParamsStart.AnimName = AbilityTemplate.CustomFireAnim;
	CasterTeleport.ParamsStop.AnimName = AbilityTemplate.CustomFireKillAnim;
	//CasterMoveBegin = X2Action_MoveBegin(VisMgr.GetNodeOfType(VisMgr.BuildVisTree, class'X2Action_MoveBegin', BuildTrack.VisualizeActor));
	CasterMoveEnd = X2Action_MoveEnd(VisMgr.GetNodeOfType(VisMgr.BuildVisTree, class'X2Action_MoveEnd', BuildTrack.VisualizeActor));

	//****************************************************************************************
	//Stuff for applying effects to multitargets (generally, around landing location for teleport)
	//****************************************************************************************

	foreach VisualizeGameState.IterateByClassType(class'XComGameState_WorldEffectTileData', WorldDataUpdate)
	{
		ActionMetadata = EmptyTrack;
		ActionMetadata.VisualizeActor = none;
		ActionMetadata.StateObject_NewState = WorldDataUpdate;
		ActionMetadata.StateObject_OldState = WorldDataUpdate;

		for (i = 0; i < AbilityTemplate.AbilityTargetEffects.Length; ++i)
		{
			AbilityTemplate.AbilityTargetEffects[i].AddX2ActionsForVisualization(VisualizeGameState, ActionMetadata, AbilityContext.FindTargetEffectApplyResult(AbilityTemplate.AbilityTargetEffects[i]));
		}

	}

	//****************************************************************************************
	//Configure the visualization track for the targets
	//****************************************************************************************
	for( i = 0; i < AbilityContext.InputContext.MultiTargets.Length; ++i )
	{
		InteractingUnitRef = AbilityContext.InputContext.MultiTargets[i];
		ActionMetadata = EmptyTrack;
		ActionMetadata.StateObject_OldState = History.GetGameStateForObjectID(InteractingUnitRef.ObjectID, eReturnType_Reference, VisualizeGameState.HistoryIndex - 1);
		ActionMetadata.StateObject_NewState = VisualizeGameState.GetGameStateForObjectID(InteractingUnitRef.ObjectID);
		ActionMetadata.VisualizeActor = History.GetVisualizer(InteractingUnitRef.ObjectID);

		class'X2Action_WaitForAbilityEffect'.static.AddToVisualizationTree(ActionMetadata, AbilityContext);
		for( j = 0; j < AbilityContext.ResultContext.MultiTargetEffectResults[i].Effects.Length; ++j )
		{
			AbilityContext.ResultContext.MultiTargetEffectResults[i].Effects[j].AddX2ActionsForVisualization(VisualizeGameState, ActionMetadata, AbilityContext.ResultContext.MultiTargetEffectResults[i].ApplyResults[j]);
		}

		TargetVisualizerInterface = X2VisualizerInterface(ActionMetadata.VisualizeActor);
		if( TargetVisualizerInterface != none )
		{
			//Allow the visualizer to do any custom processing based on the new game state. For example, units will create a death action when they reach 0 HP.
			TargetVisualizerInterface.BuildAbilityEffectsVisualization(VisualizeGameState, ActionMetadata);
		}
	}

	// Reparent all of the apply weapon damage actions to the CasterMoveEnd, so it happens on landing.
	VisMgr.GetNodesOfType(VisMgr.BuildVisTree, class'X2Action_ApplyWeaponDamageToUnit', NodesToParentToWait);
	for( ScanAction = 0; ScanAction < NodesToParentToWait.Length; ++ScanAction )
	{
		VisMgr.DisconnectAction(NodesToParentToWait[ScanAction]);
		VisMgr.ConnectAction(NodesToParentToWait[ScanAction], VisMgr.BuildVisTree, false, CasterMoveEnd);
		//VisMgr.ConnectAction(CasterMoveEnd, VisMgr.BuildVisTree, false, NodesToParentToWait[ScanAction]);
	}

	VisMgr.GetNodesOfType(VisMgr.BuildVisTree, class'X2Action_ApplyWeaponDamageToTerrain', NodesToParentToWait);
	for( ScanAction = 0; ScanAction < NodesToParentToWait.Length; ++ScanAction )
	{
		VisMgr.DisconnectAction(NodesToParentToWait[ScanAction]);
		VisMgr.ConnectAction(NodesToParentToWait[ScanAction], VisMgr.BuildVisTree, false, CasterMoveEnd);
		//VisMgr.ConnectAction(CasterMoveEnd, VisMgr.BuildVisTree, false, NodesToParentToWait[ScanAction]);
	}
}

// ABILITY NAME : PsiPP_WitchHunter
// ABILITY DESC : Attacks against Psionic enemies set them on fire, also improves the Boltcaster
// AP COST : NONE (PASSIVE)
// END TURN : NONE (PASSIVE)
// COOLDOWN : NONE (PASSIVE)
// CHARGES : NONE (PASSIVE)
// DAMAGE : NONE (PASSIVE)
// VAR : PsiPP_WitchHunter_BoltCasterPierce
// NOTE : Pierce 3 Armor if using Boltcaster. Copied from "WitchHunt" from Iridar's perk pack (Event listener & vis)
static private function X2AbilityTemplate TR_PsiPP_WitchHunter()
{
	local X2AbilityTemplate					Template;
	local X2AbilityTrigger_EventListener	Trigger;
	local X2Condition_UnitProperty			UnitProperty;
	local X2Effect_PsiPP_WitchHunter		PierceEffect;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_WitchHunter');

	// Icon Setup
	Template.IconImage = "img:///UILibrary_MZChimeraIcons.Ammo_Dragon";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';	
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
	// Targeting and Triggering
	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityToHitCalc = default.DeadEye;

	Trigger = new class'X2AbilityTrigger_EventListener';	
	Trigger.ListenerData.EventID = 'AbilityActivated';
	Trigger.ListenerData.Deferral = ELD_OnStateSubmitted;
	Trigger.ListenerData.Filter = eFilter_Unit;
	Trigger.ListenerData.Priority = 40;
	Trigger.ListenerData.EventFn = class'Help'.static.WitchHunt_EventListenerTrigger_Shot;
	Template.AbilityTriggers.AddItem(Trigger);

	// Shooter Conditions
	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);

	UnitProperty = new class'X2Condition_UnitProperty';
	UnitProperty.ExcludeAlive = false;
	UnitProperty.ExcludeDead = true;
	UnitProperty.ExcludeFriendlyToSource = true;
	UnitProperty.ExcludeHostileToSource = false;
	UnitProperty.TreatMindControlledSquadmateAsHostile = true;
	UnitProperty.ExcludeNonPsionic = true;
	Template.AbilityTargetConditions.AddItem(UnitProperty);

	// Ability Effects
	Template.bAllowAmmoEffects = false;
	Template.bAllowBonusWeaponEffects = false;
	Template.bAllowFreeFireWeaponUpgrade = false;
	Template.AddTargetEffect(class'X2StatusEffects'.static.CreateBurningStatusEffect(default.PsiPP_WitchHunter_BurningDamage, default.PsiPP_WitchHunter_BurningDuration));

	PierceEffect = new class'X2Effect_PsiPP_WitchHunter';
	PierceEffect.BuildPersistentEffect(1, true, false, false);
	PierceEffect.Pierce = default.PsiPP_WitchHunter_BoltCasterPierce;
	Template.AddShooterEffect(PierceEffect);

	// State and Vis
	Template.FrameAbilityCameraType = eCameraFraming_Never; 
	Template.bSkipExitCoverWhenFiring = true;
	Template.bSkipFireAction = true;
	Template.bShowActivation = true;
	Template.bUsesFiringCamera = false;
	Template.Hostility = eHostility_Neutral;

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = WitchHunt_BuildVisualization;
	Template.MergeVisualizationFn = WitchHunt_MergeVisualization;
	Template.BuildInterruptGameStateFn = none;

	Template.AdditionalAbilities.AddItem('PsiPP_WitchHunter_Passive');

	return Template;
}

// Copied from Witch Hunter perk, for the Bounty Hunter mod by Iridar
final static function WitchHunt_BuildVisualization(XComGameState VisualizeGameState)
{	
	local XComGameStateVisualizationMgr		VisMgr;
	local XComGameStateContext_Ability		AbilityContext;
	local array<X2Action>					FindActions;
	local X2Action							FindAction;
	local X2Action							ChildAction;
	local X2Action_MarkerNamed				EmptyAction;
	local X2Action_ApplyWeaponDamageToTerrain			DamageTerrainAction;

	class'X2Ability'.static.TypicalAbility_BuildVisualization(VisualizeGameState);

	VisMgr = `XCOMVISUALIZATIONMGR;
	AbilityContext = XComGameStateContext_Ability(VisualizeGameState.GetContext());

	VisMgr.GetNodesOfType(VisMgr.BuildVisTree, class'X2Action_ApplyWeaponDamageToTerrain', FindActions);

	foreach FindActions(FindAction)
	{
		DamageTerrainAction = X2Action_ApplyWeaponDamageToTerrain(FindAction);
		foreach DamageTerrainAction.ChildActions(ChildAction)
		{
			VisMgr.ConnectAction(ChildAction, VisMgr.BuildVisTree, false, DamageTerrainAction);
		}

		// Nuke the original action out of the tree.
		EmptyAction = X2Action_MarkerNamed(class'X2Action'.static.CreateVisualizationActionClass(class'X2Action_MarkerNamed', AbilityContext));
		EmptyAction.SetName("ReplaceDamageTerrainAction");
		VisMgr.ReplaceNode(EmptyAction, DamageTerrainAction);
	}
}

// Copied from Witch Hunter perk, for the Bounty Hunter mod by Iridar
final static function WitchHunt_MergeVisualization(X2Action BuildTree, out X2Action VisualizationTree)
{
	local XComGameStateVisualizationMgr		VisMgr;
	local array<X2Action>					FindActions;
	local X2Action							FindAction;
	local X2Action							FireAction;
	local X2Action_MarkerTreeInsertBegin	MarkerStart;
	local X2Action_MarkerTreeInsertEnd		MarkerEnd;
	local X2Action							WaitAction;
	local X2Action							ChildAction;
	local X2Action_MarkerNamed				MarkerAction;
	local array<X2Action>					MarkerActions;
	local array<X2Action>					DamageUnitActions;
	local array<X2Action>					DamageTerrainActions;
	local XComGameStateContext_Ability		AbilityContext;
	local VisualizationActionMetadata		ActionMetadata;
	local bool								bFoundHistoryIndex;

	VisMgr = `XCOMVISUALIZATIONMGR;
	AbilityContext = XComGameStateContext_Ability(BuildTree.StateChangeContext);
	
	//	Find all Fire Actions in the triggering ability's Vis Tree performed by the unit that used the WitchHunt.
	VisMgr.GetNodesOfType(VisualizationTree, class'X2Action_Fire', FindActions,, AbilityContext.InputContext.SourceObject.ObjectID);
	
	// Find all Damage Unit / Damage Terrain actions in the triggering ability visualization tree that are playing on the primary target of the follow up shot.
	// Damage Terrain actions play the damage flyover for damageable non-unit objects, like Alien Relay.
	VisMgr.GetNodesOfType(VisualizationTree, class'X2Action_ApplyWeaponDamageToUnit', DamageUnitActions,, AbilityContext.InputContext.PrimaryTarget.ObjectID);
	VisMgr.GetNodesOfType(VisualizationTree, class'X2Action_ApplyWeaponDamageToTerrain', DamageTerrainActions,, AbilityContext.InputContext.PrimaryTarget.ObjectID);

	// If there are several Fire Actions in the triggering ability tree (e.g. Faceoff), we need to find the right Fire Action that fires at the same target this instance of Follow Up Shot was fired at.
	// This info is not stored in the Fire Action itself, so we find the needed Fire Action by looking at its children Damage Unit / Damage Terrain actions,
	// as well as the visualization index recorded in WitchHunt's context by its ability trigger.
	foreach FindActions(FireAction)
	{
		if (FireAction.StateChangeContext.AssociatedState.HistoryIndex == AbilityContext.DesiredVisualizationBlockIndex)
		{	
			foreach FireAction.ChildActions(ChildAction)
			{
				if (DamageTerrainActions.Find(ChildAction) != INDEX_NONE)
				{
					bFoundHistoryIndex = true;
					break;
				}
				if (DamageUnitActions.Find(ChildAction) != INDEX_NONE)
				{
					bFoundHistoryIndex = true;
					break;
				}
			}
		}

		if (bFoundHistoryIndex)
				break;
	}

	// If we didn't find the correct Fire Action, we call the failsafe Merge Vis Function,
	// which will make both Singe's Target Effects apply seperately after the triggering ability's visualization finishes.
	if (!bFoundHistoryIndex)
	{
		`LOG("WARNING ::" @ GetFuncName() @ "Failed to find the correct Fire Action, using a failsafe.",, 'WOTCIridarPerkPack');
		AbilityContext.SuperMergeIntoVisualizationTree(BuildTree, VisualizationTree);
		return;
	}

	// Find the start and end of the WitchHunt's Vis Tree
	MarkerStart = X2Action_MarkerTreeInsertBegin(VisMgr.GetNodeOfType(BuildTree, class'X2Action_MarkerTreeInsertBegin'));
	MarkerEnd = X2Action_MarkerTreeInsertEnd(VisMgr.GetNodeOfType(BuildTree, class'X2Action_MarkerTreeInsertEnd'));

	// Will need these later to tie the shoelaces.
	VisMgr.GetNodesOfType(VisualizationTree, class'X2Action_MarkerNamed', MarkerActions);

	//	Add a Wait For Effect Action after the triggering ability's Fire Action. This will allow Singe's Effects to visualize the moment the triggering ability connects with the target.
	ActionMetaData = FireAction.Metadata;
	WaitAction = class'X2Action_WaitForAbilityEffect'.static.AddToVisualizationTree(ActionMetaData, AbilityContext, false, FireAction);

	//	Insert the Singe's Vis Tree right after the Wait For Effect Action
	VisMgr.ConnectAction(MarkerStart, VisualizationTree, false, WaitAction);

	// Main part of Merge Vis is done, now we just tidy up the ending part. 
	// As I understood from MrNice, this is necessary to make sure Vis will look fine if Fire Action ends before Singe finishes visualizing
	// Cycle through Marker Actions we got earlier and find the 'Join' Marker that comes after the Triggering Shot's Fire Action.
	foreach MarkerActions(FindAction)
	{
		MarkerAction = X2Action_MarkerNamed(FindAction);

		if (MarkerAction.MarkerName == 'Join' && MarkerAction.StateChangeContext.AssociatedState.HistoryIndex == AbilityContext.DesiredVisualizationBlockIndex)
		{
			//	TBH can't imagine circumstances where MarkerEnd wouldn't exist, but okay
			if (MarkerEnd != none)
			{
				//	"tie the shoelaces". Vis Tree won't move forward until both Singe Vis Tree and Triggering Shot's Fire action are fully visualized.
				VisMgr.ConnectAction(MarkerEnd, VisualizationTree,,, MarkerAction.ParentActions);
				VisMgr.ConnectAction(MarkerAction, BuildTree,, MarkerEnd);
			}
			else
			{
				VisMgr.GetAllLeafNodes(BuildTree, FindActions);
				VisMgr.ConnectAction(MarkerAction, BuildTree,,, FindActions);
			}
			break;
		}
	}
}

// ABILITY NAME : PsiPP_Recall
// ABILITY DESC : Pull an Ally to be adjacent to you
// AP COST : PsiPP_Recall_AP_Cost = 1
// END TURN : PsiPP_Recall_ConsumeAllPoints = true
// COOLDOWN : PsiPP_Recall_Cooldown = 4
// CHARGES : NONE
// DAMAGE : NONE (BUFF)
// VAR : PsiPP_Recall_AP_Cost, PsiPP_Recall_Cooldown, PsiPP_Recall_ConsumeAllPoints
// NOTE : uses 2 files from the DenMother mod : X2Effect_PsiPP_Recall (X2Effect_PullAlly) and X2Action_PsiPP_Recall (X2Action_GrappleGetOverHere)
static function X2AbilityTemplate TR_PsiPP_Recall()
{
	local X2AbilityTemplate                 Template;
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2AbilityCooldown                 Cooldown;
	local X2Condition_UnitProperty          UnitPropertyCondition;
	local X2Condition_UnblockedNeighborTile UnblockedNeighborTileCondition;
	local X2Effect_GetOverHere              GetOverHereEffect;
	local X2Effect_RemoveEffects			RemoveEffects;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Recall');
	Template.IconImage = "img:///UILibrary_XPACK_Common.PerkIcons.UIPerk_teleportally";

	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.Hostility = eHostility_Offensive;
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CORPORAL_PRIORITY;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_Recall_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_Recall_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_Recall_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	// There must be a free tile around the source unit
	UnblockedNeighborTileCondition = new class'X2Condition_UnblockedNeighborTile';
	UnblockedNeighborTileCondition.RequireVisible = true;
	Template.AbilityShooterConditions.AddItem(UnblockedNeighborTileCondition);

	// The Target must be alive and a humanoid
	UnitPropertyCondition = new class'X2Condition_UnitProperty';
	UnitPropertyCondition.ExcludeDead = true;
	UnitPropertyCondition.ExcludeRobotic = true;
	UnitPropertyCondition.ExcludeNonHumanoidAliens = true;
	UnitPropertyCondition.ExcludeFriendlyToSource = false;
	UnitPropertyCondition.ExcludeHostileToSource = true;
	UnitPropertyCondition.RequireWithinMinRange = true;
	Template.AbilityTargetConditions.AddItem(UnitPropertyCondition);

	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);
	//	prevent various stationary units from being pulled inappropriately
	Template.AbilityTargetConditions.AddItem(class'X2Ability_TemplarAbilitySet'.static.InvertAndExchangeEffectsCondition());

	Template.AbilityTargetStyle = new class'X2AbilityTarget_Single';
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	Template.AbilityToHitCalc = default.DeadEye;

	GetOverHereEffect = new class'X2Effect_GetOverHere';
	GetOverHereEffect.RequireVisibleTile = true;
	Template.AddTargetEffect(GetOverHereEffect);

	RemoveEffects = new class'X2Effect_RemoveEffects';
	RemoveEffects.EffectNamesToRemove.AddItem(class'X2Effect_Suppression'.default.EffectName);
	RemoveEffects.EffectNamesToRemove.AddItem('Rooted');
	RemoveEffects.EffectNamesToRemove.AddItem('Jail');
	Template.AddTargetEffect(RemoveEffects);

	Template.bForceProjectileTouchEvents = true;

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = PsiPP_Recall_BuildVisualization;
	Template.BuildInterruptGameStateFn = TypicalAbility_BuildInterruptGameState;
	Template.Hostility = eHostility_Defensive;
	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.ActionFireClass = class'XComGame.X2Action_ViperGetOverHere';
	Template.ActivationSpeech = 'Justice';
	Template.CinescriptCameraType = "ChosenWarlock_TeleportAlly";
		
	return Template;
}

simulated function PsiPP_Recall_BuildVisualization(XComGameState VisualizeGameState)
{
	local XComGameStateVisualizationMgr VisMgr;
	local XComGameStateHistory History;
	local XComGameStateContext_Ability  AbilityContext;
	local StateObjectReference InteractingUnitRef;
	local X2AbilityTemplate AbilityTemplate;
	local VisualizationActionMetadata SourceTrack, EmptyTrack, ActionMetadata;
	local int i;
	local XComGameState_WorldEffectTileData WorldDataUpdate;
	local X2Action_PlayAnimation AnimAction;
	local X2Action_MoveVisibleTeleport TargetTeleport;
	local X2Action_PlayEffect EffectAction;
	local X2Action_MarkerNamed JoinActions;
	local Array<X2Action> LeafNodes;
	local X2Action_CameraLookAt LookAtAction;
	local X2Action_Delay DelayAction;

	VisMgr = `XCOMVISUALIZATIONMGR;
	History = `XCOMHISTORY;

	AbilityContext = XComGameStateContext_Ability(VisualizeGameState.GetContext());
	AbilityTemplate = class'XComGameState_Ability'.static.GetMyTemplateManager().FindAbilityTemplate(AbilityContext.InputContext.AbilityTemplateName);

	//Configure the visualization track for the shooter
	//****************************************************************************************
	InteractingUnitRef = AbilityContext.InputContext.SourceObject;

	SourceTrack = EmptyTrack;
	SourceTrack.StateObject_OldState = History.GetGameStateForObjectID(InteractingUnitRef.ObjectID, eReturnType_Reference, VisualizeGameState.HistoryIndex - 1);
	SourceTrack.StateObject_NewState = VisualizeGameState.GetGameStateForObjectID(InteractingUnitRef.ObjectID);
	SourceTrack.VisualizeActor = History.GetVisualizer(InteractingUnitRef.ObjectID);

	// Have the camera look at the Warlock
	LookAtAction = X2Action_CameraLookAt(class'X2Action_CameraLookAt'.static.AddToVisualizationTree(SourceTrack, AbilityContext));
	LookAtAction.LookAtActor = SourceTrack.VisualizeActor;
	LookAtAction.BlockUntilActorOnScreen = true;

	// Exit Cover, Play anim, enter cover
	class'X2Action_ExitCover_TeleportAlly'.static.AddToVisualizationTree(SourceTrack, AbilityContext);

	AnimAction = X2Action_PlayAnimation(class'X2Action_PlayAnimation'.static.AddToVisualizationTree(SourceTrack, AbilityContext));
	AnimAction.Params.AnimName = 'PsiPP_Recall';

	class'X2Action_EnterCover'.static.AddToVisualizationTree(SourceTrack, AbilityContext);

	//****************************************************************************************
	//Configure the visualization track for the Target
	//****************************************************************************************
	// Wait for notify, Play FX out, Delay, Play FX in
	InteractingUnitRef = AbilityContext.InputContext.PrimaryTarget;

	ActionMetadata = EmptyTrack;
	ActionMetadata.StateObject_OldState = History.GetGameStateForObjectID(InteractingUnitRef.ObjectID, eReturnType_Reference, VisualizeGameState.HistoryIndex - 1);
	ActionMetadata.StateObject_NewState = VisualizeGameState.GetGameStateForObjectID(InteractingUnitRef.ObjectID);
	ActionMetadata.VisualizeActor = History.GetVisualizer(InteractingUnitRef.ObjectID);

	LookAtAction = X2Action_CameraLookAt(class'X2Action_CameraLookAt'.static.AddToVisualizationTree(ActionMetadata, AbilityContext, false, AnimAction));
	LookAtAction.LookAtActor = ActionMetadata.VisualizeActor;
	LookAtAction.BlockUntilActorOnScreen = true;
	LookAtAction.AddInputEvent('Visualizer_AbilityHit');

	// move action
	class'X2VisualizerHelpers'.static.ParsePath(AbilityContext, ActionMetadata);

	TargetTeleport = X2Action_MoveVisibleTeleport(VisMgr.GetNodeOfType(VisMgr.BuildVisTree, class'X2Action_MoveVisibleTeleport', ActionMetadata.VisualizeActor));
	TargetTeleport.PlayAnim = false;
	TargetTeleport.bLookAtEndPos = true;

	EffectAction = X2Action_PlayEffect(class'X2Action_PlayEffect'.static.AddToVisualizationTree(ActionMetadata, AbilityContext, false, , TargetTeleport.ParentActions));
	EffectAction.EffectName = "FX_Chosen_Teleport.P_Chosen_Teleport_Out_w_Sound";
	EffectAction.EffectLocation = AbilityContext.InputContext.MovementPaths[0].MovementData[0].Position;

	EffectAction = X2Action_PlayEffect(class'X2Action_PlayEffect'.static.AddToVisualizationTree(ActionMetadata, AbilityContext, true, TargetTeleport));
	EffectAction.EffectName = "FX_Chosen_Teleport.P_Chosen_Teleport_In_w_Sound";
	EffectAction.EffectLocation = AbilityContext.InputContext.MovementPaths[0].MovementData[1].Position;

	DelayAction = X2Action_Delay(class'X2Action_Delay'.static.AddToVisualizationTree(ActionMetadata, AbilityContext, true, EffectAction));
	DelayAction.Duration = 1.5;

	//****************************************************************************************

	foreach VisualizeGameState.IterateByClassType(class'XComGameState_WorldEffectTileData', WorldDataUpdate)
	{
		ActionMetadata = EmptyTrack;
		ActionMetadata.VisualizeActor = none;
		ActionMetadata.StateObject_NewState = WorldDataUpdate;
		ActionMetadata.StateObject_OldState = WorldDataUpdate;

		for (i = 0; i < AbilityTemplate.AbilityTargetEffects.Length; ++i)
		{
			AbilityTemplate.AbilityTargetEffects[i].AddX2ActionsForVisualization(VisualizeGameState, ActionMetadata, AbilityContext.FindTargetEffectApplyResult(AbilityTemplate.AbilityTargetEffects[i]));
		}

	}

	VisMgr.GetAllLeafNodes(VisMgr.BuildVisTree, LeafNodes);
	JoinActions = X2Action_MarkerNamed(class'X2Action_MarkerNamed'.static.AddToVisualizationTree(SourceTrack, AbilityContext, false, , LeafNodes));
	JoinActions.SetName("Join_TeleportAlly");
}


// ABILITY NAME : PsiPP_Fuse
// ABILITY DESC : Detonate explosives carried by an enemy
// AP COST : PsiPP_Fuse_AP_Cost = 1
// END TURN : PsiPP_Fuse_ConsumeAllPoints = false
// COOLDOWN : PsiPP_Fuse_Cooldown = 3
// CHARGES : NONE
// DAMAGE : NONE (use explosive's damage)
// VAR : PsiPP_Fuse_AP_Cost, PsiPP_Fuse_ConsumeAllPoints, PsiPP_Fuse_Cooldown
// NOTE : NONE
static function X2AbilityTemplate TR_PsiPP_Fuse()
{
	local X2AbilityTemplate             Template;
	local X2AbilityCost_ActionPoints    ActionPointCost;
	local X2AbilityCooldown             Cooldown;
	local X2Effect_Blind                BlindEffect;
	local X2Condition_AbilityProperty   SmotheringFogCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Fuse');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CORPORAL_PRIORITY;

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_fuse";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.Hostility = eHostility_Offensive;
	Template.bLimitTargetIcons = true;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_Fuse_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_Fuse_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_Fuse_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityToHitCalc = default.DeadEye;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);
	Template.AbilityTargetConditions.AddItem(new class'X2Condition_FuseTarget');
	Template.AddShooterEffectExclusions();

	// If the caster has Smothering Fog, Fuse also blinds the target.
	SmotheringFogCondition = new class'X2Condition_AbilityProperty';
	SmotheringFogCondition.OwnerHasSoldierAbilities.AddItem('PsiPP_SmotheringFog');

	BlindEffect = class'X2Effect_Blind'.static.CreateBlindEffect(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SmotheringFog_NumTurns, class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SmotheringFog_SightRadiusReduction);
	BlindEffect.bRemoveWhenSourceDies = false;
	Template.AddTargetEffect(BlindEffect);
	BlindEffect.TargetConditions.AddItem(SmotheringFogCondition);

	Template.PostActivationEvents.AddItem(default.FuseEventName);
	Template.PostActivationEvents.AddItem(default.FusePostEventName);

	Template.bShowActivation = true;
	Template.CustomFireAnim = 'PsiPP_SelfCast';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	Template.TargetingMethod = class'X2TargetingMethod_Fuse';
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}
	Template.DamagePreviewFn = PsiPP_Fuse_DamagePreview;

	//Retain concealment when activating Fuse - then break it after the explosions have occurred.
	Template.ConcealmentRule = eConceal_Always;
	Template.AdditionalAbilities.AddItem('PsiPP_Fuse_PostActivationConcealmentBreaker');
//BEGIN AUTOGENERATED CODE: Template Overrides 'Fuse'
	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";
//END AUTOGENERATED CODE: Template Overrides 'Fuse'

	return Template;
}

static function X2AbilityTemplate TR_PsiPP_FusePostActivationConcealmentBreaker()
{
	local X2AbilityTemplate             Template;
	local X2AbilityTrigger_EventListener EventListener;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Fuse_PostActivationConcealmentBreaker');

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_fuse";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_NeverShow;
	Template.Hostility = eHostility_Offensive;

	Template.AbilityTargetStyle = default.SelfTarget;
	Template.AbilityToHitCalc = default.DeadEye;

	EventListener = new class'X2AbilityTrigger_EventListener';
	EventListener.ListenerData.Deferral = ELD_OnStateSubmitted;
	EventListener.ListenerData.EventFn = class'XComGameState_Ability'.static.AbilityTriggerEventListener_Self;
	EventListener.ListenerData.EventID = default.FusePostEventName;
	EventListener.ListenerData.Filter = eFilter_Unit;
	Template.AbilityTriggers.AddItem(EventListener);

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	//No visualization. Concealment break will trigger its own change container.
//BEGIN AUTOGENERATED CODE: Template Overrides 'FusePostActivationConcealmentBreaker'
	Template.bFrameEvenWhenUnitIsHidden = true;
//END AUTOGENERATED CODE: Template Overrides 'FusePostActivationConcealmentBreaker'

	return Template;
}

function bool PsiPP_Fuse_DamagePreview(XComGameState_Ability AbilityState, StateObjectReference TargetRef, out WeaponDamageValue MinDamagePreview, out WeaponDamageValue MaxDamagePreview, out int AllowsShield)
{
	local XComGameStateHistory History;
	local XComGameState_Ability FuseTargetAbility;
	local XComGameState_Unit TargetUnit;
	local StateObjectReference EmptyRef, FuseRef;

	History = `XCOMHISTORY;
	TargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(TargetRef.ObjectID));
	if (TargetUnit != none)
	{
		if (class'X2Condition_FuseTarget'.static.GetAvailableFuse(TargetUnit, FuseRef))
		{
			FuseTargetAbility = XComGameState_Ability(History.GetGameStateForObjectID(FuseRef.ObjectID));
			if (FuseTargetAbility != None)
			{
				//  pass an empty ref because we assume the ability will use multi target effects.
				FuseTargetAbility.GetDamagePreview(EmptyRef, MinDamagePreview, MaxDamagePreview, AllowsShield);
				class'X2Ability_PsiPPAbilitySet'.static.ApplyProficiencyTier2PreviewBonus(AbilityState, MinDamagePreview, MaxDamagePreview);
				return true;
			}
		}
	}
	return false;
}

// ABILITY NAME : PsiPP_ControlledOutburst
// ABILITY DESC :
// AP COST : PsiPP_ControlledOutburst_AP_Cost = 1
// END TURN : PsiPP_ControlledOutburst_ConsumeAllPoints = false
// COOLDOWN : PsiPP_ControlledOutburst_Cooldown = 3
// CHARGES : NONE
// DAMAGE : 2-3, bypass armour / Shield
// VAR : PsiPP_ControlledOutburst_AP_Cost, PsiPP_ControlledOutburst_ConsumeAllPoints, PsiPP_ControlledOutburst_Cooldown
// NOTE : The effect used is basically Berserk without the aim debuff
static function X2AbilityTemplate TR_PsiPP_ControlledOutburst()
{
	local X2AbilityTemplate                          Template;
	local X2AbilityCost_ActionPoints                 ActionPointCost;
	local X2Condition_UnitProperty                   TargetProperty;
	local X2AbilityCooldown                          Cooldown;
	local X2Effect_PsiPP_NeuralNetwork               NetworkEffect;
	local X2Condition_UnitEffects                    UnitEffectsCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_ControlledOutburst');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CORPORAL_PRIORITY;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = 1;
	ActionPointCost.bConsumeAllPoints = false;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = 3;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	TargetProperty = new class'X2Condition_UnitProperty';
	TargetProperty.ExcludeRobotic = default.PsiPP_ControlledOutburst_ExcludeRoboticTargets;
	TargetProperty.FailOnNonUnits = true;
	TargetProperty.TreatMindControlledSquadmateAsHostile = true;
	Template.AbilityTargetConditions.AddItem(TargetProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	Template.AddTargetEffect(TR_PsiPP_ControlledOutburst_Effect());

	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
	NetworkEffect.SetDisplayInfo(ePerkBuff_Penalty, class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_Name, class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_Description, Template.IconImage, true,, Template.AbilitySourceName);
	NetworkEffect.BuildPersistentEffect(1, true, true, false);
	NetworkEffect.AddPersistentStatChange(eStat_Will, -class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_WillReduction);
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	UnitEffectsCondition = new class'X2Condition_UnitEffects';
	UnitEffectsCondition.AddExcludeEffect(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName, 'AA_DuplicateEffectIgnored');
	NetworkEffect.TargetConditions.AddItem(UnitEffectsCondition);
	Template.AddTargetEffect(NetworkEffect);

	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.Hostility = eHostility_Offensive;

	Template.IconImage = "img:///UILibrary_MZChimeraIcons.Ability_BattleMadness";
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_ProjectileMedium';

	Template.ActivationSpeech = 'Mindblast';

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}

//BEGIN AUTOGENERATED CODE: Template Overrides 'Soulfire'
	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";
//END AUTOGENERATED CODE: Template Overrides 'Soulfire'

	return Template;
}

static function X2Effect_Panicked TR_PsiPP_ControlledOutburst_Effect()
{
	local X2Effect_Panicked     PanickedEffect;

	PanickedEffect = new class'X2Effect_Berserk';
	PanickedEffect.EffectName = class'X2AbilityTemplateManager'.default.BerserkName;
	PanickedEffect.BuildPersistentEffect(2, , , , eGameRule_PlayerTurnBegin);  // 2 turns; no aim penalty applied
	PanickedEffect.EffectHierarchyValue = class'X2StatusEffects'.default.PANICKED_HIERARCHY_VALUE;
	PanickedEffect.EffectAppliedEventName = 'PanickedEffectApplied';

	return PanickedEffect;
}

static function X2AbilityTemplate TR_PsiPP_Phoenix()
{
	local X2AbilityTemplate                 Template;
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2AbilityTarget_Single            SingleTarget;
	local X2Condition_PsiPP_Phoenix         UnitPropertyCondition;
	local X2AbilityTrigger_PlayerInput      InputTrigger;
	local X2AbilityCooldown                 Cooldown;
	local X2Effect_RemoveEffects            RemoveEffects;
	local X2Effect_PsiPP_PhoenixHeal        PhoenixHeal;
	local X2Effect_PsiPP_NeuralNetwork      NetworkEffect;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Phoenix');

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_rapidregeneration";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.STABILIZE_PRIORITY;
	Template.bUseAmmoAsChargesForHUD = true;
	Template.Hostility = eHostility_Defensive;
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.bDisplayInUITooltip = false;
	Template.bLimitTargetIcons = true;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_Phoenix_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_Phoenix_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_Phoenix_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;

	SingleTarget = new class'X2AbilityTarget_Single';
	SingleTarget.OnlyIncludeTargetsInsideWeaponRange = false;
	SingleTarget.bIncludeSelf = false;
	Template.bLimitTargetIcons = false;
	Template.AbilityTargetStyle = SingleTarget;

	UnitPropertyCondition = new class'X2Condition_PsiPP_Phoenix';
	Template.AbilityTargetConditions.AddItem(UnitPropertyCondition);

	Template.AddShooterEffectExclusions();

	Template.AddTargetEffect(new class'X2Effect_PsiPP_PhoenixBleeding');

	PhoenixHeal = new class'X2Effect_PsiPP_PhoenixHeal';
	PhoenixHeal.BuildPersistentEffect(default.PsiPP_Phoenix_NumTurnOfRegen, false, true, false, eGameRule_PlayerTurnBegin);
	Template.AddTargetEffect(PhoenixHeal);

	RemoveEffects = class'X2Ability_SpecialistAbilitySet'.static.RemoveAdditionalEffectsForRevivalProtocolAndRestorativeMist();
	RemoveEffects.EffectNamesToRemove.AddItem(class'X2StatusEffects'.default.UnconsciousName);
	RemoveEffects.EffectNamesToRemove.AddItem(class'X2StatusEffects'.default.BleedingOutName);
	Template.AddTargetEffect(RemoveEffects);

	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
	NetworkEffect.SetDisplayInfo(ePerkBuff_Penalty, class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_Name, class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_Description, Template.IconImage, true,, Template.AbilitySourceName);
	NetworkEffect.BuildPersistentEffect(1, true, true, false);
	NetworkEffect.AddPersistentStatChange(eStat_Will, -class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_WillReduction);
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	Template.AddTargetEffect(NetworkEffect);

	InputTrigger = new class'X2AbilityTrigger_PlayerInput';
	Template.AbilityTriggers.AddItem(InputTrigger);

	Template.ActivationSpeech = 'StabilizingAlly';

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;

	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_ProjectileMedium';

	return Template;
}

	static function X2AbilityTemplate TR_PsiPP_Mindburst()
{
	local X2AbilityTemplate                 Template;
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2Condition_UnitProperty          TargetProperty;
	local X2AbilityCooldown                 Cooldown;
	local X2Condition_PsiPP_WeaponTech      WeaponTechCondition_CV, WeaponTechCondition_MG, WeaponTechCondition_BM;
	local X2Effect_PsiPP_MindBurstDamage    DamageEffect_CV, DamageEffect_MG, DamageEffect_BM;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_Mindburst');

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_gatekeeper_deathexplosion";
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_MindBurst_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_MindBurst_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_MindBurst_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	TargetProperty = new class'X2Condition_UnitProperty';
	TargetProperty.ExcludeRobotic = default.PsiPP_MindBurst_ExcludeRoboticTargets;
	TargetProperty.FailOnNonUnits = true;
	TargetProperty.TreatMindControlledSquadmateAsHostile = true;
	Template.AbilityTargetConditions.AddItem(TargetProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	WeaponTechCondition_CV = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_CV.WeaponTech = 'conventional';
	DamageEffect_CV = new class'X2Effect_PsiPP_MindBurstDamage';
	DamageEffect_CV.DamageTag = 'PsiPP_MindBurst';
	DamageEffect_CV.bIgnoreBaseDamage = true;
	DamageEffect_CV.bBypassShields = true;
	DamageEffect_CV.bIgnoreArmor = true;
	DamageEffect_CV.EffectDamageValue = default.PsiPP_MindBurst_Damage_CV;
	DamageEffect_CV.TargetConditions.AddItem(WeaponTechCondition_CV);
	Template.AddTargetEffect(DamageEffect_CV);

	WeaponTechCondition_MG = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_MG.WeaponTech = 'magnetic';
	DamageEffect_MG = new class'X2Effect_PsiPP_MindBurstDamage';
	DamageEffect_MG.DamageTag = 'PsiPP_MindBurst';
	DamageEffect_MG.bIgnoreBaseDamage = true;
	DamageEffect_MG.bBypassShields = true;
	DamageEffect_MG.bIgnoreArmor = true;
	DamageEffect_MG.EffectDamageValue = default.PsiPP_MindBurst_Damage_MG;
	DamageEffect_MG.TargetConditions.AddItem(WeaponTechCondition_MG);
	Template.AddTargetEffect(DamageEffect_MG);

	WeaponTechCondition_BM = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_BM.WeaponTech = 'beam';
	DamageEffect_BM = new class'X2Effect_PsiPP_MindBurstDamage';
	DamageEffect_BM.DamageTag = 'PsiPP_MindBurst';
	DamageEffect_BM.bIgnoreBaseDamage = true;
	DamageEffect_BM.bBypassShields = true;
	DamageEffect_BM.bIgnoreArmor = true;
	DamageEffect_BM.EffectDamageValue = default.PsiPP_MindBurst_Damage_BM;
	DamageEffect_BM.TargetConditions.AddItem(WeaponTechCondition_BM);
	Template.AddTargetEffect(DamageEffect_BM);

	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);
	Template.Hostility = eHostility_Offensive;

	Template.ActivationSpeech = 'Mindblast';

	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'PsiPP_ProjectileMedium';

//BEGIN AUTOGENERATED CODE: Template Overrides 'Soulfire'
	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";
//END AUTOGENERATED CODE: Template Overrides 'Soulfire'

	Template.DamagePreviewFn = PsiPP_MindBurstDamagePreview;
	return Template;
}

function bool PsiPP_MindBurstDamagePreview(XComGameState_Ability AbilityState, StateObjectReference TargetRef, out WeaponDamageValue MinDamagePreview, out WeaponDamageValue MaxDamagePreview, out int AllowsShield)
{
	local XComGameStateHistory History;
	local XComGameState_Unit UnitState;
	local XComGameState_Unit TargetUnit;
	local XComGameState_Item SecondaryWeaponState;
	local X2WeaponTemplate WeaponTemplate;
	local WeaponDamageValue TierDamage;
	local int DamageBonus;

	History = `XCOMHISTORY;
	UnitState = XComGameState_Unit(History.GetGameStateForObjectID(AbilityState.OwnerStateObject.ObjectID));
	if (UnitState == none)
	{
		TierDamage = default.PsiPP_MindBurst_Damage_CV;
		MinDamagePreview = TierDamage;
		MaxDamagePreview = TierDamage;
		return true;
	}

	SecondaryWeaponState = UnitState.GetItemInSlot(eInvSlot_SecondaryWeapon);
	if (SecondaryWeaponState == none)
	{
		TierDamage = default.PsiPP_MindBurst_Damage_CV;
	}
	else
	{
		WeaponTemplate = X2WeaponTemplate(SecondaryWeaponState.GetMyTemplate());
		if (WeaponTemplate != none && WeaponTemplate.WeaponTech == 'beam')
		{
			TierDamage = default.PsiPP_MindBurst_Damage_BM;
		}
		else if (WeaponTemplate != none && WeaponTemplate.WeaponTech == 'magnetic')
		{
			TierDamage = default.PsiPP_MindBurst_Damage_MG;
		}
		else
		{
			TierDamage = default.PsiPP_MindBurst_Damage_CV;
		}
	}

	TargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(TargetRef.ObjectID));
	if (TargetUnit != none)
	{
		DamageBonus = GetMindBurstDamageBonusForTarget(TargetUnit);
	}

	TierDamage.Damage += DamageBonus;

	MinDamagePreview.Damage = TierDamage.Damage;
	MaxDamagePreview.Damage = TierDamage.Damage;
	class'X2Ability_PsiPPAbilitySet'.static.ApplyProficiencyTier2PreviewBonus(AbilityState, MinDamagePreview, MaxDamagePreview);
	return true;
}

static function int GetMindBurstDamageBonusForTarget(XComGameState_Unit TargetUnit)
{
	local int DamageBonus;

	if (TargetUnit == none)
	{
		return 0;
	}

	if (TargetUnit.IsPanicked() || TargetUnit.bPanicked || TargetUnit.IsUnitAffectedByEffectName(class'X2AbilityTemplateManager'.default.PanickedName)) 
	{
		DamageBonus += default.PsiPP_MindBurst_DamageBuff;
	}

	if (TargetUnit.IsStunned() || TargetUnit.IsUnitAffectedByEffectName(class'X2AbilityTemplateManager'.default.StunnedName))
	{
		DamageBonus += default.PsiPP_MindBurst_DamageBuff;
	}

	if (TargetUnit.IsMindControlled() || TargetUnit.IsUnitAffectedByEffectName(class'X2Effect_MindControl'.default.EffectName))
	{
		DamageBonus += default.PsiPP_MindBurst_DamageBuff;
	}

	return DamageBonus;
}

// ABILITY NAME : PsiPP_HuntersMark
// ABILITY DESC : Apply Marked to an enemy and Network them
// AP COST : PsiPP_HuntersMark_AP_Cost = 1
// END TURN : PsiPP_HuntersMark_ConsumeAllPoints = false
// COOLDOWN : PsiPP_HuntersMark_Cooldown = 3
// CHARGES : NONE
// DAMAGE : NONE
// VAR : PsiPP_HuntersMark_AP_Cost, PsiPP_HuntersMark_ConsumeAllPoints, PsiPP_HuntersMark_Cooldown, PsiPP_HuntersMark_CritBonus_CV, PsiPP_HuntersMark_CritBonus_MG, PsiPP_HuntersMark_CritBonus_BM
static function X2AbilityTemplate TR_PsiPP_HuntersMark()
{
	local X2AbilityTemplate                 Template;
	local X2AbilityCost_ActionPoints        ActionPointCost;
	local X2AbilityCooldown                 Cooldown;
	local X2Condition_UnitProperty          TargetProperty;
	local X2Condition_UnitEffects           UnitEffectsCondition;
	local X2Effect_Persistent               MarkedEffect;
	local X2Effect_PsiPP_NeuralNetwork      NetworkEffect;
	local X2Condition_PsiPP_WeaponTech      WeaponTechCondition_CV;
	local X2Condition_PsiPP_WeaponTech      WeaponTechCondition_MG;
	local X2Condition_PsiPP_WeaponTech      WeaponTechCondition_BM;
	local X2Effect_PsiPP_HuntersMarkCrit    HuntersMarkCritEffect_CV;
	local X2Effect_PsiPP_HuntersMarkCrit    HuntersMarkCritEffect_MG;
	local X2Effect_PsiPP_HuntersMarkCrit    HuntersMarkCritEffect_BM;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_HuntersMark');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CORPORAL_PRIORITY;

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_advent_marktarget";
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.Hostility = eHostility_Offensive;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_HuntersMark_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_HuntersMark_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_HuntersMark_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;
	Template.AbilityTargetStyle = default.SimpleSingleTarget;
	Template.AbilityTriggers.AddItem(default.PlayerInputTrigger);

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	TargetProperty = new class'X2Condition_UnitProperty';
	TargetProperty.ExcludeDead = true;
	TargetProperty.ExcludeFriendlyToSource = true;
	TargetProperty.ExcludeRobotic = default.PsiPP_HuntersMark_ExcludeRoboticTargets;
	TargetProperty.FailOnNonUnits = true;
	TargetProperty.TreatMindControlledSquadmateAsHostile = true;
	Template.AbilityTargetConditions.AddItem(TargetProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	UnitEffectsCondition = new class'X2Condition_UnitEffects';
	UnitEffectsCondition.AddExcludeEffect(class'X2StatusEffects'.default.MarkedName, 'AA_UnitIsMarked');
	Template.AbilityTargetConditions.AddItem(UnitEffectsCondition);

	MarkedEffect = class'X2StatusEffects'.static.CreateMarkedEffect(2, false);
	Template.AddTargetEffect(MarkedEffect);

	WeaponTechCondition_CV = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_CV.WeaponTech = 'conventional';
	WeaponTechCondition_MG = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_MG.WeaponTech = 'magnetic';
	WeaponTechCondition_BM = new class'X2Condition_PsiPP_WeaponTech';
	WeaponTechCondition_BM.WeaponTech = 'beam';

	HuntersMarkCritEffect_CV = new class'X2Effect_PsiPP_HuntersMarkCrit';
	HuntersMarkCritEffect_CV.BuildPersistentEffect(2, false, true,, eGameRule_PlayerTurnEnd);
	HuntersMarkCritEffect_CV.DuplicateResponse = eDupe_Ignore;
	HuntersMarkCritEffect_CV.bApplyOnHit = true;
	HuntersMarkCritEffect_CV.bApplyOnMiss = true;
	HuntersMarkCritEffect_CV.bRemoveWhenTargetDies = true;
	HuntersMarkCritEffect_CV.CritBonus = default.PsiPP_HuntersMark_CritBonus_CV;
	HuntersMarkCritEffect_CV.SetDisplayInfo(ePerkBuff_Penalty, Template.LocFriendlyName, Template.LocLongDescription, Template.IconImage, true,, Template.AbilitySourceName);
	HuntersMarkCritEffect_CV.TargetConditions.AddItem(WeaponTechCondition_CV);
	Template.AddTargetEffect(HuntersMarkCritEffect_CV);

	HuntersMarkCritEffect_MG = new class'X2Effect_PsiPP_HuntersMarkCrit';
	HuntersMarkCritEffect_MG.BuildPersistentEffect(2, false, true,, eGameRule_PlayerTurnEnd);
	HuntersMarkCritEffect_MG.DuplicateResponse = eDupe_Ignore;
	HuntersMarkCritEffect_MG.bApplyOnHit = true;
	HuntersMarkCritEffect_MG.bApplyOnMiss = true;
	HuntersMarkCritEffect_MG.bRemoveWhenTargetDies = true;
	HuntersMarkCritEffect_MG.CritBonus = default.PsiPP_HuntersMark_CritBonus_MG;
	HuntersMarkCritEffect_MG.SetDisplayInfo(ePerkBuff_Penalty, Template.LocFriendlyName, Template.LocLongDescription, Template.IconImage, true,, Template.AbilitySourceName);
	HuntersMarkCritEffect_MG.TargetConditions.AddItem(WeaponTechCondition_MG);
	Template.AddTargetEffect(HuntersMarkCritEffect_MG);

	HuntersMarkCritEffect_BM = new class'X2Effect_PsiPP_HuntersMarkCrit';
	HuntersMarkCritEffect_BM.BuildPersistentEffect(2, false, true,, eGameRule_PlayerTurnEnd);
	HuntersMarkCritEffect_BM.DuplicateResponse = eDupe_Ignore;
	HuntersMarkCritEffect_BM.bApplyOnHit = true;
	HuntersMarkCritEffect_BM.bApplyOnMiss = true;
	HuntersMarkCritEffect_BM.bRemoveWhenTargetDies = true;
	HuntersMarkCritEffect_BM.CritBonus = default.PsiPP_HuntersMark_CritBonus_BM;
	HuntersMarkCritEffect_BM.SetDisplayInfo(ePerkBuff_Penalty, Template.LocFriendlyName, Template.LocLongDescription, Template.IconImage, true,, Template.AbilitySourceName);
	HuntersMarkCritEffect_BM.TargetConditions.AddItem(WeaponTechCondition_BM);
	Template.AddTargetEffect(HuntersMarkCritEffect_BM);

	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
	NetworkEffect.SetDisplayInfo(ePerkBuff_Penalty, class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_Name, class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_Description, Template.IconImage, true,, Template.AbilitySourceName);
	NetworkEffect.BuildPersistentEffect(1, true, true, false);
	NetworkEffect.AddPersistentStatChange(eStat_Will, -class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_WillReduction);
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	UnitEffectsCondition = new class'X2Condition_UnitEffects';
	UnitEffectsCondition.AddExcludeEffect(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName, 'AA_DuplicateEffectIgnored');
	NetworkEffect.TargetConditions.AddItem(UnitEffectsCondition);
	Template.AddTargetEffect(NetworkEffect);

	Template.bShowActivation = false;
	Template.CustomFireAnim = 'HL_SignalPoint';
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}
	Template.bFrameEvenWhenUnitIsHidden = true;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";

	return Template;
}

// ABILITY NAME : PsiPP_MeltArmour
// ABILITY DESC : Strip armor pips and apply acid to the target while networking them
// AP COST : PsiPP_MeltArmour_AP_Cost = 1
// END TURN : PsiPP_MeltArmour_ConsumeAllPoints = false
// COOLDOWN : PsiPP_MeltArmour_Cooldown = 3
// CHARGES : NONE
// DAMAGE : None (armor shred only)
// VAR : PsiPP_MeltArmour_Damage_CV/MG/BM (Shred values encoded)
// NOTE : Shred scales by tech (1/2/3) and always applies acid + network
static function X2AbilityTemplate TR_PsiPP_MeltArmour()
{
	local X2AbilityTemplate				Template;
	local X2AbilityCost_ActionPoints	ActionPointCost;
	local X2AbilityCooldown				Cooldown;
	local X2Condition_UnitProperty		TargetProperty;
	local X2Condition_UnitProperty		NetworkTargetProperty;
	local X2AbilityTrigger_PlayerInput	InputTrigger;
	local X2Effect_Persistent			AcidEffect;
	local X2Effect_PsiPP_NeuralNetwork	NetworkEffect;
	local X2Condition_UnitEffects		UnitEffectsCondition;

	`CREATE_X2ABILITY_TEMPLATE(Template, 'PsiPP_MeltArmour');
	Template.ShotHUDPriority = class'UIUtilities_Tactical'.const.CLASS_CORPORAL_PRIORITY;

	Template.IconImage = "img:///UILibrary_PerkIcons.UIPerk_shredder";
	Template.AbilitySourceName = 'eAbilitySource_Psionic';
	Template.eAbilityIconBehaviorHUD = eAbilityIconBehavior_AlwaysShow;
	Template.Hostility = eHostility_Offensive;

	ActionPointCost = new class'X2AbilityCost_ActionPoints';
	ActionPointCost.iNumPoints = default.PsiPP_MeltArmour_AP_Cost;
	ActionPointCost.bConsumeAllPoints = default.PsiPP_MeltArmour_ConsumeAllPoints;
	Template.AbilityCosts.AddItem(ActionPointCost);

	Cooldown = new class'X2AbilityCooldown';
	Cooldown.iNumTurns = default.PsiPP_MeltArmour_Cooldown;
	Template.AbilityCooldown = Cooldown;

	Template.AbilityToHitCalc = default.DeadEye;

	Template.AbilityShooterConditions.AddItem(default.LivingShooterProperty);
	Template.AddShooterEffectExclusions();

	TargetProperty = new class'X2Condition_UnitProperty';
	TargetProperty.ExcludeDead = true;
	TargetProperty.ExcludeFriendlyToSource = true;
	TargetProperty.ExcludeRobotic = default.PsiPP_MeltArmour_ExcludeRoboticTargets;
	TargetProperty.FailOnNonUnits = true;
	TargetProperty.TreatMindControlledSquadmateAsHostile = true;
	Template.AbilityTargetConditions.AddItem(TargetProperty);
	Template.AbilityTargetConditions.AddItem(default.GameplayVisibilityCondition);

	InputTrigger = new class'X2AbilityTrigger_PlayerInput';
	Template.AbilityTriggers.AddItem(InputTrigger);
	Template.AbilityTargetStyle = default.SimpleSingleTarget;

	class'X2Ability_PsiPPAbilitySet'.static.AddPsiAmpTieredDamageEffects(
		Template, 
		default.PsiPP_MeltArmour_Damage_CV,
		default.PsiPP_MeltArmour_Damage_MG, 
		default.PsiPP_MeltArmour_Damage_BM, 
		false, true, false, true);

	NetworkEffect = new class'X2Effect_PsiPP_NeuralNetwork';
	NetworkEffect.SetDisplayInfo(ePerkBuff_Penalty, class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_Name, class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_Description, Template.IconImage, true,, Template.AbilitySourceName);
	NetworkEffect.BuildPersistentEffect(1, true, true, false);
	NetworkEffect.AddPersistentStatChange(eStat_Will, -class'X2Ability_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_WillReduction);
	NetworkEffect.DuplicateResponse = eDupe_Ignore;
	NetworkEffect.bApplyOnHit = true;
	NetworkEffect.bApplyOnMiss = true;
	NetworkTargetProperty = new class'X2Condition_UnitProperty';
	NetworkTargetProperty.ExcludeRobotic = true;
	NetworkTargetProperty.FailOnNonUnits = true;
	NetworkEffect.TargetConditions.AddItem(NetworkTargetProperty);
	UnitEffectsCondition = new class'X2Condition_UnitEffects';
	UnitEffectsCondition.AddExcludeEffect(class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName, 'AA_DuplicateEffectIgnored');
	NetworkEffect.TargetConditions.AddItem(UnitEffectsCondition);
	Template.AddTargetEffect(NetworkEffect);

	AcidEffect = class'X2StatusEffects'.static.CreateAcidBurningStatusEffect(default.PsiPP_MeltArmour_AcidDamage, default.PsiPP_MeltArmour_AcidDuration);
	AcidEffect.bRemoveWhenSourceDies = false;
	Template.AddTargetEffect(AcidEffect);

	Template.CustomFireAnim = 'PsiPP_SelfCast';
	Template.bShowActivation = false;
	Template.AbilityConfirmSound = "TacticalUI_ActivateAbility";
	Template.BuildNewGameStateFn = TypicalAbility_BuildGameState;
	Template.BuildVisualizationFn = TypicalAbility_BuildVisualization;
	if (class'X2Ability_PsiPPAbilitySet'.default.EnableCinematicCamera) {
		Template.CinescriptCameraType = "Psionic_FireAtUnit";
	}

	return Template;
}

DefaultProperties
{
	FuseEventName="FuseTriggered"
	FusePostEventName="FusePostTriggered"
	RefocusTriggerEventName="PsiPP_RefocusTriggered"
}
