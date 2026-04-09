class X2Effect_PsiPP_Immobilise extends X2Effect_ModifyStats;

var int ConventionalAmount, MagneticAmount, BeamAmount;

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameState_Item SourceItem;
	local X2WeaponTemplate WeaponTemplate;
	local StatChange Change;

	Change.StatType = eStat_Mobility;
	Change.StatAmount = ConventionalAmount;

	SourceItem = XComGameState_Item(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.ItemStateObjectRef.ObjectID));
	if (SourceItem != none)
	{
		WeaponTemplate = X2WeaponTemplate(SourceItem.GetMyTemplate());
		if (WeaponTemplate != none)
		{
			if (WeaponTemplate.WeaponTech == 'magnetic')
			{
				Change.StatAmount = MagneticAmount;
			}
			else if (WeaponTemplate.WeaponTech == 'beam')
			{
				Change.StatAmount = BeamAmount;
			}
		}
	}
	NewEffectState.StatChanges.AddItem(Change);
	super.OnEffectAdded(ApplyEffectParameters, kNewTargetState, NewGameState, NewEffectState);
}

defaultproperties
{
	EffectName="PsiPP_Immobilise_MobilityNerf";
	DuplicateResponse=eDupe_Refresh
}