class X2Effect_PsiPP_MindOverMatter extends X2Effect_Persistent;

var int PsiPP_MindOverMatter_DamageReduction_Effect; // 2
var int PsiPP_MindOverMatter_RegenAmount;
var int PsiPP_MindOverMatter_MaxRegenAmount;
var name HealthRegeneratedName;
var name EventToTriggerOnHeal;
var array<name> AbilitiesToIgnoreForDamageReduction;
var array<name> DamageTypesToIgnoreForDamageReduction;

var localized string HealedMessage;

function bool ShouldIgnoreDamageType(name DamageTypeToIgnore, const out EffectAppliedData AppliedData, X2Effect_ApplyWeaponDamage WeaponDamageEffect, optional XComGameState NewGameState)
{
	local X2Effect_ApplyWeaponDamage AppliedDamageEffect;
	local array<name> AppliedDamageTypes;
	local name AppliedDamageType;

	if (DamageTypeToIgnore == '')
	{
		return false;
	}

	if (WeaponDamageEffect.EffectDamageValue.DamageType == DamageTypeToIgnore)
	{
		return true;
	}

	if (WeaponDamageEffect.DamageTypes.Find(DamageTypeToIgnore) != INDEX_NONE)
	{
		return true;
	}

	AppliedDamageEffect = X2Effect_ApplyWeaponDamage(class'X2Effect'.static.GetX2Effect(AppliedData.EffectRef));
	if (AppliedDamageEffect != none)
	{
		AppliedDamageEffect.GetEffectDamageTypes(NewGameState, AppliedData, AppliedDamageTypes);
		foreach AppliedDamageTypes(AppliedDamageType)
		{
			if (AppliedDamageType == DamageTypeToIgnore)
			{
				return true;
			}
		}
	}

	return false;
}

function int GetDefendingDamageModifier(XComGameState_Effect EffectState, XComGameState_Unit Attacker, Damageable TargetDamageable, XComGameState_Ability AbilityState, const out EffectAppliedData AppliedData, const int CurrentDamage, X2Effect_ApplyWeaponDamage WeaponDamageEffect, optional XComGameState NewGameState)
{
	local XComGameState_Unit TargetState;
	local int Reduction;
	local array<name> IncomingAbilityNames;
	local array<name> IncomingDamageTypes;
	local name IncomingAbilityName;
	local name IncomingDamageType;

	TargetState = XComGameState_Unit(TargetDamageable);

	if (WeaponDamageEffect == None || TargetState == none)
	{
		return 0;
	}

	IncomingDamageTypes = DamageTypesToIgnoreForDamageReduction;
	foreach IncomingDamageTypes(IncomingDamageType)
	{
		`LOG("MindOverMatter : Checking if damage type " @ IncomingDamageType @ " should be ignored for damage reduction.", class'X2Ability_PsiPPAbilitySet'.default.EnableLog, 'PsiPP_PsiSpecialist');
		if (ShouldIgnoreDamageType(IncomingDamageType, AppliedData, WeaponDamageEffect, NewGameState))
		{
			`LOG("MindOverMatter : Damage type " @ IncomingDamageType @ " is ignored for damage reduction. No reduction will be applied.", class'X2Ability_PsiPPAbilitySet'.default.EnableLog, 'PsiPP_PsiSpecialist');
			return 0;
		}
	}

	if (AbilityState != none)
	{
		// If this damage is coming from an ability that should be ignored for damage reduction, do not apply the damage reduction
		IncomingAbilityNames = AbilitiesToIgnoreForDamageReduction;
		foreach IncomingAbilityNames(IncomingAbilityName)
		{
			`LOG("MindOverMatter : Checking if ability " @ IncomingAbilityName @ " should be ignored for damage reduction.", class'X2Ability_PsiPPAbilitySet'.default.EnableLog, 'PsiPP_PsiSpecialist');
			 if (AbilityState.GetMyTemplateName() == IncomingAbilityName)
			 {
			 	`LOG("MindOverMatter : Ability " @ IncomingAbilityName @ " is ignored for damage reduction. No reduction will be applied.", class'X2Ability_PsiPPAbilitySet'.default.EnableLog, 'PsiPP_PsiSpecialist');
			 	return 0;
			 }
		}
	}

	Reduction = PsiPP_MindOverMatter_DamageReduction_Effect;
	if (Reduction > CurrentDamage)
	{
		Reduction = CurrentDamage;
	}

	return -Reduction;
}

