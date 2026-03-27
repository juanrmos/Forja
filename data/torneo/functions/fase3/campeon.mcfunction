# ============================================================
# CAMPEON DE LA FORJA DEL TARTARO
# Se llama desde: fase3/iniciar cuando #Total == 1
# ============================================================

# Asignar tag campeon al unico participante restante
execute as @e[tag=lista0,tag=!descalificado] run tag @s add campeon
execute as @e[tag=lista1,tag=!descalificado] run tag @s add campeon
execute as @e[tag=lista2,tag=!descalificado] run tag @s add campeon

# Puntos bonus al campeon
scoreboard players add @a[tag=campeon] puntos 200

execute as @a[scores={puntos=2000..}] run function torneo:achievement/dar_en_cima

# Logro correspondiente
execute as @a[tag=campeon] run function torneo:achievement/dar_campeon

# Anunciar campeon
title @a title {"text":"CAMPEON!","color":"gold","bold":true}
title @a subtitle {"selector":"@e[tag=campeon]","color":"yellow","bold":true}

# Teletransportar al campeon al centro de la arena
execute in minecraft:the_nether run tp @e[tag=campeon] 2204 127 -564
schedule function torneo:sonidos/campeon 10t
schedule function torneo:musica/fase3_campeon 5t

# Mostrar scoreboard final
scoreboard objectives setdisplay sidebar puntos

schedule function torneo:fase4/iniciar 600t