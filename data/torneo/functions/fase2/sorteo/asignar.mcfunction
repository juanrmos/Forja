# @s = jugador sorteado
tag @s add jugador1
tag @a[tag=jugador1] add fase2superada

# Anunciar quien es el siguiente combatiente
title @a title {"text":"Siguiente combatiente:","color":"yellow","bold":true}
title @a subtitle {"selector":"@a[tag=jugador1]","color":"red","bold":true}


# Inicializar contador de jefes derrotados
scoreboard players set @a[tag=jugador1] jefes_derrotados 0

# Teletransportar al vestidor

# MODIFICAR estas coordenadas si el vestidor cambia
execute in minecraft:the_nether run tp @s 2256 128 -564
# Sonido
schedule function torneo:sonidos/vestidores 10t

# Iniciar countdown del vestidor
schedule clear torneo:fase2/vestidor/countdown_inicio
schedule function torneo:fase2/vestidor/countdown_inicio 60t
