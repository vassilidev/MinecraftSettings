# Fresh Animations (EMF + ETF) : enclos d'animaux + cage de monstres
fill ~2 ~-1 ~12 ~19 ~-1 ~24 grass_block
fill ~2 ~ ~12 ~19 ~ ~12 oak_fence
fill ~2 ~ ~24 ~19 ~ ~24 oak_fence
fill ~2 ~ ~12 ~2 ~ ~24 oak_fence
fill ~19 ~ ~12 ~19 ~ ~24 oak_fence
setblock ~10 ~ ~12 oak_fence_gate[facing=south]
setblock ~2 ~1 ~12 lantern
setblock ~19 ~1 ~12 lantern
setblock ~2 ~1 ~24 lantern
setblock ~19 ~1 ~24 lantern

summon cow ~5 ~ ~15 {PersistenceRequired:1b}
summon cow ~6 ~ ~20 {PersistenceRequired:1b}
summon pig ~8 ~ ~16 {PersistenceRequired:1b}
summon sheep ~11 ~ ~15 {PersistenceRequired:1b}
summon sheep ~12 ~ ~19 {PersistenceRequired:1b,Color:14b}
summon chicken ~14 ~ ~17 {PersistenceRequired:1b}
summon horse ~15 ~ ~21 {PersistenceRequired:1b}
summon llama ~6 ~ ~22 {PersistenceRequired:1b}
summon goat ~9 ~ ~21 {PersistenceRequired:1b}
summon fox ~16 ~ ~14 {PersistenceRequired:1b}
summon rabbit ~13 ~ ~22 {PersistenceRequired:1b}
summon cat ~4 ~ ~18 {PersistenceRequired:1b}
summon wolf ~17 ~ ~19 {PersistenceRequired:1b}
summon villager ~10 ~ ~18 {PersistenceRequired:1b}
summon iron_golem ~12 ~ ~13 {PersistenceRequired:1b}

# Cage des monstres (toit opaque pour qu'ils ne brulent pas au soleil)
fill ~-18 ~-1 ~26 ~-8 ~-1 ~32 polished_deepslate
fill ~-18 ~ ~26 ~-8 ~3 ~32 glass hollow
fill ~-18 ~4 ~26 ~-8 ~4 ~32 deepslate_tiles
summon zombie ~-16 ~ ~29 {PersistenceRequired:1b}
summon skeleton ~-14 ~ ~29 {PersistenceRequired:1b}
summon creeper ~-12 ~ ~29 {PersistenceRequired:1b}
summon spider ~-10 ~ ~29 {PersistenceRequired:1b}
summon enderman ~-13 ~ ~31 {PersistenceRequired:1b}
