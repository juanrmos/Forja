# Inicializar bossbar del combate
# MODIFICAR este valor para el evento real (120 = 2 minutos)
scoreboard players set #CombateTimer vars_torneo 300

bossbar add torneo:combate {"text":"La Forja esta en curso...","color":"dark_red","bold":true}
# MODIFICAR el max para que coincida con el valor de arriba
bossbar set torneo:combate max 300
bossbar set torneo:combate value 300
bossbar set torneo:combate color red
bossbar set torneo:combate style progress
bossbar set torneo:combate players @a

schedule function torneo:fase3/combate/bossbar_countdown 1s
