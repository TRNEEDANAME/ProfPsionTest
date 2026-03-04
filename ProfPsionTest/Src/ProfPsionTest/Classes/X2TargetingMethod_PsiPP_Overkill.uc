class X2TargetingMethod_PsiPP_Overkill extends X2TargetingMethod_TopDown;

simulated private function GetUnitsInOverkillRadiusAtActor(Actor TargetActor, out array<Actor> OutActors)
{
	local XComGameStateHistory History;
	local XComGameState_Unit UnitGameState;
	local Actor UnitActor;
	local TTile CenterTile;
	local TTile UnitTile;
	local int RadiusTilesInt;

	if (TargetActor == none)
	{
		return;
	}

	History = `XCOMHISTORY;
	RadiusTilesInt = int(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Disconnect_AoERadius);
	`XWORLD.GetFloorTileForPosition(TargetActor.Location, CenterTile);

	foreach History.IterateByClassType(class'XComGameState_Unit', UnitGameState)
	{
		if (UnitGameState == none || UnitGameState.IsDead() || UnitGameState.bRemovedFromPlay)
		{
			continue;
		}

		UnitTile = UnitGameState.TileLocation;
		if (class'Help'.static.GetTileDistanceBetweenTiles(CenterTile, UnitTile) > RadiusTilesInt)
		{
			continue;
		}

		UnitActor = History.GetVisualizer(UnitGameState.ObjectID);
		if (UnitActor != none)
		{
			OutActors.AddItem(UnitActor);
		}
	}
}

simulated private function RefreshOverkillPreviewAtActor(Actor TargetActor)
{
	local array<TTile> Tiles;
	local array<TTile> FilteredTiles;
	local TTile FloorTile;
	local TTile CandidateTile;
	local vector FloorLocation;
	local float RadiusTiles;
	local int RadiusTilesInt;
	local int TileIndex;
	local X2AbilityMultiTarget_Radius RadiusMultiTarget;

	if (TargetActor == none)
	{
		return;
	}

	RadiusTiles = class'X2Ability_PsiPPAbilitySet'.default.PsiPP_Disconnect_AoERadius;
	RadiusTilesInt = int(RadiusTiles);
	`XWORLD.GetFloorTileForPosition(TargetActor.Location, FloorTile);
	FloorLocation = `XWORLD.GetPositionFromTileCoordinates(FloorTile);

	RadiusMultiTarget = new class'X2AbilityMultiTarget_Radius';
	RadiusMultiTarget.fTargetRadius = RadiusTiles * 1.5f;
	RadiusMultiTarget.bIgnoreBlockingCover = true;
	RadiusMultiTarget.GetValidTilesForLocation(Ability, FloorLocation, Tiles);

	for (TileIndex = 0; TileIndex < Tiles.Length; ++TileIndex)
	{
		CandidateTile = Tiles[TileIndex];
		if (CandidateTile.Z == FloorTile.Z && class'Help'.static.GetTileDistanceBetweenTiles(FloorTile, CandidateTile) <= RadiusTilesInt)
		{
			FilteredTiles.AddItem(CandidateTile);
		}
	}

	DrawAOETiles(FilteredTiles);

	`LOG("[DisconnectTargeting] Drew AoE preview tiles:" @ FilteredTiles.Length @ "radiusTiles:" @ RadiusTiles @ "floorTile:" @ FloorTile.X @ FloorTile.Y @ FloorTile.Z);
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
			`LOG("[DisconnectTargeting] Target unit" @ TargetUnit.ObjectID @ TargetUnit.GetMyTemplateName());

			TargetActor = GetTargetedActor();
			if (TargetActor != none)
			{
				RefreshOverkillPreviewAtActor(TargetActor);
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
		RefreshOverkillPreviewAtActor(TargetActor);

		GetUnitsInOverkillRadiusAtActor(TargetActor, CurrentlyMarkedTargets);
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