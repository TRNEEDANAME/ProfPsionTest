//---------------------------------------------------------------------------------------
//  FILE:    X2Condition_PsiPP_WeaponTech
//  AUTHOR:  TRNEEDANAME
//  NOTE: Over engineered code to check for WeaponTech, it didn't need to be that weird...
//---------------------------------------------------------------------------------------

class X2Condition_PsiPP_WeaponTech extends X2Condition;

var name WeaponTech;

event name CallAbilityMeetsCondition(XComGameState_Ability kAbility, XComGameState_BaseObject kTarget)
{
    local XComGameState_Unit UnitState;
    local XComGameState_Item SecondaryWeaponState;
    local X2WeaponTemplate   WeaponTemplate;
    local name TemplateName;
    local string TemplateString;

    UnitState = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(kAbility.OwnerStateObject.ObjectID));
    if (UnitState == none)
    {
        return 'AA_NotAUnit';
    }

    SecondaryWeaponState = UnitState.GetItemInSlot(eInvSlot_SecondaryWeapon);

    if (SecondaryWeaponState != none)
    {
        WeaponTemplate = X2WeaponTemplate(SecondaryWeaponState.GetMyTemplate());
        if (WeaponTemplate != none)
        {
            // Direct match on WeaponTech
            if (WeaponTemplate.WeaponTech == WeaponTech)
            {
                return 'AA_Success';
            }

            // Fallback: match common psi amp template name suffixes
            TemplateName = WeaponTemplate.DataName;
            TemplateString = string(TemplateName);

            if ((InStr(TemplateString, "_MG") != INDEX_NONE || InStr(TemplateString, "Mag") != INDEX_NONE) && WeaponTech == 'magnetic')
            {
                return 'AA_Success';
            }

            if ((InStr(TemplateString, "_BM") != INDEX_NONE || InStr(TemplateString, "Beam") != INDEX_NONE) && WeaponTech == 'beam')
            {
                return 'AA_Success';
            }

            if ((InStr(TemplateString, "_CV") != INDEX_NONE || InStr(TemplateString, "Conv") != INDEX_NONE) && WeaponTech == 'conventional')
            {
                return 'AA_Success';
            }
        }
    }

    return 'AA_WeaponIncompatible';
}