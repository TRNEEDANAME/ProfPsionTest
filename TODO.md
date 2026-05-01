## FX

- Kinetic Wave : Null Lance
- Void Call : Void Rift
- Soul Scorch : Void Rift
- Controlled Outburst : Insanity
- Immobilise : Seems broken, should use Soulfire
- Smothering Fog : Soulfire
- Greater Mind Merge : ????
- Raise Undead Corpse : Fuse
- Raise Undead Attack : Soulfire
- Melt Armour : Fuse
- Mind Control : Domination
- Soul Burn : Soulfire
- Mind Merge : Holy Warrior
- Draw Power : Soul Steal
- Mind Burst : Insanity
- Restoration : Fuse

## Ability

- Sever connection can select all units, the effects are properly removed & damage applied (allows to "select" an enemy unit, otherwise works as intended) --- FIXED
- Turn Undead doesn't turn undead (attack version) : Copy old version and check again --- FIXED

## Localisation

- Some colours are hard to see (purple used by Psi calculations) : change to easier to see colour --- FIXED
- Some tags (end turn & such) end with a `.`, 
    which can break the flow of a sentence or create weird double ups : Rewrite localisation so it's standardised -- DESC -> NETWORK -> AP COST -> END TURN -> COOLDOWN -> CHARGE
- Some tags don't apply (show the raw tag instead of value) : Double check --- FIXED