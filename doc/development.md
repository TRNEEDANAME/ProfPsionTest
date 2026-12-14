# Development guide

## Building

You need the **XCOM 2 War of the Chosen SDK** (Steam, Tools section) and the game. There are two ways to build.

### ModBuddy

Open [ProfPsionTest.XCOM_sln](../ProfPsionTest.XCOM_sln) in ModBuddy and build. The [r/xcom2mods first-time setup guide](https://www.reddit.com/r/xcom2mods/wiki/firsttime#wiki_how_to_install_and_set_up_xcom_2_wotc_sdk) covers SDK setup.

### VS Code (X2ModBuildCommon)

The repo includes [X2ModBuildCommon](../.scripts/X2ModBuildCommon/README.md). [.vscode/tasks.json](../.vscode/tasks.json) defines four tasks:

| Task         | What it does                          |
| ------------ | ------------------------------------- |
| Build        | `build.ps1 -config default`           |
| Build debug  | `build.ps1 -config debug`             |
| Clean        | Removes the built mod and build cache |
| Full rebuild | Clean, then Build                     |

The tasks read two VS Code settings, which you must set in your user or workspace `settings.json`:

```json
{
  "xcom.highlander.sdkroot": "<path>\\XCOM 2 War of the Chosen SDK",
  "xcom.highlander.gameroot": "<path>\\XCOM 2\\XCom2-WarOfTheChosen"
}
```

[.scripts/build.ps1](../.scripts/build.ps1) does not compile against the Highlander source right now (the `IncludeSrc` lines are commented out). Cooking is also disabled.

### Checking a build

- **Logs:** `Documents\My Games\XCOM2 War of the Chosen\XComGame\Logs\Launch.log`. Mod log lines use the categories `Psi-Specialist` and `PsiPP_PsiSpecialist`, plus untagged `MindControl ToHit` / `VoidCall ToHit` lines. All of them depend on `EnableLog`.
- **Starting squad:** for quick testing, [XComGameData.ini](../ProfPsionTest/Config/XComGameData.ini) adds the class to `DEBUG_StartingSoldierClasses`.

## Source layout

All UnrealScript is in [ProfPsionTest/Src/ProfPsionTest/Classes](../ProfPsionTest/Src/ProfPsionTest/Classes).

| File(s)                                                                                      | Role                                                                                                                                                                    |
| -------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `X2DLCInfo_ProfPsionTest.uc`                                                                 | Mod entry point: mod detection, template patches (Psi Lab removal, Hunker Down → Refocus event), automatic description suffixes, and **all localisation tag expansion** |
| `X2DownloadableContentInfo_PsiPP_Debug.uc`                                                   | Debug console commands                                                                                                                                                  |
| `X2Ability_PsiPPAbilitySet.uc`                                                               | Class-tree ability templates and their config variables (`config(PsiPPSkills)`)                                                                                         |
| `X2Ability_PsiPP_AWC.uc`                                                                     | XCOM-row ability templates (`config(PsiPPSkills_AWC)`)                                                                                                                  |
| `X2Ability_PsiPPAbilitySet_PEXM.uc`, `X2Ability_PsiPP_AWC_PEXM.uc`                           | Psionics Ex Machina copies of the above                                                                                                                                 |
| `X2Effect_PsiPP_NeuralNetwork.uc`                                                            | The "Networked" effect on targets                                                                                                                                       |
| `X2Effect_PsiPP_NeuralNetwork_Buff.uc`                                                       | The caster-side network bonus, effective Psi, and the dynamic Neural Network tooltip                                                                                    |
| `X2Effect_PsiPP_ProficiencyTier2.uc`, `..Tier3.uc`                                           | Gift level II damage bonus and level III cooldown reduction                                                                                                             |
| `X2AbilityToHitCalc_PsiPP_*.uc`                                                              | Mind Control and Void Call hit calculations                                                                                                                             |
| `X2Effect_PsiPP_*.uc`, `X2Condition_PsiPP_*.uc`                                              | Effects and conditions for individual abilities                                                                                                                         |
| `X2AbilityMultiTarget_*`, `X2TargetingMethod_*`, `X2Action_*`                                | Custom targeting, area shapes and visualisation                                                                                                                         |
| `X2Character_PsiPP_Zombie.uc`, `X2Item_PsiPP_ZombieWeapons.uc`                               | Psi-Zombie units and their melee weapons                                                                                                                                |
| `TR_PsiPP_ClassUnlocks.uc`, `UIStrategyScreenListener_TR_PsiPP_ClassUnlocks.uc`              | GTS unlocks                                                                                                                                                             |
| `X2Condition_WOTC_APA_TargetRankRequirement.uc`, `X2Effect_WOTC_APA_AddAbilitiesToTarget.uc` | Rank-gated proficiency helpers, borrowed from the WOTC APA class framework                                                                                              |
| `Help.uc`                                                                                    | General static helpers (`IsModActive`, inventory and tile helpers, Witch Hunter listener)                                                                               |

## Localisation tag system

Ability text lives in [Localization/XComGame.int](../ProfPsionTest/Localization/XComGame.int). Shared strings, such as the "ends the turn" text, the cooldown format and the Neural Network tooltip, live in [Localization/ProfPsionTest.int](../ProfPsionTest/Localization/ProfPsionTest.int).

Numbers are never hard-coded in descriptions. They use tags such as:

```
<Ability:PsiPP_SoulBurn_Damage_CV_ABH/>
```

The Highlander passes each tag to `AbilityTagExpandHandler_CH` in `X2DLCInfo_ProfPsionTest.uc`. That function sends it to a handler per rank:

- `HandleProficiencyTag`
- `HandleSquaddieTag`, `HandleCorporalTag`, ... `HandleColonelTag`
- `HandleAWCTag`
- a `_PEXM` version of each, used only when Psionics Ex Machina is active

Each handler is a `switch` over tag names that reads the config default:

```unrealscript
case 'PsiPP_SoulBurn_Cooldown_ABH': OutString = ParseAbilityCooldown(class'X2Ability_PsiPPAbilitySet'.default.PsiPP_SoulBurn_Cooldown); return true;
```

Helpers: `ParseAbilityPointCost`, `ParseAbilityCooldown`, `GetDamageRangeString`, and the `Get...String` functions for values that depend on the unit (Shielded Mind, Draw Power, Neural Inhibition...).

**Convention:** tags end in `_ABH` (`_ABH_PEXM` for PEXM). A tag that no handler recognises shows up raw in game, so check new text in the Armory.

The planned order for description lines (from [TODO.md](../TODO.md)) is: description → network → AP cost → ends turn → cooldown → charges.

## Adding a new ability

1. **Template.** Add a `static function X2AbilityTemplate TR_PsiPP_<Name>()` to `X2Ability_PsiPPAbilitySet.uc` (or `X2Ability_PsiPP_AWC.uc`) and register it in `CreateTemplates`. Name the template `PsiPP_<Name>`.
2. **Config.** Declare `var config` values in the same class and add them to the matching `.ini`. Follow the [common key suffixes](configuration.md#common-per-ability-keys).
3. **Network.** If the ability should network its target, add an `X2Effect_PsiPP_NeuralNetwork` with the Will reduction, copying an existing ability such as Soulburn.
4. **Name lists.** Add the template name to `AddAbilityTemplateNames` (or `_AWC`) in `X2DLCInfo_ProfPsionTest.uc`. This turns on the automatic "Networks the target" / "Bypasses Sustain" lines and lets `PsiPP_DumpAbilities` see the ability.
5. **Localisation.** Add a `[PsiPP_<Name> X2AbilityTemplate]` section to `XComGame.int` and add a `case` for each tag to the right `Handle*Tag` function.
6. **Allow-lists.** Add the ability to `+PsiPP_ProficiencyTier2_IncludedAbilities`, `+PsiPP_ProficiencyTier3_IncludedAbilities` and `+PsiPP_EmbraceVoid_IncludedAbilities` as needed.
7. **Class.** Put the ability in a rank slot or deck in `XComClassData.ini`, and give it an AP cost in `XComPromotionUIMod.ini`.
8. **Perk content.** If it has animations or effects, add its package to `X2PerkPackages` in `XComGameData.ini` and its template name to `AbilityTemplatePerksToLoad` in `Base/XComGame.ini`.
9. **PEXM.** If it should be a gem, repeat steps 1-5 with the `_PEXM` suffix. Then add it to `XComPsionicsExMachina_Abilities.ini`, and optionally to `XComStukovLoot.ini`.
10. **Project file.** Add the new files to `ProfPsionTest.x2proj` so that ModBuddy builds them.

## Debug console commands

Defined in [X2DownloadableContentInfo_PsiPP_Debug.uc](../ProfPsionTest/Src/ProfPsionTest/Classes/X2DownloadableContentInfo_PsiPP_Debug.uc). They need the console, so start the game with `-allowconsole`. Output goes to the console and to `Launch.log` under `PsiPP_Debug`. Type `PsiPP_Help` for the list.

**Work anywhere:**

| Command                                                                                  | Purpose                                                                                                                                                                |
| ---------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `PsiPP_TestMindControl SourcePsi SourceWill TargetWill [TargetPsi]`                      | Runs the Mind Control formula once                                                                                                                                     |
| `PsiPP_MindControlTable SourcePsi SourceWill [TargetPsi] [WillMin] [WillMax] [WillStep]` | Mind Control chance over a range of target Will (default 20-200, step 20)                                                                                              |
| `PsiPP_TestVoidCall SourcePsi TargetWill`                                                | Runs the Void Call formula once                                                                                                                                        |
| `PsiPP_VoidCallTable SourcePsi [WillMin] [WillMax] [WillStep]`                           | Void Call chance over a range of target Will                                                                                                                           |
| `PsiPP_DumpAbilities [Filter]`                                                           | Prints AP cost, ends-turn, cooldown, charges and hit calc as they are on the loaded templates. Useful to confirm a config edit was picked up. Flags missing templates. |

**Tactical only (use the selected unit):**

| Command                        | Purpose                                                                                               |
| ------------------------------ | ----------------------------------------------------------------------------------------------------- |
| `PsiPP_HitChances`             | Mind Control and Void Call chance against every living enemy                                          |
| `PsiPP_DumpUnit`               | Psi, Will, Defense and HP; Neural Network values; active effects; PsiPP ability cooldowns and charges |
| `PsiPP_SetStat StatName Value` | Sets a base stat, for example `PsiPP_SetStat PsiOffense 120`. Effect bonuses still apply on top.      |
| `PsiPP_ResetCooldowns`         | Clears every cooldown on the selected unit                                                            |

The formulas are also available as `static CalcHitChance(...)` on the two hit-calc classes, so you can call them from other code.
