class X2Condition_PsiPP_DisconnectOverkillTarget extends X2Condition;

var name OverkillDamageValueName;
var name OverkillTargetValueName;

event name CallAbilityMeetsCondition(XComGameState_Ability kAbility, XComGameState_BaseObject kTarget)
{
	local XComGameStateHistory History;
	local XComGameState_Unit SourceUnit;
	local XComGameState_Unit TargetUnit;
	local UnitValue UnitValueData;

	History = `XCOMHISTORY;
	SourceUnit = XComGameState_Unit(History.GetGameStateForObjectID(kAbility.OwnerStateObject.ObjectID));
	TargetUnit = XComGameState_Unit(kTarget);

	if (SourceUnit == none || TargetUnit == none)
	{
		return 'AA_NotAUnit';
	}

	SourceUnit.GetUnitValue(default.OverkillDamageValueName, UnitValueData);
	if (int(UnitValueData.fValue) <= 0)
	{
		return 'AA_AbilityUnavailable';
	}

	SourceUnit.GetUnitValue(default.OverkillTargetValueName, UnitValueData);
	if (int(UnitValueData.fValue) != TargetUnit.ObjectID)
	{
		return 'AA_AbilityUnavailable';
	}

	return 'AA_Success';
}

defaultproperties
{
	OverkillDamageValueName = PsiPP_Disconnect_OverkillDamage
	OverkillTargetValueName = PsiPP_Disconnect_OverkillTargetID
}
