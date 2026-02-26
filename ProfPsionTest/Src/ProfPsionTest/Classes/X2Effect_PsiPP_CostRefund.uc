//    FILE: X2Effect_PsiPP_CostRefund.uc
//
//    NOTE: copied from XMBEffect_AbilityCostRefund.uc

class X2Effect_PsiPP_CostRefund extends X2Effect_Persistent;


var name TriggeredEvent;							// An event that will be triggered when this effect refunds an ability cost.
var bool bShowFlyOver;								// Show a flyover when this effect refunds an ability cost. Requires TriggeredEvent to be set.
var name CountValueName;							// Name of the unit value to use to count the number of actions refunded per turn.
var int MaxRefundsPerTurn;							// Maximum number of actions to refund per turn. Requires CountUnitValue to be set.
var bool bFreeCost;									// Make the ability usable without any action points if the conditions are met.
													// Not compatible with any conditions that depend on the target or result of the ability.


var array<X2Condition> AbilityTargetConditions;		// Conditions on the target of the ability being refunded.
var array<X2Condition> AbilityShooterConditions;	// Conditions on the shooter of the ability being refunded.


////////////////////
// Implementation //
////////////////////

function RegisterForEvents(XComGameState_Effect EffectGameState)
{
	local X2EventManager EventMgr;
	local XComGameState_Unit UnitState;
	local Object EffectObj;

	EventMgr = `XEVENTMGR;

	EffectObj = EffectGameState;
	UnitState = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(EffectGameState.ApplyEffectParameters.SourceStateObjectRef.ObjectID));

	if (bShowFlyOver && TriggeredEvent != '')
		EventMgr.RegisterForEvent(EffectObj, TriggeredEvent, EffectGameState.TriggerAbilityFlyover, ELD_OnStateSubmitted, , UnitState);
}

function bool PostAbilityCostPaid(XComGameState_Effect EffectState, XComGameStateContext_Ability AbilityContext, XComGameState_Ability kAbility, XComGameState_Unit SourceUnit, XComGameState_Item AffectWeapon, XComGameState NewGameState, const array<name> PreCostActionPoints, const array<name> PreCostReservePoints)
{
	local X2EventManager EventMgr;
	local XComGameState_Ability AbilityState;
	local XComGameState_Unit TargetUnit;
	local UnitValue CountUnitValue;

	TargetUnit = XComGameState_Unit(NewGameState.GetGameStateForObjectID(AbilityContext.InputContext.PrimaryTarget.ObjectID));
	if (TargetUnit == none)
		TargetUnit = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(AbilityContext.InputContext.PrimaryTarget.ObjectID));

	if (CountValueName != '')
	{
		SourceUnit.GetUnitValue(CountValueName, CountUnitValue);
		if (MaxRefundsPerTurn >= 0 && CountUnitValue.fValue >= MaxRefundsPerTurn)
			return false;
	}

	if (ValidateAttack(EffectState, SourceUnit, TargetUnit, kAbility) != 'AA_Success')
		return false;

	//  restore the pre cost action points to fully refund this action
	if (bFreeCost || SourceUnit.ActionPoints.Length != PreCostActionPoints.Length)
	{
		AbilityState = XComGameState_Ability(`XCOMHISTORY.GetGameStateForObjectID(EffectState.ApplyEffectParameters.AbilityStateObjectRef.ObjectID));
		if (AbilityState != none)
		{
			SourceUnit.ActionPoints = PreCostActionPoints;

			if (CountValueName != '')
			{
				SourceUnit.SetUnitFloatValue(CountValueName, CountUnitValue.fValue + 1, eCleanup_BeginTurn);
			}

			if (TriggeredEvent != '')
			{
				EventMgr = `XEVENTMGR;
				EventMgr.TriggerEvent(TriggeredEvent, AbilityState, SourceUnit, NewGameState);
			}

			return true;
		}
	}

	return false;
}
// PSIONICS_VALID_ABILITIES.Find(AbilityState.GetMyTemplateName()) != -1
function private name ValidateAttack(XComGameState_Effect EffectState, XComGameState_Unit Attacker, XComGameState_Unit Target, XComGameState_Ability AbilityState)
{
	local name AvailableCode;
	local X2Condition Condition;

	foreach AbilityTargetConditions(Condition)
	{
		if (Condition != none)
		{
			AvailableCode = Condition.CallAbilityMeetsCondition(AbilityState, Target);
			if (AvailableCode != 'AA_Success')
				return AvailableCode;
		}
	}
		
	foreach AbilityShooterConditions(Condition)
	{
		if (Condition != none)
		{
			AvailableCode = Condition.CallAbilityMeetsCondition(AbilityState, Attacker);
			if (AvailableCode != 'AA_Success')
				return AvailableCode;
		}
	}
		
	return 'AA_Success';
}

DefaultProperties
{
	DuplicateResponse = eDupe_Ignore
	bShowFlyOver = true
	MaxRefundsPerTurn = -1;
}