# Construit la vitrine devant le joueur (vers +Z / sud). A lancer en creatif : /function vitrine:construire
# L'emplacement est memorise : /function vitrine:reconstruire la refait au meme endroit.
kill @e[type=marker,tag=vitrine_origine]
summon marker ~ ~ ~ {Tags:["vitrine_origine"]}
function vitrine:batir
give @s diamond_chestplate[trim={material:"minecraft:gold",pattern:"minecraft:coast"}]
give @s netherite_helmet[trim={material:"minecraft:amethyst",pattern:"minecraft:silence"}]
give @s iron_leggings[trim={material:"minecraft:emerald",pattern:"minecraft:wild"}]
tellraw @s {text:"Vitrine prete ! Avance tout droit (vers le sud) pour la visiter.",color:"green"}
tellraw @s {text:"Zoom : F | Freecam : J | Pluie : /weather rain | Flashback : menu Echap",color:"yellow"}
