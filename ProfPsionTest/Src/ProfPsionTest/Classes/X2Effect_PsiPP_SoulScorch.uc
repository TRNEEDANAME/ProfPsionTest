class X2Effect_PsiPP_SoulScorch extends X2Effect_Persistent config(PsiPPSkills);

var config int PsiPP_SoulScorch_DamageReduction; // 1
var name PsiPP_SoulScorchActivatedName;
var name PsiPP_SoulScorchKillName;

function EventListenerReturn PsiPP_SoulScorchActiveCheck(Object EventData, Object EventSource, XComGameState GameState, Name Event, Object CallbackData)
{
	local XComGameStateContext_Ability AbilityContext;
	local XComGameState_Unit UnitState;
	local X2AbilityTemplate AbilityTemplate;
	local XComGameState NewGameState;
	local UnitValue UnitVal;

	AbilityContext = XComGameStateContext_Ability(GameState.GetContext());

		AbilityTemplate = class'X2AbilityTemplateManager'.static.GetAbilityTemplateManager().FindAbilityTemplate(AbilityContext.InputContext.AbilityTemplateName);
		if (AbilityTemplate != none && AbilityTemplate.IsMelee())
		{
			UnitState = XComGameState_Unit(GameState.GetGameStateForObjectID(AbilityContext.InputContext.SourceObject.ObjectID));
			if (UnitState == none)
				UnitState = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(AbilityContext.InputContext.SourceObject.ObjectID));
			if (UnitState != none)
			{
				UnitState.GetUnitValue(default.PsiPP_SoulScorchActivatedName, UnitVal);
				if (UnitVal.fValue == 0)
				{
					NewGameState = class'XComGameStateContext_ChangeContainer'.static.CreateChangeState(string(GetFuncName()));
					UnitState = XComGameState_Unit(NewGameState.ModifyStateObject(UnitState.Class, UnitState.ObjectID));
					UnitState.SetUnitFloatValue(default.PsiPP_SoulScorchActivatedName, 1, eCleanup_BeginTurn);
					`TACTICALRULES.SubmitGameState(NewGameState);
				}
			}
		}

	return ELR_NoInterrupt;
}

function RegisterForEvents(XComGameState_Effect EffectGameState)
{
	local X2EventManager EventMgr;
	// local XComGameState AbilityState;
	local Object EffectObj;

	EventMgr = `XEVENTMGR;

	EffectObj = EffectGameState;

	EventMgr.RegisterForEvent(EffectObj, 'UnitDied', EffectGameState.ReaperKillCheck, ELD_OnStateSubmitted);
	EventMgr.RegisterForEvent(EffectObj, 'AbilityActivated', PsiPP_SoulScorchActiveCheck, ELD_OnStateSubmitted);
}

function int GetAttackingDamageModifier(XComGameState_Effect EffectState, XComGameState_Unit Attacker, Damageable TargetDamageable, XComGameState_Ability AbilityState, const out EffectAppliedData AppliedData, const int CurrentDamage, optional XComGameState NewGameState)
{
	local UnitValue UnitVal;
	local int DamageMod;

		Attacker.GetUnitValue(default.PsiPP_SoulScorchKillName, UnitVal);
		DamageMod = UnitVal.fValue * default.PsiPP_SoulScorch_DamageReduction;
		if (DamageMod >= CurrentDamage)
			DamageMod = CurrentDamage - 1;

		DamageMod -= -1;

	return DamageMod;
}

DefaultProperties
{
	DuplicateResponse = eDupe_Ignore
	PsiPP_SoulScorchActivatedName = "ReaperActivated"
	PsiPP_SoulScorchKillName = "ReaperKillCount"
	bDisplayInSpecialDamageMessageUI = true
}
