class X2TargetingMethod_PsiPP_Overkill extends X2TargetingMethod_TopDown;

var protected XComGameState_Ability Overkill;

function DirectSetTarget(int TargetIndex)
{
	local StateObjectReference OverkillRef;
	local XComGameState_Unit SourceUnit;
	local XComGameState_Unit TargetUnit;
	local int TargetID;
	local array<TTile> Tiles;
	local Actor TargetActor;
	local X2AbilityMultiTarget_Radius FallbackMultiTarget;

	super.DirectSetTarget(TargetIndex);

	Overkill = none;
	TargetID = GetTargetedObjectID();
	if (TargetID != 0)
	{
		TargetUnit = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(TargetID));
		if (TargetUnit != none)
		{
			`LOG("[DisconnectTargeting] Target unit" @ TargetUnit.ObjectID @ TargetUnit.GetMyTemplateName());

			if (Ability != none)
			{
				SourceUnit = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(Ability.OwnerStateObject.ObjectID));
				if (SourceUnit != none)
				{
					OverkillRef = SourceUnit.FindAbility('PsiPP_Disconnect_OverkillDamage');
					if (OverkillRef.ObjectID > 0)
					{
						Overkill = XComGameState_Ability(`XCOMHISTORY.GetGameStateForObjectID(OverkillRef.ObjectID));
					}
				}

				if (Overkill != none)
				{
					`LOG("[DisconnectTargeting] Resolved overkill helper:" @ Overkill.GetMyTemplateName());
				}
			}

			TargetActor = GetTargetedActor();
			if (Overkill != none && Overkill.GetMyTemplate() != none && Overkill.GetMyTemplate().AbilityMultiTargetStyle != none && TargetActor != none)
			{
				Overkill.GetMyTemplate().AbilityMultiTargetStyle.GetValidTilesForLocation(Overkill, TargetActor.Location, Tiles);
				DrawAOETiles(Tiles);
				`LOG("[DisconnectTargeting] Drew helper AoE tiles:" @ Tiles.Length);
			}
			else if (TargetActor != none)
			{
				FallbackMultiTarget = new class'X2AbilityMultiTarget_Radius';
				FallbackMultiTarget.fTargetRadius = `TILESTOUNITS(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Disconnect_AoERadius);
				FallbackMultiTarget.bIgnoreBlockingCover = true;
				FallbackMultiTarget.GetValidTilesForLocation(Ability, TargetActor.Location, Tiles);
				DrawAOETiles(Tiles);
				`LOG("[DisconnectTargeting] Drew fallback AoE tiles:" @ Tiles.Length @ "radius:" @ class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Disconnect_AoERadius);
			}
		}
	}
}

function Update(float DeltaTime)
{
	local XComGameState_Ability ActualAbility;
	local array<Actor> CurrentlyMarkedTargets;
	local vector NewTargetLocation;
	local TTile SnapTile;
	local Actor TargetActor;

	TargetActor = GetTargetedActor();
	if (TargetActor == none)
	{
		ClearTargetedActors();
		return;
	}

	NewTargetLocation = TargetActor.Location;
	SnapTile = `XWORLD.GetTileCoordinatesFromPosition( NewTargetLocation );
	`XWORLD.GetFloorPositionForTile( SnapTile, NewTargetLocation );

	if(NewTargetLocation != CachedTargetLocation)
	{		
		ActualAbility = Ability;
		if (Overkill != none && Overkill.GetMyTemplate() != none && Overkill.GetMyTemplate().AbilityMultiTargetStyle != none)
		{
			Ability = Overkill;
		}
		GetTargetedActors(NewTargetLocation, CurrentlyMarkedTargets);
		CheckForFriendlyUnit(CurrentlyMarkedTargets);	
		MarkTargetedActors(CurrentlyMarkedTargets, (!AbilityIsOffensive) ? FiringUnit.GetTeam() : eTeam_None );

		Ability = ActualAbility;
		CachedTargetLocation = NewTargetLocation;
	}
}

function Canceled()
{
	ClearTargetedActors();
	super.Canceled();
}