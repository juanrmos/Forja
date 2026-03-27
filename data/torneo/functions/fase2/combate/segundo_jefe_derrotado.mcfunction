
# Logro
execute as @a[tag=jugador1] run function torneo:achievement/dar_lista2
schedule clear torneo:fase2/combate/bossbar_countdown
function torneo:fase2/anticamp/limpiar
bossbar remove torneo:combate
scoreboard players add @a[tag=jugador1] puntos 100
execute as @a[scores={puntos=2000..}] run function torneo:achievement/dar_en_cima
tag @a[tag=jugador1] add lista2

tag @a[tag=jugador1] remove lista1
tag @a[tag=jugador1] add fase2superada

function torneo:apuestas/resolver_j1
title @a title {"selector":"@a[tag=jugador1]","color":"gold","bold":true}
title @a subtitle {"text":"¡Domino la arena del tartaro! -> Tercer Grupo","color":"gold"}

#sonido
schedule function torneo:sonidos/victoria_fase2 10t

function torneo:fase2/vestidor/cerrar_puerta
clear @a[tag=jugador1]
execute in minecraft:the_nether run tp @a[tag=jugador1] 2204 138 -638


tag @a remove jugador1
tag @a remove combate_activo
schedule clear torneo:fase2/combate/bossbar_countdown
bossbar remove torneo:combate
schedule clear torneo:fase2/combate/detectar

# Siguiente jugador
execute store result score #Pendientes vars_torneo if entity @a[tag=participante,tag=!fase2superada]
execute if score #Pendientes vars_torneo matches 1.. run schedule function torneo:fase2/sorteo/sortear 60t
execute if score #Pendientes vars_torneo matches ..0 run function torneo:intermision/inicio_fase3
