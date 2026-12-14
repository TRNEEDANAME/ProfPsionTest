# Neural Network and The Gift

## The Neural Network

Many Psi-Specialist abilities apply the **Networked** effect (`X2Effect_PsiPP_NeuralNetwork`) to their target. Each networked unit feeds Psi Offense back to the Psi-Specialist who networked it.

**Abilities that network their target:**

- Class tree: Soulburn, Void Call, Mind Merge, Immobilise, Smothering Fog, Restoration, Turn Undead (attack and corpse), Mind Control, Soul Scorch, Mass Hysteria
- XCOM row: Controlled Outburst, Phoenix, Hunter's Mark, Melt Armour

An ability's description gets the green "Networks the target" line added automatically when its template contains a network effect. That happens in `AppendNetworkLocalization` in [X2DLCInfo_ProfPsionTest.uc](../ProfPsionTest/Src/ProfPsionTest/Classes/X2DLCInfo_ProfPsionTest.uc).

**Rules:**

- Networked units lose `PsiPP_NeuralNetwork_WillReduction` Will (default 5).
- A Psi-Specialist cannot network themselves. Self-targeted applications are removed as soon as they are added.
- The bonus is tracked per caster. Two Psi-Specialists each have their own network.
- The Psi-Specialist's **effective Psi Offense** is their current Psi Offense stat plus the network bonus, which is stored in a unit value. Every Psi-Specialist hit-chance calculation uses effective Psi (`GetEffectivePsiOffenseForUnit` in [X2Effect_PsiPP_NeuralNetwork_Buff.uc](../ProfPsionTest/Src/ProfPsionTest/Classes/X2Effect_PsiPP_NeuralNetwork_Buff.uc)).
- Disconnect and Sever Connection can remove units from the network.

The bonus is recalculated whenever a network effect is added or removed, and when a unit dies.

## The Gift (proficiency levels)

The Gift (`PsiPP_ProfAbility`) is the squaddie ability that sets up the network. Its level depends on the soldier's rank. The GTS unlocks are meant to raise it early (see [Known issues](known-issues.md)).

| Level | Rank                 | Effect                                                                                                                                            |
| ----- | -------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- |
| I     | Squaddie to Corporal | +10 Psi per networked unit. Grants Soulburn and Shielded Mind.                                                                                    |
| II    | Sergeant to Captain  | Level I, plus: each **dead** networked unit gives +5 Psi, and psionic damage is increased by +1 for every 2 networked units.                      |
| III   | Major and Colonel    | Level II, with +15 Psi per networked unit instead of 10, plus: at the start of each turn, cooldowns are reduced by 1 for every 3 networked units. |

| Config key ([XComPsiPPSkills.ini](../ProfPsionTest/Config/XComPsiPPSkills.ini)) | Default | Meaning                                         |
| ------------------------------------------------------------------------------- | ------- | ----------------------------------------------- |
| `PsiPP_NeuralNetworkTier1_PsiBuff`                                              | 10      | Psi per living networked unit (levels I and II) |
| `PsiPP_NeuralNetworkTier2_PsiBuff`                                              | 5       | Psi per dead networked unit (level II and up)   |
| `PsiPP_NeuralNetworkTier2_DamageBuff`                                           | 1       | Bonus damage per step                           |
| `PsiPP_NeuralNetworkTier2_DamageBuffAmountUnits`                                | 2       | Networked units per damage step                 |
| `PsiPP_NeuralNetworkTier3_PsiBuff`                                              | 15      | Psi per living networked unit (level III)       |
| `PsiPP_NeuralNetworkTier3_CooldownReduction`                                    | 1       | Cooldown turns removed per step                 |
| `PsiPP_NeuralNetworkTier3_AmountUnitsCooldownReduction`                         | 3       | Networked units per cooldown step               |
| `PsiPP_NeuralNetwork_WillReduction`                                             | 5       | Will lost by networked units                    |

Only abilities on an allow-list get the level II damage bonus and the level III cooldown reduction:

- `+PsiPP_ProficiencyTier2_IncludedAbilities`: the damage bonus
- `+PsiPP_ProficiencyTier3_IncludedAbilities`: the cooldown reduction

Both lists include this mod's abilities plus vanilla psionic abilities (Soulfire, Insanity, Null Lance, Void Rift...) and many abilities from other psionic mods. The config comments warn that most of the other mods' abilities are untested.

**Formulas:**

```
Network Psi bonus  = (living networked units × per-unit bonus) + (dead networked units × Tier2_PsiBuff)
Level II damage    = floor(networked units × Tier2_DamageBuff / Tier2_DamageBuffAmountUnits)
                     (0 when below Tier2_DamageBuffAmountUnits)
Level III cooldown = floor(networked units / Tier3_AmountUnitsCooldownReduction) × max(1, Tier3_CooldownReduction)
```

The damage and cooldown steps count **living** networked units only.

## Hit-chance formulas

Two abilities replace the vanilla psi hit calculation. Both formulas are static `CalcHitChance` functions, so the [debug console commands](development.md#debug-console-commands) can run them with any numbers. "Psi" below means effective Psi (stat + network bonus). All divisions are integer divisions.

### Mind Control ([X2AbilityToHitCalc_PsiPP_MindControl.uc](../ProfPsionTest/Src/ProfPsionTest/Classes/X2AbilityToHitCalc_PsiPP_MindControl.uc))

```
AttackTerm = ((SourcePsi + SourceWill) × 2) / max(1, TargetWill / 10)
PsiDefense = TargetPsi / 5
HitChance  = clamp(AttackTerm − PsiDefense, 0, 100)
```

The result is rolled normally. Example: Psi 90, Will 60 against an enemy with Will 50 and Psi 0 gives `(150 × 2) / 5 = 60%`.

### Void Call ([X2AbilityToHitCalc_PsiPP_VoidCall.uc](../ProfPsionTest/Src/ProfPsionTest/Classes/X2AbilityToHitCalc_PsiPP_VoidCall.uc))

```
HitChance = clamp(SourcePsi − TargetWill / 2, 0, 100)
```

Void Call **does not roll**. Any chance above 0 is a guaranteed hit (Disorient); at 0 it always misses. The localisation describes the follow-up Stun chance as `Psi − Will/2` and the Panic chance as `Psi − Will`.

### Other contested abilities (from the localisation)

- **Smothering Fog:** Psi Offense − enemy Defense
- **Controlled Outburst:** Psi against enemy Will + Psi
