class X2EventListener_PsiPP_Events extends X2AbilityTrigger_EventListener;

static function array<X2DataTemplate> CreateTemplates()
{
    local array<X2DataTemplate> Templates;

    Templates.AddItem(TR_PsiPP_EmbraceVoidEL());
    Templates.AddItem(TR_PsiPP_GreaterMindMergeEL());
    Templates.AddItem(TR_PsiPP_PowerOfManyEL());
    Templates.AddItem(TR_PsiPP_ComeBackToMeEL());

    return Templates;
}

static function X2EventListenerTemplate TR_PsiPP_EmbraceVoidEL()
{
    local X2EventListenerTemplate Template;

    `CREATE_X2TEMPLATE(class'X2EventListenerTemplate', Template, 'PsiPP_EmbraceVoidEL');

    //    Should the Event Listener listen for the event during tactical missions?
    Template.RegisterInTactical = true;
    //    Should listen to the event while on Avenger?
    Template.RegisterInStrategy = false;
	Template.AddEvent('PlayerTurnBegun', PsiPP_EmbraceVoidEL);

    return Template;
}

static function X2EventListenerTemplate TR_PsiPP_GreaterMindMergeEL()
{
    local X2EventListenerTemplate Template;

    `CREATE_X2TEMPLATE(class'X2EventListenerTemplate', Template, 'PsiPP_GreaterMindMergeEL');

    //    Should the Event Listener listen for the event during tactical missions?
    Template.RegisterInTactical = true;
    //    Should listen to the event while on Avenger?
    Template.RegisterInStrategy = false;
	Template.AddEvent('PlayerTurnBegun', PsiPP_GreaterMindMergeEL);

    return Template;
}

static function X2EventListenerTemplate TR_PsiPP_PowerOfManyEL()
{
    local X2EventListenerTemplate Template;

    `CREATE_X2TEMPLATE(class'X2EventListenerTemplate', Template, 'PsiPP_PowerOfManyEL');

    //    Should the Event Listener listen for the event during tactical missions?
    Template.RegisterInTactical = true;
    //    Should listen to the event while on Avenger?
    Template.RegisterInStrategy = false;
    Template.AddEvent('PlayerTurnEnded', PsiPP_PowerOfManyEL);

    return Template;
}

static function X2EventListenerTemplate TR_PsiPP_ComeBackToMeEL()
{
    local X2EventListenerTemplate Template;

    `CREATE_X2TEMPLATE(class'X2EventListenerTemplate', Template, 'PsiPP_ComeBackToMeEL');

    //    Should the Event Listener listen for the event during tactical missions?
    Template.RegisterInTactical = true;
    //    Should listen to the event while on Avenger?
    Template.RegisterInStrategy = false;
    Template.AddEvent('PlayerTurnEnded', PsiPP_ComeBackToMeEL);

    return Template;
}

static protected function EventListenerReturn PsiPP_EmbraceVoidEL(Object EventData, Object EventSource, XComGameState GameState, Name EventID, Object CallbackData)
{
	ApplyPendingStunMarkerToCurrentPlayer(EventData, EventSource, 'PsiPP_EmbraceVoid_StunPendingEndTurn', 2);
	return ELR_NoInterrupt;
}

static protected function EventListenerReturn PsiPP_GreaterMindMergeEL(Object EventData, Object EventSource, XComGameState GameState, Name EventID, Object CallbackData)
{
	ApplyPendingStunMarkerToCurrentPlayer(EventData, EventSource, 'PsiPP_GreaterMindMerge_StunPendingBeginTurn', 2);
	return ELR_NoInterrupt;
}

static protected function EventListenerReturn PsiPP_PowerOfManyEL(Object EventData, Object EventSource, XComGameState GameState, Name EventID, Object CallbackData)
{
	ApplyPendingStunMarkerToCurrentPlayer(EventData, EventSource, 'PsiPP_PowerOfMany_StunPendingEndTurn', 2);
	return ELR_NoInterrupt;
}

