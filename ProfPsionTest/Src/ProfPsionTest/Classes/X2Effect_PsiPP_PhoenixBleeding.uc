// Copied from MZ_Effect_RestoreLife
class X2Effect_PsiPP_PhoenixBleeding extends X2Effect;

var() bool        bCheckSource;

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameState_Effect EffectState;
	local X2Effect_Persistent PersistentEffect;

	foreach `XCOMHISTORY.IterateByClassType(class'XComGameState_Effect', EffectState)
	{
		if ((bCheckSource && (EffectState.ApplyEffectParameters.SourceStateObjectRef.ObjectID == ApplyEffectParameters.TargetStateObjectRef.ObjectID)) ||
			(!bCheckSource && (EffectState.ApplyEffectParameters.TargetStateObjectRef.ObjectID == ApplyEffectParameters.TargetStateObjectRef.ObjectID)))
		{
			PersistentEffect = EffectState.GetX2Effect();
			if (PersistentEffect.EffectName == class'X2StatusEffects'.default.BleedingOutName)
			{
				EffectState.RemoveEffect(NewGameState, NewGameState, true);
			}
		}
	}
}

simulated function AddX2ActionsForVisualization(XComGameState VisualizeGameState, out VisualizationActionMetadata ActionMetadata, const name EffectApplyResult)
{
	local XComGameState_Unit UnitState;
	local X2Action_Knockback KnockBackAction;	
	local XComGameStateVisualizationMgr VisualizationMgr;
	local XGUnit Unit;

	if (EffectApplyResult != 'AA_Success')
		return;

	UnitState = XComGameState_Unit(ActionMetadata.StateObject_NewState);

	//Don't visualize if the unit is dead or still incapacitated.
	if( UnitState == none || UnitState.IsDead() || UnitState.IsIncapacitated() || UnitState.bRemovedFromPlay )
		return;

	//Don't add duplicate knockback actions.
	VisualizationMgr = `XCOMVISUALIZATIONMGR;
	KnockBackAction = X2Action_Knockback(VisualizationMgr.GetNodeOfType(VisualizationMgr.VisualizationTree, class'X2Action_Knockback', ActionMetadata.VisualizeActor));
	if(KnockBackAction == none)
	{
		KnockBackAction = X2Action_Knockback(class'X2Action_Knockback'.static.AddToVisualizationTree(ActionMetadata, VisualizeGameState.GetContext(), false, ActionMetadata.LastActionAdded));
	}
	
	KnockBackAction.OnlyRecover = true;

	AddEffectMessageToTrack(
		ActionMetadata,
		class'X2StatusEffects'.default.BleedingOutEffectLostString,
		VisualizeGameState.GetContext(),
		class'UIEventNoticesTactical'.default.BleedingOutTitle,
		"img:///UILibrary_PerkIcons.UIPerk_willtosurvive",
		eUIState_Good);
	UpdateUnitFlag(ActionMetadata, VisualizeGameState.GetContext());

	// Need to reinit the behavior since this is destroyed upon adding the Unconscious effect (via X2Action_Death).
	Unit = XGUnit(UnitState.GetVisualizer());
	if (Unit != None && Unit.m_kBehavior == None)
	{
		Unit.InitBehavior();
	}
}

static function AddEffectMessageToTrack(
	out VisualizationActionMetadata ActionMetadata, 
	string UnexpandedLocString, 
	XComGameStateContext Context, 
	string TitleString, 
	string IconPath, 
	EUIState UIStyleType,
	optional bool bDontPlaySoundEvent)
{
	local XComGameState_Unit UnitState;
	local XGParamTag kTag;
	local X2Action_PlayMessageBanner MessageAction;
	local X2Action_PlayWorldMessage WorldMessageAction;

	UnitState = XComGameState_Unit(ActionMetadata.StateObject_NewState);
	if (UnitState == none || UnitState.bRemovedFromPlay)
		return;

	kTag = XGParamTag(`XEXPANDCONTEXT.FindTag("XGParam"));
	kTag.StrValue0 = UnitState.GetFullName();

	if(kTag.StrValue0 != "")
	{
		if( UIStyleType == eUIState_Warning || (UnitState.GetTeam() != eTeam_XCom && UnitState.GetTeam() != eTeam_Resistance) )
		{
			WorldMessageAction = X2Action_PlayWorldMessage(class'X2Action_PlayWorldMessage'.static.AddToVisualizationTree(ActionMetadata, Context, false, ActionMetadata.LastActionAdded));
			WorldMessageAction.AddWorldMessage(`XEXPAND.ExpandString(UnexpandedLocString));
		}
		else
		{
			MessageAction = X2Action_PlayMessageBanner(class'X2Action_PlayMessageBanner'.static.AddToVisualizationTree(ActionMetadata, Context, false, ActionMetadata.LastActionAdded));
			MessageAction.AddMessageBanner(TitleString,
										   ,  /* IconPath - not used here b/c we want to always show the default icon for status effects */
										   UnitState.GetName(eNameType_RankFull),
										   `XEXPAND.ExpandString(UnexpandedLocString),
										   UIStyleType);
			MessageAction.bDontPlaySoundEvent = bDontPlaySoundEvent;
		}
	}
}

static function UpdateUnitFlag(out VisualizationActionMetadata ActionMetadata, XComGameStateContext Context)
{
	local X2Action_UpdateUI UpdateUIAction;

	if (XComGameState_Unit(ActionMetadata.StateObject_NewState) == none)
		return;

	UpdateUIAction = X2Action_UpdateUI(class'X2Action_UpdateUI'.static.AddToVisualizationTree(ActionMetadata, Context, false, ActionMetadata.LastActionAdded));
	UpdateUIAction.SpecificID = ActionMetadata.StateObject_NewState.ObjectID;
	UpdateUIAction.UpdateType = EUIUT_UnitFlag_Buffs;
}

function name TryDecapitate(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState)
{
	local XComGameState_Unit TargetUnit;

	TargetUnit = XComGameState_Unit(kNewTargetState);
	if( TargetUnit == none )
	{
		return 'AA_NotAUnit';
	}

	if ( TargetUnit.IsBleedingOut() )
	{
		return 'AA_Success';
	}

	return 'AA_UnitIsNotInjured';
}

defaultproperties
{
	ApplyChance=100
	ApplyChanceFn=TryDecapitate
}