function bool RegenerationTicked(X2Effect_Persistent PersistentEffect, const out EffectAppliedData ApplyEffectParameters, XComGameState_Effect kNewEffectState, XComGameState NewGameState, bool FirstApplication)
{
	local XComGameState_Unit OldTargetState, NewTargetState;
	local UnitValue HealthRegenerated;
	local int AmountToHeal, Healed;

	OldTargetState = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(ApplyEffectParameters.TargetStateObjectRef.ObjectID));

	if (HealthRegeneratedName != '' && PsiPP_MindOverMatter_MaxRegenAmount > 0)
	{
		OldTargetState.GetUnitValue(HealthRegeneratedName, HealthRegenerated);

		// If the unit has already been healed the maximum number of times, do not regen
		if (HealthRegenerated.fValue >= PsiPP_MindOverMatter_MaxRegenAmount)
		{
			return false;
		}
		else
		{
			// Ensure the unit is not healed for more than the maximum allowed amount
			AmountToHeal = min(PsiPP_MindOverMatter_RegenAmount, (PsiPP_MindOverMatter_MaxRegenAmount - HealthRegenerated.fValue));
		}
	}

	else
	{
		// If no value tracking for health regenerated is set, heal for the default amount
		AmountToHeal = PsiPP_MindOverMatter_RegenAmount;
	}

	// Perform the heal
	NewTargetState = XComGameState_Unit(NewGameState.ModifyStateObject(OldTargetState.Class, OldTargetState.ObjectID));
	NewTargetState.ModifyCurrentStat(eStat_ShieldHP, AmountToHeal);

	if (EventToTriggerOnHeal != '')
	{
		`XEVENTMGR.TriggerEvent(EventToTriggerOnHeal, NewTargetState, NewTargetState, NewGameState);
	}

	// If this health regen is being tracked, save how much the unit was healed
	if (HealthRegeneratedName != '')
	{
		Healed = NewTargetState.GetCurrentStat(eStat_ShieldHP) - OldTargetState.GetCurrentStat(eStat_ShieldHP);
		if (Healed > 0)
		{
			NewTargetState.SetUnitFloatValue(HealthRegeneratedName, HealthRegenerated.fValue + Healed, eCleanup_BeginTactical);
		}
	}

	return false;
}

simulated function AddX2ActionsForVisualization_Tick(XComGameState VisualizeGameState, out VisualizationActionMetadata ActionMetadata, const int TickIndex, XComGameState_Effect EffectState)
{
	local XComGameState_Unit OldUnit, NewUnit;
	local X2Action_PlaySoundAndFlyOver SoundAndFlyOver;
	local int Healed;
	local string Msg;

	OldUnit = XComGameState_Unit(ActionMetadata.StateObject_OldState);
	NewUnit = XComGameState_Unit(ActionMetadata.StateObject_NewState);

	Healed = NewUnit.GetCurrentStat(eStat_ShieldHP) - OldUnit.GetCurrentStat(eStat_ShieldHP);
	
	if( Healed > 0 )
	{
		SoundAndFlyOver = X2Action_PlaySoundAndFlyOver(class'X2Action_PlaySoundAndFlyOver'.static.AddToVisualizationTree(ActionMetadata, VisualizeGameState.GetContext(), false, ActionMetadata.LastActionAdded));
		Msg = Repl(default.HealedMessage, "<Heal/>", Healed);
		SoundAndFlyOver.SetSoundAndFlyOverParameters(None, Msg, '', eColor_Good);
	}
}

DefaultProperties
{
	EffectName="PsiPP_MindOverMatterRegen"
	EffectTickedFn=RegenerationTicked
}