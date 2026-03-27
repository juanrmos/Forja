# Limpiar tags de ronda anterior
tag @e remove jugador1
tag @e remove jugador2

# Logica de emparejamiento ascendente
# Jugador1: primer disponible desde lista0 hacia lista2
execute if entity @e[tag=lista0,limit=1] run function torneo:fase3/sorteo/asignar_j1_lista0
execute unless entity @e[tag=jugador1] if entity @e[tag=lista1,limit=1] run function torneo:fase3/sorteo/asignar_j1_lista1
execute unless entity @e[tag=jugador1] if entity @e[tag=lista2,limit=1] run function torneo:fase3/sorteo/asignar_j1_lista2

# Jugador2: siguiente disponible desde lista0 hacia lista2 (sin tag jugador1)
execute if entity @e[tag=lista0,tag=!jugador1,limit=1] run function torneo:fase3/sorteo/asignar_j2_lista0
execute unless entity @e[tag=jugador2] if entity @e[tag=lista1,tag=!jugador1,limit=1] run function torneo:fase3/sorteo/asignar_j2_lista1
execute unless entity @e[tag=jugador2] if entity @e[tag=lista2,tag=!jugador1,limit=1] run function torneo:fase3/sorteo/asignar_j2_lista2

# Con ambos asignados, iniciar vestidor
function torneo:fase3/sorteo/asignar