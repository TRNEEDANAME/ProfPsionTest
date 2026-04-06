class X2Condition_PsiPP_SoulScorchRadius extends X2Condition;

event name CallAbilityMeetsCondition(XComGameState_Ability kAbility, XComGameState_BaseObject kTarget)
{
	local XComGameStateContext_Ability AbilityContext;
	local XComGameStateHistory History;
	local XComGameState_Unit CenterUnit;
	local XComGameState_Unit TargetUnit;
	local TTile CenterTile;
	local TTile TargetTile;
	local int RadiusTilesInt;

	TargetUnit = XComGameState_Unit(kTarget);
	if (TargetUnit == none)
	{
		return 'AA_NotAUnit';
	}

	if (kAbility == none || kAbility.GetParentGameState() == none)
	{
		return 'AA_Success';
	}

	AbilityContext = XComGameStateContext_Ability(kAbility.GetParentGameState().GetContext());
	if (AbilityContext == none || AbilityContext.InputContext.PrimaryTarget.ObjectID <= 0)
	{
		return 'AA_Success';
	}

	History = `XCOMHISTORY;
	CenterUnit = XComGameState_Unit(History.GetGameStateForObjectID(AbilityContext.InputContext.PrimaryTarget.ObjectID));
	if (CenterUnit == none)
	{
		return 'AA_Success';
	}

	RadiusTilesInt = int(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SoulScorch_Radius);
	CenterTile = CenterUnit.TileLocation;
	TargetTile = TargetUnit.TileLocation;
	if (TargetTile.Z != CenterTile.Z || class'Help'.static.GetTileDistanceBetweenTiles(CenterTile, TargetTile) > RadiusTilesInt)
	{
		return 'AA_UnitIsOutOfRange';
	}

	return 'AA_Success';
}