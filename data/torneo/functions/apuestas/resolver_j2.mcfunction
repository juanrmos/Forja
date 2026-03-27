# ============================================================
# Gano jefe/jugador2: pagar a quienes apostaron a j2
# Se llama desde: jugador_derrotado
# ============================================================




# Pagar el doble a quienes apostaron a j2
execute as @a[scores={apuesta_j2=1..}] run scoreboard players operation @s puntos += @s apuesta_j2
execute as @a[scores={apuesta_j2=1..}] run scoreboard players operation @s puntos += @s apuesta_j2
execute as @a[scores={apuesta_j2=1..}] run tellraw @s {"text":"Ganaste tu apuesta! Puntos duplicados.","color":"gold","bold":true}

execute as @a[scores={apuesta_j2=1..}] run function torneo:achievement/dar_buen_ojo
execute as @a[scores={apuesta_j1=1..}] run function torneo:achievement/dar_primero
execute as @a[scores={puntos=2000..}] run function torneo:achievement/dar_en_cima

# Notificar a los perdedores
execute as @a[scores={apuesta_j1=1..}] run tellraw @s {"text":"Perdiste tu apuesta...","color":"red"}
execute as @a[scores={apuesta_j1=1..}] if score @s puntos matches 0 run function torneo:achievement/dar_donante

# Resetear apuestas
scoreboard players set @a apuesta_j1 0
scoreboard players set @a apuesta_j2 0
