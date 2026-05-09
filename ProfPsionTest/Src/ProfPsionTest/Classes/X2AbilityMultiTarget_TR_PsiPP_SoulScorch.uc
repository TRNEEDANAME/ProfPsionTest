//---------------------------------------------------------------------------------------
//  FILE:    X2AbilityMultiTarget_TR_PsiPP_SoulScorch
//  AUTHOR:  TRNEEDANAME
//  NOTE: Souls Scorch multi-target logic, once again over engineered to death
//---------------------------------------------------------------------------------------

class X2AbilityMultiTarget_TR_PsiPP_SoulScorch extends X2AbilityMultiTarget_Radius;

simulated function GetMultiTargetOptions(const XComGameState_Ability Ability, out array<AvailableTarget> Targets)
{
	local XComGameStateHistory History;
	local XComGameStateContext_Ability AbilityContext;
	local XComGameState ParentGameState;
	local XComGameState_Unit CenterUnit;
	local XComGameState_Unit TargetUnit;
	local TTile CenterTile;
	local TTile TargetTile;
	local float RadiusTiles;
	local int RadiusTilesInt;
	local int TargetIndex;
	local name TemplateName;

	if (Ability == none)
	{
		Targets.Length = 0;
		return;
	}

	TemplateName = Ability.GetMyTemplateName();
	if (TemplateName == 'PsiPP_MassHysteria')
	{
		RadiusTiles = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MassHysteria_Radius;
	}
	else if (TemplateName == 'PsiPP_MassHysteria_PEXM')
	{
		RadiusTiles = class'X2Ability_PsiPPAbilitySet_PEXM'.default.PsiPP_MassHysteria_Radius_PEXM;
	}
	else
	{
		RadiusTiles = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SoulScorch_Radius;
	}

	RadiusTilesInt = int(RadiusTiles);
	History = `XCOMHISTORY;
	ParentGameState = Ability.GetParentGameState();
	if (ParentGameState == none)
	{
		super.GetMultiTargetOptions(Ability, Targets);
		return;
	}

	AbilityContext = XComGameStateContext_Ability(ParentGameState.GetContext());
	if (AbilityContext == none || AbilityContext.InputContext.PrimaryTarget.ObjectID <= 0)
	{
		super.GetMultiTargetOptions(Ability, Targets);
		return;
	}

	CenterUnit = XComGameState_Unit(History.GetGameStateForObjectID(AbilityContext.InputContext.PrimaryTarget.ObjectID));
	if (CenterUnit == none)
	{
		super.GetMultiTargetOptions(Ability, Targets);
		return;
	}

	CenterTile = CenterUnit.TileLocation;

	super.GetMultiTargetOptions(Ability, Targets);
	for (TargetIndex = Targets.Length - 1; TargetIndex >= 0; --TargetIndex)
	{
		TargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(Targets[TargetIndex].PrimaryTarget.ObjectID));
		if (TargetUnit == none)
		{
			Targets.Remove(TargetIndex, 1);
			continue;
		}

		TargetTile = TargetUnit.TileLocation;
		if (TargetTile.Z != CenterTile.Z || class'Help'.static.GetTileDistanceBetweenTiles(CenterTile, TargetTile) > RadiusTilesInt)
		{
			Targets.Remove(TargetIndex, 1);
		}
	}

	`LOG("[SoulScorchMultiTarget] Template=" @ TemplateName @ "Targets=" @ Targets.Length @ "RadiusTiles=" @ RadiusTiles @ "CenterTile=" @ CenterTile.X @ CenterTile.Y @ CenterTile.Z, class'X2Ability_PsiPPAbilitySet'.default.EnableLog, 'PsiPP_PsiSpecialist');
}