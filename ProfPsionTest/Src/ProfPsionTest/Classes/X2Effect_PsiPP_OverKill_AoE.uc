class X2Effect_PsiPP_OverKill_AoE extends X2Effect_Persistent config(PsiPPSkills);

var config int PsiPP_Disconnect_AoERadiusTiles;

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameState_Ability Ability;
	local XComGameState_Unit SourceUnit;
	local XComGameState_Unit PreviousTargetUnit;
	local XComGameState_Unit CandidateUnit;
	local XComGameState_Unit UpdatedUnit;
	local XComGameState_Unit TargetUnit;
	local XComGameStateHistory History;
	local X2WeaponTemplate WeaponTemplate;
	local XComGameState_Item SourceWeapon;
	local WeaponDamageValue TierDamage;
	local int TargetUnitHPBefore;
	local int OverKillDamage;
	local int TileDeltaX;
	local int TileDeltaY;
	local int PreviousHistoryIndex;

	History = `XCOMHISTORY;
	TargetUnit = XComGameState_Unit(kNewTargetState);
	if (TargetUnit == none)
	{
		return;
	}

	Ability = XComGameState_Ability(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.AbilityStateObjectRef.ObjectID));
	if (Ability == none)
	{
		Ability = XComGameState_Ability(History.GetGameStateForObjectID(ApplyEffectParameters.AbilityStateObjectRef.ObjectID));
	}
	if (Ability == none)
	{
		return;
	}

	SourceUnit = XComGameState_Unit(History.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	if (SourceUnit == none)
	{
		return;
	}

	if (Ability.GetMyTemplateName() != 'PsiPP_Disconnect')
	{
		return;
	}

	SourceWeapon = Ability.GetSourceWeapon();
	if (SourceWeapon != none)
	{
		WeaponTemplate = X2WeaponTemplate(SourceWeapon.GetMyTemplate());
	}

	TierDamage = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Disconnect_Damage_CV;
	if (WeaponTemplate != none)
	{
		if (WeaponTemplate.WeaponTech == 'beam')
		{
			TierDamage = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Disconnect_Damage_BM;
		}
		else if (WeaponTemplate.WeaponTech == 'magnetic')
		{
			TierDamage = class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Disconnect_Damage_MG;
		}
	}

	PreviousHistoryIndex = NewGameState.HistoryIndex - 1;
	PreviousTargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(TargetUnit.ObjectID, eReturnType_Reference, PreviousHistoryIndex));
	if (PreviousTargetUnit == none)
	{
		PreviousTargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(TargetUnit.ObjectID));
		if (PreviousTargetUnit == none)
		{
			return;
		}
	}

	if (TargetUnit.GetCurrentStat(eStat_HP) > 0 && !TargetUnit.IsDead())
	{
		return;
	}

	TargetUnitHPBefore = PreviousTargetUnit.GetCurrentStat(eStat_HP);
	if (TargetUnitHPBefore <= 0)
	{
		return;
	}

	OverKillDamage = TierDamage.Damage - TargetUnitHPBefore;
	if (OverKillDamage <= 0)
	{
		return;
	}

	foreach History.IterateByClassType(class'XComGameState_Unit', CandidateUnit)
	{
		if (CandidateUnit == none || CandidateUnit.ObjectID == TargetUnit.ObjectID)
		{
			continue;
		}

		if (CandidateUnit.IsDead() || CandidateUnit.bRemovedFromPlay)
		{
			continue;
		}

		if (CandidateUnit.GetTeam() == SourceUnit.GetTeam())
		{
			continue;
		}

		TileDeltaX = Abs(CandidateUnit.TileLocation.X - TargetUnit.TileLocation.X);
		TileDeltaY = Abs(CandidateUnit.TileLocation.Y - TargetUnit.TileLocation.Y);
		if (TileDeltaX > default.PsiPP_Disconnect_AoERadiusTiles || TileDeltaY > default.PsiPP_Disconnect_AoERadiusTiles)
		{
			continue;
		}

		UpdatedUnit = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', CandidateUnit.ObjectID));
		if (UpdatedUnit != none)
		{
			UpdatedUnit.ModifyCurrentStat(eStat_HP, -OverKillDamage);
		}
	}

	super.OnEffectAdded(ApplyEffectParameters, kNewTargetState, NewGameState, NewEffectState);
}