class X2Effect_PsiPP_TurnUndead extends X2Effect_SpawnUnit;

var localized string ZombieFlyoverText;

var privatewrite name TurnedZombieName;

var name AnimationName;
var name AltUnitToSpawnName;
var name UnitToSpawnName_CV;
var name UnitToSpawnName_MG;
var name UnitToSpawnName_BM;
var name AltUnitToSpawnName_CV;
var name AltUnitToSpawnName_MG;
var name AltUnitToSpawnName_BM;
var float StartAnimationMinDelaySec;
var float StartAnimationMaxDelaySec;

function name GetUnitToSpawnName(const out EffectAppliedData ApplyEffectParameters)
{
	local XComGameState_Unit SourceUnitState;
	local XComGameState_Item SecondaryWeaponState;
	local X2WeaponTemplate WeaponTemplate;
	local XComGameStateHistory History;
	local name UnitName;
	local string TemplateString;

	History = `XCOMHISTORY;
	UnitName = UnitToSpawnName_CV;

	SourceUnitState = XComGameState_Unit(History.GetGameStateForObjectID(ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	if( SourceUnitState != none )
	{
		SecondaryWeaponState = SourceUnitState.GetItemInSlot(eInvSlot_SecondaryWeapon);
		if( SecondaryWeaponState != none )
		{
			WeaponTemplate = X2WeaponTemplate(SecondaryWeaponState.GetMyTemplate());
			if( WeaponTemplate != none )
			{
				if( WeaponTemplate.WeaponTech == 'beam' )
				{
					UnitName = UnitToSpawnName_BM;
				}
				else if( WeaponTemplate.WeaponTech == 'magnetic' )
				{
					UnitName = UnitToSpawnName_MG;
				}
				else if( WeaponTemplate.WeaponTech == 'conventional' )
				{
					UnitName = UnitToSpawnName_CV;
				}
				else
				{
					TemplateString = string(WeaponTemplate.DataName);
					if( InStr(TemplateString, "_BM") != INDEX_NONE || InStr(TemplateString, "Beam") != INDEX_NONE )
					{
						UnitName = UnitToSpawnName_BM;
					}
					else if( InStr(TemplateString, "_MG") != INDEX_NONE || InStr(TemplateString, "Mag") != INDEX_NONE )
					{
						UnitName = UnitToSpawnName_MG;
					}
					else
					{
						UnitName = UnitToSpawnName_CV;
					}
				}
			}
		}
	}

	if( UnitName == '' )
	{
		UnitName = UnitToSpawnName;
	}

	return UnitName;
}

function ETeam GetTeam(const out EffectAppliedData ApplyEffectParameters)
{
	return GetSourceUnitsTeam(ApplyEffectParameters);
}

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameState_Unit DeadUnit;
	local XGUnit DeadUnitActor;
	local XComWorldData World;
	local TTile TileLocation;

	super.OnEffectAdded(ApplyEffectParameters, kNewTargetState, NewGameState, NewEffectState);

	// Jwats: Game state code polling the visualization is dirty. Event chains break the logic since the
	//			unit could have movement higher up in the event chain.
	if( `XCOMHISTORY.GetEventChainStartIndex() == -1 )
	{
		// Move the gamestate to the same position as the pawn
		DeadUnit = XComGameState_Unit(kNewTargetState);
		if( DeadUnit != none )
		{
			// TODO: This needs work. If a unit is standing on a building and ragdolls off
			// the sectoid cannot actually see the unit on the ground but instead sees
			// it on the roof. The visualizer also moves the unit upto the roof.
			World = `XWORLD;

			DeadUnitActor = XGUnit(DeadUnit.GetVisualizer());
			World.GetFloorTileForPosition(DeadUnitActor.Location, TileLocation);
			DeadUnit.SetVisibilityLocation(TileLocation);
		}
	}
}

function OnSpawnComplete(const out EffectAppliedData ApplyEffectParameters, StateObjectReference NewUnitRef, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameState_Unit ZombieGameState, DeadUnitGameState;
	local EffectAppliedData NewEffectParams;
	local X2Effect SireZombieEffect;
	local X2EventManager EventManager;

	EventManager = `XEVENTMGR;

	ZombieGameState = XComGameState_Unit(NewGameState.GetGameStateForObjectID(NewUnitRef.ObjectID));
	`assert(ZombieGameState != none);

	DeadUnitGameState = XComGameState_Unit(NewGameState.GetGameStateForObjectID(ApplyEffectParameters.TargetStateObjectRef.ObjectID));
	if( DeadUnitGameState == none )
	{
		DeadUnitGameState = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', ApplyEffectParameters.TargetStateObjectRef.ObjectID));
	}
	`assert(DeadUnitGameState != none);

	if (DeadUnitGameState.bReadOnly)
	{
		`RedScreen("X2Effect_SpawnLostZombie: This cannot run on a read only object: " $DeadUnitGameState.ObjectID);
	}

	// The zombie can't become a zombie once dead and save the dead unit's ref so it can be accessed later
	ZombieGameState.SetUnitFloatValue(TurnedZombieName, 1, eCleanup_BeginTactical);

	// Link the source and zombie
	NewEffectParams = ApplyEffectParameters;
	NewEffectParams.EffectRef.ApplyOnTickIndex = INDEX_NONE;
	NewEffectParams.EffectRef.LookupType = TELT_AbilityTargetEffects;
	NewEffectParams.EffectRef.SourceTemplateName = class'X2Ability_Sectoid'.default.SireZombieLinkName;
	NewEffectParams.EffectRef.TemplateEffectLookupArrayIndex = 0;
	NewEffectParams.TargetStateObjectRef = ZombieGameState.GetReference();

	SireZombieEffect = class'X2Effect'.static.GetX2Effect(NewEffectParams.EffectRef);
	`assert(SireZombieEffect != none);
	SireZombieEffect.ApplyEffect(NewEffectParams, ZombieGameState, NewGameState);

	// Don't allow the dead unit to become a zombie again
	DeadUnitGameState.SetUnitFloatValue(TurnedZombieName, 1, eCleanup_BeginTactical);

	// Remove the dead unit from play
	EventManager.TriggerEvent('UnitRemovedFromPlay', DeadUnitGameState, DeadUnitGameState, NewGameState);

	// Make sure the zombie doesn't spawn with any action points this turn
	ZombieGameState.ActionPoints.Length = 0;

	EventManager.TriggerEvent('UnitMoveFinished', ZombieGameState, ZombieGameState, NewGameState);
}

function AddSpawnVisualizationsToTracks(XComGameStateContext Context, XComGameState_Unit SpawnedUnit, out VisualizationActionMetadata SpawnedUnitTrack,
										XComGameState_Unit EffectTargetUnit, optional out VisualizationActionMetadata EffectTargetUnitTrack)
{	
	local X2Action_CreateDoppelganger CopyDeadUnitAction;
	local X2Action_ReanimateCorpse Action;
	local XComGameStateHistory History;
	local X2Action_PlaySoundAndFlyOver SoundAndFlyOver;
	local XComGameState_Effect SpawnLostZombieEffect;

	History = `XCOMHISTORY;

	// The Target is the original unit so have it wait so its cin camera doesn't end
	class'X2Action_WaitForAbilityEffect'.static.AddToVisualizationTree(EffectTargetUnitTrack, Context);

	// Setup the zombie actions
	SpawnLostZombieEffect = EffectTargetUnit.GetUnitAffectedByEffectState(EffectName);
	`assert(SpawnLostZombieEffect != none);

	// Copy the dead unit's appearance to the zombie
	CopyDeadUnitAction = X2Action_CreateDoppelganger(class'X2Action_CreateDoppelganger'.static.AddToVisualizationTree(SpawnedUnitTrack, Context));
	CopyDeadUnitAction.bWaitForOriginalUnitMessage = true;
	CopyDeadUnitAction.OriginalUnit = XGUnit(History.GetVisualizer(EffectTargetUnit.ObjectID));
	CopyDeadUnitAction.ReanimatorAbilityState = XComGameState_Ability(History.GetGameStateForObjectID(SpawnLostZombieEffect.ApplyEffectParameters.AbilityInputContext.AbilityRef.ObjectID));
	CopyDeadUnitAction.ShouldCopyAppearance = SpawnedUnit.GetMyTemplateName() == UnitToSpawnName ||
		SpawnedUnit.GetMyTemplateName() == UnitToSpawnName_CV ||
		SpawnedUnit.GetMyTemplateName() == UnitToSpawnName_MG ||
		SpawnedUnit.GetMyTemplateName() == UnitToSpawnName_BM ||
		SpawnedUnit.GetMyTemplateName() == AltUnitToSpawnName ||
		SpawnedUnit.GetMyTemplateName() == AltUnitToSpawnName_CV ||
		SpawnedUnit.GetMyTemplateName() == AltUnitToSpawnName_MG ||
		SpawnedUnit.GetMyTemplateName() == AltUnitToSpawnName_BM;
	CopyDeadUnitAction.StartAnimationMinDelaySec = StartAnimationMinDelaySec;
	CopyDeadUnitAction.StartAnimationMaxDelaySec = StartAnimationMaxDelaySec;

	Action = X2Action_ReanimateCorpse(class'X2Action_ReanimateCorpse'.static.AddToVisualizationTree(SpawnedUnitTrack, Context));
	Action.ReanimationName = AnimationName;

	SoundAndFlyOver = X2Action_PlaySoundAndFlyOver(class'X2Action_PlaySoundAndFlyOver'.static.AddToVisualizationTree(SpawnedUnitTrack, Context));
	SoundAndFlyOver.SetSoundAndFlyOverParameters(None, ZombieFlyoverText, '', eColor_Bad, , 2.0f, true);
}

defaultproperties
{
	UnitToSpawnName="PsiPP_PsiZombie_M1"
	AltUnitToSpawnName="PsiPP_PsiZombieHuman_M1"
	UnitToSpawnName_CV="PsiPP_PsiZombie_M1"
	UnitToSpawnName_MG="PsiPP_PsiZombie_M2"
	UnitToSpawnName_BM="PsiPP_PsiZombie_M3"
	AltUnitToSpawnName_CV="PsiPP_PsiZombieHuman_M1"
	AltUnitToSpawnName_MG="PsiPP_PsiZombieHuman_M2"
	AltUnitToSpawnName_BM="PsiPP_PsiZombieHuman_M3"
	TurnedZombieName="TurnedIntoPsiZombie"
	EffectName="SpawnPsiZombieEffect"
	AnimationName="HL_GetUpA"
	bClearTileBlockedByTargetUnitFlag=true
	bCopyTargetAppearance=true
	StartAnimationMinDelaySec=5.5f
	StartAnimationMaxDelaySec=6.5f
}