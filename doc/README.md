# Psi-Specialist documentation

Documentation for the **Psi-Specialist** (`TR_PsiProficiencyClass`) soldier class mod for XCOM 2: War of the Chosen. The ModBuddy project is named `ProfPsionTest`.

The Psi-Specialist is a regular soldier class (Assault Rifle + Psi Amp) that plays as a psionic operative. Its core mechanic is the **Neural Network**: many of its abilities "network" their target, and every networked unit makes the soldier's psionics stronger.

## Contents

| Page | What it covers |
| --- | --- |
| [Class overview](class-overview.md) | Ranks, ability tree, random XCOM-row decks, stat gains, GTS unlocks, ability point costs |
| [Neural Network and The Gift](neural-network.md) | How networking works, the three Gift levels, and the hit-chance formulas |
| [Ability reference](abilities.md) | Every ability, what it does, and the config keys that control it |
| [Configuration](configuration.md) | Every config file, what it changes, and the global switches |
| [Mod compatibility](compatibility.md) | Required and optional mods, Psionics Ex Machina support, other integrations |
| [Development guide](development.md) | Building, source layout, the localisation tag system, adding an ability, debug console commands |
| [Known issues](known-issues.md) | Problems spotted while writing these docs that are not fixed yet |

## Quick facts

- **Class template:** `TR_PsiProficiencyClass` (display name "Psi-Specialist")
- **Weapons:** Assault Rifle (primary), Psi Amp (secondary)
- **Armour:** standard soldier armour
- **Ability prefix:** every ability template starts with `PsiPP_`; Psionics Ex Machina variants end with `_PEXM`
- **Ranks:** 3 class abilities per rank plus one random "XCOM" ability from rank 2
- **Psi Lab:** removed by default (`RemovePsiLab` in [XComPsiPPSkills.ini](../ProfPsionTest/Config/XComPsiPPSkills.ini))
- **Hard dependency:** [X2WOTCCommunityHighlander](https://steamcommunity.com/workshop/filedetails/?id=1134256495)
