//---------------------------------------------------------------------------------------
//  FILE:    X2AbilityToHitCalc_PsiPP_MindControl
//  AUTHOR:  TRNEEDANAME
//  NOTE: How the Mind Control hit calc works, the maths are pretty weird but eh
//---------------------------------------------------------------------------------------

class X2AbilityToHitCalc_PsiPP_MindControl extends X2AbilityToHitCalc;

// The raw formula, kept separate from the game state so it can be run with arbitrary values (see X2DownloadableContentInfo_PsiPP_Debug).
static function int CalcHitChance(int SourcePsi, int SourceWill, int TargetWill, int TargetPsi, optional out int AttackTerm, optional out int DefendVal_Psi)
{
	AttackTerm = ((SourcePsi + SourceWill) * 2) / Max(1, TargetWill / 10);
	DefendVal_Psi = TargetPsi / 5;

	return Clamp(AttackTerm - DefendVal_Psi, 0, 100);
}

protected function int GetHitChance(XComGameState_Ability kAbility, AvailableTarget kTarget, optional out ShotBreakdown m_ShotBreakdown, optional bool bDebugLog = false)
{
	local ShotBreakdown EmptyShotBreakdown;
	local XComGameState_Unit SourceUnit;
	local XComGameState_Unit TargetUnit;
	local int AttackVal_Psi;
	local int AttackVal_Will;
	local int DefendVal_Will;
	local int DefendVal_Psi;
	local int TargetRoll;
	local int TargetPsi;
	local int AttackTerm;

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

	AttackVal_Psi = class'X2Effect_PsiPP_NeuralNetwork_Buff'.static.GetEffectivePsiOffenseForUnit(SourceUnit);
	AttackVal_Will = SourceUnit.GetCurrentStat(eStat_Will);
	`log("MindControl ToHit: Source=" $ SourceUnit.ObjectID $
		" Psi=" $ AttackVal_Psi $
		" Will=" $ AttackVal_Will, class'X2Ability_PsiPPAbilitySet'.default.EnableLog);

	DefendVal_Will = TargetUnit.GetCurrentStat(eStat_Will) / 10;

	TargetPsi = class'X2Effect_PsiPP_NeuralNetwork_Buff'.static.GetEffectivePsiOffenseForUnit(TargetUnit);

	TargetRoll = CalcHitChance(AttackVal_Psi, AttackVal_Will, int(TargetUnit.GetCurrentStat(eStat_Will)), TargetPsi, AttackTerm, DefendVal_Psi);

	`log("MindControl ToHit: Target=" $ TargetUnit.ObjectID $
		" Will=" $ TargetUnit.GetCurrentStat(eStat_Will) $
		" WillDiv10=" $ DefendVal_Will $
		" Psi=" $ TargetPsi $
		" PsiDiv5=" $ DefendVal_Psi, class'X2Ability_PsiPPAbilitySet'.default.EnableLog);
	`log("MindControl ToHit: AttackTerm=" $ AttackTerm $
		" TargetRoll=" $ TargetRoll, class'X2Ability_PsiPPAbilitySet'.default.EnableLog);

	AddModifier(AttackTerm, "Psi Offense", m_ShotBreakdown, eHit_Success, bDebugLog);
	AddModifier(-DefendVal_Psi, "Psi Defense", m_ShotBreakdown, eHit_Success, bDebugLog);
	m_ShotBreakdown.FinalHitChance = TargetRoll;
	m_ShotBreakdown.ResultTable[eHit_Success] = TargetRoll;
	m_ShotBreakdown.ResultTable[eHit_Miss] = 100 - TargetRoll;

	return TargetRoll;
}

function RollForAbilityHit(XComGameState_Ability kAbility, AvailableTarget kTarget, out AbilityResultContext ResultContext)
{
	local int TargetRoll;
	local int RandRoll;

	if (kTarget.PrimaryTarget.ObjectID <= 0)
	{
		ResultContext.HitResult = eHit_Success;
		return;
	}

	TargetRoll = GetHitChance(kAbility, kTarget);
	RandRoll = `SYNC_RAND(100);
	if (RandRoll < TargetRoll)
	{
		ResultContext.HitResult = eHit_Success;
	}
	else
	{
		ResultContext.HitResult = eHit_Miss;
	}

	`log("MindControl ToHit Roll: TargetRoll=" $ TargetRoll $
		" RandRoll=" $ RandRoll $
		" Result=" $ ResultContext.HitResult, class'X2Ability_PsiPPAbilitySet'.default.EnableLog);
}
