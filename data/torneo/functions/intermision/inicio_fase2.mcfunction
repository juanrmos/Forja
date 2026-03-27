# ============================================================
# Intermision entre fase1 y fase2.
# Se llama desde: fase1/sonido_llegada
# ============================================================

# MODIFICAR este valor para el evento real (ej: 2400 ticks = 2 minutos)
scoreboard players set #Intermision vars_torneo 120

# Musica
schedule function torneo:musica/intermision 5t

bossbar add torneo:intermision {"text":"Seleccionando candidatos...","color":"dark_red","bold":true}
# MODIFICAR el max para que coincida con el valor de arriba
bossbar set torneo:intermision max 120
bossbar set torneo:intermision value 120
bossbar set torneo:intermision color red
bossbar set torneo:intermision style progress
bossbar set torneo:intermision players @a

schedule function torneo:intermision/countdown_fase2 1s
