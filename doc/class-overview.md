# Class overview

Defined in [XComClassData.ini](../ProfPsionTest/Config/XComClassData.ini) under `[TR_PsiProficiencyClass X2SoldierClassTemplate]`.

## Basics

| Setting                      | Value                                                                                                                                                    |
| ---------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Primary weapon               | `rifle` (Assault Rifle)                                                                                                                                  |
| Secondary weapon             | `psiamp`                                                                                                                                                 |
| Armour                       | `soldier`                                                                                                                                                |
| Squaddie loadout             | `TR_PsiProficiency_Squaddie`: `AssaultRifle_CV` + `PsiAmp_CV` ([XComGameData.ini](../ProfPsionTest/Config/XComGameData.ini))                             |
| In the random promotion pool | Yes (`NumInDeck=1`)                                                                                                                                      |
| Trainable in the GTS         | No (`NumInForcedDeck=0`)                                                                                                                                 |
| Can bond                     | Yes                                                                                                                                                      |
| Ability points per promotion | 15                                                                                                                                                       |
| Kill assists per kill        | 4                                                                                                                                                        |
| Covert action reward class   | Yes ([XcomGameBoard.ini](../ProfPsionTest/Config/XcomGameBoard.ini))                                                                                     |
| Vanilla AWC rolls            | Excluded (`ClassesExcludedFromAWCRoll` in [Base/XComGame.ini](../ProfPsionTest/Config/Base/XComGame.ini)); the class uses its own XCOM-row decks instead |

The ability tree columns are titled **Body**, **Mind**, **Soul** and **XCOM** (localisation in [XComGame.int](../ProfPsionTest/Localization/XComGame.int)).

## Ability tree

| Rank       | Body                           | Mind              | Soul               | XCOM   |
| ---------- | ------------------------------ | ----------------- | ------------------ | ------ |
| Squaddie   | The Gift (`PsiPP_ProfAbility`) | Void Call         | Mind Merge         | -      |
| Corporal   | Immobilise                     | Smothering Fog    | Restoration        | Deck 1 |
| Sergeant   | Overheat                       | Neural Inhibition | Mind Over Matter   | Deck 1 |
| Lieutenant | Disconnect                     | Draw Power        | Come Back To Me    | Deck 1 |
| Captain    | Turn Undead                    | Mind Control      | Stasis             | Deck 2 |
| Major      | Soul Scorch                    | Mass Hysteria     | Hive Mind          | Deck 2 |
| Colonel    | Power Of Many                  | Embrace The Void  | Greater Mind Merge | Deck 2 |

All three squaddie abilities are granted for free. The Gift also gives the soldier **Soulburn** and **Shielded Mind** (attached to the Psi Amp), which is why neither appears in the tree.

Many abilities upgrade each other across columns. For example Overheat, Neural Inhibition and Mind Over Matter are passives that modify Soulburn, Void Call and Mind Merge. See the [ability reference](abilities.md).

### XCOM-row decks

The fourth column picks one ability at random from a deck per rank.

| Deck                            | Ranks                  | Abilities                                                              |
| ------------------------------- | ---------------------- | ---------------------------------------------------------------------- |
| `TR_PsiProficiencyClass_Deck_1` | Corporal to Lieutenant | Pillar, Refocus, Blink, Mind Burst, Controlled Outburst, Hunter's Mark |
| `TR_PsiProficiencyClass_Deck_2` | Captain to Colonel     | Kinetic Wave, Witch Hunter, Fuse, Phoenix, Recall, Melt Armour         |

The comment block at the top of [XComPsiPPSkills_AWC.ini](../ProfPsionTest/Config/XComPsiPPSkills_AWC.ini) lists a slightly different split. `XComClassData.ini` is the one the game uses.

## Stat gains per rank

| Rank       | HP  | Aim | Will | Psi Offense | Hacking | Other              |
| ---------- | --- | --- | ---- | ----------- | ------- | ------------------ |
| Squaddie   | +1  | +2  | +4   | +40         | +2      | +1 Combat Sim slot |
| Corporal   | +1  | +2  | +4   | +5          | +2      | +1 Strength        |
| Sergeant   | -   | +2  | +3   | +5          | +2      | -                  |
| Lieutenant | +1  | +1  | +1   | +5          | +1      | -                  |
| Captain    | +1  | +1  | +1   | +5          | +1      | +2 Strength        |
| Major      | -   | +1  | +1   | +5          | +1      | -                  |
| Colonel    | +1  | +1  | +1   | +5          | +1      | -                  |

A fresh squaddie starts with 40 Psi Offense, and a Colonel reaches 70 before Neural Network bonuses.

## Guerrilla Tactics School unlocks

The Gift levels up with rank: level II at Sergeant, level III at Major. Two GTS unlocks are meant to give every Psi-Specialist those levels early, whatever their rank. They are created in [TR_PsiPP_ClassUnlocks.uc](../ProfPsionTest/Src/ProfPsionTest/Classes/TR_PsiPP_ClassUnlocks.uc) and added to the GTS by [UIStrategyScreenListener_TR_PsiPP_ClassUnlocks.uc](../ProfPsionTest/Src/ProfPsionTest/Classes/UIStrategyScreenListener_TR_PsiPP_ClassUnlocks.uc).

| Unlock                                     | Grants                   | Shows up once                                         | Cost (Legend)     |
| ------------------------------------------ | ------------------------ | ----------------------------------------------------- | ----------------- |
| `TR_PsiPP_GTSUnlock1` (Deep Meditation I)  | `PsiPP_ProficiencyTier2` | A Psi-Specialist reaches Sergeant                     | 50 supplies (60)  |
| `TR_PsiPP_GTSUnlock2` (Deep Meditation II) | `PsiPP_ProficiencyTier3` | A Psi-Specialist reaches Major and Unlock 1 is bought | 75 supplies (100) |

Costs are set in [XComStrategyTuning.ini](../ProfPsionTest/Config/XComStrategyTuning.ini). What each Gift level does is described in [Neural Network and The Gift](neural-network.md#the-gift-proficiency-levels).

> The unlocks currently only partly work, because The Gift checks for differently named projects. See [Known issues](known-issues.md).

## Ability point costs (New Promotion Screen by Default)

When New Promotion Screen by Default is installed, [XComPromotionUIMod.ini](../ProfPsionTest/Config/XComPromotionUIMod.ini) sets 3 abilities per rank and these AP costs:

| Ranks                      | Class abilities | XCOM-row abilities        |
| -------------------------- | --------------- | ------------------------- |
| Corporal, Sergeant         | 15              | 15 (Deck 1)               |
| Lieutenant, Captain, Major | 20              | 15 (Deck 1) / 30 (Deck 2) |
| Colonel                    | 25              | 30 (Deck 2)               |

Squaddie abilities are free.
