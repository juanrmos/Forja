# Solo ejecutar si el combate sigue activo
execute unless entity @e[tag=combate_activo] run return 0

# Detectar si jugador1 sigue vivo
execute store result score #J1Vivo vars_torneo if entity @e[tag=jugador1]
# Detectar si jugador2 sigue vivo
execute store result score #J2Vivo vars_torneo if entity @e[tag=jugador2]

# Empate: ambos murieron
execute if score #J1Vivo vars_torneo matches 0 if score #J2Vivo vars_torneo matches 0 run function torneo:fase3/combate/empate

# Jugador1 murio: jugador2 gana
execute if score #J1Vivo vars_torneo matches 0 if score #J2Vivo vars_torneo matches 1.. run function torneo:fase3/combate/jugador2_gana

# Jugador2 murio: jugador1 gana
execute if score #J2Vivo vars_torneo matches 0 if score #J1Vivo vars_torneo matches 1.. run function torneo:fase3/combate/jugador1_gana

# Loop mientras ambos sigan vivos
execute if score #J1Vivo vars_torneo matches 1.. if score #J2Vivo vars_torneo matches 1.. run schedule function torneo:fase3/combate/detectar 1s