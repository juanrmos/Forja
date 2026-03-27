# ============================================================
# Se llama desde: vestidor/abrir_puerta
# Guarda las muertes base del jugador e invoca el primer jefe
# ============================================================

# Marcar combate como activo
tag @a[tag=jugador1] add combate_activo

# Musica
schedule function torneo:musica/fase2_jefe_tartaro 5t

# Guardar muertes actuales como base para detectar derrota
execute as @a[tag=jugador1] store result score @s muertes_base run scoreboard players get @s muertes

# Invocar primer jefe
function torneo:fase2/combate/sortear_jefe

# Iniciar deteccion con delay para que el jefe aparezca
schedule function torneo:fase2/combate/detectar 2s

# Iniciar bossbar del combate
function torneo:fase2/combate/bossbar_inicio
schedule function torneo:fase2/anticamp/detectar_salida 20t
