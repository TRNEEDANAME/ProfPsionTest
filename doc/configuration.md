# Configuration

Every gameplay number lives in `.ini` files under [ProfPsionTest/Config](../ProfPsionTest/Config). After the mod is built, players can edit the copies in the installed mod's `Config` folder without recompiling.

## Global switches

| Key                     | File                                                               | Default | Effect                                                                                                            |
| ----------------------- | ------------------------------------------------------------------ | ------- | ----------------------------------------------------------------------------------------------------------------- |
| `EnableLog`             | [XComPsiPPSkills.ini](../ProfPsionTest/Config/XComPsiPPSkills.ini) | `true`  | Detailed logging from the mod's effects and hit calculations. It writes a lot, so turn it off for release builds. |
| `EnableCinematicCamera` | XComPsiPPSkills.ini                                                | `true`  | Cinematic camera for the abilities that have one.                                                                 |
| `RemovePsiLab`          | XComPsiPPSkills.ini (`[ProfPsionTest.X2DLCInfo_ProfPsionTest]`)    | `true`  | Removes the vanilla Psi Lab facility. Skipped when XCOM Psionics Overhaul V3 is active.                           |

## File map

| File                                                                                                                                   | Section / class                                             | Contents                                                                                              |
| -------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------- | ----------------------------------------------------------------------------------------------------- |
| [XComClassData.ini](../ProfPsionTest/Config/XComClassData.ini)                                                                         | `TR_PsiProficiencyClass X2SoldierClassTemplate`             | Class definition, ability tree, XCOM-row decks, stat gains                                            |
| [XComPsiPPSkills.ini](../ProfPsionTest/Config/XComPsiPPSkills.ini)                                                                     | `ProfPsionTest.X2Ability_PsiPPAbilitySet`                   | Class-tree ability values, Neural Network values, the Tier 2, Tier 3 and Embrace The Void allow-lists |
| [XComPsiPPSkills_AWC.ini](../ProfPsionTest/Config/XComPsiPPSkills_AWC.ini)                                                             | `ProfPsionTest.X2Ability_PsiPP_AWC`                         | XCOM-row ability values                                                                               |
| [XComPsiPPSkills_PEXM.ini](../ProfPsionTest/Config/XComPsiPPSkills_PEXM.ini)                                                           | `ProfPsionTest.X2Ability_PsiPPAbilitySet_PEXM`              | Class-tree values for the Psionics Ex Machina versions (keys end in `_PEXM`)                          |
| [XComPsiPPSkills_AWC_PEXM.ini](../ProfPsionTest/Config/XComPsiPPSkills_AWC_PEXM.ini)                                                   | `ProfPsionTest.X2Ability_PsiPP_AWC_PEXM`                    | XCOM-row values for the Psionics Ex Machina versions                                                  |
| [XComPsionicsExMachina_Abilities.ini](../ProfPsionTest/Config/XComPsionicsExMachina_Abilities.ini)                                     | `PsionicsExMachina.X2Item_PsionicsExMachina`                | Turns the `_PEXM` abilities into PEXM gems (colour, tier, sell value, free slot)                      |
| [XComStukovLoot.ini](../ProfPsionTest/Config/XComStukovLoot.ini)                                                                       | `StukovsTools.X2DownloadableContentInfo_SKVLootAdjustments` | Adds the gems to the `pexmGEM1-3` loot tables                                                         |
| [XComGameData.ini](../ProfPsionTest/Config/XComGameData.ini)                                                                           | several                                                     | Squaddie and zombie loadouts, perk content packages, debug starting class                             |
| [XComGameData_CharacterStats.ini](../ProfPsionTest/Config/XComGameData_CharacterStats.ini)                                             | `PsiPP_PsiZombie*`                                          | Psi-Zombie base stats                                                                                 |
| [XComGameData_WeaponData.ini](../ProfPsionTest/Config/XComGameData_WeaponData.ini)                                                     | `ProfPsionTest.X2Item_PsiPP_ZombieWeapons`                  | Psi-Zombie melee damage                                                                               |
| [XComStrategyTuning.ini](../ProfPsionTest/Config/XComStrategyTuning.ini)                                                               | `TR_PsiPP_GTSUnlock*`                                       | GTS unlock supply costs (`_Diff_3` = Legend)                                                          |
| [XcomGameBoard.ini](../ProfPsionTest/Config/XcomGameBoard.ini)                                                                         | `XComGame.XComGameState_CovertAction`                       | Makes the class a possible covert action reward                                                       |
| [XComPromotionUIMod.ini](../ProfPsionTest/Config/XComPromotionUIMod.ini)                                                               | `NewPromotionScreenbyDefault...`                            | Ability point costs for New Promotion Screen by Default                                               |
| [XComWOTC_CostBasedAbilityColors.ini](../ProfPsionTest/Config/XComWOTC_CostBasedAbilityColors.ini)                                     | `WOTC_CostBasedAbilityColors...`                            | Shows abilities as free actions while Embrace The Void is active                                      |
| [Base/XComGame.ini](../ProfPsionTest/Config/Base/XComGame.ini)                                                                         | `XComGame.CHHelpers` and others                             | Perk content loading, AWC roll exclusion, Highlander mod info                                         |
| [Base/XComEngine.ini](../ProfPsionTest/Config/Base/XComEngine.ini), [Base/XComEditor.ini](../ProfPsionTest/Config/Base/XComEditor.ini) |                                                             | Registers the `ProfPsionTest` script package                                                          |

## Common per-ability keys

Most active abilities have the same set of keys, prefixed by the template name:

| Suffix                                       | Type                | Meaning                      |
| -------------------------------------------- | ------------------- | ---------------------------- |
| `_AP_Cost`                                   | int                 | Action point cost (0 = free) |
| `_ConsumeAllPoints`                          | bool                | Ends the turn                |
| `_Cooldown`                                  | int                 | Cooldown in turns            |
| `_NumOfCharge`                               | int                 | Charges per mission          |
| `_ExcludeRobotic` / `_ExcludeRoboticTargets` | bool                | Robots can't be targeted     |
| `_BypassSustain`                             | bool                | Damage kills through Sustain |
| `_Damage_CV` / `_MG` / `_BM`                 | `WeaponDamageValue` | Damage by Psi Amp tier       |

Values tagged in the ability descriptions (`<Ability:..._ABH/>`) are read from config at display time, so descriptions update when the numbers change. See [the localisation tag system](development.md#localisation-tag-system).

## Allow-lists

These arrays decide which abilities, including abilities from other mods, interact with the class's mechanics:

| Array                                       | Effect                                        |
| ------------------------------------------- | --------------------------------------------- |
| `+PsiPP_ProficiencyTier2_IncludedAbilities` | Get the Gift level II network damage bonus    |
| `+PsiPP_ProficiencyTier3_IncludedAbilities` | Get the Gift level III cooldown reduction     |
| `+PsiPP_EmbraceVoid_IncludedAbilities`      | Reset by Embrace The Void                     |
| `+PsiPP_EmbraceVoid_IncludedAbilities_PEXM` | The same for the Psionics Ex Machina versions |

To make another mod's psionic ability work with the class, add its template name to the relevant lists.
