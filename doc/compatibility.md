# Mod compatibility

## Required

- **[X2WOTCCommunityHighlander](https://steamcommunity.com/workshop/filedetails/?id=1134256495).** The mod relies on several Highlander features:
  - `AbilityTagExpandHandler_CH`, which fills in every value shown in the ability descriptions
  - `CHHelpers.AbilityTemplatePerksToLoad`, which loads the perk content
  - `CHHelpers.ClassesExcludedFromAWCRoll`
  - `CHModDependency` / `CHDLCRunOrder`

## Detected at runtime

`OnPreCreateTemplates` in [X2DLCInfo_ProfPsionTest.uc](../ProfPsionTest/Src/ProfPsionTest/Classes/X2DLCInfo_ProfPsionTest.uc) checks for these mods with `Help.IsModActive`:

| Mod (DLC name)                                       | What changes when it's active                                                                                                                                              |
| ---------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Psionics Ex Machina (`PsionicsExMachina`)            | `bPexMActive` is set: the `_PEXM` ability variants get their description handling and are dumped by `PsiPP_DumpAbilities`, and the XCOM-row `_PEXM` templates are created. |
| XCOM Psionics Overhaul V3 (`XCOMPsionicsOverhaulV3`) | The Psi Lab is **not** removed, even with `RemovePsiLab=true`.                                                                                                             |

## Psionics Ex Machina (PEXM) integration

PEXM turns psionic abilities into gems that any soldier can socket. This mod ships a parallel copy of its abilities for that system:

- **Templates:** [X2Ability_PsiPPAbilitySet_PEXM.uc](../ProfPsionTest/Src/ProfPsionTest/Classes/X2Ability_PsiPPAbilitySet_PEXM.uc) and [X2Ability_PsiPP_AWC_PEXM.uc](../ProfPsionTest/Src/ProfPsionTest/Classes/X2Ability_PsiPP_AWC_PEXM.uc). Every name ends in `_PEXM`.
- **Values:** [XComPsiPPSkills_PEXM.ini](../ProfPsionTest/Config/XComPsiPPSkills_PEXM.ini) and [XComPsiPPSkills_AWC_PEXM.ini](../ProfPsionTest/Config/XComPsiPPSkills_AWC_PEXM.ini). They are tuned separately from the class versions.
- **Gems:** [XComPsionicsExMachina_Abilities.ini](../ProfPsionTest/Config/XComPsionicsExMachina_Abilities.ini) uses `+AbilitiesToConvert`. Colour convention: green/blue for healing and buffs, amber for utility, red/purple/yellow for damage and debuffs.
- **Loot:** with Stukov's Tools, [XComStukovLoot.ini](../ProfPsionTest/Config/XComStukovLoot.ini) puts the gems in the `pexmGEM1`, `pexmGEM2` and `pexmGEM3` loot tables.

When you change a class ability, check whether its `_PEXM` twin needs the same change.

## Optional integrations (config only)

These only take effect when the other mod is installed. Otherwise their config is ignored.

| Mod                             | File                                                                                               | Purpose                                     |
| ------------------------------- | -------------------------------------------------------------------------------------------------- | ------------------------------------------- |
| New Promotion Screen by Default | [XComPromotionUIMod.ini](../ProfPsionTest/Config/XComPromotionUIMod.ini)                           | Abilities per rank and AP costs             |
| WOTC Cost Based Ability Colors  | [XComWOTC_CostBasedAbilityColors.ini](../ProfPsionTest/Config/XComWOTC_CostBasedAbilityColors.ini) | Free-action colours during Embrace The Void |
| Stukov's Tools                  | [XComStukovLoot.ini](../ProfPsionTest/Config/XComStukovLoot.ini)                                   | PEXM gem loot                               |

## Other psionic mods

The Gift and Embrace The Void allow-lists (see [Configuration](configuration.md#allow-lists)) already include abilities from several other psionic mods: the `MZ*`, `IRI_*`, `BS_*`, `F_*` and `ABB_*` templates, plus a few others. Names that don't exist in the current mod list are ignored. The config notes that most of them are untested.

## Assets from other mods

Several icons point to `UILibrary_MZChimeraIcons`, for example the Neural Network icon. That package is not in this repository, so it has to come from another installed mod.
