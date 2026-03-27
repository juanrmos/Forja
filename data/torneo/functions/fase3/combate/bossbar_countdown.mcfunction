scoreboard players remove #CombateTimer vars_torneo 1
execute store result bossbar torneo:combate value run scoreboard players get #CombateTimer vars_torneo

# Ultimos 10 segundos: mostrar countdown en pantalla de todos
execute if score #CombateTimer vars_torneo matches 1..10 run title @a actionbar {"score":{"name":"#CombateTimer","objective":"vars_torneo"},"color":"red","bold":true}

# Si llega a cero: matar a ambos jugadores
execute if score #CombateTimer vars_torneo matches ..0 run function torneo:fase3/combate/bossbar_fin

# Loop mientras quede tiempo
execute if score #CombateTimer vars_torneo matches 1.. run schedule function torneo:fase3/combate/bossbar_countdown 1s