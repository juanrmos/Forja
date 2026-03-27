# ============================================================
# Intermision entre fase2 y fase3.
# Se llama desde: fase2 al terminar
# ============================================================

# MODIFICAR este valor para el evento real (ej: 2400 ticks = 2 minutos)
scoreboard players set #Intermision vars_torneo 120

# Musica
schedule function torneo:musica/intermision 5t


bossbar add torneo:intermision {"text":"Preparando arena...","color":"dark_red","bold":true}
# MODIFICAR el max para que coincida con el valor de arriba
bossbar set torneo:intermision max 120
bossbar set torneo:intermision value 120
bossbar set torneo:intermision color red
bossbar set torneo:intermision style progress
bossbar set torneo:intermision players @a

schedule function torneo:intermision/countdown_fase3 1s
