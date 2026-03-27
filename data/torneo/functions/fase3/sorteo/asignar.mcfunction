# Anunciar el encuentro
title @a title {"text":"Siguiente encuentro:","color":"yellow","bold":true}
title @a subtitle {"text":"","extra":[{"selector":"@e[tag=jugador1]","color":"green","bold":true},{"text":" VS ","color":"white","bold":true},{"selector":"@e[tag=jugador2]","color":"red","bold":true}]}
schedule function torneo:sonidos/vestidores 5t

# Inicializar scores
scoreboard players set @e[tag=jugador1] muertes_base 0
scoreboard players set @e[tag=jugador2] muertes_base 0
scoreboard players set @e[tag=jugador1] anticamp 3
scoreboard players set @e[tag=jugador2] anticamp 3

# Teletransportar a sus vestidores
# MODIFICAR estas coordenadas si los vestidores cambian
execute in minecraft:the_nether run tp @e[tag=jugador1] 2148 128 -564
execute in minecraft:the_nether run tp @e[tag=jugador2] 2256 128 -564

# Iniciar countdown del vestidor
schedule clear torneo:fase3/vestidor/countdown_inicio
schedule function torneo:fase3/vestidor/countdown_inicio 60t