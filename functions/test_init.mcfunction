scoreboard objectives add vars_torneo dummy
scoreboard players set Timer vars_torneo 1
scoreboard players set #Sala1 vars_torneo 0
scoreboard players set #Sala2 vars_torneo 0
title @a actionbar ""
tellraw @a {"text":"MODO PRUEBA: Puertas abren en 1s","color":"gold"}
schedule function torneo:esperar_jugadores 1s