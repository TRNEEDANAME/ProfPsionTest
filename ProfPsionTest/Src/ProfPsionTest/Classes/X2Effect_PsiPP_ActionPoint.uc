class X2Effect_PsiPP_ActionPoint extends X2Effect_Persistent config(PsiPPSkills);

var string EffectAppliedName;

simulated protected function OnEffectAdded(const out EffectAppliedData ApplyEffectParameters, XComGameState_BaseObject kNewTargetState, XComGameState NewGameState, XComGameState_Effect NewEffectState)
{
	local XComGameStateHistory History;
	local XComGameState_Unit UnitState;
	local XComGameState_Ability AbilityState;
	local int i;
	// local X2Effect Effect;
	local X2AbilityTemplate					AbilityTemplate;
	local int				AbilityCostIndex;

	History = `XCOMHISTORY;
	UnitState = XComGameState_Unit(kNewTargetState);
	for (i = 0; i < UnitState.Abilities.Length; ++i)
	{
		AbilityState = XComGameState_Ability(History.GetGameStateForObjectID(UnitState.Abilities[i].ObjectID));
		if (AbilityState == none)
		{
			continue;
		}

		AbilityTemplate = AbilityState.GetMyTemplate();
		if (AbilityTemplate == none)
		{
			continue;
		}

		for( AbilityCostIndex = 0; AbilityCostIndex < AbilityTemplate.AbilityCosts.Length; ++AbilityCostIndex )
		{
			if( AbilityTemplate.AbilityCosts[AbilityCostIndex].IsA('X2AbilityCost_ActionPoints') && AbilityState != none && AbilityState.GetMyTemplate().AbilityCooldown != none && AbilityState.GetMyTemplate().AbilitySourceName == 'eAbilitySource_Psionic')
			{
				X2AbilityCost_ActionPoints(AbilityTemplate.AbilityCosts[AbilityCostIndex]).bConsumeAllPoints = false;
			}
		}

		// if(AbilityTemplate.AbilityCosts[AbilityCostIndex].IsA('X2AbilityCost_ActionPoints') && AbilityState != none && AbilityState.GetMyTemplate().AbilityCooldown != none && AbilityState.GetMyTemplate().AbilitySourceName == 'eAbilitySource_Psionic')
		// {
		// 	AbilityState = XComGameState_Ability(NewGameState.ModifyStateObject(AbilityState.Class, AbilityState.ObjectID));
		// 	AbilityTemplate.AbilityCosts.bConsumeAllPoints = false;
		// 	AbilityTemplate.AbilityCosts.iNumPoints = 1;
		// }
	}
}

simulated function AddX2ActionsForVisualization(XComGameState VisualizeGameState, out VisualizationActionMetadata ActionMetadata, const name EffectApplyResult)
{
	local X2Action_PlaySoundAndFlyOver SoundAndFlyOver;

	if (EffectApplyResult != 'AA_Success')
		return;
	if (!ActionMetadata.StateObject_NewState.IsA('XComGameState_Unit'))
		return;

	SoundAndFlyOver = X2Action_PlaySoundAndFlyOver(class'X2Action_PlaySoundAndFlyOver'.static.AddToVisualizationTree(ActionMetadata, VisualizeGameState.GetContext(), false, ActionMetadata.LastActionAdded));
	SoundAndFlyOver.SetSoundAndFlyOverParameters(None, EffectAppliedName, '', eColor_Bad, "img:///UILibrary_PerkIcons.UIPerk_neuralfeedback");
}

simulated function AddX2ActionsForVisualization_Tick(XComGameState VisualizeGameState, out VisualizationActionMetadata ActionMetadata, const int TickIndex, XComGameState_Effect EffectState)
{
	AddX2ActionsForVisualization(VisualizeGameState, ActionMetadata, 'AA_Success');
}
