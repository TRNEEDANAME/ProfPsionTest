class X2Effect_PsiPP_SoulScorchFalloffDamage extends X2Effect_ApplyWeaponDamage;

var WeaponDamageValue BaseDamage;
var private transient int LastResolvedAbilityObjectID;
var private transient int NextResolvedTargetIndex;

function WeaponDamageValue GetBonusEffectDamageValue(XComGameState_Ability AbilityState, XComGameState_Unit SourceUnit, XComGameState_Item SourceWeapon, StateObjectReference TargetRef)
{
	local WeaponDamageValue BonusDamage;
	local XComGameStateContext_Ability AbilityContext;
	local XComGameState ParentGameState;
	local XComGameStateHistory History;
	local XComGameState_Unit CenterUnit;
	local XComGameState_Unit TargetUnit;
	local TTile CenterTile;
	local TTile TargetTile;
	local int RadiusTilesInt;
	local int TargetIndex;
	local int FalloffDamage;
	local bool bIsPrimaryTarget;
	local string MultiTargetOrder;
	local int OrderIndex;

	BonusDamage = BaseDamage;
	bIsPrimaryTarget = false;
	TargetIndex = 0;
	History = `XCOMHISTORY;

	if (AbilityState != none)
	{
		if (AbilityState.ObjectID != LastResolvedAbilityObjectID)
		{
			LastResolvedAbilityObjectID = AbilityState.ObjectID;
			NextResolvedTargetIndex = 1;
		}

		ParentGameState = AbilityState.GetParentGameState();
		if (ParentGameState == none)
		{
			return BonusDamage;
		}

		AbilityContext = XComGameStateContext_Ability(ParentGameState.GetContext());
		if (AbilityContext == none || AbilityContext.InputContext.PrimaryTarget.ObjectID <= 0)
		{
			return BonusDamage;
		}

		CenterUnit = XComGameState_Unit(History.GetGameStateForObjectID(AbilityContext.InputContext.PrimaryTarget.ObjectID));
		TargetUnit = XComGameState_Unit(History.GetGameStateForObjectID(TargetRef.ObjectID));
		if (CenterUnit == none || TargetUnit == none)
		{
			return BonusDamage;
		}

		RadiusTilesInt = int(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SoulScorch_Radius);
		CenterTile = CenterUnit.TileLocation;
		TargetTile = TargetUnit.TileLocation;
		if (TargetTile.Z != CenterTile.Z || class'Help'.static.GetTileDistanceBetweenTiles(CenterTile, TargetTile) > RadiusTilesInt)
		{
			return BonusDamage;
		}

		TargetIndex = NextResolvedTargetIndex;
		++NextResolvedTargetIndex;

		bIsPrimaryTarget = (AbilityContext.InputContext.PrimaryTarget.ObjectID == TargetRef.ObjectID);
		for (OrderIndex = 0; OrderIndex < AbilityContext.InputContext.MultiTargets.Length; ++OrderIndex)
		{
			if (OrderIndex > 0)
			{
				MultiTargetOrder $= ",";
			}

			MultiTargetOrder $= string(AbilityContext.InputContext.MultiTargets[OrderIndex].ObjectID);
		}
	}

	FalloffDamage = Max(1, BaseDamage.Damage - TargetIndex);
	BonusDamage.Damage = FalloffDamage;
	BonusDamage.Spread = 0;
	BonusDamage.PlusOne = 0;

	`LOG("[SoulScorchFalloff] Ability=" @ AbilityState.GetMyTemplateName() @
		" Source=" @ (SourceUnit != none ? string(SourceUnit.ObjectID) : "None") @
		" Target=" @ TargetRef.ObjectID @
		" Primary=" @ bIsPrimaryTarget @
		" PrimaryTargetID=" @ (AbilityContext != none ? string(AbilityContext.InputContext.PrimaryTarget.ObjectID) : "None") @
		" MultiTargetsLen=" @ (AbilityContext != none ? string(AbilityContext.InputContext.MultiTargets.Length) : "0") @
		" MultiTargetsOrder=" @ MultiTargetOrder @
		" TargetIndex=" @ TargetIndex @
		" NextResolvedTargetIndex=" @ NextResolvedTargetIndex @
		" BaseDamage=" @ BaseDamage.Damage @
		" Spread=" @ BaseDamage.Spread @
		" FinalDamage=" @ BonusDamage.Damage,
		class'X2Ability_PsiPPAbilitySet'.default.EnableLog,
		'PsiPP_PsiSpecialist');

	return BonusDamage;
}

DefaultProperties
{
	bIgnoreBaseDamage = true
}
