# Ability reference

Values are the defaults from [XComPsiPPSkills.ini](../ProfPsionTest/Config/XComPsiPPSkills.ini) (class tree) and [XComPsiPPSkills_AWC.ini](../ProfPsionTest/Config/XComPsiPPSkills_AWC.ini) (XCOM row). Every config key starts with the ability's template name, for example `PsiPP_Immobilise_Cooldown`.

**How to read the tables:**

- **Cost** is `AP / ends turn? / cooldown`. "Ends turn" is the `_ConsumeAllPoints` key.
- **CV/MG/BM** values scale with the Psi Amp tier (conventional / magnetic / beam).
- **Net** marks abilities that [network](neural-network.md) their target.
- Most abilities have an `_ExcludeRobotic` switch. Unless noted, it is `true` (no robotic targets).

Damage values are written as `damage ±spread (crit)`.

## Squaddie

| Ability          | Template                          | Cost       | Net | Summary                                                                                                                                                                             |
| ---------------- | --------------------------------- | ---------- | --- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| The Gift         | `PsiPP_ProfAbility`               | Passive    |     | Runs the Neural Network and the Gift levels. Grants Soulburn and Shielded Mind.                                                                                                     |
| Soulburn         | `PsiPP_Soulburn`                  | 1 / no / 4 | Yes | Guaranteed psi damage: 2±1 (1) / 4±1 (2) / 6±1 (3). Sets the target on fire (2±1 burn).                                                                                             |
| Shielded Mind    | `PsiPP_ShieldedMind`              | Passive    |     | Gain Psi Offense ÷ `PsiPP_ShieldedMind_PsiOffensePerWillBonus` (4) as Will, rounded down.                                                                                           |
| Void Call        | `PsiPP_VoidCall`                  | 1 / no / 4 | Yes | Hits and Disorients unless the [hit chance](neural-network.md#void-call) is 0, with follow-up rolls for Stun and Panic.                                                             |
| Mind Merge       | `PsiPP_MindMerge`                 | 1 / no / 4 | Yes | Ally gains +15 Aim, +5 Crit and 2/4/6 Shield HP. Robots allowed.                                                                                                                    |
| Sever Connection | `PsiPP_MindMerge_SeverConnection` | 0 / no / 1 |     | Granted by Mind Merge. Ends active Mind Merge links. If `_DoesDamage` is true, it deals 5/3/2 damage to the linked targets. `_RemoveNeuralNetwork` also removes the network effect. |

## Corporal

| Ability        | Template              | Cost            | Net | Summary                                                                                                                                                                                         |
| -------------- | --------------------- | --------------- | --- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Immobilise     | `PsiPP_Immobilise`    | 1 / **yes** / 5 | Yes | 2 (1) / 3 (2) / 4 (3) damage and −5/−7/−9 Mobility. If `_PreventTargetToTeleport` is true, the target cannot teleport, except the Chosen and `advpsiwitchM3` (`+PsiPP_Immobilise_ExcludeType`). |
| Smothering Fog | `PsiPP_SmotheringFog` | 2 / no / 4      | Yes | Psi against Defense. On success the target is Blinded (−12 sight) and loses 100% of its innate Dodge and 50% of its innate Defense for 2 turns.                                                 |
| Restoration    | `PsiPP_Restoration`   | 1 / no / 4      | Yes | Heals 2/3/4, then regenerates 1/2/3 HP per turn for 2 turns. Cures Fire, Poison and Acid (`+PsiPP_Restoration_EffectToHeal`). Range 18. Can target self.                                        |

## Sergeant

| Ability           | Template                 | Cost    | Summary                                                                                                                                                                                                                                                                                                                                |
| ----------------- | ------------------------ | ------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Overheat          | `PsiPP_OverHeat`         | Passive | Soulburn disables the target's weapon, forcing a reload.                                                                                                                                                                                                                                                                               |
| Neural Inhibition | `PsiPP_NeuralInhibition` | Passive | Void Call gets an extra roll against psionic enemies that puts all their psionic abilities on cooldown.                                                                                                                                                                                                                                |
| Mind Over Matter  | `PsiPP_MindOverMatter`   | Passive | A Mind Merged ally takes 2 less damage while it has Shield HP, and regenerates 2 Shield HP per turn (`_MaxRegenAmount` 0 = no limit). The damage reduction ignores the abilities in `+..._AbilitiesToIgnoreForDamageReduction` (Sever Connection) and the damage types in `+..._DamageTypesToIgnoreForDamageReduction` (Fire, Poison). |

## Lieutenant

| Ability         | Template             | Cost            | Net | Summary                                                                                                                                                                                                                                            |
| --------------- | -------------------- | --------------- | --- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Disconnect      | `PsiPP_Disconnect`   | 2 / no / 3      |     | 6/7/8 damage to a **networked** enemy. Overkill damage hits everything within 4 tiles (`PsiPP_Disconnect_OverkillDamage`). Bypasses Sustain (the area damage doesn't, by default). A surviving target is removed from the network. Robots allowed. |
| Draw Power      | `PsiPP_DrawPower`    | 1 / **yes** / 5 |     | **Networked** targets only. Lowers the target's Will and Aim (−10) and raises the caster's Psi for the rest of the mission.                                                                                                                        |
| Come Back To Me | `PsiPP_ComeBackToMe` | 1 / no / 4      |     | Removes Disorient, Stun, Dazed, Panic or Mind Control from an ally in line of sight. If the ally isn't networked, the Psi-Specialist is Stunned for a turn.                                                                                        |

## Captain

| Ability        | Template                   | Cost       | Net | Summary                                                                                                                                                                                                                                    |
| -------------- | -------------------------- | ---------- | --- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Turn Undead    | `PsiPP_TurnUndead_Passive` | Passive    |     | Grants the two abilities below. Excludes `TheLost` and `SpectralZombie` (`+PsiPP_TurnUndead_ExcludeType`).                                                                                                                                 |
| ↳ Turn Undead  | `PsiPP_TurnUndead_Attack`  | 1 / no / 4 | Yes | 8/9/10 damage to a humanoid, bypassing Sustain. A kill raises the target as a Psi-Zombie.                                                                                                                                                  |
| ↳ Raise Undead | `PsiPP_TurnUndead_Corpse`  | 1 / no / 4 | Yes | Raises a corpse as a Psi-Zombie. The two abilities share their cooldown.                                                                                                                                                                   |
| Mind Control   | `PsiPP_MindControl`        | 1 / no / 6 | Yes | Uses the [custom formula](neural-network.md#mind-control). On success the target gets 1 move-only action point at once, then stays under XCOM control for 3 turns. On failure the target gets −20 Dodge, −20 Will and −10 Aim for 2 turns. |
| Stasis         | `PsiPP_Stasis`             | 1 / no / 6 |     | 1 turn of Stasis on an enemy, an ally or self. Robots allowed.                                                                                                                                                                             |

**Psi-Zombies** ([X2Character_PsiPP_Zombie.uc](../ProfPsionTest/Src/ProfPsionTest/Classes/X2Character_PsiPP_Zombie.uc)) come in alien (`PsiPP_PsiZombie_M1-3`) and human (`PsiPP_PsiZombieHuman_M1-3`) versions. Their tier follows the Psi Amp.

| Tier | HP  | Armour | Mobility | Melee damage |
| ---- | --- | ------ | -------- | ------------ |
| M1   | 7   | 1      | 12       | 5 (1)        |
| M2   | 9   | 1      | 12       | 7 (1)        |
| M3   | 11  | 1      | 12       | 9 (1)        |

Stats are in [XComGameData_CharacterStats.ini](../ProfPsionTest/Config/XComGameData_CharacterStats.ini), and melee damage in [XComGameData_WeaponData.ini](../ProfPsionTest/Config/XComGameData_WeaponData.ini). Zombies count as networked units. `PsiPP_ReleaseZombie` releases one.

## Major

| Ability       | Template             | Cost              | Net | Summary                                                                                                                                             |
| ------------- | -------------------- | ----------------- | --- | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| Soul Scorch   | `PsiPP_SoulScorch`   | Same as Soulburn  | Yes | Soulburn that chains to enemies within `PsiPP_SoulScorch_Radius` (2) tiles of the target. Uses every `PsiPP_SoulBurn_*` value.                      |
| Mass Hysteria | `PsiPP_MassHysteria` | Same as Void Call | Yes | Void Call with a `PsiPP_MassHysteria_Radius` (2) tile area. Uses every `PsiPP_VoidCall_*` value.                                                    |
| Hive Mind     | `PsiPP_HiveMind`     | Passive           |     | Each networked unit gives the Mind Merged ally +2 Aim and +5 Crit, plus +1 damage for every 2 networked units. The merged ally counts as networked. |

## Colonel

| Ability            | Template                 | Cost                      | Summary                                                                                                                                                                                                                |
| ------------------ | ------------------------ | ------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Power Of Many      | `PsiPP_PowerOfMany`      | 2 / **yes** / 6, 1 charge | 4 damage to a biological enemy, repeated once per networked unit. Bypasses Sustain. The caster is Stunned for 2 actions afterwards.                                                                                    |
| Embrace The Void   | `PsiPP_EmbraceVoid`      | 0 / no / 6, 1 charge      | Resets the cooldown of every ability in `+PsiPP_EmbraceVoid_IncludedAbilities`. The next psi ability is free (`_MaxRefundsPerTurn` 1) and no psi ability ends the turn. The caster is Stunned for 2 actions next turn. |
| Greater Mind Merge | `PsiPP_GreaterMindMerge` | 2 / **yes** / 6, 1 charge | Gives every ally Mind Merge (and its perk upgrades) for 1 turn. Needs at least `_NumOfTargetsRequired` (1) targets. Does not network. The caster is Stunned for 2 actions next turn.                                   |

## XCOM row: Deck 1 (Corporal to Lieutenant)

| Ability             | Template                   | Cost            | Net | Summary                                                                                                                                          |
| ------------------- | -------------------------- | --------------- | --- | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| Pillar              | `PsiPP_Pillar`             | 1 / no / 3      |     | Raises a high-cover psionic pillar for 2 turns.                                                                                                  |
| Refocus             | `PsiPP_Refocus`            | Passive         |     | Hunker Down gives +10 Aim, +20 Will and +10 Psi next turn. The mod adds the `PsiPP_RefocusTriggered` event to the vanilla `HunkerDown` template. |
| Blink               | `PsiPP_Blink`              | 0 / no / 4      |     | Teleports up to 6 tiles to a tile in line of sight. Doesn't trigger Overwatch.                                                                   |
| Mind Burst          | `PsiPP_MindBurst`          | 1 / **yes** / 5 |     | 2/3/4 damage to a biological enemy, +3 for each of Stunned, Panicked and Mind Controlled on the target.                                          |
| Controlled Outburst | `PsiPP_ControlledOutburst` | 1 / no / 3      | Yes | Sends the target Berserk for 2 turns with no aim penalty. Psi against Will + Psi.                                                                |
| Hunter's Mark       | `PsiPP_HuntersMark`        | 1 / no / 3      | Yes | Marks a biological enemy. Attacks against it get +5/+10/+15 Crit.                                                                                |

## XCOM row: Deck 2 (Captain to Colonel)

| Ability      | Template            | Cost            | Net | Summary                                                                                                                                |
| ------------ | ------------------- | --------------- | --- | -------------------------------------------------------------------------------------------------------------------------------------- |
| Kinetic Wave | `PsiPP_KineticWave` | 1 / **yes** / 5 |     | Cone (5 wide, 10 long) that knocks enemies back. 50% chance to Disorient for 2 turns. No environmental damage.                         |
| Witch Hunter | `PsiPP_WitchHunter` | Passive         |     | Primary-weapon hits set psionic enemies on fire. +3 armour pierce with the Bolt Caster.                                                |
| Fuse         | `PsiPP_Fuse`        | 1 / no / 3      |     | Detonates explosives the enemy carries, with 50% less environmental damage. Blinds everything in the area if `_BlindAllInAoE` is true. |
| Phoenix      | `PsiPP_Phoenix`     | 1 / no / 3      | Yes | Revives a bleeding-out or unconscious ally and heals them. If the caster has Restoration, the ally also gets regeneration.             |
| Recall       | `PsiPP_Recall`      | 1 / **yes** / 4 |     | Pulls an ally in line of sight to a tile next to the caster, in cover when possible.                                                   |
| Melt Armour  | `PsiPP_MeltArmour`  | 1 / no / 3      | Yes | Shreds 1/2/3 armour and deals 2 acid damage over 2 turns.                                                                              |

## Description tags added automatically

On top of the hand-written descriptions, `OnPostTemplatesCreated` adds these lines to an ability's description by inspecting its template:

- **"Networks the target"**: the template has an `X2Effect_PsiPP_NeuralNetwork`.
- **"Bypasses Sustain"**: a damage effect has `bBypassSustainEffects`. The `_BypassSustain` config keys control this.
