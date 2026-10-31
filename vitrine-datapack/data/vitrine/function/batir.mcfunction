# Construction proprement dite (appelee par construire / reconstruire, a la position d'origine)
# Nettoyage : retire les mobs, panneaux et supports d'armure d'une construction precedente
execute positioned ~-20 ~-2 ~2 run kill @e[type=!player,type=!marker,dx=40,dy=17,dz=40]

fill ~-20 ~ ~2 ~20 ~15 ~42 air
fill ~-20 ~-1 ~2 ~20 ~-1 ~42 smooth_stone
fill ~-20 ~-2 ~2 ~20 ~-2 ~42 stone

function vitrine:verre
function vitrine:lanternes
function vitrine:interfaces
function vitrine:cultures
function vitrine:mobs
function vitrine:armures
function vitrine:feu
function vitrine:bassin
function vitrine:panneaux

time set 6000
