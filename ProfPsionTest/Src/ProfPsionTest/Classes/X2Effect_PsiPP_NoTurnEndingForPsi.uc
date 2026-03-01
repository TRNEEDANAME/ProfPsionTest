class X2Effect_PsiPP_NoTurnEndingForPsi extends X2Effect_Persistent;

var array<name> IncludedAbilityNames;

function bool PostAbilityCostPaid(
	XComGameState_Effect EffectState,
	XComGameStateContext_Ability AbilityContext,
	XComGameState_Ability AbilityState,
	XComGameState_Unit SourceUnit,
	XComGameState_Item AffectWeapon,
	XComGameState NewGameState,
	const array<name> PreCostActionPoints,
	const array<name> PreCostReservePoints)
{
	local X2AbilityTemplate Template;
	local int AbilityCostIndex;
	local X2AbilityCost_ActionPoints ActionPointCost;
	local int DesiredActionPoints;

	if (AbilityState == none || SourceUnit == none)
	{
		return false;
	}

	Template = AbilityState.GetMyTemplate();
	if (Template == none)
	{
		return false;
	}

	if (IncludedAbilityNames.Length > 0 && IncludedAbilityNames.Find(Template.DataName) == INDEX_NONE)
	{
		return false;
	}

	for (AbilityCostIndex = 0; AbilityCostIndex < Template.AbilityCosts.Length; ++AbilityCostIndex)
	{
		ActionPointCost = X2AbilityCost_ActionPoints(Template.AbilityCosts[AbilityCostIndex]);
		if (ActionPointCost != none && ActionPointCost.bConsumeAllPoints)
		{
			if (SourceUnit.ActionPoints.Length == PreCostActionPoints.Length)
			{
				return false;
			}

			DesiredActionPoints = Max(0, PreCostActionPoints.Length - ActionPointCost.iNumPoints);
			SourceUnit.ActionPoints = PreCostActionPoints;
			while (SourceUnit.ActionPoints.Length > DesiredActionPoints)
			{
				SourceUnit.ActionPoints.Remove(SourceUnit.ActionPoints.Length - 1, 1);
			}

			return true;
		}
	}

	return false;
}

DefaultProperties
{
	DuplicateResponse = eDupe_Ignore
}
