class X2Effect_PsiPP_PhoenixHeal extends X2Effect_Persistent;

var localized string HealedMessage;
var int PerUseHP;

simulated private function XComGameState_Unit GetSourceUnit(const out EffectAppliedData ApplyEffectParameters)
{
	return XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
}

simulated private function name GetSourcePsiAmpTech(XComGameState_Unit SourceUnit)
{
	local XComGameState_Item SecondaryWeaponState;
	local X2WeaponTemplate WeaponTemplate;

	if (SourceUnit == none)
	{
		return '';
	}

	SecondaryWeaponState = SourceUnit.GetItemInSlot(eInvSlot_SecondaryWeapon);
	if (SecondaryWeaponState == none)
	{
		return '';
	}

	WeaponTemplate = X2WeaponTemplate(SecondaryWeaponState.GetMyTemplate());
	if (WeaponTemplate == none || WeaponTemplate.WeaponCat != 'psiamp')
	{
		return '';
	}

	return WeaponTemplate.WeaponTech;
}

simulated private function int GetPhoenixFlatHealAmount(XComGameState_Unit SourceUnit)
{
	local name WeaponTech;

	WeaponTech = GetSourcePsiAmpTech(SourceUnit);

	if (WeaponTech == 'beam')
	{
		return class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Restoration_HealHP_Beam;
	}
	else if (WeaponTech == 'magnetic')
	{
		return class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Restoration_HealHP_Mag;
	}
	else if (WeaponTech == 'conventional')
	{
		return class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Restoration_HealHP_Conv;
	}

	return class'X2Ability_PsiPP_AWC'.default.PsiPP_Phoenix_HealPerUse;
}

simulated private function int GetPhoenixRegenAmount(XComGameState_Unit SourceUnit)
{
	local name WeaponTech;

	if (SourceUnit == none || !SourceUnit.HasSoldierAbility('PsiPP_Restoration'))
	{
		return 0;
	}

	WeaponTech = GetSourcePsiAmpTech(SourceUnit);

	if (WeaponTech == 'beam')
	{
		return class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Restoration_RegenPerUse_Beam;
	}
	else if (WeaponTech == 'magnetic')
	{
		return class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Restoration_RegenPerUse_Mag;
	}

	return class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Restoration_RegenPerUse_Conv;
}

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameState_Ability Ability;
	local XComGameState_Unit TargetUnit, SourceUnit;
	local int SourceObjectID, HealAmount;
	local XComGameStateHistory History;

	History = `XCOMHISTORY;
	Ability = XComGameState_Ability(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.AbilityStateObjectRef.ObjectID));
	if (Ability == none)
		Ability = XComGameState_Ability(History.GetGameStateForObjectID(ApplyEffectParameters.AbilityStateObjectRef.ObjectID));

	TargetUnit = XComGameState_Unit(kNewTargetState);
	if (Ability != none && TargetUnit != none)
	{
		SourceUnit = GetSourceUnit(ApplyEffectParameters);
		HealAmount = GetPhoenixFlatHealAmount(SourceUnit);

		TargetUnit.ModifyCurrentStat(eStat_HP, HealAmount);
		`TRIGGERXP('XpHealDamage', ApplyEffectParameters.SourceStateObjectRef, kNewTargetState.GetReference(), NewGameState);

		SourceObjectID = ApplyEffectParameters.SourceStateObjectRef.ObjectID;
		if (SourceUnit != none && (SourceObjectID != TargetUnit.ObjectID) && SourceUnit.CanEarnSoldierRelationshipPoints(TargetUnit))
		{
			SourceUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', SourceObjectID));
			SourceUnit.AddToSquadmateScore(TargetUnit.ObjectID, class'X2ExperienceConfig'.default.SquadmateScore_MedikitHeal);
			TargetUnit.AddToSquadmateScore(SourceUnit.ObjectID, class'X2ExperienceConfig'.default.SquadmateScore_MedikitHeal);
		}
	}
}

function bool PhoenixRegenerationTicked(X2Effect_Persistent PersistentEffect, const out EffectAppliedData ApplyEffectParameters, XComGameState_Effect NewEffectState, XComGameState NewGameState, bool FirstApplication)
{
	local XComGameState_Unit OldTargetState, NewTargetState, SourceUnit;
	local int RegenAmount;

	SourceUnit = GetSourceUnit(ApplyEffectParameters);
	RegenAmount = GetPhoenixRegenAmount(SourceUnit);
	if (RegenAmount <= 0)
	{
		return false;
	}

	OldTargetState = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(ApplyEffectParameters.TargetStateObjectRef.ObjectID));
	if (OldTargetState == none)
	{
		return false;
	}

	NewTargetState = XComGameState_Unit(NewGameState.ModifyStateObject(OldTargetState.Class, OldTargetState.ObjectID));
	NewTargetState.ModifyCurrentStat(eStat_HP, RegenAmount);

	return false;
}

simulated function AddX2ActionsForVisualization(XComGameState VisualizeGameState, out VisualizationActionMetadata ActionMetadata, const name EffectApplyResult)
{
	local XComGameState_Unit OldUnit, NewUnit;
	local X2Action_PlaySoundAndFlyOver SoundAndFlyOver;
	local int Healed;
	local string Msg;

	OldUnit = XComGameState_Unit(ActionMetadata.StateObject_OldState);
	NewUnit = XComGameState_Unit(ActionMetadata.StateObject_NewState);

	if (OldUnit != none && NewUnit != none)
	{
		Healed = NewUnit.GetCurrentStat(eStat_HP) - OldUnit.GetCurrentStat(eStat_HP);

		if (Healed != 0)
		{
			SoundAndFlyOver = X2Action_PlaySoundAndFlyOver(class'X2Action_PlaySoundAndFlyOver'.static.AddToVisualizationTree(ActionMetadata, VisualizeGameState.GetContext(), false, ActionMetadata.LastActionAdded));
			Msg = Repl(default.HealedMessage, "<Heal/>", Healed);
			SoundAndFlyOver.SetSoundAndFlyOverParameters(none, Msg, '', eColor_Good);
		}
	}
}

simulated function AddX2ActionsForVisualization_Tick(XComGameState VisualizeGameState, out VisualizationActionMetadata ActionMetadata, const int TickIndex, XComGameState_Effect EffectState)
{
	AddX2ActionsForVisualization(VisualizeGameState, ActionMetadata, 'AA_Success');
}

DefaultProperties
{
	EffectName="PsiPP_PhoenixHeal"
	EffectTickedFn=PhoenixRegenerationTicked
}
