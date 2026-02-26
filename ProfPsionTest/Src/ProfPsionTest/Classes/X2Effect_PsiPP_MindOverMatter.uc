class X2Effect_PsiPP_MindOverMatter extends X2Effect_Persistent;

var int PsiPP_MindOverMatter_DamageReduction_Effect; // 2
var int PsiPP_MindOverMatter_RegenAmount;
var int PsiPP_MindOverMatter_MaxRegenAmount;
var name HealthRegeneratedName;
var name EventToTriggerOnHeal;

var localized string HealedMessage;

function int GetDefendingDamageModifier(XComGameState_Effect EffectState, XComGameState_Unit Attacker, Damageable TargetDamageable, XComGameState_Ability AbilityState, const out EffectAppliedData AppliedData, const int CurrentDamage, X2Effect_ApplyWeaponDamage WeaponDamageEffect, optional XComGameState NewGameState)
{
	local XComGameState_Unit TargetState;
	local int Reduction;

	TargetState = XComGameState_Unit(TargetDamageable);

	if (WeaponDamageEffect == None || TargetState == none)
	{
		return 0;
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
	EffectName="Regeneration"
	EffectTickedFn=RegenerationTicked
}