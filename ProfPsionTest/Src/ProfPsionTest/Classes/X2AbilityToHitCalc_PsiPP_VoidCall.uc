//---------------------------------------------------------------------------------------
//  FILE:    X2AbilityToHitCalc_PsiPP_VoidCall
//  AUTHOR:  TRNEEDANAME
//  NOTE: How the Void Call hit calc works
//---------------------------------------------------------------------------------------

class X2AbilityToHitCalc_PsiPP_VoidCall extends X2AbilityToHitCalc;

// The raw formula, kept separate from the game state so it can be run with arbitrary values (see X2DownloadableContentInfo_PsiPP_Debug).
static function int CalcHitChance(int SourcePsi, int TargetWill, optional out int DefendVal)
{
	DefendVal = TargetWill / 2;

	return Clamp(SourcePsi - DefendVal, 0, 100);
}

protected function int GetHitChance(XComGameState_Ability kAbility, AvailableTarget kTarget, optional out ShotBreakdown m_ShotBreakdown, optional bool bDebugLog = false)
{
	local ShotBreakdown EmptyShotBreakdown;
	local XComGameState_Unit SourceUnit;
	local XComGameState_Unit TargetUnit;
	local int AttackVal;
	local int DefendVal;
	local int TargetRoll;

	m_ShotBreakdown = EmptyShotBreakdown;

	if (kTarget.PrimaryTarget.ObjectID <= 0)
	{
		return 0;
	}

	SourceUnit = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(kAbility.OwnerStateObject.ObjectID));
	TargetUnit = XComGameState_Unit(`XCOMHISTORY.GetGameStateForObjectID(kTarget.PrimaryTarget.ObjectID));
	if (SourceUnit == none || TargetUnit == none)
	{
		return 0;
	}

	AttackVal = class'X2Effect_PsiPP_NeuralNetwork_Buff'.static.GetEffectivePsiOffenseForUnit(SourceUnit);
	TargetRoll = CalcHitChance(AttackVal, int(TargetUnit.GetCurrentStat(eStat_Will)), DefendVal);
	`log("VoidCall ToHit: Source=" $ SourceUnit.ObjectID $
		" Psi=" $ AttackVal $
		" TargetWillHalf=" $ DefendVal, class'X2Ability_PsiPPAbilitySet'.default.EnableLog);

	AddModifier(AttackVal, class'X2TacticalGameRulesetDataStructures'.default.m_aCharStatLabels[eStat_PsiOffense], m_ShotBreakdown, eHit_Success, bDebugLog);
	AddModifier(-DefendVal, class'X2TacticalGameRulesetDataStructures'.default.m_aCharStatLabels[eStat_Will], m_ShotBreakdown, eHit_Success, bDebugLog);
	m_ShotBreakdown.FinalHitChance = TargetRoll;
	m_ShotBreakdown.ResultTable[eHit_Success] = TargetRoll;
	m_ShotBreakdown.ResultTable[eHit_Miss] = 100 - TargetRoll;

	return TargetRoll;
}

function RollForAbilityHit(XComGameState_Ability kAbility, AvailableTarget kTarget, out AbilityResultContext ResultContext)
{
	local int TargetRoll;
	TargetRoll = GetHitChance(kAbility, kTarget);
	if (TargetRoll > 0)
	{
		ResultContext.HitResult = eHit_Success;
	}
	else
	{
		ResultContext.HitResult = eHit_Miss;
	}
}