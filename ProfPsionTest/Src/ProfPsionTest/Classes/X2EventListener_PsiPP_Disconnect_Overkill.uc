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
    Template.AddEvent('KillMail', class'X2Ability_TR_PsiPPAbilitySet'.static.PsiPP_Disconnect_Overkill_EL);

    return Template;
}

