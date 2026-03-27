schedule clear torneo:fase2/combate/bossbar_countdown
function torneo:fase2/anticamp/limpiar
bossbar remove torneo:combate
scoreboard players add @a[tag=jugador1] puntos 100
execute as @a[scores={puntos=2000..}] run function torneo:achievement/dar_en_cima
tag @a[tag=jugador1] add lista1
function torneo:apuestas/resolver_j1
title @a title {"selector":"@a[tag=jugador1]","color":"gold","bold":true}
title @a subtitle {"text":"¡Aun sigue en pie!","color":"yellow"}


# Logro
execute as @a[tag=jugador1] run function torneo:achievement/dar_lista1

#sonido
schedule function torneo:sonidos/victoria_fase2 10t

function torneo:fase2/vestidor/cerrar_puerta
execute in minecraft:the_nether run tp @a[tag=jugador1] 2256 128 -564
tag @a remove combate_activo
schedule function torneo:fase2/vestidor/countdown_inicio 20t