class X2Effect_PsiPP_ProficiencyTier3 extends X2Effect_Persistent config(PsiPPSkills);

var config int PsiPP_ProfTier3_CooldownReduction;

function RegisterForEvents(XComGameState_Effect EffectGameState)
{
	local X2EventManager EventMgr;
	local XComGameState_Unit SourceUnit;
	local Object ListenerObj;

	EventMgr = `XEVENTMGR;
	SourceUnit = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(EffectGameState.ApplyEffectParameters.SourceStateObjectRef.ObjectID));
	ListenerObj = EffectGameState;

	if (SourceUnit != none)
	{
		EventMgr.RegisterForEvent(ListenerObj, 'PlayerTurnBegun', OnPlayerTurnBegun, ELD_OnStateSubmitted,,,, SourceUnit);
	}
}

static function EventListenerReturn OnPlayerTurnBegun(Object EventData, Object EventSource, XComGameState NewGameState, Name EventID, Object CallbackData)
{
	local XComGameState_Unit SourceUnit;
	local XComGameState_Player CurrentPlayer;

	SourceUnit = XComGameState_Unit(CallbackData);
	if (SourceUnit == none)
	{
		return ELR_NoInterrupt;
	}

	CurrentPlayer = XComGameState_Player(EventData);
	if (CurrentPlayer == none)
	{
		CurrentPlayer = XComGameState_Player(EventSource);
	}

	if (CurrentPlayer != none && CurrentPlayer.ObjectID != SourceUnit.ControllingPlayer.ObjectID)
	{
		return ELR_NoInterrupt;
	}

	ApplyCooldownReduction(SourceUnit.ObjectID, NewGameState);

	return ELR_NoInterrupt;
}

static function ApplyCooldownReduction(int SourceUnitObjectID, XComGameState NewGameState)
{
	local XComGameStateHistory History;
	local XComGameState_Unit UnitState;
	local XComGameState_Ability AbilityState;
	local int i;
	local StateObjectReference				CasterRef;
	local array<StateObjectReference>		NetworkedEnemyRefs;
	local int								NetworkedIndex;
	local int                               CooldownReduction;

	History = `XCOMHISTORY;
	UnitState = XComGameState_Unit(NewGameState.GetGameStateForObjectID(SourceUnitObjectID));
	if (UnitState == none)
	{
		UnitState = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', SourceUnitObjectID));
	}

	if (UnitState == none)
	{
		return;
	}

	CasterRef.ObjectID = SourceUnitObjectID;

	class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(CasterRef, NetworkedEnemyRefs);

	NetworkedIndex = NetworkedEnemyRefs.Length;
	`assert(NetworkedIndex != INDEX_NONE);

	if (NetworkedIndex <= 0)
	{
		return;
	}

	CooldownReduction = (NetworkedIndex / 3) * Max(1, class'X2Effect_PsiPP_ProficiencyTier3'.default.PsiPP_ProfTier3_CooldownReduction);

	if (CooldownReduction <= 0)
	{
		return;
	}

	// Iterate through the abilities and reduce cooldowns if the ability has one
	for (i = 0; i < UnitState.Abilities.Length; ++i)
	{
		AbilityState = XComGameState_Ability(History.GetGameStateForObjectID(UnitState.Abilities[i].ObjectID));
		if (AbilityState != None && AbilityState.iCooldown > 0 && AbilityState.GetMyTemplate().AbilitySourceName == 'eAbilitySource_Psionic')
		{
			// Reduce the cooldown by an additional turn for every three Networked units
			AbilityState = XComGameState_Ability(NewGameState.ModifyStateObject(AbilityState.Class, AbilityState.ObjectID));
			AbilityState.iCooldown = Max(0, AbilityState.iCooldown - CooldownReduction);
		}
	}
}

defaultproperties
{
	PsiPP_ProfTier3_CooldownReduction = 1
}