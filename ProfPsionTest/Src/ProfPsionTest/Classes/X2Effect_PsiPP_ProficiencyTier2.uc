class X2Effect_PsiPP_ProficiencyTier2 extends X2Effect_Persistent;

var int DamageMod;
var name PsionicDamageTypeName;
var int PsiPP_ProfTier2_BonusDamage;

function RegisterForEvents(XComGameState_Effect EffectGameState)
{
	local XComGameState_Unit SourceUnit;
	local X2EventManager EventMgr;
	local Object ListenerObj;

	EventMgr = `XEVENTMGR;
    SourceUnit = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(EffectGameState.ApplyEffectParameters.SourceStateObjectRef.ObjectID));

	ListenerObj = EffectGameState;

    if (SourceUnit != none)
    {
        EventMgr.RegisterForEvent(ListenerObj, 'UnitDied', UpdatePsiStatOnDeath, ELD_OnStateSubmitted,,,, SourceUnit);
    }
}

static function EventListenerReturn UpdatePsiStatOnDeath(Object EventData, Object EventSource, XComGameState NewGameState, Name EventID, Object CallbackData)
{
    local XComGameStateHistory			History;
    local XComGameState_Effect			EffectState;
    local XComGameState_Unit			DeadUnit;
	local XComGameState_Unit			SourceUnit;
    local XComGameState_Unit			SourceUnitState;
    local StateObjectReference			EffectRef;

    DeadUnit = XComGameState_Unit(EventData);
	SourceUnit = XComGameState_Unit(CallbackData);
    if (DeadUnit == none || SourceUnit == none)
    {
        return ELR_NoInterrupt;
    }

    History = `XCOMHISTORY;
    foreach DeadUnit.AffectedByEffects(EffectRef)
    {
        EffectState = XComGameState_Effect(History.GetGameStateForObjectID(EffectRef.ObjectID));
        if (EffectState != none
            && !EffectState.bRemoved
            && EffectState.GetX2Effect().EffectName == class'X2Effect_PsiPP_NeuralNetwork'.default.EffectName
            && EffectState.ApplyEffectParameters.SourceStateObjectRef.ObjectID == SourceUnit.ObjectID)
        {
            SourceUnitState = XComGameState_Unit(NewGameState.GetGameStateForObjectID(SourceUnit.ObjectID));
            if (SourceUnitState == none)
            {
                SourceUnitState = XComGameState_Unit(NewGameState.ModifyStateObject(class'XComGameState_Unit', SourceUnit.ObjectID));
            }

            if (SourceUnitState != none)
            {
                SourceUnitState.ModifyCurrentStat(eStat_PsiOffense, class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_ProfTier2_PsiBuffOnKill);
                `XEVENTMGR.TriggerEvent(class'X2Ability_TR_PsiPPAbilitySet'.default.PsiPP_NeuralNetwork_PsiBuff_TriggerEventName, SourceUnitState, SourceUnitState, NewGameState);
            }

            break;
        }
    }

	return ELR_NoInterrupt;
}

function int GetDamageModifier(XComGameState_Effect EffectState, XComGameState_Unit Attacker, Damageable TargetDamageable, XComGameState_Ability AbilityState,
                                const out EffectAppliedData AppliedData, const int CurrentDamage, X2Effect_ApplyWeaponDamage WeaponDamageEffect, optional XComGameState NewGameState)
{
    local int BonusDamageMod;
	local StateObjectReference				CasterRef;
	local array<StateObjectReference>		NetworkedEnemyRefs;
	local int								NetworkedIndex;

	CasterRef.ObjectID = Attacker.ObjectID;

	class'X2Effect_PsiPP_NeuralNetwork'.static.GatherEnemiesInNeuralNetwork(CasterRef, NetworkedEnemyRefs);

	NetworkedIndex = NetworkedEnemyRefs.Length;
	`assert(NetworkedIndex != INDEX_NONE);


    if (NetworkedIndex <= 0)
    {
        return 0;
    }

    else if (NetworkedIndex >= 2)
    {

        // The damage effect's DamageTypes must be psionic in order to adjust the damage
        if( (WeaponDamageEffect.EffectDamageValue.DamageType == PsionicDamageTypeName) || (WeaponDamageEffect.DamageTypes.Find(PsionicDamageTypeName) != INDEX_NONE))
        {
            BonusDamageMod = NetworkedIndex / 2;
            PsiPP_ProfTier2_BonusDamage = BonusDamageMod;

            return DamageMod + BonusDamageMod;

        }

        return 0;
    }

    return 0;
}

    defaultproperties
    {
        PsionicDamageTypeName="psionic"
        bDisplayInSpecialDamageMessageUI = true
    }