function EventListenerReturn PsiPP_PowerOfManyListener(Object EventData, Object EventSource, XComGameState GameState, Name EventID, Object CallbackData)
{
	//local XComGameStateHistory History;
	local XComGameStateContext_Ability AbilityContext;
	local XComGameState_Unit SourceUnit, TargetUnit;
	local bool bAbilityContinues;
	local XComGameState_Ability SourceAbility;

	AbilityContext = XComGameStateContext_Ability(GameState.GetContext());
	if (AbilityContext != none && AbilityContext.InterruptionStatus != eInterruptionStatus_Interrupt)
	{
		SourceUnit = XComGameState_Unit(GameState.GetGameStateForObjectID(AbilityContext.InputContext.SourceObject.ObjectID));
		TargetUnit = XComGameState_Unit(GameState.GetGameStateForObjectID(AbilityContext.InputContext.PrimaryTarget.ObjectID));

		if (TargetUnit.IsAlive())
		{
			SourceAbility = XComGameState_Ability(`XCOMHISTORY.GetGameStateForObjectID(AbilityContext.InputContext.AbilityRef.ObjectID));
			if (SourceAbility != none)
			{
				bAbilityContinues = class'XComGameState_Ability'.static.AbilityTriggerAgainstSingleTarget_Static(SourceAbility.ObjectID, SourceAbility.OwnerStateObject, AbilityContext.InputContext.PrimaryTarget, false);
			}
		}

		if (!bAbilityContinues)
		{
			SourceUnit.BreakConcealment();
		}
	}
	return ELR_NoInterrupt;
}


static private function ApplyPendingStunMarkerToCurrentPlayer(Object EventData, Object EventSource, name PendingMarkerName, float StunValue)
{
	local XComGameStateHistory History;
	local XComGameState_Player CurrentPlayer;
	local XComGameState_Unit UnitState, MutableUnit;
	local XComGameState NewGameState;
	local UnitValue PendingMarker;
	local bool bHasChanges;

	CurrentPlayer = XComGameState_Player(EventData);
	if (CurrentPlayer == none)
	{
		CurrentPlayer = XComGameState_Player(EventSource);
	}

	if (CurrentPlayer == none)
	{
		return;
	}

	History = `XCOMHISTORY;
	NewGameState = class'XComGameStateContext_ChangeContainer'.static.CreateChangeState(string(PendingMarkerName));

	foreach History.IterateByClassType(class'XComGameState_Unit', UnitState)
	{
		if (UnitState == none || UnitState.IsDead() || UnitState.bRemovedFromPlay)
		{
			continue;
		}

		if (UnitState.ControllingPlayer.ObjectID != CurrentPlayer.ObjectID)
		{
			continue;
		}

		UnitState.GetUnitValue(PendingMarkerName, PendingMarker);
		if (PendingMarker.fValue <= 0)
		{
			continue;
		}

		MutableUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', UnitState.ObjectID));
		MutableUnit.SetUnitFloatValue(class'X2AbilityTemplateManager'.default.StunnedName, StunValue, eCleanup_BeginTurn);
		MutableUnit.ClearUnitValue(PendingMarkerName);
		bHasChanges = true;
	}

	if (bHasChanges)
	{
		`TACTICALRULES.SubmitGameState(NewGameState);
	}
	else
	{
		History.CleanupPendingGameState(NewGameState);
	}
}

static protected function EventListenerReturn PsiPP_ComeBackToMeEL(Object EventData, Object EventSource, XComGameState GameState, Name EventID, Object CallbackData)
{
	local XComGameState_Unit UnitState, TargetUnit;
	// local UnitValue NonMoveActionsThisTurn;
	// local bool GotValue;
	local StateObjectReference AbilityRef;
	local XComGameState_Ability AbilityState;
	local XComGameStateHistory History;
	local XComGameState NewGameState;
	local X2Effect_Stunned StunnedEffect;
	local int AttackVal, DefendVal, TargetRoll, RandRoll;
	local XComGameStateContext_Ability	AbilityContext;

	History = `XCOMHISTORY;
	UnitState = XComGameState_Unit(GameState.GetGameStateForObjectID(XComGameState_Ability(CallbackData).OwnerStateObject.ObjectID));
	if (UnitState == none)
	UnitState = XComGameState_Unit(History.GetGameStateForObjectID(XComGameState_Ability(CallbackData).OwnerStateObject.ObjectID));

	AbilityContext = XComGameStateContext_Ability(GameState.GetContext());
	if (TargetUnit == none)
	{
		if (AbilityContext != none)
		{
			TargetUnit = XComGameState_Unit(GameState.GetGameStateForObjectID(AbilityContext.InputContext.PrimaryTarget.ObjectID));
		}
	}

		AbilityRef = UnitState.FindAbility('PsiPP_ComeBackToMe');
		if (AbilityRef.ObjectID == 0)
		{
			AbilityRef = UnitState.FindAbility('ComeBackToMe');
		}

		AbilityState = XComGameState_Ability(History.GetGameStateForObjectID(AbilityRef.ObjectID));
		if (AbilityState != none && AbilityState.iCooldown <= 0)
		{
			NewGameState = class'XComGameStateContext_ChangeContainer'.static.CreateChangeState(string(GetFuncName()));
			UnitState = XComGameState_Unit(NewGameState.ModifyStateObject(UnitState.Class, UnitState.ObjectID));

			if (TargetUnit != none && TargetUnit.IsMindControlled())
			{
				AttackVal = TargetUnit.GetCurrentStat(eStat_PsiOffense);
				DefendVal = TargetUnit.GetCurrentStat(eStat_PsiOffense);
				TargetRoll = AttackVal - DefendVal;
				TargetRoll = Clamp(TargetRoll, 0, 100);
				RandRoll = `SYNC_RAND_STATIC(100);

				if (RandRoll < TargetRoll)
				{
					StunnedEffect = class'X2StatusEffects'.static.CreateStunnedStatusEffect(2, 100, false);
					StunnedEffect.bRemoveWhenSourceDies = false;
					UnitState.SetUnitFloatValue(class'X2AbilityTemplateManager'.default.StunnedName, 1, eCleanup_BeginTurn);

				}
			}
            `TACTICALRULES.SubmitGameState(NewGameState);
				return AbilityState.AbilityTriggerEventListener_Self(EventData, EventSource, GameState, EventID, CallbackData);
		}

	return ELR_NoInterrupt;
}
