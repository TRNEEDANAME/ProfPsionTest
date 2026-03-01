class X2TargetingMethod_PsiPP_Overkill extends X2TargetingMethod_TopDown;

function DirectSetTarget(int TargetIndex)
{
	local XComGameState_Unit TargetUnit;
	local int TargetID;
	local array<TTile> Tiles;
	local Actor TargetActor;
	local X2AbilityMultiTarget_Radius FallbackMultiTarget;

	super.DirectSetTarget(TargetIndex);

	TargetID = GetTargetedObjectID();
	if (TargetID != 0)
	{
		TargetUnit = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(TargetID));
		if (TargetUnit != none)
		{
			`LOG("[DisconnectTargeting] Target unit" @ TargetUnit.ObjectID @ TargetUnit.GetMyTemplateName());

			TargetActor = GetTargetedActor();
			if (TargetActor != none)
			{
				FallbackMultiTarget = new class'X2AbilityMultiTarget_Radius';
				FallbackMultiTarget.fTargetRadius = `TILESTOUNITS(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Disconnect_AoERadius);
				FallbackMultiTarget.bIgnoreBlockingCover = true;
				FallbackMultiTarget.GetValidTilesForLocation(Ability, TargetActor.Location, Tiles);
				DrawAOETiles(Tiles);
				`LOG("[DisconnectTargeting] Drew AoE preview tiles:" @ Tiles.Length @ "radius:" @ class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_Disconnect_AoERadius @ "target:" @ TargetUnit.ObjectID);
			}
		}
	}
}

function Update(float DeltaTime)
{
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
		GetTargetedActors(NewTargetLocation, CurrentlyMarkedTargets);
		CheckForFriendlyUnit(CurrentlyMarkedTargets);	
		MarkTargetedActors(CurrentlyMarkedTargets, (!AbilityIsOffensive) ? FiringUnit.GetTeam() : eTeam_None );
		CachedTargetLocation = NewTargetLocation;
	}
}

function Canceled()
{
	ClearTargetedActors();
	super.Canceled();
}