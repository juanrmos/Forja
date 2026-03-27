# Cancelar loop de deteccion
schedule clear torneo:fase2/combate/detectar

# Matar jefe si sigue vivo
execute in minecraft:the_nether run kill @e[tag=jefe]

# Cerrar puertaa
function torneo:apuestas/resolver_j2
function torneo:fase2/vestidor/cerrar_puerta

# ============================================================
# DERROTADO EN PRIMER JEFE: lista0
# ============================================================
execute as @a[tag=jugador1,scores={jefes_derrotados=0}] run tag @s add lista0
execute as @a[tag=jugador1,scores={jefes_derrotados=0}] run tag @s add fase2superada
execute if entity @a[tag=jugador1,scores={jefes_derrotados=0}] run title @a title {"selector":"@a[tag=jugador1]","color":"red","bold":true}
execute as @a[tag=lista0,tag=jugador1] run function torneo:achievement/dar_lista0
execute if entity @a[tag=jugador1,scores={jefes_derrotados=0}] run title @a subtitle {"text":"Dio mucha lastima... -> Primer Grupo","color":"dark_red"}

# ============================================================
# DERROTADO EN SEGUNDO JEFE: conserva lista1
# ============================================================
execute as @a[tag=jugador1,scores={jefes_derrotados=1}] run tag @s add fase2superada
execute if entity @a[tag=jugador1,scores={jefes_derrotados=1}] run title @a title {"selector":"@a[tag=jugador1]","color":"red","bold":true}
execute if entity @a[tag=jugador1,scores={jefes_derrotados=1}] run title @a subtitle {"text":"Ha caido... -> Segundo Grupo","color":"dark_red"}

# Sonido
schedule function torneo:sonidos/derrota_fase2 10t

# Limpiar inventario y mandar a gradas
clear @a[tag=jugador1]
execute in minecraft:the_nether run tp @a[tag=jugador1] 2204 138 -638
tag @a remove jugador1
tag @a remove combate_activo
schedule clear torneo:fase2/combate/bossbar_countdown
bossbar remove torneo:combate
schedule clear torneo:fase2/combate/detectar

# Siguiente jugador
execute store result score #Pendientes vars_torneo if entity @a[tag=participante,tag=!fase2superada]
function torneo:fase2/anticamp/limpiar
execute if score #Pendientes vars_torneo matches 1.. run schedule function torneo:fase2/sorteo/sortear 60t
execute if score #Pendientes vars_torneo matches ..0 run function torneo:intermision/inicio_fase3
