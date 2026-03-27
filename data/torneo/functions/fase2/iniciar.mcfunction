# ============================================================
# INICIO FASE 2: /function torneo:fase2/iniciar
# Punto de entrada de la fase 2. Llama al sorteo.
# ============================================================

# Verificar si quedan jugadores sin fase1superado

execute store result score #Pendientes vars_torneo if entity @a[tag=participante,tag=!fase2superada]

# Si quedan jugadores: sortear
execute if score #Pendientes vars_torneo matches 1.. run function torneo:fase2/sorteo/sortear

# Si todos terminaron: iniciar intermision hacia fase3
execute if score #Pendientes vars_torneo matches ..0 run function torneo:intermision/inicio_fase3
