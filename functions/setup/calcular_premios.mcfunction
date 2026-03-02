# Si gana jugador1
execute if score #J1Vivo vars_torneo matches 1 as @a[tag=apuesta_vestidor1] run give @s diamond 10
execute if score #J1Vivo vars_torneo matches 1 as @a[tag=apuesta_vestidor2] run give @s diamond 5

# Si gana jugador2
execute if score #J2Vivo vars_torneo matches 1 as @a[tag=apuesta_vestidor2] run give @s diamond 10
execute if score #J2Vivo vars_torneo matches 1 as @a[tag=apuesta_vestidor1] run give @s diamond 5

function torneo:setup/quitar_cascos