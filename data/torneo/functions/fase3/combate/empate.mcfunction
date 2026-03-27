# ============================================================
# EMPATE: ambos jugadores murieron simultaneamente
# ============================================================

# Cancelar loops
tag @e remove combate_activo
schedule clear torneo:fase3/combate/detectar
schedule clear torneo:fase3/combate/bossbar_countdown
bossbar remove torneo:combate
function torneo:fase3/anticamp/limpiar

# Cerrar puerta
function torneo:fase3/vestidor/cerrar_puerta

# Resolver apuestas
function torneo:apuestas/resolver_empate

# Anunciar empate
title @a title {"text":"EMPATE!","color":"gray","bold":true}
title @a subtitle {"text":"VAYA DECEPCION","color":"dark_gray"}

# Sonido
schedule function torneo:sonidos/empate_fase3 5t

# Ambos pierden su lista y van a gradas
tag @e[tag=jugador1] remove lista0
tag @e[tag=jugador1] remove lista1
tag @e[tag=jugador1] remove lista2
tag @e[tag=jugador1] add descalificado
execute in minecraft:the_nether run tp @a[tag=jugador1] 2204 138 -638

tag @e[tag=jugador2] remove lista0
tag @e[tag=jugador2] remove lista1
tag @e[tag=jugador2] remove lista2
tag @e[tag=jugador2] add descalificado
execute in minecraft:the_nether run tp @a[tag=jugador2] 2204 138 -638

tag @e remove jugador1
tag @e remove jugador2

# Verificar si quedan participantes antes de continuar
execute store result score #Restantes vars_torneo if entity @e[tag=lista0,tag=!descalificado]
execute store result score #Temp vars_torneo if entity @e[tag=lista1,tag=!descalificado]
scoreboard players operation #Restantes vars_torneo += #Temp vars_torneo
execute store result score #Temp vars_torneo if entity @e[tag=lista2,tag=!descalificado]
scoreboard players operation #Restantes vars_torneo += #Temp vars_torneo

# Siguiente ronda o fin
execute if score #Restantes vars_torneo matches 1.. run schedule function torneo:fase3/iniciar 60t
execute if score #Restantes vars_torneo matches ..0 run function torneo:fase3/nadie_digno