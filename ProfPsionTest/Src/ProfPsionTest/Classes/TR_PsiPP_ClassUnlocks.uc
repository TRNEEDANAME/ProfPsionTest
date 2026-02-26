
class TR_PsiPP_ClassUnlocks extends X2StrategyElement; //Name after filename .uc

//var config int			CLASS_UNLOCK_1_COST;
//var config int			CLASS_UNLOCK_2_COST;

static function array<X2DataTemplate> CreateTemplates()
{
	local array<X2DataTemplate> Templates;
		
	Templates.AddItem(TR_PsiPP_GTSUnlock1()); //Make these templates ___Unlocks1 and ____Unlocks2 for GTS
	Templates.AddItem(TR_PsiPP_GTSUnlock2());

	return Templates;
}

function bool IsClassEnabled(name ClassName)
{
	local X2SoldierClassTemplateManager		SoldierClassManager;
	local X2SoldierClassTemplate			SoldierClassTemplate;

	SoldierClassManager = class'X2SoldierClassTemplateManager'.static.GetSoldierClassTemplateManager();
	SoldierClassTemplate = SoldierClassManager.FindSoldierClassTemplate(ClassName);

	if (SoldierClassTemplate.NumInForcedDeck > 0 && SoldierClassTemplate.NumInDeck > 0)
		return true;

	return false;
}


// TR_PsiProficiencyClass Unlocks:

static function X2SoldierAbilityUnlockTemplate TR_PsiPP_GTSUnlock1() //Rename X2SoldierAbilityUnlockTemplate to ___Unlock1
{
	local X2SoldierAbilityUnlockTemplate Template;
	//local ArtifactCost Resources;

	`CREATE_X2TEMPLATE(class'X2SoldierAbilityUnlockTemplate', Template, 'TR_PsiPP_GTSUnlock1'); //Same as above ^
	
	Template.AllowedClasses.AddItem('TR_PsiProficiencyClass'); //Name of your class within the brackets
	//Template.strImage = "img://";

	// Requirements
	Template.Requirements.RequiredHighestSoldierRank = 3;
	Template.Requirements.RequiredSoldierClass = 'TR_PsiProficiencyClass'; //Same as above ^
	Template.Requirements.RequiredSoldierRankClassCombo = true;
	Template.Requirements.bVisibleIfSoldierRankGatesNotMet = true;
	//Template.Requirements.SpecialRequirementsFn = IsBrawlingEnabled;
	

	// Cost
	//Resources.ItemTemplateName = 'Supplies';
	//Resources.Quantity = default.CLASS_UNLOCK_1_COST;
	//Template.Cost.ResourceCosts.AddItem(Resources);

	// Ability
	Template.AbilityName = 'PsiPP_ProficiencyTier2';
	Template.strImage = "img:///UILibrary_StrategyImages.GTS.GTS_SquadSize1";

	
	return Template;
}

static function X2SoldierAbilityUnlockTemplate TR_PsiPP_GTSUnlock2() //Rename X2SoldierAbilityUnlockTemplate to ___Unlock2
{
	local X2SoldierAbilityUnlockTemplate Template;
	//local ArtifactCost Resources;

	`CREATE_X2TEMPLATE(class'X2SoldierAbilityUnlockTemplate', Template, 'TR_PsiPP_GTSUnlock2'); //Same as above ^

	Template.AllowedClasses.AddItem('TR_PsiProficiencyClass'); //Name of your class within the brackets

	// Requirements
	Template.Requirements.RequiredHighestSoldierRank = 6;
	Template.Requirements.RequiredSoldierClass = 'TR_PsiProficiencyClass'; //Same as above ^
	Template.Requirements.RequiredSoldierRankClassCombo = true;
	Template.Requirements.bVisibleIfSoldierRankGatesNotMet = true;
	Template.Requirements.SpecialRequirementsFn = IsTR_PsiProficiencyClassUnlock1Purchased; //change in the middle Is____Unlock1Purchased
	// Cost
	//Resources.ItemTemplateName = 'Supplies';
	//Resources.Quantity = default.CLASS_UNLOCK_2_COST;
	//Template.Cost.ResourceCosts.AddItem(Resources);

	// Ability
	Template.AbilityName = 'PsiPP_ProficiencyTier3';
	Template.strImage = "img:///UILibrary_StrategyImages.GTS.GTS_SquadSize2";

	
	return Template;
}

function bool IsBrawlingEnabled()
{
	return IsClassEnabled('TR_PsiProficiencyClass'); //Replace inside brackets with class name
}

function bool IsTR_PsiProficiencyClassUnlock1Purchased() //Same as previous, Is____Unlock1Purchased
{
	local XComGameState_HeadquartersXCom XComHQ;

		XComHQ = XComGameState_HeadquartersXCom(`XCOMHISTORY.GetSingleGameStateObjectForClass(class'XComGameState_HeadquartersXCom'));
		if (XComHQ.SoldierUnlockTemplates.Find('PsiPP_ProficiencyTier2') != INDEX_NONE)
		{
			return true;
		}
		
	return false;
}
