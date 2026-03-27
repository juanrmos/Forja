# ============================================================
# Se llama desde: vestidor/abrir_puerta
# Guarda las muertes base de ambos jugadores e inicia el combate PvP
# ============================================================

schedule function torneo:musica/fase3_pvp 5t

# Marcar combate como activo
tag @e[tag=jugador1] add combate_activo
tag @e[tag=jugador2] add combate_activo

# Guardar muertes actuales como base para detectar derrota
execute as @a[tag=jugador1] store result score @s muertes_base run scoreboard players get @s muertes
execute as @a[tag=jugador2] store result score @s muertes_base run scoreboard players get @s muertes

# Iniciar deteccion
schedule function torneo:fase3/combate/detectar 2s

# Iniciar bossbar del combate
function torneo:fase3/combate/bossbar_inicio

# Iniciar anticamp
schedule function torneo:fase3/anticamp/detectar_salida 20t