# ============================================================
# Resolver apuestas en caso de empate: nadie gana, se devuelve lo apostado
# ============================================================

# Devolver puntos apostados a quienes apostaron a j1
execute as @a[scores={apuesta_j1=1..}] run scoreboard players operation @s puntos += @s apuesta_j1

# Devolver puntos apostados a quienes apostaron a j2
execute as @a[scores={apuesta_j2=1..}] run scoreboard players operation @s puntos += @s apuesta_j2

# Resetear apuestas
scoreboard players set @a apuesta_j1 0
scoreboard players set @a apuesta_j2 0

title @a actionbar {"text":"Empate: se devolvieron los puntos apostados","color":"gray","bold":true}