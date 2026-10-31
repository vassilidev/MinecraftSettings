# Refait la vitrine a l'emplacement memorise par /function vitrine:construire
execute unless entity @e[type=marker,tag=vitrine_origine] run tellraw @s {text:"Aucune vitrine memorisee : utilise /function vitrine:construire",color:"red"}
execute at @e[type=marker,tag=vitrine_origine,limit=1] run function vitrine:batir
execute if entity @e[type=marker,tag=vitrine_origine] run tellraw @s {text:"Vitrine reconstruite.",color:"green"}
