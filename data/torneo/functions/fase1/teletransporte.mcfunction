bossbar remove torneo:fase1

title @a title {"text":"¡LA FORJA EXIGE UN CAMPEON!","color":"dark_red","bold":true}
title @a subtitle {"text":"Que comience la masacre...","color":"yellow"}

# MODIFICAR estas coordenadas si el punto de llegada cambia
execute in minecraft:the_nether run tp @a[tag=participante] 2204 242 -683

# Delay de 60 ticks (3 segundos) para que cargue el Nether
# antes de reproducir el sonido
schedule function torneo:fase1/sonido_llegada 60t
execute in minecraft:the_nether run gamemode adventure @a[tag=participante]
execute in minecraft:the_nether run clear @a[tag=participante]