# ============================================================
# INICIO FASE 3: /function torneo:fase3/iniciar
# Punto de entrada de la fase 3. Evalua listas y llama al sorteo.
# ============================================================

# Contar participantes por lista
execute store result score #Lista0 vars_torneo if entity @e[tag=lista0]
execute store result score #Lista1 vars_torneo if entity @e[tag=lista1]
execute store result score #Lista2 vars_torneo if entity @e[tag=lista2]

# Sumar total de participantes restantes
scoreboard players set #Total vars_torneo 0
scoreboard players operation #Total vars_torneo += #Lista0 vars_torneo
scoreboard players operation #Total vars_torneo += #Lista1 vars_torneo
scoreboard players operation #Total vars_torneo += #Lista2 vars_torneo

# Si no queda nadie: nadie es digno
execute if score #Total vars_torneo matches 0 run function torneo:fase3/nadie_digno

# Si queda 1: campeon
execute if score #Total vars_torneo matches 1 run function torneo:fase3/campeon

# Si quedan 2 o mas: sortear
execute if score #Total vars_torneo matches 2.. run function torneo:fase3/sorteo/sortear