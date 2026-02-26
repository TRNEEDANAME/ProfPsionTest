class X2EventListener_PsiPP_Disconnect_Overkill extends X2AbilityTrigger_EventListener;

static function array<X2DataTemplate> CreateTemplates()
{
    local array<X2DataTemplate> Templates;

    Templates.AddItem(TR_PsiPP_Disconnect_Overkill_EL());

    return Templates;
}

static function X2EventListenerTemplate TR_PsiPP_Disconnect_Overkill_EL()
{
    local X2EventListenerTemplate Template;

    `CREATE_X2TEMPLATE(class'X2EventListenerTemplate', Template, 'PsiPP_Disconnect_Overkill_EL');

    //    Should the Event Listener listen for the event during tactical missions?
    Template.RegisterInTactical = true;
    //    Should listen to the event while on Avenger?
    Template.RegisterInStrategy = false;
    Template.AddEvent('UnitDied', PsiPP_Disconnect_Overkill_EL);

    return Template;
}

protected function EventListenerReturn PsiPP_Disconnect_Overkill_EL(Object EventData, Object EventSource, XComGameState GameState, Name EventID, Object CallbackData)
{
	local XComGameState_Unit DeadUnit;
	local bool bTriggerIgnite;
	// local int i;
	// local XComGameStateContext_Ability AbilityContext;
	local XComGameState_Ability AbilityInstance;

	if (GameState.GetContext().InterruptionStatus != eInterruptionStatus_Interrupt)
	{
		bTriggerIgnite = false;
		DeadUnit = XComGameState_Unit(EventData);

		//	Check the killed by damage type. If it is listed, then guaranteed to explode, otherwise do a percent check.
		if (DeadUnit != none)
		{
			bTriggerIgnite = true;
		}

		if (bTriggerIgnite)
        {
            AbilityInstance = XComGameState_Ability(EventSource);
            if (AbilityInstance != none)
            {
                AbilityInstance.AbilityTriggerEventListener_Self(EventData, EventSource, GameState, EventID, CallbackData);
            }
        }
	}

	return ELR_NoInterrupt;
}