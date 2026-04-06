class X2TargetingMethod_PsiPP_MassHysteria extends X2TargetingMethod_TopDown;

simulated private function RefreshMassHysteriaPreviewAtActor(Actor TargetActor)
{
	local array<TTile> Tiles;
	local array<TTile> FilteredTiles;
	local TTile FloorTile;
	local TTile CandidateTile;
	local vector FloorLocation;
	local float RadiusTiles;
	local int RadiusTilesInt;
	local int RadiusTilesSquared;
	local int TileIndex;
	local int DeltaX;
	local int DeltaY;
	local X2AbilityMultiTarget_Radius RadiusMultiTarget;

	if (TargetActor == none)
	{
		return;
	}

	RadiusTiles = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_MassHysteria_Radius;
	RadiusTilesInt = int(RadiusTiles);
	RadiusTilesSquared = RadiusTilesInt * RadiusTilesInt;
	`XWORLD.GetFloorTileForPosition(TargetActor.Location, FloorTile);
	FloorLocation = `XWORLD.GetPositionFromTileCoordinates(FloorTile);

	RadiusMultiTarget = new class'X2AbilityMultiTarget_Radius';
	RadiusMultiTarget.fTargetRadius = `TILESTOUNITS(RadiusTiles);
	RadiusMultiTarget.bIgnoreBlockingCover = true;
	RadiusMultiTarget.GetValidTilesForLocation(Ability, FloorLocation, Tiles);

	for (TileIndex = 0; TileIndex < Tiles.Length; ++TileIndex)
	{
		CandidateTile = Tiles[TileIndex];
		if (CandidateTile.Z != FloorTile.Z)
		{
			continue;
		}

		DeltaX = CandidateTile.X - FloorTile.X;
		DeltaY = CandidateTile.Y - FloorTile.Y;
		if ((DeltaX * DeltaX + DeltaY * DeltaY) <= RadiusTilesSquared)
		{
			FilteredTiles.AddItem(CandidateTile);
		}
	}

	DrawAOETiles(FilteredTiles);
	`LOG("[MassHysteriaTargeting] Drew AoE preview tiles:" @ FilteredTiles.Length @ "radiusTiles:" @ RadiusTiles @ "floorTile:" @ FloorTile.X @ FloorTile.Y @ FloorTile.Z);
}

function DirectSetTarget(int TargetIndex)
{
	local XComGameState_Unit TargetUnit;
	local int TargetID;
	local Actor TargetActor;

	super.DirectSetTarget(TargetIndex);

	TargetID = GetTargetedObjectID();
	if (TargetID != 0)
	{
		TargetUnit = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(TargetID));
		if (TargetUnit != none)
		{
			TargetActor = GetTargetedActor();
			if (TargetActor != none)
			{
				RefreshMassHysteriaPreviewAtActor(TargetActor);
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
		RefreshMassHysteriaPreviewAtActor(TargetActor);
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
