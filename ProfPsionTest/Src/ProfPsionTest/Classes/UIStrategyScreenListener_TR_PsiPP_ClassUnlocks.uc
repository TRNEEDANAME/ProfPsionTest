// This is an Unreal Script

class UIStrategyScreenListener_TR_PsiPP_ClassUnlocks  extends UIStrategyScreenListener; //Name after filename .uc

event OnInit(UIScreen Screen)
{
    if (IsInStrategy())
    {
		// Try to add the GTS perk (Make these the same you made in Unlocks.uc)
		AddSoldierUnlockTemplate('OfficerTrainingSchool', 'TR_PsiPP_GTSUnlock1');
		AddSoldierUnlockTemplate('OfficerTrainingSchool', 'TR_PsiPP_GTSUnlock2');
	}
}


static function AddSoldierUnlockTemplate(name FacilityName, name UnlockGTSName)
{
	local X2FacilityTemplate FacilityTemplate;

	// Find the GTS facility template
	FacilityTemplate = X2FacilityTemplate(class'X2StrategyElementTemplateManager'.static.GetStrategyElementTemplateManager().FindStrategyElementTemplate(FacilityName));
	if (FacilityTemplate == none)
		return;

	if (FacilityTemplate.SoldierUnlockTemplates.Find(UnlockGTSName) != INDEX_NONE)
		return;

	// Update the GTS template with the specified soldier unlock
	FacilityTemplate.SoldierUnlockTemplates.AddItem(UnlockGTSName);
}

static function RemoveSoldierUnlockTemplate(name FacilityName, name UnlockGTSName)
{
	local X2FacilityTemplate FacilityTemplate;

	// Find the GTS facility template
	FacilityTemplate = X2FacilityTemplate(class'X2StrategyElementTemplateManager'.static.GetStrategyElementTemplateManager().FindStrategyElementTemplate(FacilityName));
	if (FacilityTemplate == none)
		return;

	if (FacilityTemplate.SoldierUnlockTemplates.Find(UnlockGTSName) != INDEX_NONE)
		FacilityTemplate.SoldierUnlockTemplates.RemoveItem(UnlockGTSName);

	return;
}